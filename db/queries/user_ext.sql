-- name: GetUserIdentityByUserID :one
SELECT * FROM t_user_identity
WHERE user_id = $1 AND NOT deleted;

-- name: ListUserCompanies :many
SELECT * FROM t_user_company
WHERE user_id = $1 AND NOT deleted
ORDER BY add_time DESC;

-- name: GetUserCompany :one
SELECT * FROM t_user_company
WHERE id = $1 AND NOT deleted;

-- name: AuditUserCompany :one
UPDATE t_user_company
SET
    auth_status = $2,
    audit_remark = $3,
    auditor_id = $4,
    audit_time = now(),
    mod_time = now()
WHERE id = $1 AND NOT deleted
RETURNING *;

-- name: ListUserRestricts :many
SELECT r.*,
       ou.real_name AS operator_name,
       ru.real_name AS releaser_name
FROM t_user_restrict r
JOIN t_sys_user ou ON ou.id = r.operator_id
LEFT JOIN t_sys_user ru ON ru.id = r.releaser_id
WHERE r.user_id = $1 AND NOT r.deleted
ORDER BY r.add_time DESC;

-- name: GetUserRestrict :one
SELECT * FROM t_user_restrict
WHERE id = $1 AND NOT deleted;

-- name: CreateUserRestrict :one
INSERT INTO t_user_restrict (user_id, status, operator_id, reason)
VALUES ($1, $2, $3, $4)
RETURNING *;

-- name: ReleaseUserRestrict :one
UPDATE t_user_restrict
SET
    releaser_id = $2,
    release_reason = $3,
    release_time = now(),
    mod_time = now()
WHERE id = $1 AND NOT deleted AND release_time IS NULL
RETURNING *;

-- name: CountPendingCompanies :one
SELECT count(*) FROM t_user_company
WHERE NOT deleted AND auth_status = 'pending';

-- name: CountActiveRestricts :one
SELECT count(*) FROM t_user_restrict
WHERE NOT deleted AND release_time IS NULL;
