-- name: GetMenu :one
SELECT * FROM t_menu
WHERE id = $1 AND NOT deleted;

-- name: ListMenus :many
SELECT * FROM t_menu
WHERE NOT deleted
ORDER BY sort, add_time;

-- name: CreateMenu :one
INSERT INTO t_menu (
    parent_id, name, type, path, component, perm, icon,
    sort, visible, keep_alive, status, remark
) VALUES (
    $1, $2, $3, $4, $5, $6, $7,
    $8, $9, $10, $11, $12
)
RETURNING *;

-- name: UpdateMenu :one
UPDATE t_menu
SET
    parent_id = $2,
    name = $3,
    type = $4,
    path = $5,
    component = $6,
    perm = $7,
    icon = $8,
    sort = $9,
    visible = $10,
    keep_alive = $11,
    status = $12,
    remark = $13,
    mod_time = now()
WHERE id = $1 AND NOT deleted
RETURNING *;

-- name: SoftDeleteMenu :execrows
UPDATE t_menu
SET deleted = true, del_time = now(), mod_time = now()
WHERE id = $1 AND NOT deleted;

-- name: CountChildMenus :one
SELECT count(*) FROM t_menu
WHERE parent_id = $1 AND NOT deleted;

-- name: ListMenusBySysUser :many
SELECT DISTINCT m.*
FROM t_menu m
JOIN t_role_menu rm ON rm.menu_id = m.id AND NOT rm.deleted
JOIN t_sys_user_role ur ON ur.role_id = rm.role_id AND NOT ur.deleted
JOIN t_role r ON r.id = ur.role_id AND NOT r.deleted AND r.status = 'enabled'
WHERE ur.sys_user_id = $1
  AND NOT m.deleted
  AND m.status = 'enabled'
ORDER BY m.sort, m.add_time;

-- name: ListPermsBySysUser :many
SELECT DISTINCT m.perm
FROM t_menu m
JOIN t_role_menu rm ON rm.menu_id = m.id AND NOT rm.deleted
JOIN t_sys_user_role ur ON ur.role_id = rm.role_id AND NOT ur.deleted
JOIN t_role r ON r.id = ur.role_id AND NOT r.deleted AND r.status = 'enabled'
WHERE ur.sys_user_id = $1
  AND NOT m.deleted
  AND m.status = 'enabled'
  AND m.perm IS NOT NULL;
