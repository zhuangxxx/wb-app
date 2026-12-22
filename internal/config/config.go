package config

import (
	"os"
	"strconv"
	"time"
)

type Config struct {
	Env            string
	ServiceName    string
	ServiceVersion string

	HTTPAddr        string
	ShutdownTimeout time.Duration

	LogLevel string

	DatabaseURL string
	AutoMigrate bool

	RedisAddr     string
	RedisPassword string
	RedisDB       int
	CacheTTL      time.Duration

	JWTSecret string
	JWTTTL    time.Duration

	AdminUser     string
	AdminPassword string
}

func Load() Config {
	loadDotEnv(".env")
	return Config{
		Env:            getEnv("APP_ENV", "dev"),
		ServiceName:    getEnv("OTEL_SERVICE_NAME", "wb-app"),
		ServiceVersion: getEnv("APP_VERSION", "0.1.0"),

		HTTPAddr:        getEnv("HTTP_ADDR", ":6801"),
		ShutdownTimeout: getDuration("SHUTDOWN_TIMEOUT", 15*time.Second),

		LogLevel: getEnv("LOG_LEVEL", "info"),

		DatabaseURL: getEnv("DATABASE_URL", "postgres://postgres:postgres@localhost:5432/wb-app?sslmode=disable"),
		AutoMigrate: getBool("AUTO_MIGRATE", true),

		RedisAddr:     getEnv("REDIS_ADDR", "localhost:6380"),
		RedisPassword: getEnv("REDIS_PASSWORD", ""),
		RedisDB:       getInt("REDIS_DB", 0),
		CacheTTL:      getDuration("CACHE_TTL", time.Minute),

		JWTSecret: getEnv("JWT_SECRET", "dev-change-me"),
		JWTTTL:    getDuration("JWT_TTL", 24*time.Hour),

		AdminUser:     getEnv("ADMIN_USER", "harbor"),
		AdminPassword: getEnv("ADMIN_PASSWORD", ""),
	}
}

func getEnv(key, def string) string {
	if v, ok := os.LookupEnv(key); ok && v != "" {
		return v
	}
	return def
}

func getInt(key string, def int) int {
	if v, err := strconv.Atoi(os.Getenv(key)); err == nil {
		return v
	}
	return def
}

func getBool(key string, def bool) bool {
	if v, err := strconv.ParseBool(os.Getenv(key)); err == nil {
		return v
	}
	return def
}

func getDuration(key string, def time.Duration) time.Duration {
	if v, err := time.ParseDuration(os.Getenv(key)); err == nil {
		return v
	}
	return def
}
