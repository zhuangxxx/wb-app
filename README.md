# wb-app

wb 即 walebroker。本项目为 walebroker 的后端服务与管理后台。

## 环境要求

- Go 1.26.10 及以上
- Docker / Docker Compose
- Bun（管理后台前端）
- sqlc（仅在修改 SQL 后重新生成代码时需要）：`go install github.com/sqlc-dev/sqlc/cmd/sqlc@latest`

## 项目结构

```
.
├── cmd/server/main.go            程序入口：初始化遥测、日志、数据库、缓存、HTTP，处理优雅退出
├── db/
│   ├── embed.go                  内嵌迁移文件
│   ├── migrations/               数据库迁移（同时作为 sqlc 的 schema）
│   └── queries/                  sqlc 查询（SQL）
├── internal/
│   ├── config/                   环境变量配置
│   ├── telemetry/                Traces / Metrics / Logs 初始化
│   ├── logger/                   日志配置
│   ├── store/
│   │   ├── postgres.go           数据库连接池、迁移
│   │   └── sqlc/                 生成代码（请勿手改）
│   ├── cache/                    缓存客户端
│   ├── auth/                     密码哈希与 JWT
│   ├── handler/                  HTTP 处理器（登录、系统管理、普通用户）
│   └── server/                   路由与中间件（追踪、指标、访问日志、鉴权、panic 恢复）
├── web/                          管理后台前端
├── docker-compose.yml            本地依赖：PostgreSQL、Redis 协议存储
├── Dockerfile
├── sqlc.yaml
└── .env.example                  配置示例
```

## 启动

### 1. 启动依赖

```bash
docker compose up -d
```

| 服务            | 宿主机端口 |
| --------------- | ---------- |
| PostgreSQL      | 5432       |
| Redis 协议存储  | 6380       |

本机需已启动遥测接收端，默认 HTTP 端口 `5080`。Traces / Metrics / Logs 由服务直接以 OTLP HTTP 上报。

### 2. 启动服务

```bash
go run ./cmd/server
```

服务默认监听 `:6801`。启动时会自动执行数据库迁移（`AUTO_MIGRATE=true`）。

本地开发（`APP_ENV=dev`）且未设置 `OTEL_EXPORTER_OTLP_ENDPOINT` 时，默认上报到 `http://localhost:5080/api/default`。

### 3. 查看遥测数据

打开 `http://localhost:5080`。登录后在 Traces、Metrics、Logs 中选择 stream `wb-app`（日志与指标）或按服务名 `wb-app` 检索链路。

### 4. 构建

```bash
go build -o bin/server.exe ./cmd/server
docker build -t wb-app .
```

## 配置

通过环境变量配置。本地使用根目录 `.env`（已加入 `.gitignore`，启动时自动加载且不覆盖已有环境变量），模板见 `.env.example`。数据库、Redis、JWT 与初始管理员密码应使用随机值，不要提交到仓库。

| 变量               | 默认值                                                            | 说明                                      |
| ------------------ | ----------------------------------------------------------------- | ----------------------------------------- |
| `APP_ENV`          | `dev`                                                             | 运行环境，`prod` 时使用 release 模式 |
| `APP_VERSION`      | `0.1.0`                                                           | 服务版本，写入遥测 Resource              |
| `HTTP_ADDR`        | `:6801`                                                           | HTTP 监听地址                             |
| `SHUTDOWN_TIMEOUT` | `15s`                                                             | 优雅退出超时                              |
| `LOG_LEVEL`        | `info`                                                            | `debug` / `info` / `warn` / `error`       |
| `DATABASE_URL`     | `postgres://postgres:postgres@localhost:5432/wb-app?sslmode=disable` | PostgreSQL 连接串                    |
| `AUTO_MIGRATE`     | `true`                                                            | 启动时是否执行迁移                        |
| `REDIS_ADDR`       | `localhost:6380`                                                  | Redis 协议存储地址                        |
| `REDIS_PASSWORD`   | 空                                                                | 密码                                      |
| `REDIS_DB`         | `0`                                                               | DB 编号                                   |
| `CACHE_TTL`        | `1m`                                                              | 用户缓存过期时间                          |
| `JWT_SECRET`       | `dev-change-me`                                                   | 管理后台登录令牌密钥                      |
| `JWT_TTL`          | `24h`                                                             | 登录令牌有效期                            |
| `ADMIN_USER`       | `harbor`                                                          | 初始管理员用户名                          |
| `ADMIN_PASSWORD`   | 空                                                                | 若管理员仍使用迁移种子密码，启动时改为此值 |

