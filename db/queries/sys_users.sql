-- name: GetSysUser :one
SELECT * FROM t_sys_user
WHERE id = $1 AND NOT deleted;

-- name: GetSysUserByUsername :one
SELECT * FROM t_sys_user
WHERE username = $1 AND NOT deleted;

-- name: ListSysUsers :many
SELECT u.id, u.dept_id, u.username, u.password, u.real_name, u.nick_name, u.phone, u.email,
       u.head_img, u.status, u.remark, u.add_time, u.mod_time, u.deleted, u.del_time,
       d.name AS dept_name
FROM t_sys_user u
JOIN t_dept d ON d.id = u.dept_id AND NOT d.deleted
WHERE NOT u.deleted
  AND (sqlc.narg(keyword)::text IS NULL
       OR u.username ILIKE '%' || sqlc.narg(keyword) || '%'
       OR u.real_name ILIKE '%' || sqlc.narg(keyword) || '%'
       OR COALESCE(u.phone, '') ILIKE '%' || sqlc.narg(keyword) || '%')
  AND (sqlc.narg(status)::e_sys_user_status IS NULL OR u.status = sqlc.narg(status))
  AND (sqlc.narg(dept_id)::uuid IS NULL OR u.dept_id = sqlc.narg(dept_id))
  AND (
        sqlc.arg(scope_all)::boolean
        OR (sqlc.narg(self_id)::uuid IS NOT NULL AND u.id = sqlc.narg(self_id))
        OR (cardinality(sqlc.arg(dept_ids)::uuid[]) > 0 AND u.dept_id = ANY(sqlc.arg(dept_ids)::uuid[]))
      )
ORDER BY u.add_time DESC
LIMIT sqlc.arg(limit_count) OFFSET sqlc.arg(offset_count);

-- name: CountSysUsers :one
SELECT count(*)
FROM t_sys_user u
WHERE NOT u.deleted
  AND (sqlc.narg(keyword)::text IS NULL
       OR u.username ILIKE '%' || sqlc.narg(keyword) || '%'
       OR u.real_name ILIKE '%' || sqlc.narg(keyword) || '%'
       OR COALESCE(u.phone, '') ILIKE '%' || sqlc.narg(keyword) || '%')
  AND (sqlc.narg(status)::e_sys_user_status IS NULL OR u.status = sqlc.narg(status))
  AND (sqlc.narg(dept_id)::uuid IS NULL OR u.dept_id = sqlc.narg(dept_id))
  AND (
        sqlc.arg(scope_all)::boolean
        OR (sqlc.narg(self_id)::uuid IS NOT NULL AND u.id = sqlc.narg(self_id))
        OR (cardinality(sqlc.arg(dept_ids)::uuid[]) > 0 AND u.dept_id = ANY(sqlc.arg(dept_ids)::uuid[]))
      );

-- name: CreateSysUser :one
INSERT INTO t_sys_user (
    dept_id, username, password, real_name, nick_name, phone, email, head_img, status, remark
) VALUES (
    $1, $2, $3, $4, $5, $6, $7, $8, $9, $10
)
RETURNING *;

-- name: UpdateSysUser :one
UPDATE t_sys_user
SET
    dept_id = $2,
    real_name = $3,
    nick_name = $4,
    phone = $5,
    email = $6,
    head_img = $7,
    status = $8,
    remark = $9,
    mod_time = now()
WHERE id = $1 AND NOT deleted
RETURNING *;

-- name: UpdateSysUserPassword :execrows
UPDATE t_sys_user
SET password = $2, mod_time = now()
WHERE id = $1 AND NOT deleted;

-- name: SoftDeleteSysUser :execrows
UPDATE t_sys_user
SET deleted = true, del_time = now(), mod_time = now()
WHERE id = $1 AND NOT deleted;

-- name: ListSysUserRoles :many
SELECT r.*
FROM t_role r
JOIN t_sys_user_role ur ON ur.role_id = r.id AND NOT ur.deleted
WHERE ur.sys_user_id = $1 AND NOT r.deleted
ORDER BY r.add_time;

-- name: ListSysUserRoleIDs :many
SELECT role_id FROM t_sys_user_role
WHERE sys_user_id = $1 AND NOT deleted;

-- name: SoftDeleteSysUserRoles :exec
UPDATE t_sys_user_role
SET deleted = true, del_time = now(), mod_time = now()
WHERE sys_user_id = $1 AND NOT deleted;

-- name: CreateSysUserRole :one
INSERT INTO t_sys_user_role (sys_user_id, role_id)
VALUES ($1, $2)
RETURNING *;

-- name: HasSuperAdminRole :one
SELECT EXISTS (
    SELECT 1
    FROM t_sys_user_role ur
    JOIN t_role r ON r.id = ur.role_id AND NOT r.deleted AND r.status = 'enabled'
    WHERE ur.sys_user_id = $1 AND NOT ur.deleted AND r.code = 'super_admin'
) AS has_super_admin;
