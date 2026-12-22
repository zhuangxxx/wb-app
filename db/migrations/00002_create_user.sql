-- +goose Up
CREATE TYPE e_user_level AS ENUM ('l1', 'l2', 'l3', 'l4', 'l5');
COMMENT ON TYPE e_user_level IS 'C 端用户等级：l1-一级，l2-二级，l3-三级，l4-四级，l5-五级';

CREATE TYPE e_account_level AS ENUM ('normal', 'advanced', 'enterprise');
COMMENT ON TYPE e_account_level IS 'C 端账号级别：normal-普通用户，advanced-高级用户，enterprise-企业用户';

CREATE TYPE e_company_auth_status AS ENUM (
    'unverified',
    'pending',
    'approved',
    'rejected_resubmit',
    'rejected_locked_show',
    'rejected_locked_hide'
);
COMMENT ON TYPE e_company_auth_status IS '企业认证状态：unverified-未认证，pending-审核中，approved-审核通过，rejected_resubmit-审核未通过且可重新提交，rejected_locked_show-审核未通过且不可提交（前台展示），rejected_locked_hide-审核未通过且不可提交（前台不展示）';

CREATE TYPE e_user_restrict AS ENUM (
    'forbid_withdraw',
    'forbid_promote',
    'forbid_login',
    'forbid_recruit',
    'blacklist',
    'no_ops'
);
COMMENT ON TYPE e_user_restrict IS '用户限制状态：forbid_withdraw-禁止提现，forbid_promote-禁止推广，forbid_login-禁止登录，forbid_recruit-禁止招募，blacklist-黑名单，no_ops-无运营';

CREATE TYPE e_gender AS ENUM ('male', 'female');
COMMENT ON TYPE e_gender IS '性别：male-男，female-女';

CREATE TABLE t_user (
    id            UUID            PRIMARY KEY DEFAULT uuidv7(),
    share_id      UUID            REFERENCES t_user (id),
    phone         CHAR(11)        NOT NULL,
    nick_name     VARCHAR(64),
    head_img      VARCHAR(512),
    user_level    e_user_level    NOT NULL DEFAULT 'l1',
    account_level e_account_level NOT NULL DEFAULT 'normal',
    remark        VARCHAR(255),
    add_time      TIMESTAMPTZ     NOT NULL DEFAULT now(),
    mod_time      TIMESTAMPTZ     NOT NULL DEFAULT now(),
    deleted       BOOLEAN         NOT NULL DEFAULT false,
    del_time      TIMESTAMPTZ
);

COMMENT ON TABLE t_user IS 'C 端业务用户；手机号为事实上的唯一标识';
COMMENT ON COLUMN t_user.id IS '主键';
COMMENT ON COLUMN t_user.share_id IS '分享人主键，关联 t_user.id';
COMMENT ON COLUMN t_user.phone IS '用户手机号，未删除记录内唯一';
COMMENT ON COLUMN t_user.nick_name IS '用户昵称';
COMMENT ON COLUMN t_user.head_img IS '用户头像地址';
COMMENT ON COLUMN t_user.user_level IS '用户等级';
COMMENT ON COLUMN t_user.account_level IS '账号级别';
COMMENT ON COLUMN t_user.remark IS '备注';
COMMENT ON COLUMN t_user.add_time IS '新增时间';
COMMENT ON COLUMN t_user.mod_time IS '最后修改时间';
COMMENT ON COLUMN t_user.deleted IS '软删除标识';
COMMENT ON COLUMN t_user.del_time IS '删除时间，仅 deleted = true 时有值';

CREATE UNIQUE INDEX ON t_user (phone) WHERE NOT deleted;
CREATE INDEX ON t_user (share_id) WHERE NOT deleted;

CREATE TABLE t_user_identity (
    id                UUID         PRIMARY KEY DEFAULT uuidv7(),
    user_id           UUID         NOT NULL REFERENCES t_user (id),
    real_name         VARCHAR(64)  NOT NULL,
    id_card           VARCHAR(18)  NOT NULL,
    front_img         VARCHAR(512),
    back_img          VARCHAR(512),
    region            VARCHAR(64),
    address           VARCHAR(255),
    nation            VARCHAR(32),
    gender            e_gender,
    birthday          DATE,
    issuing_authority VARCHAR(64),
    issuing_date      DATE,
    expire_time       DATE,
    add_time          TIMESTAMPTZ  NOT NULL DEFAULT now(),
    mod_time          TIMESTAMPTZ  NOT NULL DEFAULT now(),
    deleted           BOOLEAN      NOT NULL DEFAULT false,
    del_time          TIMESTAMPTZ
);

