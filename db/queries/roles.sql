-- name: GetRole :one
SELECT * FROM t_role
WHERE id = $1 AND NOT deleted;

-- name: GetRoleByCode :one
SELECT * FROM t_role
WHERE code = $1 AND NOT deleted;

-- name: ListRoles :many
SELECT * FROM t_role
WHERE NOT deleted
  AND (sqlc.narg(keyword)::text IS NULL
       OR name ILIKE '%' || sqlc.narg(keyword) || '%'
       OR code ILIKE '%' || sqlc.narg(keyword) || '%')
  AND (sqlc.narg(status)::e_enable_state IS NULL OR status = sqlc.narg(status))
ORDER BY add_time DESC
LIMIT sqlc.arg(limit_count) OFFSET sqlc.arg(offset_count);

-- name: CountRoles :one
SELECT count(*) FROM t_role
WHERE NOT deleted
  AND (sqlc.narg(keyword)::text IS NULL
       OR name ILIKE '%' || sqlc.narg(keyword) || '%'
       OR code ILIKE '%' || sqlc.narg(keyword) || '%')
  AND (sqlc.narg(status)::e_enable_state IS NULL OR status = sqlc.narg(status));

-- name: ListEnabledRoles :many
SELECT * FROM t_role
WHERE NOT deleted AND status = 'enabled'
ORDER BY add_time;

-- name: CreateRole :one
INSERT INTO t_role (name, code, data_scope, status, remark)
VALUES ($1, $2, $3, $4, $5)
RETURNING *;

-- name: UpdateRole :one
UPDATE t_role
SET
    name = $2,
    code = $3,
    data_scope = $4,
    status = $5,
    remark = $6,
    mod_time = now()
WHERE id = $1 AND NOT deleted
RETURNING *;

-- name: SoftDeleteRole :execrows
UPDATE t_role
SET deleted = true, del_time = now(), mod_time = now()
WHERE id = $1 AND NOT deleted;

-- name: CountRoleUsers :one
SELECT count(*) FROM t_sys_user_role
WHERE role_id = $1 AND NOT deleted;

-- name: ListRoleMenuIDs :many
SELECT menu_id FROM t_role_menu
WHERE role_id = $1 AND NOT deleted;

-- name: SoftDeleteRoleMenus :exec
UPDATE t_role_menu
SET deleted = true, del_time = now(), mod_time = now()
WHERE role_id = $1 AND NOT deleted;

-- name: CreateRoleMenu :one
INSERT INTO t_role_menu (role_id, menu_id)
VALUES ($1, $2)
RETURNING *;

-- name: ListRoleDeptIDs :many
SELECT dept_id FROM t_role_dept
WHERE role_id = $1 AND NOT deleted;

-- name: SoftDeleteRoleDepts :exec
UPDATE t_role_dept
SET deleted = true, del_time = now(), mod_time = now()
WHERE role_id = $1 AND NOT deleted;

-- name: CreateRoleDept :one
INSERT INTO t_role_dept (role_id, dept_id)
VALUES ($1, $2)
RETURNING *;
