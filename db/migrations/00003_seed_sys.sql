-- +goose Up
-- +goose StatementBegin
DO $$
DECLARE
    v_dept_id UUID;
    v_role_id UUID;
    v_admin_id UUID;
    v_sys_id UUID;
    v_sys_user_id UUID;
    v_role_menu_id UUID;
    v_dept_menu_id UUID;
    v_menu_menu_id UUID;
    v_biz_id UUID;
    v_user_menu_id UUID;
    v_dash_id UUID;
BEGIN
    INSERT INTO t_dept (name, sort, status, remark)
    VALUES ('总部', 0, 'enabled', '默认根部门')
    RETURNING id INTO v_dept_id;

    INSERT INTO t_role (name, code, data_scope, status, remark)
    VALUES ('超级管理员', 'super_admin', 'all', 'enabled', '拥有全部菜单与数据权限')
    RETURNING id INTO v_role_id;

    INSERT INTO t_sys_user (dept_id, username, password, real_name, nick_name, status, remark)
    VALUES (
        v_dept_id,
        'harbor',
        '$2a$10$v2RswsQxdxX5ho.07Zjav.ZauuAcKaP0RK0M6Zw8gm.RPWU2z7lgK',
        '系统管理员',
        'harbor',
        'active',
        '系统初始化账号'
    )
    RETURNING id INTO v_admin_id;

    INSERT INTO t_sys_user_role (sys_user_id, role_id)
    VALUES (v_admin_id, v_role_id);

    INSERT INTO t_menu (parent_id, name, type, path, component, perm, icon, sort, visible, keep_alive, status)
    VALUES (NULL, '工作台', 'menu', '/dashboard', 'dashboard', 'dashboard:view', 'home', 0, true, true, 'enabled')
    RETURNING id INTO v_dash_id;

    INSERT INTO t_menu (parent_id, name, type, path, component, perm, icon, sort, visible, keep_alive, status)
    VALUES (NULL, '系统管理', 'catalog', '/system', NULL, NULL, 'settings', 10, true, true, 'enabled')
    RETURNING id INTO v_sys_id;

    INSERT INTO t_menu (parent_id, name, type, path, component, perm, icon, sort, visible, keep_alive, status)
    VALUES (v_sys_id, '系统用户', 'menu', '/system/sys-users', 'system/sys-users', 'sys:user:list', 'users', 1, true, true, 'enabled')
    RETURNING id INTO v_sys_user_id;

    INSERT INTO t_menu (parent_id, name, type, path, component, perm, icon, sort, visible, keep_alive, status) VALUES
        (v_sys_user_id, '新增用户', 'button', NULL, NULL, 'sys:user:create', NULL, 1, false, true, 'enabled'),
        (v_sys_user_id, '编辑用户', 'button', NULL, NULL, 'sys:user:update', NULL, 2, false, true, 'enabled'),
        (v_sys_user_id, '删除用户', 'button', NULL, NULL, 'sys:user:delete', NULL, 3, false, true, 'enabled'),
        (v_sys_user_id, '重置密码', 'button', NULL, NULL, 'sys:user:password', NULL, 4, false, true, 'enabled'),
        (v_sys_user_id, '分配角色', 'button', NULL, NULL, 'sys:user:role', NULL, 5, false, true, 'enabled');

    INSERT INTO t_menu (parent_id, name, type, path, component, perm, icon, sort, visible, keep_alive, status)
    VALUES (v_sys_id, '角色管理', 'menu', '/system/roles', 'system/roles', 'sys:role:list', 'shield', 2, true, true, 'enabled')
    RETURNING id INTO v_role_menu_id;

    INSERT INTO t_menu (parent_id, name, type, path, component, perm, icon, sort, visible, keep_alive, status) VALUES
        (v_role_menu_id, '新增角色', 'button', NULL, NULL, 'sys:role:create', NULL, 1, false, true, 'enabled'),
        (v_role_menu_id, '编辑角色', 'button', NULL, NULL, 'sys:role:update', NULL, 2, false, true, 'enabled'),
        (v_role_menu_id, '删除角色', 'button', NULL, NULL, 'sys:role:delete', NULL, 3, false, true, 'enabled'),
        (v_role_menu_id, '分配权限', 'button', NULL, NULL, 'sys:role:perm', NULL, 4, false, true, 'enabled'),
        (v_role_menu_id, '数据权限', 'button', NULL, NULL, 'sys:role:data', NULL, 5, false, true, 'enabled');

    INSERT INTO t_menu (parent_id, name, type, path, component, perm, icon, sort, visible, keep_alive, status)
    VALUES (v_sys_id, '部门管理', 'menu', '/system/depts', 'system/depts', 'sys:dept:list', 'building', 3, true, true, 'enabled')
    RETURNING id INTO v_dept_menu_id;

    INSERT INTO t_menu (parent_id, name, type, path, component, perm, icon, sort, visible, keep_alive, status) VALUES
        (v_dept_menu_id, '新增部门', 'button', NULL, NULL, 'sys:dept:create', NULL, 1, false, true, 'enabled'),
        (v_dept_menu_id, '编辑部门', 'button', NULL, NULL, 'sys:dept:update', NULL, 2, false, true, 'enabled'),
        (v_dept_menu_id, '删除部门', 'button', NULL, NULL, 'sys:dept:delete', NULL, 3, false, true, 'enabled');

    INSERT INTO t_menu (parent_id, name, type, path, component, perm, icon, sort, visible, keep_alive, status)
    VALUES (v_sys_id, '菜单权限', 'menu', '/system/menus', 'system/menus', 'sys:menu:list', 'menu', 4, true, true, 'enabled')
    RETURNING id INTO v_menu_menu_id;

    INSERT INTO t_menu (parent_id, name, type, path, component, perm, icon, sort, visible, keep_alive, status) VALUES
        (v_menu_menu_id, '新增菜单', 'button', NULL, NULL, 'sys:menu:create', NULL, 1, false, true, 'enabled'),
        (v_menu_menu_id, '编辑菜单', 'button', NULL, NULL, 'sys:menu:update', NULL, 2, false, true, 'enabled'),
        (v_menu_menu_id, '删除菜单', 'button', NULL, NULL, 'sys:menu:delete', NULL, 3, false, true, 'enabled');

    INSERT INTO t_menu (parent_id, name, type, path, component, perm, icon, sort, visible, keep_alive, status)
    VALUES (NULL, '业务管理', 'catalog', '/biz', NULL, NULL, 'briefcase', 20, true, true, 'enabled')
    RETURNING id INTO v_biz_id;

    INSERT INTO t_menu (parent_id, name, type, path, component, perm, icon, sort, visible, keep_alive, status)
    VALUES (v_biz_id, '普通用户', 'menu', '/biz/users', 'biz/users', 'biz:user:list', 'user', 1, true, true, 'enabled')
    RETURNING id INTO v_user_menu_id;

    INSERT INTO t_menu (parent_id, name, type, path, component, perm, icon, sort, visible, keep_alive, status) VALUES
        (v_user_menu_id, '查看用户', 'button', NULL, NULL, 'biz:user:get', NULL, 1, false, true, 'enabled'),
        (v_user_menu_id, '新增用户', 'button', NULL, NULL, 'biz:user:create', NULL, 2, false, true, 'enabled'),
        (v_user_menu_id, '编辑用户', 'button', NULL, NULL, 'biz:user:update', NULL, 3, false, true, 'enabled'),
        (v_user_menu_id, '删除用户', 'button', NULL, NULL, 'biz:user:delete', NULL, 4, false, true, 'enabled'),
        (v_user_menu_id, '审核企业', 'button', NULL, NULL, 'biz:user:audit', NULL, 5, false, true, 'enabled'),
        (v_user_menu_id, '施加限制', 'button', NULL, NULL, 'biz:user:restrict', NULL, 6, false, true, 'enabled'),
        (v_user_menu_id, '解除限制', 'button', NULL, NULL, 'biz:user:release', NULL, 7, false, true, 'enabled');

    INSERT INTO t_role_menu (role_id, menu_id)
    SELECT v_role_id, id FROM t_menu WHERE NOT deleted;
END $$;
-- +goose StatementEnd

-- +goose Down
DELETE FROM t_role_menu;
DELETE FROM t_sys_user_role;
DELETE FROM t_menu;
DELETE FROM t_sys_user;
DELETE FROM t_role;
DELETE FROM t_dept;