COMMENT ON TABLE t_user_identity IS '用户实名信息，与 t_user 一对一；软删除后可重新录入';
COMMENT ON COLUMN t_user_identity.id IS '主键';
COMMENT ON COLUMN t_user_identity.user_id IS '业务用户主键，关联 t_user.id；未删除记录内唯一';
COMMENT ON COLUMN t_user_identity.real_name IS '真实姓名';
COMMENT ON COLUMN t_user_identity.id_card IS '身份证号';
COMMENT ON COLUMN t_user_identity.front_img IS '身份证人像面照片地址';
COMMENT ON COLUMN t_user_identity.back_img IS '身份证国徽面照片地址';
COMMENT ON COLUMN t_user_identity.region IS '身份证归属地';
COMMENT ON COLUMN t_user_identity.address IS '身份证住址';
COMMENT ON COLUMN t_user_identity.nation IS '民族';
COMMENT ON COLUMN t_user_identity.gender IS '性别';
COMMENT ON COLUMN t_user_identity.birthday IS '出生日期';
COMMENT ON COLUMN t_user_identity.issuing_authority IS '签发机关';
COMMENT ON COLUMN t_user_identity.issuing_date IS '签发日期';
COMMENT ON COLUMN t_user_identity.expire_time IS '身份证过期日期';
COMMENT ON COLUMN t_user_identity.add_time IS '新增时间';
COMMENT ON COLUMN t_user_identity.mod_time IS '最后修改时间';
COMMENT ON COLUMN t_user_identity.deleted IS '软删除标识';
COMMENT ON COLUMN t_user_identity.del_time IS '删除时间，仅 deleted = true 时有值';

CREATE UNIQUE INDEX ON t_user_identity (user_id) WHERE NOT deleted;
CREATE UNIQUE INDEX ON t_user_identity (id_card) WHERE NOT deleted;

CREATE TABLE t_user_company (
    id                      UUID                  PRIMARY KEY DEFAULT uuidv7(),
    user_id                 UUID                  NOT NULL REFERENCES t_user (id),
    name                    VARCHAR(128)          NOT NULL,
    tax_no                  VARCHAR(32)           NOT NULL,
    auth_status             e_company_auth_status NOT NULL DEFAULT 'unverified',
    position                VARCHAR(64),
    license_img             VARCHAR(512),
    legal_name              VARCHAR(64),
    company_type            VARCHAR(64),
    address                 VARCHAR(255),
    registered_capital      VARCHAR(32),
    establish_date          DATE,
    license_start_date      DATE,
    license_end_date        DATE,
    registration_authority  VARCHAR(128),
    business_scope          TEXT,
    workplace_img           VARCHAR(512),
    audit_remark            VARCHAR(255),
    auditor_id              UUID                  REFERENCES t_sys_user (id),
    audit_time              TIMESTAMPTZ,
    add_time                TIMESTAMPTZ           NOT NULL DEFAULT now(),
    mod_time                TIMESTAMPTZ           NOT NULL DEFAULT now(),
    deleted                 BOOLEAN               NOT NULL DEFAULT false,
    del_time                TIMESTAMPTZ
);

