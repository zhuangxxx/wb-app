package server

import (
	"context"
	"net/http"
	"time"

	"github.com/gin-gonic/gin"
	"github.com/jackc/pgx/v5/pgxpool"
	"github.com/redis/go-redis/v9"
	"go.opentelemetry.io/contrib/instrumentation/github.com/gin-gonic/gin/otelgin"

	"github.com/zhuangxxx/wb-app/internal/config"
	"github.com/zhuangxxx/wb-app/internal/handler"
	"github.com/zhuangxxx/wb-app/internal/store/sqlc"
)

type Deps struct {
	Config config.Config
	DB     *pgxpool.Pool
	Redis  *redis.Client
}

func New(d Deps) (*http.Server, error) {
	if d.Config.Env == "prod" {
		gin.SetMode(gin.ReleaseMode)
	}

	metrics, err := httpMetrics()
	if err != nil {
		return nil, err
	}

	r := gin.New()
	r.Use(
		otelgin.Middleware(d.Config.ServiceName),
		traceRequestParams(),
		metrics,
		cors(),
		requestLogger(),
		recovery(),
	)

	r.GET("/healthz", func(c *gin.Context) { c.JSON(http.StatusOK, gin.H{"status": "ok"}) })
	r.GET("/readyz", func(c *gin.Context) {
		ctx, cancel := context.WithTimeout(c.Request.Context(), 2*time.Second)
		defer cancel()
		if err := d.DB.Ping(ctx); err != nil {
			c.JSON(http.StatusServiceUnavailable, gin.H{"status": "postgres unavailable"})
			return
		}
		if err := d.Redis.Ping(ctx).Err(); err != nil {
			c.JSON(http.StatusServiceUnavailable, gin.H{"status": "redis unavailable"})
			return
		}
		c.JSON(http.StatusOK, gin.H{"status": "ready"})
	})

	q := sqlc.New(d.DB)
	authHandler := handler.NewAuthHandler(q, d.Config.JWTSecret, d.Config.JWTTTL)
	deptHandler := handler.NewDeptHandler(q)
	roleHandler := handler.NewRoleHandler(q, d.DB)
	menuHandler := handler.NewMenuHandler(q)
	sysUserHandler := handler.NewSysUserHandler(q, d.DB)
	userHandler := handler.NewUserHandler(q, d.DB, d.Redis, d.Config.CacheTTL)
	dashboardHandler := handler.NewDashboardHandler(q)

	v1 := r.Group("/api/v1")
	authHandler.RegisterPublic(v1.Group("/auth"))

	authed := v1.Group("")
	authed.Use(authenticate(d.Config.JWTSecret, q))
	authHandler.Register(authed.Group("/auth"))
	dashboardHandler.Register(authed.Group("/dashboard"))
	deptHandler.Register(authed.Group("/depts"))
	roleHandler.Register(authed.Group("/roles"))
	menuHandler.Register(authed.Group("/menus"))
	sysUserHandler.Register(authed.Group("/sys-users"))
	userHandler.Register(authed.Group("/users"))

	return &http.Server{
		Addr:              d.Config.HTTPAddr,
		Handler:           r,
		ReadHeaderTimeout: 5 * time.Second,
	}, nil
}