遥测使用 OTEL 标准环境变量。本地默认把 Traces / Metrics / Logs 全部以 OTLP HTTP 推送到本机接收端：

| 变量                                              | 说明                                                                              |
| ------------------------------------------------- | --------------------------------------------------------------------------------- |
| `OTEL_SERVICE_NAME`                               | 服务名，默认 `wb-app`                                                            |
| `OTEL_EXPORTER_OTLP_PROTOCOL`                     | 上报协议，本地使用 `http/protobuf`                                                |
| `OTEL_EXPORTER_OTLP_ENDPOINT`                     | OTLP HTTP 基址，例如 `http://localhost:5080/api/default`（SDK 会追加 `/v1/...`） |
| `OTEL_EXPORTER_OTLP_HEADERS`                      | 认证头，例如 `Authorization=Basic <base64(email:password)>,stream-name=wb-app`   |
| `OTEL_EXPORTER_OTLP_INSECURE`                     | 是否明文连接                                                                      |
| `OTEL_METRIC_EXPORT_INTERVAL`                     | 指标导出间隔，单位毫秒                                                            |
| `OTEL_TRACES_SAMPLER` / `OTEL_TRACES_SAMPLER_ARG` | 采样策略，例如 `parentbased_traceidratio` / `0.1`                                 |
| `OTEL_RESOURCE_ATTRIBUTES`                        | 额外的 Resource 属性                                                              |
| `OTEL_SDK_DISABLED`                               | 设为 `true` 关闭全部上报                                                          |

`Authorization` 使用接收端账号的 Basic Auth：对 `email:password` 做 Base64。本地账号写在 `.env`，不要提交到仓库。

## 管理后台

前端位于 `web/`。

```bash
cd web
bun install
bun run dev
```

代码检查与格式化（默认双引号、2 个空格缩进）：

```bash
cd web
bun run lint
bun run fmt
bun run fmt:check
```

浏览器打开 `http://localhost:5173`。开发服务器会把 `/api` 代理到 `http://localhost:6801`。

初始化账号见本地 `.env` 的 `ADMIN_USER` / `ADMIN_PASSWORD`。首次启动时，如果管理员仍是迁移种子密码，服务会把它更新为 `ADMIN_PASSWORD`。

页面包括登录、工作台、系统用户、角色、部门、菜单权限、普通用户及用户详情（实名、企业认证、限制状态）。

如果本地 PostgreSQL 卷里还保留旧库（迁移版本 1 且只有 `users` 表），新迁移会因版本号冲突无法执行。可新建库后改 `DATABASE_URL`，或清空该库后重新启动服务。

## 接口

Base URL：`http://localhost:6801`

除登录、健康检查外，其余接口都需要请求头 `Authorization: Bearer <token>`。错误响应格式为 `{"error": "..."}`。

### 健康检查

| 方法 | 路径       | 说明                                                   |
| ---- | ---------- | ------------------------------------------------------ |
| GET  | `/healthz` | 存活检查，始终返回 `{"status":"ok"}`                   |
| GET  | `/readyz`  | 就绪检查，检查 PostgreSQL 和 Redis；任一不可用返回 503 |

### 登录 `/api/v1/auth`

| 方法 | 路径                   | 说明                         |
| ---- | ---------------------- | ---------------------------- |
| POST | `/api/v1/auth/login`   | 系统用户登录，返回 JWT       |
| GET  | `/api/v1/auth/me`      | 当前用户、角色、权限与菜单树 |
| POST | `/api/v1/auth/logout`  | 退出登录                     |

### 系统管理