COMMENT ON TABLE t_user_company IS '用户关联企业，与 t_user 一对多；税号与人员联合唯一，软删除后可重新增加';
COMMENT ON COLUMN t_user_company.id IS '主键';
COMMENT ON COLUMN t_user_company.user_id IS '业务用户主键，关联 t_user.id';
COMMENT ON COLUMN t_user_company.name IS '公司名称';
COMMENT ON COLUMN t_user_company.tax_no IS '税号或统一社会信用代码';
COMMENT ON COLUMN t_user_company.auth_status IS '企业认证状态';
COMMENT ON COLUMN t_user_company.position IS '该用户在公司中的职位';
COMMENT ON COLUMN t_user_company.license_img IS '营业执照图片地址';
COMMENT ON COLUMN t_user_company.legal_name IS '营业执照载明的法定代表人姓名';
COMMENT ON COLUMN t_user_company.company_type IS '营业执照载明的企业类型';
COMMENT ON COLUMN t_user_company.address IS '营业执照载明的住所或经营地址';
COMMENT ON COLUMN t_user_company.registered_capital IS '注册资本原文';
COMMENT ON COLUMN t_user_company.establish_date IS '成立日期';
COMMENT ON COLUMN t_user_company.license_start_date IS '营业执照有效期起始日期';
COMMENT ON COLUMN t_user_company.license_end_date IS '营业执照有效期截止日期，长期有效时可空';
COMMENT ON COLUMN t_user_company.registration_authority IS '登记机关';
COMMENT ON COLUMN t_user_company.business_scope IS '经营范围全文';
COMMENT ON COLUMN t_user_company.workplace_img IS '经营场所门头照地址';
COMMENT ON COLUMN t_user_company.audit_remark IS '企业认证审批备注';
COMMENT ON COLUMN t_user_company.auditor_id IS '认证审核人主键，关联 t_sys_user.id';
COMMENT ON COLUMN t_user_company.audit_time IS '认证审核时间';
COMMENT ON COLUMN t_user_company.add_time IS '新增时间';
COMMENT ON COLUMN t_user_company.mod_time IS '最后修改时间';
COMMENT ON COLUMN t_user_company.deleted IS '软删除标识';
COMMENT ON COLUMN t_user_company.del_time IS '删除时间，仅 deleted = true 时有值';

CREATE UNIQUE INDEX ON t_user_company (user_id, tax_no) WHERE NOT deleted;

CREATE TABLE t_user_restrict (
    id             UUID            PRIMARY KEY DEFAULT uuidv7(),
    user_id        UUID            NOT NULL REFERENCES t_user (id),
    status         e_user_restrict NOT NULL,
    operator_id    UUID            NOT NULL REFERENCES t_sys_user (id),
    reason         VARCHAR(255),
    releaser_id    UUID            REFERENCES t_sys_user (id),
    release_reason VARCHAR(255),
    release_time   TIMESTAMPTZ,
    add_time       TIMESTAMPTZ     NOT NULL DEFAULT now(),
    mod_time       TIMESTAMPTZ     NOT NULL DEFAULT now(),
    deleted        BOOLEAN         NOT NULL DEFAULT false,
    del_time       TIMESTAMPTZ
);

COMMENT ON TABLE t_user_restrict IS '用户关联限制状态，与 t_user 一对多；状态与人员联合唯一，软删除后可重新增加';
COMMENT ON COLUMN t_user_restrict.id IS '主键';
COMMENT ON COLUMN t_user_restrict.user_id IS '业务用户主键，关联 t_user.id';
COMMENT ON COLUMN t_user_restrict.status IS '限制状态';
COMMENT ON COLUMN t_user_restrict.operator_id IS '施加限制的操作人主键，关联 t_sys_user.id';
COMMENT ON COLUMN t_user_restrict.reason IS '施加限制的理由';
COMMENT ON COLUMN t_user_restrict.releaser_id IS '解除限制的释放人主键，关联 t_sys_user.id；未解除时为空';
COMMENT ON COLUMN t_user_restrict.release_reason IS '解除限制的理由；未解除时为空';
COMMENT ON COLUMN t_user_restrict.release_time IS '解除限制时间；未解除时为空';
COMMENT ON COLUMN t_user_restrict.add_time IS '新增时间';
COMMENT ON COLUMN t_user_restrict.mod_time IS '最后修改时间';
COMMENT ON COLUMN t_user_restrict.deleted IS '软删除标识';
COMMENT ON COLUMN t_user_restrict.del_time IS '删除时间，仅 deleted = true 时有值';

CREATE UNIQUE INDEX ON t_user_restrict (user_id, status) WHERE NOT deleted;

-- +goose Down
DROP TABLE t_user_restrict;
DROP TABLE t_user_company;
DROP TABLE t_user_identity;
DROP TABLE t_user;
DROP TYPE e_gender;
DROP TYPE e_user_restrict;
DROP TYPE e_company_auth_status;
DROP TYPE e_account_level;
DROP TYPE e_user_level;
