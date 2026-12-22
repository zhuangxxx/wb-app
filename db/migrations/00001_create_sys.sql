-- +goose Up
CREATE TYPE e_enable_state AS ENUM ('enabled', 'disabled');
COMMENT ON TYPE e_enable_state IS '通用启用状态：enabled-启用，disabled-停用';

CREATE TYPE e_sys_user_status AS ENUM ('active', 'disabled', 'resigned');
COMMENT ON TYPE e_sys_user_status IS '系统用户在职状态：active-正常在职，disabled-禁用，resigned-离职';

CREATE TYPE e_menu_type AS ENUM ('catalog', 'menu', 'button');
COMMENT ON TYPE e_menu_type IS '菜单节点类型：catalog-目录，menu-菜单，button-按钮或权限点';

CREATE TYPE e_data_scope AS ENUM ('all', 'dept', 'dept_and_child', 'custom', 'self');
COMMENT ON TYPE e_data_scope IS '角色数据权限范围：all-全部数据，dept-本部门，dept_and_child-本部门及下级，custom-自定义部门，self-仅本人';

CREATE TABLE t_dept (
    id        UUID           PRIMARY KEY DEFAULT uuidv7(),
    parent_id UUID           REFERENCES t_dept (id),
    name      VARCHAR(64)    NOT NULL,
    sort      INTEGER        NOT NULL DEFAULT 0,
    status    e_enable_state NOT NULL DEFAULT 'enabled',
    remark    VARCHAR(255),
    add_time  TIMESTAMPTZ    NOT NULL DEFAULT now(),
    mod_time  TIMESTAMPTZ    NOT NULL DEFAULT now(),
    deleted   BOOLEAN        NOT NULL DEFAULT false,
    del_time  TIMESTAMPTZ
);

COMMENT ON TABLE t_dept IS '系统部门，树形组织架构';
COMMENT ON COLUMN t_dept.id IS '主键';
COMMENT ON COLUMN t_dept.parent_id IS '上级部门主键，关联 t_dept.id；根部门为空';
COMMENT ON COLUMN t_dept.name IS '部门名称';
COMMENT ON COLUMN t_dept.sort IS '同级排序，数值越小越靠前';
COMMENT ON COLUMN t_dept.status IS '启用状态';
COMMENT ON COLUMN t_dept.remark IS '备注';
COMMENT ON COLUMN t_dept.add_time IS '新增时间';
COMMENT ON COLUMN t_dept.mod_time IS '最后修改时间';
COMMENT ON COLUMN t_dept.deleted IS '软删除标识';
COMMENT ON COLUMN t_dept.del_time IS '删除时间，仅 deleted = true 时有值';

CREATE UNIQUE INDEX ON t_dept (parent_id, name) WHERE NOT deleted;

CREATE TABLE t_sys_user (
    id        UUID              PRIMARY KEY DEFAULT uuidv7(),
    dept_id   UUID              NOT NULL REFERENCES t_dept (id),
    username  VARCHAR(64)       NOT NULL,
    password  VARCHAR(255)      NOT NULL,
    real_name VARCHAR(64)       NOT NULL,
    nick_name VARCHAR(64),
    phone     CHAR(11),
    email     VARCHAR(128),
    head_img  VARCHAR(512),
    status    e_sys_user_status NOT NULL DEFAULT 'active',
    remark    VARCHAR(255),
    add_time  TIMESTAMPTZ       NOT NULL DEFAULT now(),
    mod_time  TIMESTAMPTZ       NOT NULL DEFAULT now(),
    deleted   BOOLEAN           NOT NULL DEFAULT false,
    del_time  TIMESTAMPTZ
);

COMMENT ON TABLE t_sys_user IS '系统用户，后台内部账号；业务操作人、释放人均关联本表';
COMMENT ON COLUMN t_sys_user.id IS '主键';
COMMENT ON COLUMN t_sys_user.dept_id IS '所属部门主键，关联 t_dept.id';
COMMENT ON COLUMN t_sys_user.username IS '登录用户名，未删除记录内唯一';
COMMENT ON COLUMN t_sys_user.password IS '登录密码哈希，禁止存明文';
COMMENT ON COLUMN t_sys_user.real_name IS '真实姓名';
COMMENT ON COLUMN t_sys_user.nick_name IS '显示昵称';
COMMENT ON COLUMN t_sys_user.phone IS '手机号';
COMMENT ON COLUMN t_sys_user.email IS '邮箱';
COMMENT ON COLUMN t_sys_user.head_img IS '头像地址';
COMMENT ON COLUMN t_sys_user.status IS '在职状态';
COMMENT ON COLUMN t_sys_user.remark IS '备注';
COMMENT ON COLUMN t_sys_user.add_time IS '新增时间';
COMMENT ON COLUMN t_sys_user.mod_time IS '最后修改时间';
COMMENT ON COLUMN t_sys_user.deleted IS '软删除标识';
COMMENT ON COLUMN t_sys_user.del_time IS '删除时间，仅 deleted = true 时有值';

