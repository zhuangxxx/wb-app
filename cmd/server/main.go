package main

import (
	"context"
	"errors"
	"fmt"
	"log/slog"
	"net/http"
	"os"
	"os/signal"
	"syscall"
	"time"

	"github.com/zhuangxxx/wb-app/internal/cache"
	"github.com/zhuangxxx/wb-app/internal/config"
	"github.com/zhuangxxx/wb-app/internal/logger"
	"github.com/zhuangxxx/wb-app/internal/server"
	"github.com/zhuangxxx/wb-app/internal/store"
	"github.com/zhuangxxx/wb-app/internal/telemetry"
)

func main() {
	if err := run(); err != nil {
		fmt.Fprintln(os.Stderr, "fatal:", err)
		os.Exit(1)
	}
}

func run() error {
	cfg := config.Load()

	ctx, stop := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer stop()

	shutdownOTel, err := telemetry.Setup(ctx, cfg)
	if err != nil {
		return fmt.Errorf("setup telemetry: %w", err)
	}
	defer func() {
		sctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
		defer cancel()
		if err := shutdownOTel(sctx); err != nil {
			fmt.Fprintln(os.Stderr, "otel shutdown:", err)
		}
	}()

	slog.SetDefault(logger.New(cfg))
	slog.Info("starting", slog.String("version", cfg.ServiceVersion), slog.String("addr", cfg.HTTPAddr))

	pool, err := store.NewPool(ctx, cfg.DatabaseURL)
	if err != nil {
		return err
	}
	defer pool.Close()
	if cfg.AutoMigrate {
		if err := store.Migrate(ctx, pool); err != nil {
			return err
		}
	}
	if err := store.SyncInitialAdminPassword(ctx, pool, cfg.AdminUser, cfg.AdminPassword); err != nil {
		return err
	}

	rdb, err := cache.New(ctx, cfg.RedisAddr, cfg.RedisPassword, cfg.RedisDB)
	if err != nil {
		return err
	}
	defer rdb.Close()

	srv, err := server.New(server.Deps{Config: cfg, DB: pool, Redis: rdb})
	if err != nil {
		return err
	}

	errCh := make(chan error, 1)
	go func() {
		if err := srv.ListenAndServe(); err != nil && !errors.Is(err, http.ErrServerClosed) {
			errCh <- err
		}
	}()

	select {
	case err := <-errCh:
		return fmt.Errorf("http server: %w", err)
	case <-ctx.Done():
		slog.Info("shutting down")
	}

	sctx, cancel := context.WithTimeout(context.Background(), cfg.ShutdownTimeout)
	defer cancel()
	if err := srv.Shutdown(sctx); err != nil {
		return fmt.Errorf("http shutdown: %w", err)
	}
	slog.Info("bye")
	return nil
}
