-- name: CreateUser :one
INSERT INTO t_user (share_id, phone, nick_name, head_img, user_level, account_level, remark)
VALUES ($1, $2, $3, $4, $5, $6, $7)
RETURNING *;

-- name: GetUser :one
SELECT * FROM t_user
WHERE id = $1 AND NOT deleted;

-- name: GetUserByPhone :one
SELECT * FROM t_user
WHERE phone = $1 AND NOT deleted;

-- name: ListUsers :many
SELECT * FROM t_user
WHERE NOT deleted
  AND (sqlc.narg(keyword)::text IS NULL
       OR phone ILIKE '%' || sqlc.narg(keyword) || '%'
       OR COALESCE(nick_name, '') ILIKE '%' || sqlc.narg(keyword) || '%')
  AND (sqlc.narg(user_level)::e_user_level IS NULL OR user_level = sqlc.narg(user_level))
  AND (sqlc.narg(account_level)::e_account_level IS NULL OR account_level = sqlc.narg(account_level))
ORDER BY add_time DESC
LIMIT sqlc.arg(limit_count) OFFSET sqlc.arg(offset_count);

-- name: CountUsers :one
SELECT count(*) FROM t_user
WHERE NOT deleted
  AND (sqlc.narg(keyword)::text IS NULL
       OR phone ILIKE '%' || sqlc.narg(keyword) || '%'
       OR COALESCE(nick_name, '') ILIKE '%' || sqlc.narg(keyword) || '%')
  AND (sqlc.narg(user_level)::e_user_level IS NULL OR user_level = sqlc.narg(user_level))
  AND (sqlc.narg(account_level)::e_account_level IS NULL OR account_level = sqlc.narg(account_level));

-- name: UpdateUser :one
UPDATE t_user
SET
    share_id = $2,
    nick_name = $3,
    head_img = $4,
    user_level = $5,
    account_level = $6,
    remark = $7,
    mod_time = now()
WHERE id = $1 AND NOT deleted
RETURNING *;

-- name: SoftDeleteUser :execrows
UPDATE t_user
SET deleted = true, del_time = now(), mod_time = now()
WHERE id = $1 AND NOT deleted;

-- name: CountUsersByLevel :many
SELECT user_level, count(*) AS total
FROM t_user
WHERE NOT deleted
GROUP BY user_level
ORDER BY user_level;

-- name: CountUsersTotal :one
SELECT count(*) FROM t_user WHERE NOT deleted;