CREATE UNIQUE INDEX ON t_sys_user (username) WHERE NOT deleted;
CREATE UNIQUE INDEX ON t_sys_user (phone) WHERE NOT deleted AND phone IS NOT NULL;
CREATE INDEX ON t_sys_user (dept_id) WHERE NOT deleted;

CREATE TABLE t_role (
    id         UUID           PRIMARY KEY DEFAULT uuidv7(),
    name       VARCHAR(64)    NOT NULL,
    code       VARCHAR(64)    NOT NULL,
    data_scope e_data_scope   NOT NULL DEFAULT 'self',
    status     e_enable_state NOT NULL DEFAULT 'enabled',
    remark     VARCHAR(255),
    add_time   TIMESTAMPTZ    NOT NULL DEFAULT now(),
    mod_time   TIMESTAMPTZ    NOT NULL DEFAULT now(),
    deleted    BOOLEAN        NOT NULL DEFAULT false,
    del_time   TIMESTAMPTZ
);

COMMENT ON TABLE t_role IS '系统角色，承载菜单权限与数据权限';
COMMENT ON COLUMN t_role.id IS '主键';
COMMENT ON COLUMN t_role.name IS '角色名称';
COMMENT ON COLUMN t_role.code IS '角色编码，未删除记录内唯一';
COMMENT ON COLUMN t_role.data_scope IS '数据权限范围';
COMMENT ON COLUMN t_role.status IS '启用状态';
COMMENT ON COLUMN t_role.remark IS '备注';
COMMENT ON COLUMN t_role.add_time IS '新增时间';
COMMENT ON COLUMN t_role.mod_time IS '最后修改时间';
COMMENT ON COLUMN t_role.deleted IS '软删除标识';
COMMENT ON COLUMN t_role.del_time IS '删除时间，仅 deleted = true 时有值';

CREATE UNIQUE INDEX ON t_role (code) WHERE NOT deleted;

CREATE TABLE t_menu (
    id         UUID           PRIMARY KEY DEFAULT uuidv7(),
    parent_id  UUID           REFERENCES t_menu (id),
    name       VARCHAR(64)    NOT NULL,
    type       e_menu_type    NOT NULL,
    path       VARCHAR(255),
    component  VARCHAR(255),
    perm       VARCHAR(64),
    icon       VARCHAR(64),
    sort       INTEGER        NOT NULL DEFAULT 0,
    visible    BOOLEAN        NOT NULL DEFAULT true,
    keep_alive BOOLEAN        NOT NULL DEFAULT true,
    status     e_enable_state NOT NULL DEFAULT 'enabled',
    remark     VARCHAR(255),
    add_time   TIMESTAMPTZ    NOT NULL DEFAULT now(),
    mod_time   TIMESTAMPTZ    NOT NULL DEFAULT now(),
    deleted    BOOLEAN        NOT NULL DEFAULT false,
    del_time   TIMESTAMPTZ
);

COMMENT ON TABLE t_menu IS '系统菜单与权限点，目录、页面、按钮共用一棵树';
COMMENT ON COLUMN t_menu.id IS '主键';
COMMENT ON COLUMN t_menu.parent_id IS '上级菜单主键，关联 t_menu.id；根节点为空';
COMMENT ON COLUMN t_menu.name IS '菜单或权限点名称';
COMMENT ON COLUMN t_menu.type IS '节点类型';
COMMENT ON COLUMN t_menu.path IS '前端路由路径，目录或菜单使用';
COMMENT ON COLUMN t_menu.component IS '前端组件路径，菜单使用';
COMMENT ON COLUMN t_menu.perm IS '权限标识，按钮或接口鉴权使用';
COMMENT ON COLUMN t_menu.icon IS '菜单图标';
COMMENT ON COLUMN t_menu.sort IS '同级排序，数值越小越靠前';
COMMENT ON COLUMN t_menu.visible IS '是否在菜单栏展示';
COMMENT ON COLUMN t_menu.keep_alive IS '路由是否缓存';
COMMENT ON COLUMN t_menu.status IS '启用状态';
COMMENT ON COLUMN t_menu.remark IS '备注';
COMMENT ON COLUMN t_menu.add_time IS '新增时间';
COMMENT ON COLUMN t_menu.mod_time IS '最后修改时间';
COMMENT ON COLUMN t_menu.deleted IS '软删除标识';
COMMENT ON COLUMN t_menu.del_time IS '删除时间，仅 deleted = true 时有值';

CREATE UNIQUE INDEX ON t_menu (perm) WHERE NOT deleted AND perm IS NOT NULL;
CREATE INDEX ON t_menu (parent_id) WHERE NOT deleted;

