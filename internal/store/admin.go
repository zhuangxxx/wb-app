package store

import (
	"context"
	"errors"
	"fmt"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"

	"github.com/zhuangxxx/wb-app/internal/auth"
	"github.com/zhuangxxx/wb-app/internal/store/sqlc"
)

const seedAdminPassword = "Admin@123456"

func SyncInitialAdminPassword(ctx context.Context, pool *pgxpool.Pool, username, password string) error {
	if username == "" || password == "" {
		return nil
	}
	q := sqlc.New(pool)
	user, err := q.GetSysUserByUsername(ctx, username)
	if err != nil {
		if errors.Is(err, pgx.ErrNoRows) {
			return nil
		}
		return fmt.Errorf("load admin user: %w", err)
	}
	if !auth.CheckPassword(user.Password, seedAdminPassword) {
		return nil
	}
	hash, err := auth.HashPassword(password)
	if err != nil {
		return fmt.Errorf("hash admin password: %w", err)
	}
	if _, err := q.UpdateSysUserPassword(ctx, sqlc.UpdateSysUserPasswordParams{
		ID:       user.ID,
		Password: hash,
	}); err != nil {
		return fmt.Errorf("update admin password: %w", err)
	}
	return nil
}