| 方法   | 路径                            | 说明                 |
| ------ | ------------------------------- | -------------------- |
| GET    | `/api/v1/dashboard/stats`       | 工作台统计           |
| GET    | `/api/v1/depts/tree`            | 部门树               |
| POST   | `/api/v1/depts`                 | 新增部门             |
| PUT    | `/api/v1/depts/:id`             | 更新部门             |
| DELETE | `/api/v1/depts/:id`             | 软删除部门           |
| GET    | `/api/v1/roles`                 | 角色分页列表         |
| POST   | `/api/v1/roles`                 | 新增角色             |
| PUT    | `/api/v1/roles/:id`             | 更新角色             |
| DELETE | `/api/v1/roles/:id`             | 软删除角色           |
| PUT    | `/api/v1/roles/:id/menus`       | 分配菜单权限         |
| PUT    | `/api/v1/roles/:id/depts`       | 分配自定义数据部门   |
| GET    | `/api/v1/menus/tree`            | 菜单权限树           |
| POST   | `/api/v1/menus`                 | 新增菜单或按钮       |
| PUT    | `/api/v1/menus/:id`             | 更新菜单             |
| DELETE | `/api/v1/menus/:id`             | 软删除菜单           |
| GET    | `/api/v1/sys-users`             | 系统用户分页列表     |
| POST   | `/api/v1/sys-users`             | 新增系统用户         |
| PUT    | `/api/v1/sys-users/:id`         | 更新系统用户         |
| DELETE | `/api/v1/sys-users/:id`         | 软删除系统用户       |
| PUT    | `/api/v1/sys-users/:id/roles`   | 分配角色             |
| PUT    | `/api/v1/sys-users/:id/password`| 重置密码             |

系统用户列表会按角色数据范围过滤。

### 普通用户 `/api/v1/users`

| 方法   | 路径                                         | 说明                         |
| ------ | -------------------------------------------- | ---------------------------- |
| GET    | `/api/v1/users`                              | 分页列表，支持关键字与等级   |
| POST   | `/api/v1/users`                              | 创建用户                     |
| GET    | `/api/v1/users/:id`                          | 获取用户                     |
| PUT    | `/api/v1/users/:id`                          | 更新用户                     |
| DELETE | `/api/v1/users/:id`                          | 软删除用户                   |
| GET    | `/api/v1/users/:id/identity`                 | 实名信息                     |
| GET    | `/api/v1/users/:id/companies`                | 关联企业                     |
| PUT    | `/api/v1/users/:id/companies/:cid/audit`     | 企业认证审核                 |
| GET    | `/api/v1/users/:id/restricts`                | 限制记录                     |
| POST   | `/api/v1/users/:id/restricts`                | 施加限制                     |
| POST   | `/api/v1/users/:id/restricts/:rid/release`   | 解除限制                     |

### 调用示例

```bash
curl -X POST localhost:6801/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"<ADMIN_USER>","password":"<ADMIN_PASSWORD>"}'

curl localhost:6801/api/v1/auth/me \
  -H "Authorization: Bearer <token>"
```

PowerShell 下建议使用 `curl.exe`，并将 JSON 中的双引号转义为 `\"`。

## 数据库迁移与代码生成

新增或修改表结构、查询的流程：

1. 在 `db/migrations/` 新增迁移文件，例如 `00002_xxx.sql`，包含 `-- +goose Up` 和 `-- +goose Down`。
2. 在 `db/queries/` 编写或修改 SQL。
3. 执行下面命令重新生成 `internal/store/sqlc/`。生成后会自动去掉库表 `t_` / 枚举 `e_` 前缀，Go 模型使用 `User`、`UserLevel` 这类名称。

```bash
sqlc generate
go run ./tools/sqlcstrip
```

没有安装 sqlc 时，也可以用 Docker 生成后再剥离前缀。PowerShell：

```powershell
docker run --rm -v "${PWD}:/src" -w /src sqlc/sqlc generate
go run ./tools/sqlcstrip
```

## 可观测性说明

- **Traces**：每个 HTTP 请求创建根 span，并记录完整 query、路径参数和请求体；SQL span 保留原始占位语句，同时写入真实参数和填入参数后的语句；每个 Redis 命令创建 span。
- **Metrics**：HTTP 请求耗时直方图 `http.server.request.duration`、运行时指标、数据库连接池指标、Redis 客户端指标。
- **Logs**：
  - stdout：JSON，字段包含 `service`、`env`，请求上下文内的日志自动附带 `trace_id`、`span_id`。
  - OTLP：日志同步上报到接收端，并与 trace 自动关联。
  - 业务代码请使用带 context 的日志方法（`slog.InfoContext(ctx, ...)`），否则无法关联到 trace。
- **访问日志**：每个请求一条，`5xx` 为 error，`4xx` 为 warn，其余为 info。