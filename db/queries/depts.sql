-- name: GetDept :one
SELECT * FROM t_dept
WHERE id = $1 AND NOT deleted;

-- name: ListDepts :many
SELECT * FROM t_dept
WHERE NOT deleted
ORDER BY sort, add_time;

-- name: CreateDept :one
INSERT INTO t_dept (parent_id, name, sort, status, remark)
VALUES ($1, $2, $3, $4, $5)
RETURNING *;

-- name: UpdateDept :one
UPDATE t_dept
SET
    parent_id = $2,
    name = $3,
    sort = $4,
    status = $5,
    remark = $6,
    mod_time = now()
WHERE id = $1 AND NOT deleted
RETURNING *;

-- name: SoftDeleteDept :execrows
UPDATE t_dept
SET deleted = true, del_time = now(), mod_time = now()
WHERE id = $1 AND NOT deleted;

-- name: CountChildDepts :one
SELECT count(*) FROM t_dept
WHERE parent_id = $1 AND NOT deleted;

-- name: CountDeptUsers :one
SELECT count(*) FROM t_sys_user
WHERE dept_id = $1 AND NOT deleted;

-- name: ListDescendantDeptIDs :many
WITH RECURSIVE tree AS (
    SELECT d0.id FROM t_dept d0 WHERE d0.id = $1 AND NOT d0.deleted
    UNION ALL
    SELECT d.id FROM t_dept d
    JOIN tree t ON d.parent_id = t.id
    WHERE NOT d.deleted
)
SELECT tree.id FROM tree;