CREATE TABLE t_sys_user_role (
    id          UUID        PRIMARY KEY DEFAULT uuidv7(),
    sys_user_id UUID        NOT NULL REFERENCES t_sys_user (id),
    role_id     UUID        NOT NULL REFERENCES t_role (id),
    add_time    TIMESTAMPTZ NOT NULL DEFAULT now(),
    mod_time    TIMESTAMPTZ NOT NULL DEFAULT now(),
    deleted     BOOLEAN     NOT NULL DEFAULT false,
    del_time    TIMESTAMPTZ
);

COMMENT ON TABLE t_sys_user_role IS '系统用户与角色关联，一个用户可绑定多个角色';
COMMENT ON COLUMN t_sys_user_role.id IS '主键';
COMMENT ON COLUMN t_sys_user_role.sys_user_id IS '系统用户主键，关联 t_sys_user.id';
COMMENT ON COLUMN t_sys_user_role.role_id IS '角色主键，关联 t_role.id';
COMMENT ON COLUMN t_sys_user_role.add_time IS '新增时间';
COMMENT ON COLUMN t_sys_user_role.mod_time IS '最后修改时间';
COMMENT ON COLUMN t_sys_user_role.deleted IS '软删除标识';
COMMENT ON COLUMN t_sys_user_role.del_time IS '删除时间，仅 deleted = true 时有值';

CREATE UNIQUE INDEX ON t_sys_user_role (sys_user_id, role_id) WHERE NOT deleted;
CREATE INDEX ON t_sys_user_role (role_id) WHERE NOT deleted;

CREATE TABLE t_role_menu (
    id       UUID        PRIMARY KEY DEFAULT uuidv7(),
    role_id  UUID        NOT NULL REFERENCES t_role (id),
    menu_id  UUID        NOT NULL REFERENCES t_menu (id),
    add_time TIMESTAMPTZ NOT NULL DEFAULT now(),
    mod_time TIMESTAMPTZ NOT NULL DEFAULT now(),
    deleted  BOOLEAN     NOT NULL DEFAULT false,
    del_time TIMESTAMPTZ
);

COMMENT ON TABLE t_role_menu IS '角色与菜单关联，决定角色可访问的目录、页面与按钮权限';
COMMENT ON COLUMN t_role_menu.id IS '主键';
COMMENT ON COLUMN t_role_menu.role_id IS '角色主键，关联 t_role.id';
COMMENT ON COLUMN t_role_menu.menu_id IS '菜单主键，关联 t_menu.id';
COMMENT ON COLUMN t_role_menu.add_time IS '新增时间';
COMMENT ON COLUMN t_role_menu.mod_time IS '最后修改时间';
COMMENT ON COLUMN t_role_menu.deleted IS '软删除标识';
COMMENT ON COLUMN t_role_menu.del_time IS '删除时间，仅 deleted = true 时有值';

CREATE UNIQUE INDEX ON t_role_menu (role_id, menu_id) WHERE NOT deleted;
CREATE INDEX ON t_role_menu (menu_id) WHERE NOT deleted;

CREATE TABLE t_role_dept (
    id       UUID        PRIMARY KEY DEFAULT uuidv7(),
    role_id  UUID        NOT NULL REFERENCES t_role (id),
    dept_id  UUID        NOT NULL REFERENCES t_dept (id),
    add_time TIMESTAMPTZ NOT NULL DEFAULT now(),
    mod_time TIMESTAMPTZ NOT NULL DEFAULT now(),
    deleted  BOOLEAN     NOT NULL DEFAULT false,
    del_time TIMESTAMPTZ
);

COMMENT ON TABLE t_role_dept IS '角色与部门关联，仅当角色数据范围为 custom 时生效';
COMMENT ON COLUMN t_role_dept.id IS '主键';
COMMENT ON COLUMN t_role_dept.role_id IS '角色主键，关联 t_role.id';
COMMENT ON COLUMN t_role_dept.dept_id IS '部门主键，关联 t_dept.id';
COMMENT ON COLUMN t_role_dept.add_time IS '新增时间';
COMMENT ON COLUMN t_role_dept.mod_time IS '最后修改时间';
COMMENT ON COLUMN t_role_dept.deleted IS '软删除标识';
COMMENT ON COLUMN t_role_dept.del_time IS '删除时间，仅 deleted = true 时有值';

CREATE UNIQUE INDEX ON t_role_dept (role_id, dept_id) WHERE NOT deleted;
CREATE INDEX ON t_role_dept (dept_id) WHERE NOT deleted;

-- +goose Down
DROP TABLE t_role_dept;
DROP TABLE t_role_menu;
DROP TABLE t_sys_user_role;
DROP TABLE t_menu;
DROP TABLE t_role;
DROP TABLE t_sys_user;
DROP TABLE t_dept;
DROP TYPE e_data_scope;
DROP TYPE e_menu_type;
DROP TYPE e_sys_user_status;
DROP TYPE e_enable_state;
