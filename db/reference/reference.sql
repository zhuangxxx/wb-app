SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE `activity` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `title` varchar(255) CHARACTER SET utf8 NOT NULL COMMENT '活动标题',
  `activity_begin` timestamp NULL DEFAULT NULL COMMENT '活动开始时间',
  `activity_end` timestamp NULL DEFAULT NULL COMMENT '活动结束时间',
  `url` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '图片地址',
  `activity_desc` text CHARACTER SET utf8mb4 COMMENT '活动详情',
  `status` tinyint(2) DEFAULT '1' COMMENT '状态：1-展示 0-不展示',
  `landing_url` varchar(200) CHARACTER SET utf8 DEFAULT NULL COMMENT '落地页',
  `jump_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动h5链接',
  `param_json` text COLLATE utf8mb4_unicode_ci COMMENT '活动参数',
  `sort` int(11) DEFAULT NULL,
  `is_push` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否推送：1：推送 0：不推送',
  `push_by` tinyint(1) DEFAULT NULL COMMENT '推送人群依据0：全部用户 1：普通用户 2：会员用户 3：用户分群 4：个别用户',
  `vip_status` tinyint(1) DEFAULT NULL,
  `group_id` tinyint(3) DEFAULT '0' COMMENT '用户分群 1-7天、2-15天、3-30天、4-60天注册',
  `push_img` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '推送图标',
  `push_des` varchar(255) CHARACTER SET utf8 DEFAULT '' COMMENT '推送描述',
  `activity_type` int(1) NOT NULL DEFAULT '1' COMMENT '1:文本活动 2:h5活动',
  `b_usercenter_banner` tinyint(1) DEFAULT NULL COMMENT '是否设为个人中心banne',
  `push_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '推送描述',
  `poster_status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '海报状态 1-开启 2-关闭',
  `poster_imgs` varchar(600) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `poster_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `poster_title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `poster_des` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'h5描述',
  `poster_logo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'h5推送图标',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=258 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='首页精彩活动配置';

CREATE TABLE `activity_collect_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL COMMENT '参与活动采集人员id',
  `amount` varchar(20) NOT NULL DEFAULT '0.00' COMMENT '已获金额',
  `activity_id` bigint(20) NOT NULL COMMENT '关联活动id',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后修改时间',
  `tax_no` varchar(32) NOT NULL DEFAULT '' COMMENT '已推送金额',
  `kpje` varchar(32) NOT NULL DEFAULT '' COMMENT '开票金额',
  `company` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '公司名称',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=174 DEFAULT CHARSET=utf8mb4 COMMENT='用户采集记录表';

CREATE TABLE `activity_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '签到表主键ID',
  `activity_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '关联sp_idai_activity_config 主键ID',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '分享人id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `card_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否完成信用卡首笔奖励 1-是 0-否',
  `loan_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否完成首笔奖励 1-是 0-否',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `ux_user__activity` (`user_id`,`activity_id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2637 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='活动用户表';

CREATE TABLE `activity_user_award_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '签到表主键ID',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `activity_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '关联sp_idai_activity_config 主键ID',
  `user_id` bigint(20) unsigned NOT NULL COMMENT '用户ID',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=865 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='活动用户奖励订单来源表';

CREATE TABLE `activity_user_award_rule` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '签到表主键ID',
  `activity_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '关联sp_idai_activity_config 主键ID',
  `user_id` bigint(20) unsigned NOT NULL COMMENT '用户ID',
  `direct_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '直推冲锋是否已兑现 1-是 0-否',
  `balance_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '直推冲锋结算额度(分)',
  `card_num` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '下级冲锋已推信用卡总数',
  `level_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '下级结算总额度(分)',
  `loan_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否完成首笔奖励 1-是 0-否',
  `level_card_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '下级推卡奖励是否已兑现 1-是 0-否',
  `level_loan_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '下级贷款结算奖励是否已兑现 1-是 0-否',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `ux_user__activity` (`user_id`,`activity_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=835 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='活动用户规则奖励详情表';

CREATE TABLE `activity_user_process_push` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '签到表主键ID',
  `activity_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '关联sp_idai_activity_config 主键ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `process_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '满足条件进度类型：1-大于等于40%并且小于60% 2-大于等于60%并且小于100% 3-大于等于100',
  `push_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '推送内容类型：1-专属贷款直推冲锋奖 2-专属下级信用卡冲锋奖 3-专属下级贷款冲锋奖 4-拉新通知 5-贷款进件客户 6-放款额突破 7-批卡总数突破 8-提款客户数',
  `push_desc` varchar(100) NOT NULL DEFAULT '' COMMENT '对应push_type 的描述内容',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `ux_user__activity` (`user_id`,`activity_id`,`process_type`,`push_type`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=196 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='活动用户满足进度条件推送日志表';

CREATE TABLE `activity_user_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '姓名',
  `phone` char(11) NOT NULL DEFAULT '' COMMENT '手机号',
  `province` varchar(100) NOT NULL DEFAULT '' COMMENT '省',
  `city` varchar(100) NOT NULL DEFAULT '' COMMENT '市',
  `type` tinyint(2) NOT NULL DEFAULT '1' COMMENT '活动类型：1、报名合伙人',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_union_phone` (`phone`) USING BTREE COMMENT '手机号唯一索引'
) ENGINE=InnoDB AUTO_INCREMENT=3828 DEFAULT CHARSET=utf8mb4 COMMENT='报名合伙人数据表';

CREATE TABLE `admin_user_grid_column_config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` bigint(20) NOT NULL COMMENT '后台用户ID',
  `page_key` varchar(64) NOT NULL COMMENT '页面标识 intent_order / customer_order  /settlement_audit /settlement_record',
  `config_json` mediumtext COMMENT '列配置JSON',
  `add_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_page` (`user_id`,`page_key`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_page_key` (`page_key`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COMMENT='后台用户表格列配置';

CREATE TABLE `android_check` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `source` varchar(255) NOT NULL DEFAULT '' COMMENT '渠道号，比如huawei，xiaomi',
  `code` int(11) unsigned NOT NULL COMMENT '版本号，比如100',
  `state` tinyint(2) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_source_code` (`source`(25),`code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `api_blacklist` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `id_card` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '身份证号',
  `company_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '企业名称',
  `tax_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `api_path` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '接口路径地址',
  `remark` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`product_id`,`company_name`,`api_path`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=168 DEFAULT CHARSET=utf8mb4 COMMENT='放行接口配置黑名单表';

CREATE TABLE `api_intercept_request` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `request_param` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '接口请求传参',
  `api_path` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '接口路径地址',
  `request_ip` varchar(850) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '接口请求ip',
  `request_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '接口请求ip所在位置',
  `remark` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30294 DEFAULT CHARSET=utf8mb4 COMMENT='放行api接口异常请求记录表';

CREATE TABLE `api_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `param` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT '接口请求传参',
  `path` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '接口路径地址',
  `ip` varchar(850) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '接口请求ip',
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '接口请求ip所在位置',
  `remark` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_path` (`path`)
) ENGINE=InnoDB AUTO_INCREMENT=2156648 DEFAULT CHARSET=utf8mb4 COMMENT='接口访问记录';

CREATE TABLE `api_white_ip` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `channel_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '对接api合作方渠道名称',
  `api_path` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '接口路径地址',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '接口白名单类型 1-回调通知api',
  `white_list` varchar(850) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '添加白名单IP，多个用逗号分隔',
  `remark` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`api_path`,`type`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='对接api接口配置白名单IP表';

CREATE TABLE `apply_customer_filter_rel` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `customer_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT 'apply_customer_info 主键id',
  `batch_no` varchar(32) NOT NULL DEFAULT '' COMMENT 'apply_filter_record   批次号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_customer_id_batch_no` (`customer_id`,`batch_no`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=515 DEFAULT CHARSET=utf8mb4 COMMENT='申请工具-客户申请信息与预筛结果关联表';

CREATE TABLE `apply_customer_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '分享人id',
  `company_name` varchar(50) NOT NULL DEFAULT '' COMMENT '公司名称',
  `tax_no` varchar(50) NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `name` varchar(50) NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `phone` char(11) NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `id_card` varchar(30) NOT NULL DEFAULT '' COMMENT '身份证号',
  `apply_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '企业用户申请人身份类型 1-法人 2-股东',
  `province` varchar(32) NOT NULL DEFAULT '' COMMENT '(公司注册地)省份',
  `city` varchar(32) NOT NULL DEFAULT '' COMMENT '(公司注册地)城市',
  `district` varchar(32) NOT NULL DEFAULT '' COMMENT '(公司注册地)县城/区',
  `industry` varchar(255) NOT NULL DEFAULT '' COMMENT '所属行业',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_company_name` (`company_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COMMENT='申请工具-客户申请信息表';

CREATE TABLE `apply_filter_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `batch_no` varchar(32) NOT NULL DEFAULT '' COMMENT '批次号',
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `share_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '分享人id',
  `need_invoice` tinyint(5) unsigned NOT NULL DEFAULT '0' COMMENT '需要采集 0- 默认 1-需要采集 2-不需要采集',
  `status` tinyint(5) unsigned NOT NULL DEFAULT '0' COMMENT '预筛状态 0-默认 1-预筛通过 2-预筛否决 3-预筛中',
  `url_status` tinyint(5) NOT NULL DEFAULT '0' COMMENT '进件状态 0-默认 1-可以进件 2-不可以进件',
  `err_type` tinyint(5) unsigned NOT NULL DEFAULT '0' COMMENT '拒绝原因类型：1-自己公共挡板 2-发票挡板 3-官方挡板 4-未采票 5-获取官方链接失败',
  `err` varchar(255) NOT NULL DEFAULT '' COMMENT '筛选拒绝原因',
  `invoice_process` tinyint(3) NOT NULL DEFAULT '0' COMMENT '第三方处理发票状态 0-默认 1-处理中2-处理成功3-处理失败',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_batch_no` (`batch_no`) USING BTREE COMMENT '批次号索引',
  KEY `idx_sId_pId` (`product_id`,`share_id`) USING BTREE COMMENT '产品id和分享人id'
) ENGINE=InnoDB AUTO_INCREMENT=2498 DEFAULT CHARSET=utf8mb4 COMMENT='申请工具-申请预筛结果';

CREATE TABLE `app_manage_cache` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `version` varchar(10) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT 'app版本',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `uuid` varchar(50) NOT NULL DEFAULT '' COMMENT '用户唯一id',
  `status` smallint(3) unsigned NOT NULL DEFAULT '1' COMMENT '清除缓存状态 0-不清除 1-默认清除',
  `mobile_name` varchar(20) NOT NULL DEFAULT '' COMMENT '手机型号名称',
  `system_version` varchar(10) NOT NULL DEFAULT '' COMMENT '手机版本',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_uuid` (`uuid`) USING BTREE COMMENT 'uuid唯一索引'
) ENGINE=InnoDB AUTO_INCREMENT=2268826 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC;

CREATE TABLE `app_version` (
  `id` int(8) NOT NULL COMMENT '主键id',
  `version_name` varchar(25) NOT NULL DEFAULT '' COMMENT 'App版本号，比如2.0.1',
  `bg_url` varchar(255) NOT NULL DEFAULT '' COMMENT '更新背景图',
  `type` tinyint(2) unsigned NOT NULL DEFAULT '1' COMMENT '原生类型1:android2:iOS',
  `url` varchar(255) NOT NULL DEFAULT '' COMMENT '下载链接',
  `desc` varchar(255) NOT NULL DEFAULT '' COMMENT '更新描述',
  `update_version` varchar(255) NOT NULL DEFAULT '' COMMENT '需要更新的最大版本,等于不需要更新',
  `force_update_version` varchar(255) NOT NULL DEFAULT '' COMMENT '强制更新最大版本，等于不需要更新',
  `need_update_version` varchar(255) NOT NULL DEFAULT '' COMMENT '特定需要更新版本，以逗号分隔',
  `need_force_update_version` varchar(255) NOT NULL DEFAULT '' COMMENT '特定需要强制更新版本',
  `downtype` tinyint(2) unsigned NOT NULL DEFAULT '1' COMMENT '0:浏览器下载\n1:app自己下载',
  `version_code` int(8) unsigned NOT NULL DEFAULT '0' COMMENT '版本code',
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '标题',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_type_version` (`type`,`version_name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='版本更新';

CREATE TABLE `area` (
  `area_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '地区Id',
  `area_code` varchar(50) NOT NULL COMMENT '地区编码',
  `area_name` varchar(20) NOT NULL COMMENT '地区名',
  `level` tinyint(4) DEFAULT '-1' COMMENT '地区级别（1:省份province,2:市city,3:区县district,4:街道street）',
  `city_code` varchar(50) DEFAULT '' COMMENT '城市编码',
  `center` varchar(50) DEFAULT '' COMMENT '城市中心点（即：经纬度坐标）',
  `parent_id` int(20) DEFAULT '-1' COMMENT '地区父节点',
  PRIMARY KEY (`area_id`),
  KEY `idx_areaCode` (`area_code`) USING BTREE,
  KEY `idx_parentId` (`parent_id`) USING BTREE,
  KEY `idx_level` (`level`) USING BTREE,
  KEY `idx_areaName` (`area_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3265 DEFAULT CHARSET=utf8 COMMENT='地区码表';

CREATE TABLE `area_test` (
  `area_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '地区Id',
  `area_code` varchar(50) NOT NULL COMMENT '地区编码',
  `area_name` varchar(20) NOT NULL COMMENT '地区名',
  PRIMARY KEY (`area_id`),
  KEY `idx_areaCode` (`area_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3365 DEFAULT CHARSET=utf8 COMMENT='地区码表';

CREATE TABLE `article_content` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '文章id',
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '文章内容',
  `sys_user_id` int(10) NOT NULL COMMENT '发表用户id',
  `covers` varchar(1000) NOT NULL DEFAULT '' COMMENT '文章封面图',
  `content` longtext NOT NULL COMMENT '内容',
  `type_id` int(11) NOT NULL DEFAULT '0' COMMENT '分类id',
  `base_share_num` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '基础分享人数',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  PRIMARY KEY (`id`),
  KEY `title` (`title`(191),`state`)
) ENGINE=InnoDB AUTO_INCREMENT=11471 DEFAULT CHARSET=utf8mb4 COMMENT='文章内容';

CREATE TABLE `assistant_excel` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '专属助理上传用户',
  `rule_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '规则id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '上传用户id',
  `batch_no` varchar(30) NOT NULL DEFAULT '' COMMENT '本次上传批次号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='专属助理上传excel';

CREATE TABLE `assistant_rule` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '助理匹配规则id',
  `name` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '规则名称 或 上传 excel 批次号',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '规则类型 1-逻辑规则 2-上传excel规则',
  `rule_content` varchar(2000) NOT NULL DEFAULT '' COMMENT '规则内容',
  `sort` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '规则优先级 数字越大优先级越高',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 2-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COMMENT='专属助理规则表';

CREATE TABLE `assistant_rule_rel` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户规则关联表id',
  `sys_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '助理id',
  `rule_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '规则id',
  `sys_qrcode` varchar(500) NOT NULL DEFAULT '' COMMENT '助理二维码',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COMMENT='助理规则关联表';

CREATE TABLE `assistant_user_rel` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '专属助理用户表',
  `assistant_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '助理id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `sort` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '规则优先级 数字越大优先级越高',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_userid_assistantid_sort` (`user_id`,`assistant_id`,`sort`)
) ENGINE=InnoDB AUTO_INCREMENT=24613542 DEFAULT CHARSET=utf8mb4 COMMENT='助理用户关联表';

CREATE TABLE `baiwang_order` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `drawAmt` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '提现额度',
  `bwAmount` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '预授信金额',
  `creditAmount` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '授信金额',
  `loanAmount` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '申请额度',
  `status` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '状态id',
  `statusDesc` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '状态描述',
  `corpId` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '申请公司id',
  `corpName` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '申请公司名字',
  `userName` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `phone` varchar(11) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `productId` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '产品id',
  `productName` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '申请产品名',
  `orderId` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '订单id',
  `cjOrderId` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '我们系统订单id',
  `channelUserId` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '渠道用户id',
  `channelUserName` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '渠道用户姓名',
  `channelName` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '渠道姓名',
  `channelPhone` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '渠道手机号',
  `channelId` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '渠道id',
  `updateTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `addTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  `orderTime` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '申请时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `index_orderId` (`orderId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=57756 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

CREATE TABLE `baixin_result_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `ent_name` varchar(50) NOT NULL DEFAULT '' COMMENT '企业名称',
  `social_code` varchar(50) NOT NULL DEFAULT '' COMMENT '企业税号',
  `channel_id` varchar(50) NOT NULL DEFAULT '' COMMENT '渠道码',
  `ret_status` int(10) DEFAULT NULL COMMENT '订单状态',
  `amount` varchar(25) NOT NULL DEFAULT '' COMMENT '授信金额',
  `ser_code` varchar(25) NOT NULL DEFAULT '' COMMENT '推荐码',
  `credit_start_date` timestamp NULL DEFAULT NULL COMMENT '授信有效期起',
  `credit_end_date` timestamp NULL DEFAULT NULL COMMENT '授信有效期止',
  `execute_rate` varchar(25) NOT NULL DEFAULT '' COMMENT '放款利率',
  `period` varchar(25) NOT NULL DEFAULT '' COMMENT '放款期限',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  `outer_order_id` varchar(50) NOT NULL DEFAULT '' COMMENT '授信申请编号',
  `outer_loan_id` varchar(50) NOT NULL DEFAULT '' COMMENT '用信借据号',
  `content` text COMMENT '接收的回调信息',
  `biz_content` text COMMENT '解密后的回调',
  `type` varchar(25) NOT NULL DEFAULT '' COMMENT '回调类型 credit：授信 loan：放款',
  `err` varchar(50) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `idx_entName` (`ent_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=34548 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `bank` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(64) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '银行编码',
  `name` varchar(255) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '银行名称',
  `img` varchar(255) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '图片',
  `icon` varchar(255) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '银行卡icon图片地址',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  PRIMARY KEY (`id`,`code`)
) ENGINE=InnoDB AUTO_INCREMENT=171 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='银行列表';

CREATE TABLE `bank_card` (
  `id` bigint(18) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `account_no` varchar(50) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '银行卡号',
  `real_name` varchar(30) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '实名',
  `id_card` varchar(18) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '身份证号',
  `org_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '机构名称',
  `binding_phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '绑定手机号',
  `create_sub_org` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '开户行',
  `bank_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '银行表id',
  `whale_id` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '所属应用id',
  `amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '本月银行卡已提现额度',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '记录状态 1-正常 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `upload_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否上传过用户协议：1-是 0-否',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_id` (`user_id`),
  KEY `idx_id_card_state_amount` (`id_card`,`state`,`amount`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=96825 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户银行卡表';

CREATE TABLE `bank_card_apply_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL COMMENT '用户id',
  `sys_id` bigint(20) NOT NULL COMMENT '操作人id',
  `remark` varchar(500) NOT NULL COMMENT '备注信息',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '记录状态 1-正常 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COMMENT='客户申请绑定多张卡的配置表';

CREATE TABLE `banner` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'banner id',
  `banner_url` varchar(500) NOT NULL DEFAULT '' COMMENT 'banner url',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '关联业务id (例如 根据产品id 跳转到对应的页面等)',
  `land_url` varchar(500) NOT NULL DEFAULT '' COMMENT '落地页',
  `scheme` varchar(255) NOT NULL DEFAULT '' COMMENT 'App跳转地址',
  `need_login` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否需要登录',
  `location` tinyint(3) unsigned NOT NULL DEFAULT '2' COMMENT '显示位置(对于特殊显示位置的自定义) 1-商学院首页 2-首页 3-App启动图 4-官网首页 5-产品大纲 6-产品动态',
  `banner_sort` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '排序',
  `banner_type` tinyint(255) unsigned NOT NULL DEFAULT '0' COMMENT 'banner类型 1-网站链接 2-内容获客 3-项目 4-课程 5-活动 6-会员权益 ',
  `advertise_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否是广告 0-非广告 1-广告',
  `banner_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '0-关闭 1-(开启) ',
  `timing_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '是否开启定时',
  `start_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '开始时间',
  `end_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '结束时间',
  `bg_colors` varchar(120) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT 'banner背景颜色',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=927 DEFAULT CHARSET=utf8 COMMENT='banner';

CREATE TABLE `base_sys_conf` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `c_key` varchar(255) NOT NULL COMMENT '配置键',
  `c_value` text NOT NULL COMMENT '值',
  `is_delete` bit(1) DEFAULT b'0' COMMENT '逻辑删除字段',
  PRIMARY KEY (`id`),
  UNIQUE KEY `auto_idx_base_sys_conf_c_key` (`c_key`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COMMENT='系统配置表';

CREATE TABLE `base_sys_department` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `name` varchar(255) NOT NULL COMMENT '部门名称',
  `parent_id` bigint(20) DEFAULT NULL COMMENT '上级部门 ID',
  `order_num` int(11) DEFAULT '0' COMMENT '排序',
  `operate` int(11) DEFAULT '0' COMMENT '运营部门状态 0-不是 1-是',
  `is_delete` bit(1) DEFAULT b'0' COMMENT '逻辑删除字段',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=99005 DEFAULT CHARSET=utf8mb4 COMMENT='系统部门';

CREATE TABLE `base_sys_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `user_id` bigint(20) DEFAULT NULL COMMENT '用户 ID',
  `action` varchar(1000) DEFAULT NULL COMMENT '行为',
  `ip` varchar(50) DEFAULT NULL COMMENT 'IP',
  `params` json DEFAULT NULL COMMENT '参数',
  `is_delete` bit(1) DEFAULT b'0' COMMENT '逻辑删除字段',
  PRIMARY KEY (`id`),
  KEY `auto_idx_base_sys_log_user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=654931 DEFAULT CHARSET=utf8mb4 COMMENT='系统日志表';

CREATE TABLE `base_sys_menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `parent_id` bigint(20) DEFAULT NULL COMMENT '父菜单 ID',
  `name` varchar(255) DEFAULT NULL COMMENT '菜单名称',
  `perms` text COMMENT '权限',
  `type` int(11) DEFAULT '0' COMMENT '类型 0：目录 1：菜单 2：按钮',
  `icon` varchar(255) DEFAULT NULL COMMENT '图标',
  `order_num` int(11) DEFAULT '0' COMMENT '排序',
  `router` varchar(255) DEFAULT NULL COMMENT '菜单地址',
  `view_path` varchar(255) DEFAULT NULL COMMENT '视图地址',
  `keep_alive` bit(1) DEFAULT b'1' COMMENT '路由缓存',
  `is_show` bit(1) DEFAULT b'1' COMMENT '是否显示',
  `is_delete` bit(1) DEFAULT b'0' COMMENT '逻辑删除字段',
  PRIMARY KEY (`id`),
  KEY `auto_idx_base_sys_menu_parent_id` (`parent_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=273 DEFAULT CHARSET=utf8mb4 COMMENT='系统菜单表';

CREATE TABLE `base_sys_param` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `key_name` varchar(255) NOT NULL COMMENT '键',
  `name` varchar(255) DEFAULT NULL COMMENT '名称',
  `data` text COMMENT '数据',
  `data_type` int(11) DEFAULT '0' COMMENT '数据类型 0:字符串 1:数组 2:键值对',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `is_delete` bit(1) DEFAULT b'0' COMMENT '逻辑删除字段',
  PRIMARY KEY (`id`),
  KEY `auto_idx_base_sys_param_key_name` (`key_name`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COMMENT='系统参数配置';

CREATE TABLE `base_sys_role` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `user_id` bigint(20) NOT NULL COMMENT '用户 ID',
  `name` varchar(255) NOT NULL COMMENT '名称',
  `label` varchar(255) NOT NULL COMMENT '角色标签',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `relevance` bit(1) DEFAULT b'1' COMMENT '数据权限是否关联上下级',
  `is_enable` bit(1) DEFAULT b'1' COMMENT '角色启用状态',
  `menu_id_list` json DEFAULT NULL COMMENT '菜单权限',
  `department_id_list` json DEFAULT NULL COMMENT '部门权限',
  `is_delete` bit(1) DEFAULT b'0' COMMENT '逻辑删除字段',
  PRIMARY KEY (`id`),
  UNIQUE KEY `auto_idx_base_sys_role_label` (`label`),
  KEY `auto_idx_base_sys_role_user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COMMENT='系统角色表';

CREATE TABLE `base_sys_role_department` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `role_id` bigint(20) DEFAULT NULL COMMENT '角色 ID',
  `department_id` bigint(20) DEFAULT NULL COMMENT '部门 ID',
  `is_delete` bit(1) DEFAULT b'0' COMMENT '逻辑删除字段',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1027 DEFAULT CHARSET=utf8mb4 COMMENT='系统角色部门';

CREATE TABLE `base_sys_role_menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `menu_id` bigint(20) DEFAULT NULL COMMENT '菜单',
  `role_id` bigint(20) DEFAULT NULL COMMENT '角色 ID',
  `is_delete` bit(1) DEFAULT b'0' COMMENT '逻辑删除字段',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6921 DEFAULT CHARSET=utf8mb4 COMMENT='系统角色菜单表';

CREATE TABLE `base_sys_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `tenant_id` bigint(20) DEFAULT NULL COMMENT '租户id',
  `user_id` bigint(20) DEFAULT NULL COMMENT '用户 ID',
  `name` varchar(255) DEFAULT NULL COMMENT '姓名',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `password` varchar(255) DEFAULT '123456' COMMENT '密码',
  `password_v` int(11) DEFAULT '1' COMMENT '密码版本',
  `nick_name` varchar(255) DEFAULT NULL COMMENT '昵称',
  `head_img` varchar(255) DEFAULT NULL COMMENT '头像',
  `phone` varchar(255) DEFAULT NULL COMMENT '手机号',
  `email` varchar(255) DEFAULT NULL COMMENT '邮箱',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '系统用户状态 0-默认 1-正常 2-禁用 3-离职',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `department_id` bigint(20) DEFAULT NULL COMMENT '部门 ID',
  `com_wechat_user` varchar(50) DEFAULT NULL COMMENT '企业微信 userId',
  `type` tinyint(4) NOT NULL DEFAULT '0' COMMENT '用户类型： 0-员工 1-部门经理',
  `operate` tinyint(4) NOT NULL DEFAULT '0' COMMENT '运营人员状态 0-不是 1-是',
  `privileges` tinyint(4) NOT NULL DEFAULT '1' COMMENT '开启分配状态：0-关闭1开启',
  `is_delete` bit(1) DEFAULT b'0' COMMENT '逻辑删除字段',
  `socket_id` varchar(255) DEFAULT NULL COMMENT 'socketId',
  PRIMARY KEY (`id`),
  KEY `auto_idx_base_sys_user_department_id` (`department_id`),
  KEY `auto_idx_base_sys_user_tenant_id` (`tenant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=263 DEFAULT CHARSET=utf8mb4 COMMENT='系统用户表';

CREATE TABLE `base_sys_user_role` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `user_id` bigint(20) DEFAULT NULL COMMENT '用户 ID',
  `role_id` bigint(20) DEFAULT NULL COMMENT '角色 ID',
  `is_delete` bit(1) DEFAULT b'0' COMMENT '逻辑删除字段',
  PRIMARY KEY (`id`),
  KEY `auto_idx_base_sys_user_role_role_id` (`role_id`),
  KEY `auto_idx_base_sys_user_role_user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=268 DEFAULT CHARSET=utf8mb4 COMMENT='系统用户角色表';

CREATE TABLE `bill` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `biz_id` varchar(36) NOT NULL DEFAULT '' COMMENT '业务id',
  `card_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '提现卡片ID',
  `type` smallint(5) NOT NULL DEFAULT '0' COMMENT '账单类型：参考wage_type表 特殊 -1：提现 -2提现对应的扣税 (-1： 提现 -2：税点 -3：提现平账 -4收入平账)',
  `amount` bigint(20) NOT NULL DEFAULT '0' COMMENT '账单金额',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '结算状态 1-未结算 2-已结算 3-结算失败',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注',
  `biz_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '业务类型（1表示项目类|2表示课程类）',
  `date` char(7) NOT NULL DEFAULT '' COMMENT '工资所属月份',
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '1-安卓2-ios 3-公众号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  `cash_coupon_id` int(10) NOT NULL DEFAULT '0' COMMENT '现金券编号',
  `balance_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '结算类型 1-授信结算 0-放款结算',
  `tixian_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '0-默认 1-银行卡提现 2-微信提现',
  `real_amount` bigint(20) NOT NULL DEFAULT '0' COMMENT '实际发放账单金额',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `withdraw_category` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '提现主体类目 ：1-财金主体 2-小融主体 3-微云智创主体 ',
  `staff_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '发放工资的人员id api结算没有',
  `company_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '企业名称',
  `show_remark` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否展示备注内容字段 ：1-是 0-否',
  `team_amount` varchar(2000) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '虚拟用户团队发放佣金',
  `payment_platform` tinyint(3) NOT NULL DEFAULT '0' COMMENT '0：不确定，1-工猫 2-云获 3-汇企云 4-云账户',
  `settlement_no` varchar(60) NOT NULL DEFAULT '' COMMENT '结算单编号',
  PRIMARY KEY (`id`),
  KEY `idx_bizid_type_id_amount` (`biz_id`,`type`,`id`,`amount`),
  KEY `idx_userId` (`user_id`) USING BTREE,
  KEY `idx_userId_type` (`user_id`,`type`) USING BTREE,
  KEY `idx_bizrId` (`biz_id`) USING BTREE,
  KEY `idx_type_add_time` (`type`,`add_time`),
  KEY `idx_bizid_userid` (`biz_id`,`user_id`) USING BTREE,
  KEY `idx_bizid_type` (`biz_id`,`type`),
  KEY `idx_channel` (`channel`) USING BTREE,
  KEY `idx_bizType` (`biz_type`),
  KEY `idx_date` (`date`),
  KEY `idx_addTime` (`add_time`),
  KEY `idx_type` (`type`),
  KEY `idx_bizid_type_status_amount` (`biz_id`,`type`,`status`,`amount`),
  KEY `idx_type_biztype_bizid_userid_amount` (`type`,`biz_type`,`biz_id`,`user_id`,`amount`),
  KEY `idx_userid_type_state_addtime_bizid_productid` (`user_id`,`type`,`state`,`add_time`,`biz_id`,`product_id`),
  KEY `idx_userid_type_addtime_bizid_productid` (`user_id`,`type`,`add_time`,`biz_id`,`product_id`),
  KEY `idx_order_id` (`order_id`,`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2374636 DEFAULT CHARSET=utf8mb4 COMMENT='账单流水';

CREATE TABLE `bill_check_test` (
  `user_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `amount` bigint(20) NOT NULL,
  `withdraw` bigint(20) NOT NULL,
  `balance` bigint(20) NOT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=55147632 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `bill_credit_order` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `mobileNo` varchar(16) CHARACTER SET utf8 DEFAULT '' COMMENT '用户脱敏手机号码',
  `custName` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '用户名称（脱敏）',
  `orderId` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '订单id',
  `applState` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '申请状态',
  `applTime` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '申请时间',
  `applyProductCode` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '申请产品',
  `apvTime` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '授信时间',
  `channelId` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '渠道名称',
  `companyName` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '企业名称',
  `creditAmt` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '授信额度',
  `loanFjAmt` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '复借金额',
  `loanAmt` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '借款额度',
  `loanSjAmt` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '首借金额',
  `minusAmt` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '剩余额度',
  `reasonDesc` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '拒绝原因',
  `subChannel` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '子渠道',
  `submitTime` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '提交申请时间',
  `updateTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `addTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_order_id` (`orderId`) USING BTREE COMMENT '订单ID索引'
) ENGINE=InnoDB AUTO_INCREMENT=9747 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `bill_order` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `bill_id` bigint(20) NOT NULL,
  `company_name` varchar(255) DEFAULT '',
  `product_id` bigint(20) DEFAULT '0',
  `order_id` bigint(20) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `add_time` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30328 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `bill_order_test` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `bill_id` bigint(20) NOT NULL,
  `order_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=663 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `bill_test` (
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `bill_user_flash_record` (
  `user_id` bigint(20) NOT NULL,
  `redius` bigint(20) NOT NULL DEFAULT '0' COMMENT '余额',
  `add_time` datetime NOT NULL COMMENT '刷数据时间',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `bill_user_tmp` (
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `bill_withdraw_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `bill_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '提现纪录id(bill 表id)',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `pay_remark` varchar(20) NOT NULL DEFAULT '' COMMENT '订单备注',
  `user_real_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '用户实收金额 单位：元，支持小数点后两位',
  `personal_tax` varchar(20) NOT NULL DEFAULT '' COMMENT '应纳个税金额，单位：元，支持小数点后两位',
  `value_added_tax` varchar(20) NOT NULL DEFAULT '' COMMENT '应纳增值税金额，单位：元，支持小数点后两位',
  `additional_tax` varchar(20) NOT NULL DEFAULT '' COMMENT '应纳附加税费金额，单位：元，支持小数点后两位',
  `received_personal_tax` varchar(20) NOT NULL DEFAULT '' COMMENT '实纳个税金额，单位：元，支持小数点后两位',
  `received_value_added_tax` varchar(20) NOT NULL DEFAULT '' COMMENT '实纳增值税金额，单位：元，支持小数点后两位',
  `received_additional_tax` varchar(20) NOT NULL DEFAULT '' COMMENT '实纳附加税费金额，单位：元，支持小数点后两位',
  `remark` varchar(32) NOT NULL DEFAULT '' COMMENT '备注',
  `broker_fee` varchar(20) NOT NULL DEFAULT '' COMMENT '应收综合服务主体加成服务费金额 单位：元，支持小数点后两位',
  `broker_real_fee` varchar(20) NOT NULL DEFAULT '' COMMENT '应收余额账户支出加成服务费金额 单位：元，支持小数点后两位',
  `user_fee` varchar(20) NOT NULL DEFAULT '' COMMENT '应收用户加成服务费金额 单位：元，支持小数点后两位',
  `received_broker_fee` varchar(20) NOT NULL DEFAULT '' COMMENT '实收综合服务主体加成服务费金额 单位：元，支持小数点后两位',
  `received_broker_real_fee` varchar(20) NOT NULL DEFAULT '' COMMENT '实收余额账户支出加成服务费金额 单位：元，支持小数点后两位',
  `received_broker_deduct_fee` varchar(20) NOT NULL DEFAULT '' COMMENT '实收加成服务费抵扣金额 单位：元，支持小数点后两位',
  `received_user_fee` varchar(20) NOT NULL DEFAULT '' COMMENT '实收用户加成服务费金额 单位：元，支持小数点后两位',
  `bank_name` varchar(100) NOT NULL DEFAULT '' COMMENT '银行名称',
  `project_id` varchar(100) NOT NULL DEFAULT '' COMMENT '业务线标识',
  `broker_deduct_fee` varchar(20) NOT NULL DEFAULT '' COMMENT '应收加成服务费抵扣金额 单位：元，支持小数点后两位',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间（提现时间）',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_bill_id` (`bill_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6489 DEFAULT CHARSET=utf8mb4 COMMENT='提现记录缴税明细详情表';

CREATE TABLE `bill_withdraw_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `withdraw_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '提现纪录id(bill 表id)',
  `commission_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '发放工资id(bill 表id)',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '分享人id（团队主id）',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `tixian_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '0-默认 1-银行卡提现 2-微信提现',
  `withdraw_amount` bigint(20) NOT NULL DEFAULT '0' COMMENT '提现金额 (单位分)',
  `residue_amount` bigint(20) NOT NULL DEFAULT '0' COMMENT '账单结余金额 (单位分)',
  `card_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '提现卡片ID',
  `withdraw_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否已提现 1-是 0-否2-失败',
  `wage_type` smallint(5) DEFAULT NULL COMMENT '工资类型',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `remark` varchar(32) NOT NULL DEFAULT '' COMMENT '备注',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间（提现时间）',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_commission_share` (`commission_id`,`share_id`) USING BTREE,
  KEY `idx_withdraw_id` (`withdraw_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=366618 DEFAULT CHARSET=utf8mb4 COMMENT='提现绑定佣金（订单）关联表';

CREATE TABLE `bill_xn_user_rel` (
  `id` bigint(10) unsigned NOT NULL AUTO_INCREMENT,
  `pid` bigint(10) NOT NULL COMMENT '主团队id',
  `user_id` bigint(10) NOT NULL COMMENT '用户id',
  `real_name` varchar(255) NOT NULL DEFAULT '' COMMENT '用户真实姓名',
  `id_card` varchar(255) NOT NULL DEFAULT '' COMMENT '用户身份证号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间（提现时间）',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id_pid` (`pid`,`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=85474 DEFAULT CHARSET=utf8mb4 COMMENT='银行卡账户与提现账户团队关系';

CREATE TABLE `bi_base_bill` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单ID',
  `share_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '分享人id',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `company_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '企业名称',
  `month` char(7) NOT NULL DEFAULT '' COMMENT '工资所属月份',
  `verify_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '审核金额 单位元',
  `credit_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '放款金额 单位元',
  `operate_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '运营人员id',
  `total_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '发放佣金 单位分',
  `credit_direct_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '放款直推佣金 单位分',
  `verify_direct_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '授信直推佣金 单位分',
  `credit_level__amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '放款出师佣金 单位分',
  `verify_level_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '授信出师佣金 单位分',
  `verify_bill_time` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '授信佣金发放时间',
  `credit_bill_time` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '放款佣金发放时间',
  `verify_bill_user` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '授信结算人员',
  `credit_bill_user` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '放款结算人员',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_order_id` (`order_id`) USING BTREE,
  KEY `idx_share_id` (`share_id`) USING BTREE,
  KEY `idx_common` (`product_id`,`month`,`operate_user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=59420 DEFAULT CHARSET=utf8mb4 COMMENT='BI_数据报表基础订单表';

CREATE TABLE `bi_business_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL COMMENT '用户id',
  `user_name` varchar(255) NOT NULL COMMENT '用户姓名',
  `business_amount` varchar(255) NOT NULL DEFAULT '0' COMMENT '业绩规模（万）',
  `profit_amount` varchar(255) NOT NULL DEFAULT '0' COMMENT '利润规模（元）',
  `month` char(7) NOT NULL COMMENT '周期格式 yyyy-MM',
  `user_type` tinyint(5) unsigned NOT NULL DEFAULT '0' COMMENT '用户类型 0-默认 1-销售 2-运营',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_userid_month` (`user_id`,`month`,`user_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=796 DEFAULT CHARSET=utf8mb4 COMMENT='BI_业绩目标';

CREATE TABLE `bi_nuclear_product_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `month` char(7) NOT NULL COMMENT '周期格式 yyyy-MM',
  `user_type` tinyint(5) unsigned NOT NULL DEFAULT '0' COMMENT '用户类型 0-默认 1-销售 2-运营',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`product_id`,`month`,`user_type`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COMMENT='BI_核额产品配置表';

CREATE TABLE `bi_refund_info` (
  `id` bigint(10) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(10) NOT NULL DEFAULT '0' COMMENT '订单id',
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `company_name` varchar(255) NOT NULL DEFAULT '' COMMENT '公司名称',
  `refund_amount` bigint(20) NOT NULL DEFAULT '0' COMMENT '应退还金额（万分位）',
  `reality_amount` bigint(20) NOT NULL DEFAULT '0' COMMENT '实际退还金额（万分位）',
  `status` tinyint(5) NOT NULL DEFAULT '0' COMMENT '退还状态 0- 默认 1- 已完成 2-部分退还 3-待退还 ',
  `reason_type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '原因类型 0-默认 1-提前还款 2-客诉 3-逾期 4-额度失效 5-额度冻结 6-额度注销 7-其它',
  `month` char(7) NOT NULL DEFAULT '' COMMENT '月份',
  `user_id` bigint(10) NOT NULL DEFAULT '0' COMMENT '用户id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `sys_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '记录人员id（sysUser表的userId）',
  `order_source` tinyint(5) NOT NULL DEFAULT '0' COMMENT '订单来源',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COMMENT='bi-退佣金列表';

CREATE TABLE `bi_refund_info_detail` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `refund_amount` varchar(255) NOT NULL DEFAULT '' COMMENT '应退还金额（万分位）',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `refund_type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '退还方式 1-支付宝（安徽财金信息科技有限公司）2-微信（维尼） 3-微信（麋鹿） 4-余额 5-银行卡 6-订单抵扣',
  `refund_id` bigint(10) NOT NULL DEFAULT '0' COMMENT 'bi_refund_info表的id',
  `order_id` bigint(10) NOT NULL DEFAULT '0' COMMENT '用于订单抵扣类型关联的订单号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_refund_id` (`refund_id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COMMENT='bi-返还佣金明细表';

CREATE TABLE `bi_user_product_scale_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `product_amount` varchar(255) NOT NULL DEFAULT '0' COMMENT '产品规模（万）',
  `month` char(7) NOT NULL COMMENT '周期格式 yyyy-MM',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`user_id`,`product_id`,`month`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COMMENT='BI_业务部门--用户产品规模配置表';

CREATE TABLE `bi_withdrawal_rate_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `withdrawal_rate` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '提款率（万分位）例：32.5 %  存 3250',
  `withdrawal_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '提款类型 1-户数 2-金额',
  `limit_amount` varchar(15) NOT NULL DEFAULT '0' COMMENT '单笔提款最低额度（万）',
  `month` char(7) NOT NULL COMMENT '周期格式 yyyy-MM',
  `user_type` tinyint(5) unsigned NOT NULL DEFAULT '0' COMMENT '用户类型 0-默认 1-销售 2-运营',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`product_id`,`month`,`user_type`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COMMENT='BI_提款率要求配置';

CREATE TABLE `business_card` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `icon` varchar(255) NOT NULL DEFAULT '' COMMENT '用户头像',
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '用户名称',
  `introduce` varchar(255) NOT NULL DEFAULT '' COMMENT '名片介绍',
  `background` varchar(255) NOT NULL DEFAULT '' COMMENT '背景图片地址',
  `qrcode` varchar(255) NOT NULL DEFAULT '' COMMENT '二维码字符串',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `qrcode_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '二维码类型 1-招募团队 2-公众号 3-项目进件 4-自定义',
  `biz_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '关联产品id',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `phone` char(11) DEFAULT NULL COMMENT '手机号',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `idx_userId` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6171 DEFAULT CHARSET=utf8mb4 COMMENT='用户名片表';

CREATE TABLE `buy_multipoint_authorize_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `company_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '企业名称',
  `tax_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `share_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '分享人购买人id',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '支付时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `use` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1:未使用0:已经使用',
  `ret` text COMMENT '历史查询结果纪录',
  `search_time` datetime DEFAULT NULL COMMENT '查询时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3426 DEFAULT CHARSET=utf8mb4 COMMENT='付费授权查询购买记录表';

CREATE TABLE `buy_order` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_num` varchar(126) NOT NULL COMMENT '订单id',
  `biz_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '业务类型(使用者可在后面自定义添加类型) 1-课程 2-内容 3-短视频 4-鲸圈 5-vip  6-采集付费 7-融资 8-付费查询''',
  `detail_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT 'bize_type 下的购买详细分类：vip付费类型 1-三个月 2-1年 3-2年 3-3年',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '业务 id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '分享人Id',
  `coupon_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '优惠券id',
  `total_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '支付总金额(单位分)',
  `coupon_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '优惠券面额(单位分)',
  `real_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '实际支付金额(单位分)',
  `pay_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '支付类型;1壹钱包；2支付宝；3微信',
  `pay_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '支付状态: 1待支付，2已支付，3支付失败，4支付取消超时',
  `order_source` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '订单来源，1-安卓、2-IOS 3- h5',
  `pay_success_time` timestamp NULL DEFAULT NULL COMMENT '支付成功时间',
  `pay_fail_time` timestamp NULL DEFAULT NULL COMMENT '支付失败时间',
  `transaction_num` varchar(126) NOT NULL DEFAULT '' COMMENT '第三方交易号',
  `commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '购买返佣, 记录当时购买是的返佣价格(单位分)',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '支付时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_num` (`order_num`) USING BTREE,
  KEY `idx_user_id` (`user_id`),
  KEY `idx_biz_id_type` (`biz_id`,`biz_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=18666 DEFAULT CHARSET=utf8 COMMENT='公共支付记录';

CREATE TABLE `bw_collection_user` (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '代理ID',
  `type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户来源系统： 1-蓝鲸纪 2-蓝海云 3-官网',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `record` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_common` (`user_id`,`type`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=71391 DEFAULT CHARSET=utf8mb4 COMMENT='配置百望采集用户';

CREATE TABLE `cash_coupon` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `cash_name` varchar(60) NOT NULL DEFAULT '' COMMENT '现金券名称',
  `amount` bigint(20) NOT NULL DEFAULT '0' COMMENT '现金券金额',
  `simple_desc` varchar(255) NOT NULL DEFAULT '' COMMENT '一句话简介',
  `cash_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '现金券类型 1-出单现金券 2-进件现金券 3-邀请好友现金券 4-申请单现金券',
  `invite_limit_num` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '邀请好友人数限制',
  `invite_limit_item` varchar(20) NOT NULL DEFAULT '' COMMENT '英文逗号分开的限制项1-公众号认证 2-实名认证 3-绑卡 4-设备唯一 5-生成订单 6-官方进件 7-授信放款 8-出单结算',
  `cash_num` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '兑现次数',
  `push_to` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '推送人群 cash_coupon_push_type 关联id',
  `cash_start` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '现金券开始时间',
  `cash_end` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '现金券结束时间',
  `cash_rule` text NOT NULL COMMENT '现金券使用规则',
  `cash_banner` varchar(255) NOT NULL DEFAULT '' COMMENT '现金券banner',
  `product_ids` varchar(1000) NOT NULL DEFAULT '0' COMMENT '产品id',
  `product_json` mediumtext COMMENT '产品信息信息',
  `product_limit_status` varchar(50) NOT NULL DEFAULT '' COMMENT '产品限制状态',
  `city_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '地域选择 0-默认 1-开启 2关闭',
  `citys` varchar(1000) NOT NULL DEFAULT '' COMMENT '城市数组[“合肥市”,"芜湖市"]',
  `cash_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '现金券状态 1-启用 2-停用',
  `stop_reason` varchar(255) NOT NULL DEFAULT '' COMMENT '停用原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `order_status` varchar(255) NOT NULL DEFAULT '' COMMENT '订单状态id（用逗号分割）',
  `settlement_limit` bigint(50) NOT NULL DEFAULT '0' COMMENT '结算额度（单位分）',
  `credit_switch` tinyint(255) NOT NULL DEFAULT '0' COMMENT '进件现金券-授信放款开关 1-开启 0-关闭',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=129 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='现金券';

CREATE TABLE `cash_coupon_push_type` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `type` smallint(2) NOT NULL DEFAULT '0' COMMENT '类型，默认0',
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT 'type名称',
  `content` varchar(255) NOT NULL DEFAULT '' COMMENT '关联类型',
  `sort` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '规则优先级 数字越大优先级越高',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 2-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC;

CREATE TABLE `cash_coupon_user_rel` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(11) NOT NULL DEFAULT '0' COMMENT '用户id',
  `coupon_id` int(10) NOT NULL COMMENT '现金券id',
  `status` smallint(1) NOT NULL COMMENT '兑换状态 0-默认 1-待兑现  2-已兑现',
  `receive_status` tinyint(2) NOT NULL DEFAULT '0' COMMENT '领取状态 0-默认 1-未领取 2-已领取',
  `last_exchange_count` tinyint(5) unsigned NOT NULL DEFAULT '0' COMMENT '剩余兑换次数',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `idx_coupon_user` (`coupon_id`,`user_id`) USING BTREE,
  KEY `idx_userid_receivestatus` (`user_id`,`receive_status`),
  KEY `idx_coupon_id` (`coupon_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='现金券和用户关系表';

CREATE TABLE `channel_chat_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `content` text COMMENT '聊天内容',
  `to_user_id` bigint(20) NOT NULL COMMENT '接收人id(user表id)',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动修改时间',
  PRIMARY KEY (`id`),
  KEY `ind_toAgent` (`to_user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3021 DEFAULT CHARSET=utf8mb4 COMMENT='经纪人沟通表';

CREATE TABLE `channel_dash_board` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `member_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '销售人员id(sys_user_id)',
  `add_user` int(4) NOT NULL DEFAULT '0' COMMENT '当日新增的经纪人',
  `kf` int(4) NOT NULL DEFAULT '0' COMMENT '当日客服数（order数）',
  `input` int(4) NOT NULL DEFAULT '0' COMMENT '当日进件数（order状态变更数）',
  `verify_count` int(4) NOT NULL DEFAULT '0' COMMENT '审核数',
  `credit_count` int(4) NOT NULL DEFAULT '0' COMMENT '放款数',
  `verify_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '审批额度',
  `credit_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '放款金额',
  `balance_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '结算金额(授信结算+放款结算)',
  `bill_amount` varchar(20) NOT NULL DEFAULT '0' COMMENT '发放佣金',
  `real_name` varchar(32) DEFAULT NULL COMMENT '销售人员名称',
  `type` tinyint(1) NOT NULL COMMENT '1：今天2：本周3：上周4：当月：5本月',
  `mod_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  `update_time` datetime NOT NULL COMMENT '代码跟新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ind_member_id` (`member_id`,`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10779549 DEFAULT CHARSET=utf8mb4 COMMENT='数据看板';

CREATE TABLE `channel_dash_board_date` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `real_name` varchar(32) DEFAULT NULL COMMENT '销售人员名称',
  `member_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '销售人员id(sys_user_id)',
  `add_user` int(4) NOT NULL DEFAULT '0' COMMENT '当日新增的经纪人',
  `kf` int(4) NOT NULL DEFAULT '0' COMMENT '当日客服数（order数）',
  `input` int(4) NOT NULL DEFAULT '0' COMMENT '当日进件数（order状态变更数）',
  `user_order_num` int(10) NOT NULL DEFAULT '0' COMMENT '用户转换订单的用户数',
  `verify_count` int(4) NOT NULL DEFAULT '0' COMMENT '审核数',
  `credit_count` int(4) NOT NULL DEFAULT '0' COMMENT '放款数',
  `verify_amount` varchar(20) NOT NULL DEFAULT '0' COMMENT '审批额度',
  `credit_amount` varchar(20) NOT NULL DEFAULT '0' COMMENT '放款金额',
  `balance_amount` varchar(20) NOT NULL DEFAULT '0' COMMENT '结算金额',
  `bill_amount` varchar(20) NOT NULL DEFAULT '0' COMMENT '发放佣金',
  `mod_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  `update_time` datetime NOT NULL COMMENT '代码跟新时间',
  `date` varchar(18) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ind_member_id` (`member_id`,`date`) USING BTREE,
  KEY `idx_date` (`date`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10989179 DEFAULT CHARSET=utf8mb4 COMMENT='数据看板';

CREATE TABLE `channel_department` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(32) DEFAULT NULL COMMENT '部门名称',
  `sys_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '部门经理id关联用户表user_id',
  `sys_user_realname` varchar(50) NOT NULL DEFAULT '' COMMENT '经理名称',
  `sys_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '部门经理id关联用户表id',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COMMENT='部门表';

CREATE TABLE `channel_dep_member` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `dep_id` bigint(20) unsigned NOT NULL COMMENT '部门id',
  `sys_user_realname` varchar(50) DEFAULT '' COMMENT '员工名称',
  `sys_user_id` bigint(20) NOT NULL COMMENT '员工id(sys_user表user_id)',
  `sys_id` bigint(20) NOT NULL COMMENT '员工id(sys_user表id)',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  `type` tinyint(1) NOT NULL DEFAULT '0' COMMENT '用户类型： 0-员工 1-部门经理',
  `operate` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否是运营人员： 0-否1-是',
  `privileges` tinyint(1) NOT NULL DEFAULT '1' COMMENT '开启分配状态：0-关闭1开启',
  PRIMARY KEY (`id`),
  KEY `idx_dep_id` (`dep_id`) USING BTREE,
  KEY `idx_sys_user_id` (`sys_user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=275 DEFAULT CHARSET=utf8mb4 COMMENT='部门成员表';

CREATE TABLE `channel_order_status` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `order_id` bigint(20) NOT NULL,
  `verify_amount` varchar(20) NOT NULL DEFAULT '0',
  `verify_time` timestamp NULL DEFAULT NULL,
  `credit_amount` varchar(20) NOT NULL DEFAULT '0',
  `credit_time` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ind_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=19352 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `channel_push` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `recommendChannel` varchar(30) NOT NULL DEFAULT '' COMMENT '渠道码',
  `push_url` varchar(255) NOT NULL DEFAULT '' COMMENT '推送群地址,或者经纪人id',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  `product_id` bigint(20) NOT NULL COMMENT '产品id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COMMENT='苏宁-富税分渠道推送表';

CREATE TABLE `channel_sale_manage` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `sys_user_id` bigint(20) NOT NULL COMMENT '销售管理员id',
  `sys_user_realname` varchar(50) NOT NULL DEFAULT '' COMMENT '销售员名称',
  `sys_id` bigint(20) NOT NULL COMMENT '销售管理员sys_user表id',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=216 DEFAULT CHARSET=utf8mb4 COMMENT='销售管理员表';

CREATE TABLE `channel_sub_channel_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_name` varchar(100) NOT NULL DEFAULT '' COMMENT '渠道名称',
  `phone` varchar(11) NOT NULL DEFAULT '' COMMENT '渠道手机号',
  `channel_code` char(8) NOT NULL DEFAULT '' COMMENT '渠道标识',
  `channel_type` tinyint(5) unsigned NOT NULL DEFAULT '0' COMMENT '渠道性质0-默认 1-个体 2-企业',
  `company_name` varchar(30) NOT NULL DEFAULT '' COMMENT '企业名称',
  `user_status` tinyint(5) unsigned NOT NULL DEFAULT '0' COMMENT '用户状态0-默认 1-开启 2-关闭',
  `trade_str` varchar(255) NOT NULL DEFAULT '' COMMENT '所属行业描述',
  `zy_type` varchar(32) NOT NULL DEFAULT '' COMMENT '展业方式',
  `province` varchar(100) NOT NULL DEFAULT '' COMMENT '省份',
  `city` varchar(100) NOT NULL DEFAULT '' COMMENT '城市',
  `share_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '所属上级的用户id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_shareId` (`share_id`,`channel_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=533 DEFAULT CHARSET=utf8mb4 COMMENT='渠道商-子渠道用户列表';

CREATE TABLE `channel_sync_commission_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '被同步的渠道用户ID',
  `sys_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '登录后台操作者用户ID',
  `sync_user_id` varchar(2000) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '需要被同步的渠道ID，多个ID中间用逗号分割',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `ux_sys_id` (`sys_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COMMENT='后台一键同步专属渠道操作记录表';

CREATE TABLE `channel_sync_user_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `sys_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '登录后台操作者用户ID',
  `sync_user_id` varchar(2000) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '需要被同步的渠道ID，多个ID中间用逗号分割',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_sys_id` (`sys_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='后台一键同步专属渠道记录被同步用户信息表';

CREATE TABLE `channel_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '姓名',
  `phone` char(11) NOT NULL DEFAULT '' COMMENT '手机号',
  `password` varchar(255) NOT NULL DEFAULT '' COMMENT '密码',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COMMENT='渠道商后台用户';

CREATE TABLE `channel_user_class` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL COMMENT 'user表id',
  `s_time` timestamp NULL DEFAULT NULL COMMENT '经纪人变更为s及时间',
  `a_time` timestamp NULL DEFAULT NULL COMMENT '经纪人变更为A及时间',
  `b_time` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' COMMENT '经纪人变更为B及时间',
  `cls` varchar(2) NOT NULL DEFAULT 'B' COMMENT '当前级别',
  `count` bigint(16) NOT NULL DEFAULT '0' COMMENT '订单数',
  `verify_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '审批金额',
  `verify_count` int(4) NOT NULL DEFAULT '0' COMMENT '审批数量',
  `credit_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '放款金额 单位元',
  `credit_count` int(4) NOT NULL DEFAULT '0' COMMENT '放款数量',
  `input_count` int(4) NOT NULL DEFAULT '0' COMMENT '进件数量',
  `amount` varchar(20) NOT NULL DEFAULT '0' COMMENT '发放佣金 单位元',
  `mode_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ind_user_id` (`user_id`) USING BTREE,
  KEY `ind_sla` (`cls`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2619 DEFAULT CHARSET=utf8mb4 COMMENT='渠道等级变更记录表';

CREATE TABLE `check_withdraw_bill` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `platform_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '平台编码',
  `avaliable_bal` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '平台银行卡余额',
  `wechatpay_bal` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '平台微信余额',
  `withdraw_category` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '提现主体类目 ：1-财金主体 2-小融主体 3-微云智创主体',
  `query_time_start` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '查询平台余额时间(开始)',
  `query_time_end` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '查询平台余额时间(结束)',
  `statistical_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '统计bill表时间',
  `amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT 'bill统计银行卡提现总金额（单位分）',
  `wechat_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT 'bill统计微信提现总金额（单位分）',
  `recharge_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '平台银行卡充值金额（单位分）',
  `difference_amount` bigint(20) NOT NULL DEFAULT '0' COMMENT '银行卡差值金额（单位分）',
  `wechat_difference_amount` bigint(20) NOT NULL DEFAULT '0' COMMENT '微信差值金额（单位分）',
  `wechat_recharge_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '平台微信充值金额（单位分）',
  `bank_in_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '银行卡充值入账时间',
  `wechat_in_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '微信充值入账时间',
  `month` char(7) NOT NULL DEFAULT '' COMMENT '月份',
  `day` char(10) NOT NULL DEFAULT '' COMMENT '天',
  `remark` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注字段',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `bank_balance` bigint(20) NOT NULL DEFAULT '0' COMMENT '银行卡余额的减少量',
  `wechat_balance` bigint(20) NOT NULL DEFAULT '0' COMMENT '微信余额的减少量',
  PRIMARY KEY (`id`),
  KEY `idx_withdraw_category` (`withdraw_category`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=39691 DEFAULT CHARSET=utf8mb4 COMMENT='云或提现对账记录表';

CREATE TABLE `cjt_collection_user` (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '代理ID',
  `type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户来源系统： 1-蓝鲸纪 2-蓝海云 3-官网',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_common` (`user_id`,`type`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=15309 DEFAULT CHARSET=utf8mb4 COMMENT='配置畅捷通采集用户';

CREATE TABLE `classif` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '分类id',
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '分类名称',
  `default_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '默认分类 1-默认 0-非',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '分类1-霸屏海报 2-内容获客 3-项目父分类 4-项目子分类 5-推广素材 6-通知管理 7-订单通知 8-收益通知 9-团队通知',
  `pid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '父分类id',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '序号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `products` text COMMENT '分类对应的产品',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name_type_unkey` (`name`,`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=501 DEFAULT CHARSET=utf8mb4 COMMENT='分类表';

CREATE TABLE `collect_record` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `company_name` varchar(60) NOT NULL DEFAULT '' COMMENT '公司名称',
  `tax_no` varchar(30) NOT NULL DEFAULT '' COMMENT '税号',
  `phone` varchar(15) NOT NULL DEFAULT '' COMMENT '手机号',
  `legal_name` varchar(30) NOT NULL DEFAULT '' COMMENT '法人姓名',
  `legal_id_card` varchar(30) NOT NULL DEFAULT '' COMMENT '法人身份证号',
  `province` varchar(30) NOT NULL DEFAULT '' COMMENT '省',
  `city` varchar(30) NOT NULL DEFAULT '' COMMENT '市',
  `district` varchar(30) NOT NULL DEFAULT '' COMMENT '区县',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15841 DEFAULT CHARSET=utf8mb4 COMMENT='采集信息记录表';

CREATE TABLE `college_vip` (
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `vip_id` int(11) unsigned NOT NULL COMMENT '商学院管理主键ID',
  `vip_type` smallint(4) unsigned NOT NULL DEFAULT '0' COMMENT 'vip付费类型 1-季度 2-1年 3-2年 4-3年',
  `expiration_time` timestamp NULL DEFAULT NULL COMMENT '会员到期时间',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`user_id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商学院会员表';

CREATE TABLE `commission_verify` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `product_name` varchar(50) NOT NULL DEFAULT '' COMMENT '产品名称',
  `company_name` varchar(50) NOT NULL DEFAULT '' COMMENT '产品名称',
  `tax_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `apply_name` varchar(50) NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `apply_phone` char(11) NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `verify_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '审核额度(万)',
  `loan_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '放款额度(万)',
  `loan_date` char(10) NOT NULL DEFAULT '' COMMENT '放款日期',
  `verify_commission` varchar(20) NOT NULL DEFAULT '' COMMENT '授信返佣（带单位%/元）',
  `loan_commission` varchar(20) NOT NULL DEFAULT '' COMMENT '放款返佣（带单位%/元）',
  `fixed_commission` varchar(20) NOT NULL DEFAULT '' COMMENT '固定返佣(信用卡或其他产品 单位元)',
  `level_commission` varchar(20) NOT NULL DEFAULT '' COMMENT '出师返佣（带单位%/元）',
  `great_commission` varchar(20) NOT NULL DEFAULT '' COMMENT '越级返佣（带单位%/元）',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '经纪人id',
  `record_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '0-默认 1-校验失败 2-校验成功 3-已生成订单 5-待审核',
  `balance_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '结算状态 0-未结算 1-授信结算 2-放款结算 3-授信+放款结算 4-固定结算 ',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1-启用 0-删除',
  `info_desc` varchar(255) NOT NULL DEFAULT '' COMMENT '信息描述',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `operate_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '操作人id',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '1-外部客户核验 2-平台客户核验',
  `month` char(7) NOT NULL DEFAULT '' COMMENT '所属月份',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `verify_money` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '授信返佣：应发/已发金额（分）',
  `loan_money` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '放款返佣：应发/已发金额（分）',
  `level_money` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '出师返佣：应发/已发金额（分）',
  `great_money` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '越级返佣：应发/已发金额（分）',
  `level_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '出师返佣发放状态：  0-应发 1-已发',
  `great_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '越级返佣发放状态：  0-应发 1-已发',
  `settle_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '直推结算类型 0-放款结算 1-授信结算 2-授信放款结算',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `share_name` varchar(50) NOT NULL DEFAULT '' COMMENT '分享人名称',
  `bind` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否绑定渠道 1-是 0-否',
  `multiple_order_id` varchar(1000) NOT NULL DEFAULT '' COMMENT '重复订单',
  `batch_no` varchar(50) NOT NULL DEFAULT '' COMMENT '操作批次号',
  `deduct_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '提成类型 : 0-放款提成 1-授信提成',
  `sort` smallint(5) unsigned DEFAULT '0' COMMENT '局部更新排序字段',
  `hidden_balance` tinyint(3) NOT NULL DEFAULT '0' COMMENT '0:无更新1授信2放款',
  `source` tinyint(3) NOT NULL DEFAULT '0' COMMENT '来源 0-默认 1-佣金核验系统 2-渠道导入 ',
  `urgently` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否已催办（1-已催办）',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`product_id`,`company_name`,`type`,`month`),
  KEY `idx_add_time` (`add_time`) USING BTREE,
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=49922 DEFAULT CHARSET=utf8mb4 COMMENT='佣金校验';

CREATE TABLE `commission_verify_channel_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `product_name` varchar(50) NOT NULL DEFAULT '' COMMENT '产品名称',
  `company_name` varchar(50) NOT NULL DEFAULT '' COMMENT '产品名称',
  `tax_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `apply_name` varchar(50) NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `apply_phone` char(15) NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `verify_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '审核额度(万)',
  `loan_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '放款额度(万)',
  `loan_date` char(10) NOT NULL DEFAULT '' COMMENT '放款日期',
  `verify_commission` varchar(20) NOT NULL DEFAULT '' COMMENT '授信返佣（带单位%/元）',
  `loan_commission` varchar(20) NOT NULL DEFAULT '' COMMENT '放款返佣（带单位%/元）',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '经纪人id',
  `record_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '0-默认 1-待审核 2-待结算 3-驳回 4-已结算',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1-启用 0-删除',
  `info_desc` varchar(255) NOT NULL DEFAULT '' COMMENT '信息描述',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `sys_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '操作人id',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '1-外部客户核验 2-平台客户核验',
  `month` char(7) NOT NULL DEFAULT '' COMMENT '所属月份',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `share_name` varchar(50) NOT NULL DEFAULT '' COMMENT '分享人名称',
  `err` varchar(255) NOT NULL DEFAULT '' COMMENT '驳回原因',
  `commission_verify_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '核验表id',
  `verify_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '0-默认 1-校验失败 2-校验成功 3-已生成订单4-结算单核验5-待审核',
  `batch_no` varchar(50) NOT NULL DEFAULT '' COMMENT '操作批次号',
  `h_id` varchar(50) NOT NULL DEFAULT '',
  `urgently` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否已催办（1-已催办）',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`product_id`,`company_name`,`type`,`month`) USING BTREE,
  KEY `idx_add_time` (`add_time`) USING BTREE,
  KEY `idx_order_id` (`order_id`) USING BTREE,
  KEY `idx_share_id` (`share_id`) USING BTREE,
  KEY `idx_sys_id` (`sys_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8950 DEFAULT CHARSET=utf8mb4 COMMENT='渠道结算单';

CREATE TABLE `commission_verify_copy` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `product_name` varchar(50) NOT NULL DEFAULT '' COMMENT '产品名称',
  `company_name` varchar(50) NOT NULL DEFAULT '' COMMENT '产品名称',
  `tax_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `apply_name` varchar(50) NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `apply_phone` char(11) NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `verify_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '审核额度(万)',
  `loan_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '放款额度(万)',
  `loan_date` char(10) NOT NULL DEFAULT '' COMMENT '放款日期',
  `verify_commission` varchar(20) NOT NULL DEFAULT '' COMMENT '授信返佣（带单位%/元）',
  `loan_commission` varchar(20) NOT NULL DEFAULT '' COMMENT '放款返佣（带单位%/元）',
  `fixed_commission` varchar(20) NOT NULL DEFAULT '' COMMENT '固定返佣(信用卡或其他产品 单位元)',
  `level_commission` varchar(20) NOT NULL DEFAULT '' COMMENT '出师返佣（带单位%/元）',
  `great_commission` varchar(20) NOT NULL DEFAULT '' COMMENT '越级返佣（带单位%/元）',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '经纪人id',
  `record_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '0-默认 1-校验失败 2-校验成功 3-已生成订单',
  `balance_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '结算状态 0-未结算 1-授信结算 2-放款结算 3-授信+放款结算 4-固定结算 ',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1-启用 0-删除',
  `info_desc` varchar(255) NOT NULL DEFAULT '' COMMENT '信息描述',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `operate_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '操作人id',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '1-外部客户核验 2-平台客户核验',
  `month` char(7) NOT NULL DEFAULT '' COMMENT '所属月份',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `verify_money` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '授信返佣：应发/已发金额（分）',
  `loan_money` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '放款返佣：应发/已发金额（分）',
  `level_money` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '出师返佣：应发/已发金额（分）',
  `great_money` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '越级返佣：应发/已发金额（分）',
  `level_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '出师返佣发放状态：  0-应发 1-已发',
  `great_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '越级返佣发放状态：  0-应发 1-已发',
  `settle_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '直推结算类型 0-放款结算 1-授信结算 2-授信放款结算',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `share_name` varchar(50) NOT NULL DEFAULT '' COMMENT '分享人名称',
  `bind` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否绑定渠道 1-是 0-否',
  `multiple_order_id` varchar(1000) NOT NULL DEFAULT '' COMMENT '重复订单',
  `batch_no` varchar(50) NOT NULL DEFAULT '' COMMENT '操作批次号',
  `deduct_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '提成类型 : 0-放款提成 1-授信提成',
  `sort` smallint(5) unsigned DEFAULT '0' COMMENT '局部更新排序字段',
  `hidden_balance` tinyint(3) NOT NULL DEFAULT '0' COMMENT '0:无更新1授信2放款',
  `source` tinyint(3) NOT NULL DEFAULT '0' COMMENT '来源 0-默认 1-佣金核验系统 2-渠道导入 ',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`product_id`,`company_name`,`type`,`month`),
  KEY `idx_add_time` (`add_time`) USING BTREE,
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11011 DEFAULT CHARSET=utf8mb4 COMMENT='佣金校验';

CREATE TABLE `commission_verify_modify_share_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '原来订单经纪人id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '现在订单经纪人id',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_normal` (`order_id`,`share_id`,`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2775 DEFAULT CHARSET=utf8mb4 COMMENT='核验系统更新订单分享人日志表';

CREATE TABLE `common_collection_user` (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '代理ID',
  `type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '采集来源：0-微风企 1-百望 2- 数宜信 7-畅捷通',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `op_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '操作人员id',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_common` (`user_id`,`type`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=16433 DEFAULT CHARSET=utf8mb4 COMMENT='配置公共采集用户';

CREATE TABLE `common_collection_user_log` (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '代理ID',
  `type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '采集来源 0- 添加 1-删除 2- 编辑',
  `remark` varchar(15) NOT NULL DEFAULT '' COMMENT '采集方式',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `op_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '操作人员id',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COMMENT='配置公共采集用户日志表';

CREATE TABLE `common_config` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(64) NOT NULL DEFAULT '' COMMENT '配置编码',
  `value` text NOT NULL COMMENT '配置值',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `app_code` smallint(6) NOT NULL DEFAULT '0' COMMENT '所属应用编码',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_code` (`code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=367 DEFAULT CHARSET=utf8mb4 COMMENT='公共配置表';

CREATE TABLE `common_subscribe_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `open_id` varchar(60) NOT NULL DEFAULT '' COMMENT '微信 open_id',
  `status` tinyint(5) NOT NULL DEFAULT '0' COMMENT '订阅状态 1-订阅 2-未订阅',
  `platform` tinyint(3) NOT NULL DEFAULT '1' COMMENT '平台类型 1-水母报告',
  `subscribe_time` varchar(20) NOT NULL DEFAULT '' COMMENT '关注或取关时间',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=32861 DEFAULT CHARSET=utf8mb4 COMMENT='公共订阅公众号日志表';

CREATE TABLE `company_auth_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '认证企业对应的用户id',
  `company_name` varchar(150) NOT NULL DEFAULT '' COMMENT '公司名称',
  `tax_no` varchar(50) NOT NULL DEFAULT '' COMMENT '公司税号',
  `legal_name` varchar(255) NOT NULL DEFAULT '' COMMENT '法人名称',
  `license` varchar(255) NOT NULL DEFAULT '' COMMENT '营业执照正本照片',
  `work_place` varchar(255) NOT NULL DEFAULT '' COMMENT '工作场所门头照',
  `identity_front` varchar(255) NOT NULL DEFAULT '' COMMENT '身份证照片正面照',
  `identity_back` varchar(255) NOT NULL DEFAULT '' COMMENT '身份证照片反面照',
  `audit_remark` varchar(255) NOT NULL DEFAULT '' COMMENT '审批备注',
  `auth_status` tinyint(5) NOT NULL DEFAULT '0' COMMENT '公司认证状态 0-未认证 1-审核中 2-审核通过 3-审核未通过-可提交 4-审核未通过-不可提交(显示) 5-审核未通过-不可提交(不显示) ',
  `master_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否是主账号 1-是 0-否',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_userId` (`user_id`) USING BTREE,
  KEY `idx_taxNo_companyName` (`company_name`,`tax_no`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=977 DEFAULT CHARSET=utf8mb4 COMMENT='企业认证记录表';

CREATE TABLE `company_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(60) NOT NULL DEFAULT '' COMMENT '企业名称',
  `credit_code` varchar(30) NOT NULL DEFAULT '' COMMENT '企业纳税识别号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6926 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `company_test` (
  `company_name` varchar(255) NOT NULL,
  PRIMARY KEY (`company_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `company_tmp` (
  `company_name` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '企业名称'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `company_wechat_department` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `department_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '部门id',
  `pid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '父级 id',
  `department_desc` varchar(50) NOT NULL DEFAULT '' COMMENT '职位描述',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '0-删除 1-使用中',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_department_id` (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26120 DEFAULT CHARSET=utf8mb4 COMMENT='企业微信部门表';

CREATE TABLE `complaint` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `order_id` bigint(20) NOT NULL COMMENT '关联订单ID',
  `customer_id` bigint(20) DEFAULT '0' COMMENT '关联C端客户ID',
  `complaint_type` int(11) DEFAULT '4' COMMENT '客诉类型：1-服务态度 2-收费争议 3-流程过慢 4-其他',
  `content` varchar(500) DEFAULT NULL COMMENT '客诉具体内容描述',
  `status` int(11) DEFAULT '0' COMMENT '处理状态：0-待处理 1-处理中 2-已解决 3-已关闭',
  `handler_id` bigint(20) DEFAULT '0' COMMENT '当前处理人ID（运营人员）',
  `handle_result` varchar(500) DEFAULT NULL COMMENT '处理结果反馈',
  `remark` varchar(200) DEFAULT NULL COMMENT '内部备注',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `month` varchar(20) DEFAULT '' COMMENT '数据日期',
  `complaint_time` varchar(32) DEFAULT '' COMMENT '投诉时间',
  `refund_amount` varchar(32) DEFAULT '' COMMENT '退款金额',
  PRIMARY KEY (`id`),
  KEY `auto_idx_complaint_customer_id` (`customer_id`),
  KEY `auto_idx_complaint_order_id` (`order_id`),
  KEY `auto_idx_complaint_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=1654 DEFAULT CHARSET=utf8mb4 COMMENT='客诉记录表';

CREATE TABLE `complaint_customer` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `company_name` varchar(50) NOT NULL DEFAULT '' COMMENT '产品名称',
  `tax_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `province` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '(公司注册地)省份',
  `city` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '(公司注册地)城市',
  `apply_name` varchar(50) NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `apply_phone` char(11) NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `verify_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '审核额度(万)',
  `loan_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '放款额度(万)',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '经纪人id',
  `status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '校验状态：1-校验失败 2-校验成功',
  `complaint_cause` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '客诉原因',
  `err` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '核验失败原因',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `operate_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '运营人员id',
  `case_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否已撤诉 1-是 0-否',
  `sys_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '后台操作者ID',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '更新时间',
  `order_no` bigint(16) NOT NULL DEFAULT '0' COMMENT '批次号',
  `record_time` timestamp NULL DEFAULT NULL COMMENT '纪录时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`product_id`,`company_name`) USING BTREE,
  KEY `idx_order_id` (`order_id`) USING BTREE,
  KEY `idx_orderNo` (`order_no`) USING BTREE,
  KEY `idx_record_time` (`record_time`) USING BTREE,
  KEY `idx_product_id` (`product_id`,`status`,`state`,`case_status`,`record_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1147 DEFAULT CHARSET=utf8mb4 COMMENT='投诉客户表';

CREATE TABLE `com_api_notify_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id（order表的id）',
  `merchant_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '商户号',
  `loan_order_code` varchar(255) NOT NULL DEFAULT '' COMMENT '放款流水号',
  `apply_no_credit` varchar(255) NOT NULL DEFAULT '' COMMENT '授信流水号',
  `plat_date` varchar(35) NOT NULL DEFAULT '' COMMENT '申请日期',
  `plat_time` varchar(20) NOT NULL DEFAULT '' COMMENT '申请时间',
  `taxNo` varchar(64) NOT NULL DEFAULT '' COMMENT '企业税号',
  `company_name` varchar(100) NOT NULL DEFAULT '' COMMENT '公司名称',
  `cust_name` varchar(100) NOT NULL DEFAULT '' COMMENT '客户名称',
  `cust_phone` varchar(255) NOT NULL DEFAULT '' COMMENT '客户手机号',
  `apply_amount` varchar(50) NOT NULL DEFAULT '' COMMENT '申请金额',
  `credit_term` varchar(20) NOT NULL DEFAULT '' COMMENT '授信期限',
  `lend_bank_no` varchar(20) NOT NULL DEFAULT '' COMMENT '放款账户开户行行号',
  `lend_card_no` varchar(50) NOT NULL DEFAULT '' COMMENT '放款卡号',
  `repay_bank_no` varchar(20) NOT NULL DEFAULT '' COMMENT '还款账户开户行行号',
  `repay_card_no` varchar(50) NOT NULL DEFAULT '' COMMENT '还款卡号',
  `status_desc` varchar(32) NOT NULL DEFAULT '' COMMENT '状态描述',
  `status` varchar(20) NOT NULL DEFAULT '' COMMENT '订单状态（原始数据）',
  `apply_status` int(20) NOT NULL DEFAULT '0' COMMENT '蓝鲸纪订单状态',
  `sign_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '申请合同签订额度',
  `credit_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '授信金额 单位元',
  `loan_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '放款金额 单位元',
  `credit_id` varchar(20) NOT NULL DEFAULT '' COMMENT '授信合同编号',
  `sign_status` varchar(20) NOT NULL DEFAULT '' COMMENT '授信合同签订状态',
  `credit_start_date` varchar(20) NOT NULL DEFAULT '' COMMENT '授信开始时间',
  `credit_end_date` varchar(20) NOT NULL DEFAULT '' COMMENT '授信结束时间',
  `ret_code` varchar(20) NOT NULL DEFAULT '' COMMENT '申请返回码',
  `ret_msg` varchar(100) NOT NULL DEFAULT '' COMMENT '申请返回信息',
  `bill_no` varchar(50) NOT NULL DEFAULT '' COMMENT '借据号',
  `product_id` int(20) NOT NULL DEFAULT '0' COMMENT '产品id（蓝鲸纪）',
  `fail_reason` varchar(255) NOT NULL DEFAULT '' COMMENT '拒绝原因',
  `execute_rate` varchar(10) NOT NULL DEFAULT '' COMMENT '执行利率',
  `period` varchar(10) NOT NULL DEFAULT '' COMMENT '借款周期',
  `loan_start_date` varchar(20) NOT NULL DEFAULT '' COMMENT '借款开始时间',
  `loan_end_date` varchar(20) NOT NULL DEFAULT '' COMMENT '借款结束时间',
  `product_code` varchar(100) NOT NULL DEFAULT '' COMMENT '产品编码，一般为第三方的产品id',
  `remark` varchar(150) NOT NULL DEFAULT '' COMMENT '备注字段',
  `notify_type` varchar(50) NOT NULL DEFAULT '' COMMENT '通知类型',
  `channel_no` varchar(64) NOT NULL DEFAULT '' COMMENT '渠道号',
  `avaliable_limit` varchar(100) NOT NULL DEFAULT '' COMMENT '可用金额',
  `used_limit` varchar(100) NOT NULL DEFAULT '' COMMENT '已用金额',
  `org_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '机构名称',
  `org_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '机构码',
  `employee_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '员工姓名',
  `employee_phone` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '员工手机',
  `customer_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '客户号',
  `node_step` varchar(32) NOT NULL DEFAULT '' COMMENT '节点名称',
  `node_step_status` varchar(32) NOT NULL DEFAULT '' COMMENT '节点状态',
  `node_desc` varchar(32) NOT NULL DEFAULT '' COMMENT '节点描述',
  `is_tax_auth` varchar(20) NOT NULL DEFAULT '' COMMENT '是否税务数据授权',
  `request_no` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '请求流水号',
  `apply_id` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '申请单号',
  `share_id` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '经纪人ID',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `industry_type` varchar(32) NOT NULL DEFAULT '' COMMENT '产业类型：科创、产业链、普通',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE,
  KEY `idx_company_name_product_id` (`company_name`,`product_id`) USING BTREE,
  KEY `idx_common` (`plat_time`,`status`,`product_id`,`credit_start_date`,`loan_start_date`,`node_desc`,`plat_date`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1072206 DEFAULT CHARSET=utf8mb4 COMMENT='API产品推送日志公共表';

CREATE TABLE `com_back_remark_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `sys_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '备注操作人（sysUser表的userId）',
  `content` varchar(255) NOT NULL DEFAULT '' COMMENT '备注内容',
  `biz_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '业务id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '记录类型 1-退佣金数据报表 2-crm运营人员记录表 3-促提列表备注',
  `extra_region` varchar(1000) NOT NULL DEFAULT '' COMMENT '非公共字段-2展业地区',
  `extra_mode` varchar(255) NOT NULL DEFAULT '' COMMENT '非公共字段-2展业模式',
  `extra_business` varchar(255) NOT NULL DEFAULT '' COMMENT '非公共字段-2主营业务',
  `images` varchar(1000) NOT NULL DEFAULT '' COMMENT '图片数组',
  `status` varchar(50) NOT NULL DEFAULT '' COMMENT '状态',
  PRIMARY KEY (`id`),
  KEY `idx_bizId` (`biz_id`) USING BTREE,
  KEY `idx_add_time` (`add_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7080 DEFAULT CHARSET=utf8mb4 COMMENT='后台公共备注信息表-用于记录各种备注的记录保存';

CREATE TABLE `config_pay_type` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `ali_pay` tinyint(3) unsigned NOT NULL COMMENT '支付宝支付 是否开启状态：0-否 1-是',
  `wechat_pay` tinyint(3) unsigned NOT NULL COMMENT '微信支付 是否开启状态：0-否 1-是',
  `openblock_pay` tinyint(3) unsigned NOT NULL COMMENT '壹钱包支付 是否开启状态：0-否 1-是',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `remark` varchar(255) CHARACTER SET utf8 DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `content` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `content_name` varchar(50) NOT NULL DEFAULT '' COMMENT '内容名称',
  `content_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '内容类型 1-内容 2-视频 3-音频',
  `content_desc` varchar(255) NOT NULL DEFAULT '' COMMENT '内容一句话描述',
  `content_cover` varchar(255) NOT NULL DEFAULT '' COMMENT '内容封面',
  `base_study_num` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '基础学习人数',
  `look_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '开启状态 1-解锁 2-免费 3-试看',
  `try_look` varchar(30) NOT NULL DEFAULT '' COMMENT '试看比例 或 试看时长',
  `single_pay_status` tinyint(3) unsigned NOT NULL DEFAULT '2' COMMENT '单内容付费 状态 1-支持 2-不支持',
  `price` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '内容价格',
  `headlines_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否推送头条 1-推送 2-不推送',
  `media_url` varchar(500) NOT NULL DEFAULT '' COMMENT '音频或视频url',
  `media_time` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '媒体时长',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1242 DEFAULT CHARSET=utf8mb4 COMMENT='商学院-内容';

CREATE TABLE `content_create_url` (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '标题',
  `type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '页面类型 1-图文 2-图片',
  `content` longtext NOT NULL COMMENT '内容',
  `url` varchar(100) NOT NULL DEFAULT '' COMMENT '链接',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_type` (`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COMMENT='工具箱-自定义生成链接';

CREATE TABLE `content_detail` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `text_detail` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT '内容详情',
  `text_detail_try` longtext COMMENT '内容详情(试看)',
  `content_id` int(10) unsigned DEFAULT '0' COMMENT '内容id',
  `state` tinyint(3) unsigned DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1228 DEFAULT CHARSET=utf8mb4 COMMENT='内容详情表';

CREATE TABLE `content_module_rel` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `course_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '课程ID',
  `content_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '内容id',
  `module_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '模块id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_module_id_content_id` (`content_id`,`module_id`),
  KEY `idx_content_id` (`content_id`),
  KEY `idx_module_id` (`module_id`)
) ENGINE=InnoDB AUTO_INCREMENT=57832 DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='视频模块关联表';

CREATE TABLE `continue_send_wage` (
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `money` double(10,2) DEFAULT '0.00' COMMENT '结算工资',
  PRIMARY KEY (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `control_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) DEFAULT '0' COMMENT '产品id',
  `user_id` bigint(20) DEFAULT '0' COMMENT '用户id',
  `add_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `type` tinyint(1) unsigned DEFAULT '1' COMMENT '黑白名单类型区分1黑名单2白名单',
  `state` tinyint(3) unsigned DEFAULT '1' COMMENT '逻辑删除字段',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='黑白名单用户表';

CREATE TABLE `corporate_settle_edit_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `sys_id` bigint(11) NOT NULL DEFAULT '0' COMMENT '后台用户id',
  `content` text COMMENT '内容',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_sys_id` (`sys_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COMMENT='对公结算-编辑保存信息记录';

CREATE TABLE `corporate_settle_label` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '标签名称',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_name` (`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COMMENT='对公结算-订单标签表';

CREATE TABLE `corporate_settle_operate_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `sys_id` bigint(10) NOT NULL DEFAULT '0' COMMENT '后台操作人员id',
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `ticket_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '发票id',
  `type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '日志类型 0-导入订单 1-增加授信结算单 2-增加放款结算单 3-增加授信放款结算单 4-特殊的类型',
  `desc` varchar(255) DEFAULT '' COMMENT '描述',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE,
  KEY `idx_ticket_id` (`ticket_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=17800 DEFAULT CHARSET=utf8mb4 COMMENT='对公结算-操作日志表';

CREATE TABLE `corporate_settle_order_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `share_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '分享人id',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `tax_no` varchar(30) NOT NULL DEFAULT '' COMMENT '税号',
  `company_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '企业名称',
  `verify_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '审核金额 单位元',
  `credit_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '放款金额 单位元',
  `commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '放款佣金',
  `commission_rate` varchar(255) NOT NULL DEFAULT '' COMMENT '放款返佣比例',
  `credit_commission_rate` varchar(255) NOT NULL DEFAULT '' COMMENT '授信返佣比例',
  `credit_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '授信直推佣金',
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `month` char(7) NOT NULL DEFAULT '' COMMENT '月份',
  `credit_month` char(7) NOT NULL DEFAULT '' COMMENT '授信月份',
  `credit_settle_type` tinyint(2) NOT NULL DEFAULT '0' COMMENT '授信结算状态 1-结算 0-未结算',
  `loan_settle_type` tinyint(2) NOT NULL DEFAULT '0' COMMENT '放款结算状态 1-结算 0-未结算',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `settle_time` varchar(30) NOT NULL DEFAULT '' COMMENT '结算时间',
  `bank_name` varchar(100) NOT NULL DEFAULT '' COMMENT '开户银行',
  `settle_company` varchar(100) NOT NULL DEFAULT '' COMMENT '对公公司名称',
  `bank_account` varchar(100) NOT NULL DEFAULT '' COMMENT '对公账户',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `target_settle_type` tinyint(255) unsigned DEFAULT '0' COMMENT '期望结算类型0-其他 1-授信 2-放款 3-授信放款',
  `label_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '标签id',
  `imp_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '导入时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8599 DEFAULT CHARSET=utf8mb4 COMMENT='对公结算-订单信息表';

CREATE TABLE `corporate_settle_order_ticket_rel` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `ticket_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '发票表id',
  `settle_type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '结算类型 0-其它 1-授信 2-放款 3-授信放款',
  `commission` bigint(20) NOT NULL DEFAULT '0' COMMENT '佣金金额（分）',
  `type_name` varchar(255) NOT NULL DEFAULT '' COMMENT '佣金类型名称',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE,
  KEY `idx_ticket_id` (`ticket_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8413 DEFAULT CHARSET=utf8mb4 COMMENT='对公结算-发票和订单的关系表';

CREATE TABLE `corporate_settle_ticket_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `ticket_no` varchar(50) NOT NULL DEFAULT '' COMMENT '发票编号',
  `url` varchar(700) NOT NULL DEFAULT '' COMMENT '发票url',
  `voucher_url` varchar(700) NOT NULL DEFAULT '' COMMENT '凭证url',
  `user_id` bigint(10) NOT NULL DEFAULT '0' COMMENT '关联用户id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_no` (`ticket_no`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=299 DEFAULT CHARSET=utf8mb4 COMMENT='对公结算-发票信息';

CREATE TABLE `coupon` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '优惠券名称',
  `type` smallint(1) unsigned NOT NULL DEFAULT '1' COMMENT '优惠券类型：1无门槛 2-满减券',
  `quota` bigint(20) unsigned NOT NULL COMMENT '券额面值(分)',
  `total_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '满减总额（分）适用于满减券',
  `term_start` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '有效期开始',
  `term_end` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '有效期结束',
  `num` int(11) unsigned NOT NULL COMMENT '优惠券发放数量',
  `receive` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '领取人群；1-全部 2-会员 3-个别用户',
  `use_range` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '使用范围 1-商业课 2-VIP开通 3-VIP续费',
  `course_group` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '课程ID组合，多个用逗号分隔',
  `status` smallint(5) NOT NULL DEFAULT '0' COMMENT '是否启用 0-否 1-是',
  `time_status` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '是否开启定时:0-否1-是',
  `time_start` timestamp NULL DEFAULT NULL COMMENT '定时开始',
  `time_end` timestamp NULL DEFAULT NULL COMMENT '定时结束',
  `rule` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '优惠券规则',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_name` (`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=171 DEFAULT CHARSET=utf8mb4 COMMENT='优惠券表';

CREATE TABLE `coupon_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `coupon_id` bigint(20) NOT NULL COMMENT '优惠券id',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `use_status` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '使用状态: 1-未领 2-已领取未使用 3-已使用 4-已超时(不会定时刷新)',
  `receive_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_coupon_id_user_id` (`coupon_id`,`user_id`),
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_coupon_id` (`coupon_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=644 DEFAULT CHARSET=utf8mb4 COMMENT='用户优惠券表';

CREATE TABLE `course` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '课程id',
  `course_name` varchar(60) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '课程名称',
  `course_desc` varchar(255) NOT NULL DEFAULT '' COMMENT '一句话描述',
  `cover_url` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '课程封面',
  `course_attribute` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '课程属性 1-项目课 2-商业课',
  `label_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '所属标签',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '关联项目',
  `course_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '课程状态 1-开启 2-关闭',
  `pay_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '付费类型 1-付费 2-免费',
  `pay_type_detail` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT ' 付费情况下选择：1-限时降价 2-限时免费',
  `limit_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '限时促销状态 1-开启 2-关闭',
  `limit_start_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '限时开始时间',
  `limit_end_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '限时结束时间',
  `now_price` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '现价',
  `prime_price` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '原价',
  `vip_right` bigint(20) unsigned NOT NULL DEFAULT '100' COMMENT 'vip 权益 享受的折扣',
  `base_unlock_num` int(10) NOT NULL DEFAULT '0' COMMENT '基础解锁数',
  `base_share_num` int(10) NOT NULL DEFAULT '0' COMMENT '基础分享数',
  `course_introduction` longtext NOT NULL COMMENT '课程介绍',
  `direct_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '直推佣金（单位分）',
  `one_level_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '分销佣金（单位分）',
  `posters` varchar(3000) NOT NULL DEFAULT '' COMMENT '分销海报-英文逗号分隔的数组',
  `update_periods` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '已更期数',
  `total_periods` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '总期数',
  `content_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '课程内容类型 1-内容 2-资料包 3-内容 + 资料包',
  `subject_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '绑定题库id',
  `hot_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否热门 1-热门 2-非热门',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `have_learned` bigint(20) NOT NULL DEFAULT '0' COMMENT '阅读人数',
  `have_shared` bigint(20) NOT NULL DEFAULT '0' COMMENT '分享人数',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`),
  KEY `idx_status` (`course_attribute`,`course_status`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=133 DEFAULT CHARSET=utf8mb4 COMMENT='商学院课程';

CREATE TABLE `course_module` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `course_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '课程id',
  `module_name` varchar(120) COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '模块名称',
  `module_desc` varchar(255) COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '模块介绍',
  `finish_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否完结，0否，1是',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_course_id` (`course_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1099 DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='课程模块';

CREATE TABLE `crm_add_friends_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '类型 1-白名单（specialUser） 2-白名单（userWhiteList）3-黑名单 4-未添加好友|未分配 5-已添加好友已分配',
  `bind_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '绑定状态 1-绑定 0-未绑定',
  `finish_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '确认完成状态： 0-默认 1-已完成 2-未完成',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=34700 DEFAULT CHARSET=utf8mb4 COMMENT='crm添加朋友拦截日志';

CREATE TABLE `crm_auction_record` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `bidder_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '竞价人用户ID (来自 crm_user_info)',
  `bidder_name` varchar(100) NOT NULL COMMENT '竞价人名称',
  `target_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '被竞价的目标用户ID (crm_gh_user_info 表的 id)',
  `target_name` varchar(100) NOT NULL COMMENT '被竞价的目标用户名称',
  `bid_price` bigint(20) NOT NULL DEFAULT '0' COMMENT '竞价价格 (分)',
  `bid_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '竞价时间',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_bidder_user_id` (`bidder_user_id`) USING BTREE,
  KEY `idx_target_user_id` (`target_user_id`) USING BTREE,
  KEY `idx_bid_time` (`bid_time`) USING BTREE,
  KEY `auto_idx_crm_auction_record_bidder_user_id` (`bidder_user_id`),
  KEY `auto_idx_crm_auction_record_target_user_id` (`target_user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='竞价记录表';

CREATE TABLE `crm_gh_push_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL COMMENT '用户id（被跟进的人）',
  `operate_user_id` bigint(20) NOT NULL COMMENT '运营人员id',
  `push_type` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '推送类型 1-超过两个月-四个月之间未有订单推送  2-超过4个月未有订单推送 3-用户到达四个月及以后有订单移出公海的推送',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_userId_operateId` (`user_id`,`operate_user_id`,`push_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=329933 DEFAULT CHARSET=utf8mb4 COMMENT='crm公海推送日志表';

CREATE TABLE `crm_gh_staff_rel` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `pid` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '父级ID',
  `level` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '级别 0-超级管理员 1-部门总经理 2-部门主管 3-部门成员',
  `dep_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '部门id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '员工id(sys_user表user_id)',
  `sys_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '员工id(sys_user表id)',
  `gh_power` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '公海权限开关（专用）',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-永久移除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COMMENT='crm公海员工关系表';

CREATE TABLE `crm_gh_user_info` (
  `id` bigint(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `user_level` tinyint(5) NOT NULL DEFAULT '0' COMMENT '用户等级: (1、A级-2-4个月无进件  2、B级-超过4个月无进件 3、S级-有进件)',
  `last_order_time` timestamp NULL DEFAULT NULL COMMENT '最后一次生成订单的时间',
  `assign_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '分配时间',
  `query_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '(沉睡时间)查询时间',
  `operate_user_id` bigint(10) NOT NULL DEFAULT '0' COMMENT '当前运营人员id',
  `order_num` int(10) NOT NULL DEFAULT '0' COMMENT '订单数',
  `assign_status` tinyint(5) NOT NULL DEFAULT '0' COMMENT '变更状态 1-已变更运营人员 0-未变更运营人员',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-永久移除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_userId` (`user_id`) USING BTREE,
  KEY `idx_queryTime` (`query_time`) USING BTREE,
  KEY `idx_operate_userId` (`operate_user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=52401 DEFAULT CHARSET=utf8mb4 COMMENT='crm公海用户表';

CREATE TABLE `crm_gh_white_user` (
  `id` bigint(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `sys_id` bigint(10) NOT NULL DEFAULT '0' COMMENT '操作人id',
  `remark` varchar(100) NOT NULL DEFAULT '' COMMENT '备注',
  `type` tinyint(1) NOT NULL DEFAULT '0' COMMENT '记录类型 1-用户白名单 2-短暂移除公海记录',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 ',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=478 DEFAULT CHARSET=utf8mb4 COMMENT='CRM公海用户白名单记录';

CREATE TABLE `crm_send_welcome_msg_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发送欢迎语 文本内容',
  `link_title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发送欢迎语 link 下面消息标题',
  `picurl` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发送欢迎语 link 背景图片地址',
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发送欢迎语 link 内容描述',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发送欢迎语 link 跳转页面地址',
  `miniprogram_title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发送欢迎语 miniprogram 下面消息标题',
  `appid` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发送欢迎语 miniprogram 下面appid',
  `page` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发送欢迎语 miniprogram  下面 页面地址',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COMMENT='crm 系统 调用企业微信发送欢迎语 相关配置内容';

CREATE TABLE `crm_user_inherit_record` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '蓝鲸纪的用户id',
  `operate_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '蓝鲸纪对应的运营人员的用户id',
  `reason` varchar(2000) NOT NULL DEFAULT '' COMMENT '原因',
  `cost` varchar(2000) NOT NULL DEFAULT '0' COMMENT '继承成本',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_crm_wx_whale_rel_user_state` (`user_id`,`state`)
) ENGINE=InnoDB AUTO_INCREMENT=8912 DEFAULT CHARSET=utf8mb4 COMMENT='用户继承记录表（记录继承成本及原因）';

CREATE TABLE `crm_user_order_count` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `current_input_count` int(10) NOT NULL DEFAULT '0' COMMENT '当前订单进件数量统计（跟进时间之后）',
  `history_input_count` int(10) NOT NULL DEFAULT '0' COMMENT '历史订单进件数量统计',
  `current_order_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '当前订单数量统计（跟进时间之后）',
  `history_order_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '历史订单数量统计',
  `current_verify_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '当前订单审批金额统计（跟进时间之后）',
  `history_verify_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '历史订单审批金额统计',
  `current_credit_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '当前订单放款金额统计（跟进时间之后）',
  `history_credit_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '历史订单放款金额统计',
  `history_bill_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '历史佣金',
  `assign_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '跟进时间',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6434139178 DEFAULT CHARSET=utf8mb4 COMMENT='crm 系统 用户订单统计数据表';

CREATE TABLE `crm_wx_external_rel` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` varchar(100) NOT NULL DEFAULT '0' COMMENT '企业服务人员的UserID',
  `external_user_id` varchar(100) NOT NULL DEFAULT '' COMMENT '企业外部联系人的userid',
  `whale_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '外部客户蓝鲸纪用户id',
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '外部联系人的名称\r\n如果是微信用户，则返回其微信昵称。如果是企业微信联系人，则返回其设置对外展示的别名或实名',
  `avatar` varchar(255) NOT NULL DEFAULT '' COMMENT '外部联系人头像',
  `type` tinyint(2) unsigned NOT NULL DEFAULT '0' COMMENT '外部联系人的类型，1表示该外部联系人是微信用户，2表示该外部联系人是企业微信用户',
  `gender` tinyint(2) NOT NULL DEFAULT '0' COMMENT '外部联系人性别： 0-未知 1-男性 2-女性',
  `unionid` varchar(100) NOT NULL DEFAULT '' COMMENT '外部联系人在微信开放平台的唯一身份标识',
  `follow_user_id` varchar(100) NOT NULL DEFAULT '' COMMENT '添加了此外部联系人的企业成员userid',
  `follow_remark` varchar(100) NOT NULL DEFAULT '' COMMENT '该成员对此外部联系人的备注',
  `follow_description` varchar(255) NOT NULL DEFAULT '' COMMENT '该成员对此外部联系人的描述',
  `follow_create_time` varchar(100) NOT NULL DEFAULT '' COMMENT '该成员添加此外部联系人的时间',
  `follow_mobiles` varchar(500) NOT NULL DEFAULT '' COMMENT '该成员对此客户备注的手机号码',
  `follow_state` varchar(20) NOT NULL DEFAULT '' COMMENT '区分客户具体是通过哪个「联系我」添加',
  `follow_add_way` int(10) NOT NULL DEFAULT '0' COMMENT '来源:0-未知来源1-扫描二维码2-搜索手机号3-名片分享4-群聊5-手机通讯录6-微信联系人8-安装第三方应用时自动添加的客服人员9-搜索邮箱10-视频号添加11-通过日程参与人添加12-通过会议参与人添加13-添加微信好友对应的企业微信14-通过智慧硬件专属客服添加15-通过上门服务客服添加201-内部成员共享202-管理员/负责人分配',
  `bind_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '好友添加状态：1-已添加  3-员工主动删除好友 4-客户主动删除好友 5-互删好友 6-其他异常情况（同个id多微信情况）',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_whale_user_id` (`whale_user_id`) USING BTREE,
  KEY `idx_userId` (`user_id`,`bind_status`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=117022 DEFAULT CHARSET=utf8mb4 COMMENT='企业微信外部客户关联关系表（添加好友的关联关系）';

CREATE TABLE `crm_wx_operate_qr_code` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '蓝鲸纪的userId',
  `wx_user_id` varchar(50) NOT NULL DEFAULT '0' COMMENT '企业微信的用户id',
  `qr_code` varchar(255) NOT NULL DEFAULT '' COMMENT '员工个人二维码',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COMMENT='所属运营人员企业微信配置表';

CREATE TABLE `crm_wx_operate_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '蓝鲸纪用户id',
  `assign_remark_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '最后跟进公共备注id',
  `operate_user_id` bigint(20) NOT NULL COMMENT '运营人员id',
  `max_level` tinyint(10) NOT NULL DEFAULT '0' COMMENT '运营期间最高等级',
  `level` tinyint(10) NOT NULL DEFAULT '0' COMMENT '当前等级0-默认 1-M 2-A- 3-A 4-B 5-C 6-S',
  `month_level` tinyint(3) NOT NULL DEFAULT '0' COMMENT '近一个月等级 0-默认 1-M 2-A- 3-A 4-B 5-C 6-S',
  `assign_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '跟进时间',
  `assign_source` tinyint(3) NOT NULL DEFAULT '0' COMMENT '运营来源0-默认 1-系统分配 2-离职继承 3-在职继承4-迁移企微号5-后台添加 6-跟随继承(子账户随主账户继承) 7-客户流转(成为子账户) 8-系统分配中的团队分配',
  `sys_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '操作人id(sys表id)',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `assign_remark` varchar(255) NOT NULL DEFAULT '' COMMENT '跟进备注',
  `last_assign_time` varchar(20) NOT NULL DEFAULT '' COMMENT '最后运营的时间',
  `reason` varchar(100) NOT NULL DEFAULT '' COMMENT '转移/继承 原因',
  PRIMARY KEY (`id`),
  KEY `idx_user_id_operate` (`operate_user_id`) USING BTREE,
  KEY `idx_user_d` (`user_id`,`assign_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=292875 DEFAULT CHARSET=utf8mb4 COMMENT='CRM运营操作记录表';

CREATE TABLE `crm_wx_operate_rel` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '蓝鲸纪的userId（sysUser表的userId）',
  `wx_user_id` varchar(50) NOT NULL DEFAULT '0' COMMENT '企业微信的用户id',
  `status` tinyint(5) NOT NULL DEFAULT '1' COMMENT '绑定关系状态 1-默认 2-转移',
  `master_status` tinyint(2) NOT NULL DEFAULT '0' COMMENT '是否是主账号 0-默认 1-主账户 2-非主账户',
  `assign_status` tinyint(2) NOT NULL DEFAULT '0' COMMENT '是否开启分配人员0-默认 1-开启 2-关闭',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_whale_user_id` (`wx_user_id`,`status`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COMMENT='企业微信人员和运营人员绑定关系表';

CREATE TABLE `crm_wx_push_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `push_title` varchar(255) NOT NULL DEFAULT '' COMMENT '推送标题',
  `content` varchar(1000) NOT NULL DEFAULT '' COMMENT '内容',
  `url_title` varchar(255) NOT NULL DEFAULT '' COMMENT '链接标题',
  `push_url` varchar(255) NOT NULL DEFAULT '' COMMENT '跳转链接',
  `push_type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '推送类型 1-用户删除推送 2-员工删除客户推送 3-申请订单推送 4-状态更新推送 5-审批成功推送 6-放款成功推送 7-客户分配推送',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COMMENT='企业微信推送配置表';

CREATE TABLE `crm_wx_push_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `push_content` varchar(1000) NOT NULL DEFAULT '' COMMENT '推送内容',
  `push_type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '推送类型',
  `status_id` int(2) unsigned NOT NULL DEFAULT '0' COMMENT '状态id',
  `status` tinyint(2) NOT NULL DEFAULT '0' COMMENT '状态 1-成功 0-失败',
  `msg_id` varchar(200) NOT NULL DEFAULT '' COMMENT '返回结果',
  `biz_id` varchar(100) NOT NULL DEFAULT '0' COMMENT '业务id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`push_type`,`status_id`,`state`,`biz_id`) USING BTREE,
  KEY `idx_bizId` (`biz_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1913809 DEFAULT CHARSET=utf8mb4 COMMENT='CRM企业微信推送日志';

CREATE TABLE `crm_wx_staff_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` varchar(100) NOT NULL DEFAULT '0' COMMENT '企业微信用户id',
  `user_name` varchar(255) NOT NULL DEFAULT '' COMMENT '姓名',
  `phone` varchar(11) NOT NULL DEFAULT '' COMMENT '手机号',
  `gender` tinyint(2) NOT NULL DEFAULT '0' COMMENT '性别0表示未定义，1表示男性，2表示女性',
  `email` varchar(100) NOT NULL DEFAULT '' COMMENT '邮箱',
  `biz_mail` varchar(100) NOT NULL DEFAULT '' COMMENT '企业微信邮箱',
  `avatar` varchar(255) NOT NULL DEFAULT '' COMMENT '头像',
  `auth_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '授权状态 0-默认未授权 1-已授权',
  `status` tinyint(4) unsigned NOT NULL DEFAULT '0' COMMENT '是否离职 1-是 0-否',
  `qr_code` varchar(255) NOT NULL DEFAULT '' COMMENT '员工个人二维码',
  `invite_desc` varchar(500) NOT NULL DEFAULT '' COMMENT '欢迎语的文案',
  `invite_bg_url` varchar(255) NOT NULL DEFAULT '' COMMENT '欢迎语背景url',
  `invite_btn_color` varchar(20) NOT NULL DEFAULT '' COMMENT '欢迎语的按钮颜色',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `qr_wx_code` varchar(255) NOT NULL DEFAULT '' COMMENT '员工个人微信二维码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_user_id` (`user_id`),
  KEY `idx_user_id_phone` (`user_id`,`phone`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=426 DEFAULT CHARSET=utf8mb4 COMMENT='企业微信员工信息表';

CREATE TABLE `crm_wx_tag` (
  `id` char(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '主键id',
  `group_id` char(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '所属上级标签组ID',
  `name` varchar(50) NOT NULL COMMENT '标签名称',
  `order` smallint(5) NOT NULL COMMENT '排序字段',
  `deleted` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '逻辑删除字段 1-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `create_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '企业微信创建标签时间戳',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='同步企业微信标签表';

CREATE TABLE `crm_wx_tag_group` (
  `group_id` char(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '主键id',
  `group_name` varchar(50) NOT NULL COMMENT '标签名称',
  `order` smallint(5) NOT NULL COMMENT '排序字段',
  `deleted` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `create_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '企业微信创建标签时间戳',
  PRIMARY KEY (`group_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='企业微信标签组表';

CREATE TABLE `crm_wx_user_extra` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `extra_region` varchar(1000) NOT NULL DEFAULT '' COMMENT '展业地区',
  `extra_mode` varchar(255) NOT NULL DEFAULT '' COMMENT '展业模式',
  `extra_business` varchar(255) NOT NULL DEFAULT '' COMMENT '主营业务',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=310 DEFAULT CHARSET=utf8mb4 COMMENT='crm蓝鲸纪用户信息扩展表';

CREATE TABLE `crm_wx_whale_rel` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `operate_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '蓝鲸纪对应的运营人员的用户id',
  `wx_user_id` varchar(50) NOT NULL DEFAULT '0' COMMENT '企业微信内部联系人的userid',
  `wx_extra_user_id` varchar(50) NOT NULL DEFAULT '' COMMENT '企业微信外部联系人的userid，注意不是企业内部成员的帐号',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '蓝鲸纪的用户id',
  `bind_status` tinyint(100) NOT NULL DEFAULT '0' COMMENT '好友添加状态：0-默认未添加 1-已添加 2-待添加 3-员工主动删除好友 4-客户主动删除好友 5-互删好友',
  `assign_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '分配时间',
  `request_time` varchar(32) NOT NULL DEFAULT '' COMMENT '发起好友添加时间',
  `tags` varchar(1500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '用户关联标签（多个用逗号分隔）',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `order_num` int(20) NOT NULL DEFAULT '0' COMMENT '订单数',
  `input_num` int(20) NOT NULL DEFAULT '0' COMMENT '进件数',
  `credit_num` int(20) NOT NULL DEFAULT '0' COMMENT '审批放款数',
  `verify_amount` varchar(20) NOT NULL DEFAULT '0' COMMENT '授信金额',
  `credit_amount` varchar(20) NOT NULL DEFAULT '0' COMMENT '放款金额',
  `user_tags` varchar(1500) DEFAULT NULL COMMENT '用户关联蓝鲸纪标签',
  `wx_user_tags` mediumtext COMMENT '用户关联企业微信标签',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uni_user_id` (`user_id`) USING BTREE,
  KEY `idx_normal` (`wx_user_id`,`wx_extra_user_id`,`user_id`) USING BTREE,
  KEY `idx_common` (`user_id`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=74403 DEFAULT CHARSET=utf8mb4 COMMENT='蓝鲸纪用户和企业微信用户关联关系表（分配用户）';

CREATE TABLE `customer_distribution` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `company_name` varchar(100) NOT NULL DEFAULT '',
  `tax_no` varchar(50) NOT NULL DEFAULT '' COMMENT '税号',
  `prov` varchar(50) NOT NULL DEFAULT '' COMMENT '省',
  `city` varchar(50) NOT NULL DEFAULT '' COMMENT '市',
  `district` varchar(50) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `companyName` (`company_name`),
  KEY `idx_companyName` (`company_name`)
) ENGINE=InnoDB AUTO_INCREMENT=1025336 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `customer_service_avatar` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户ID',
  `avatar` varchar(500) NOT NULL DEFAULT '' COMMENT '头像',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_userId` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COMMENT='客服头像';

CREATE TABLE `custom_product_commission` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `product_id` int(11) DEFAULT NULL COMMENT '产品id',
  `user_id` bigint(20) DEFAULT NULL COMMENT '用户id',
  `commission_status` int(11) DEFAULT '0' COMMENT '是否开启佣金配置（0否,1是）',
  `direct_commission` bigint(20) DEFAULT '0' COMMENT '直推佣金 精确到分）',
  `direct_commission_rule` varchar(255) DEFAULT NULL COMMENT '放款直推佣金 奖励条件',
  `level_commission` bigint(20) DEFAULT '0' COMMENT '出师佣金 精确到分',
  `level_commission_rule` varchar(255) DEFAULT NULL COMMENT '出师佣金 奖励规则',
  `great_commission` bigint(20) DEFAULT '0' COMMENT '越级佣金 精确到分',
  `unit` varchar(255) DEFAULT NULL COMMENT '单位（%，元）',
  `vip_commission` bigint(20) DEFAULT '0' COMMENT 'vip直推奖 精确到分',
  `special_status` int(11) DEFAULT '0' COMMENT '是否开启专属返佣（0否，1是）',
  `special_commission` bigint(20) DEFAULT '0' COMMENT '专属返佣佣金 精确到分',
  `special_trigger_unit` int(11) DEFAULT '0' COMMENT '专属返佣触发类型：0 结算订单（笔），1 放款总金额（元）',
  `special_trigger_price` bigint(20) DEFAULT '0' COMMENT '专属返佣触发价格',
  `special_time` datetime DEFAULT NULL COMMENT '专属返佣开启设置时间',
  `channel_code` varchar(255) DEFAULT NULL COMMENT '进件渠道码',
  `balance_type` varchar(255) DEFAULT NULL COMMENT '结算类型 实时结，T+1结',
  `report_time` datetime DEFAULT NULL COMMENT '报备时间',
  `report_status` int(11) DEFAULT '0' COMMENT '是否开启报备结算（0否，1是）',
  `vip_commission_status` int(11) DEFAULT '0' COMMENT '是否开启vip直推奖（0否，1是）',
  `units` varchar(255) DEFAULT NULL COMMENT '出师、越级 单位（%，元）',
  `credit_direct_commission` bigint(20) DEFAULT '0' COMMENT '授信直推佣金 精确到分',
  `credit_direct_commission_rule` varchar(255) DEFAULT NULL COMMENT '授信直推佣金 奖励规则',
  `deduct_type` int(11) DEFAULT '0' COMMENT '提成类型 : 0-放款提成 1-授信提成',
  `credit_unit` varchar(255) DEFAULT NULL COMMENT '授信单位（%，元）',
  `credit_vip_commission` bigint(20) DEFAULT '0' COMMENT '授信vip直推奖 精确到分',
  `mod_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `link_type` int(11) DEFAULT '0' COMMENT '链接类型：1-单独链接，2-平台推广链接',
  `link` varchar(255) DEFAULT NULL COMMENT '链接',
  `link_mark` varchar(255) DEFAULT NULL COMMENT '链接标识',
  `enable_link` int(11) DEFAULT '0' COMMENT '是否开启直达链接0否1是',
  `is_sensitive` int(11) DEFAULT '0' COMMENT '是否有脱敏数据：1-有，2-无',
  `status` int(11) DEFAULT '0' COMMENT '启用状态:1-启用，2-停用',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '1正常 0删除',
  `commission` bigint(20) DEFAULT '0' COMMENT '返佣价格(单位为分 或 万分比),',
  `money_unit` varchar(255) DEFAULT NULL COMMENT '佣金单位：%、元',
  `settle_type` tinyint(4) NOT NULL DEFAULT '0' COMMENT '直推结算类型 0-放款结算 1-授信结算 2-授信放款结算',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户自定义产品佣金配置表';

CREATE TABLE `custom_promotion` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(11) NOT NULL DEFAULT '0' COMMENT '用户id',
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `link_type` smallint(2) NOT NULL DEFAULT '0' COMMENT '链接类型：1-单独链接，2-公用i代链接',
  `link` varchar(800) NOT NULL DEFAULT '' COMMENT '链接',
  `link_mark` varchar(255) NOT NULL DEFAULT '' COMMENT '链接标识',
  `is_sensitive` smallint(2) NOT NULL DEFAULT '0' COMMENT '是否有脱敏数据：1-有，2-无',
  `commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '返佣价格(单位为分 或 万分比),',
  `money_unit` varchar(5) NOT NULL DEFAULT '' COMMENT '佣金单位：%、元',
  `status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '启用状态:1-启用，2-停用',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `enable_link` tinyint(2) NOT NULL DEFAULT '0' COMMENT '是否开启直达链接0否1是',
  `credit_direct_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '授信直推佣金 精确到分',
  `credit_unit` varchar(10) NOT NULL DEFAULT '' COMMENT '授信单位（%，元）',
  `sys_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '后台操作者id',
  PRIMARY KEY (`id`),
  KEY `idx_user_id_product_id` (`user_id`,`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=23378 DEFAULT CHARSET=utf8 COMMENT='定制推广表';

CREATE TABLE `data_package` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '资料包 id',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '资料包类型： 1-课程 2-鲸圈 3-项目',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '对应业务ID',
  `user_id` bigint(20) unsigned NOT NULL COMMENT '用户ID（运营后台人员随机取）',
  `data_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '资料名称',
  `data_type` varchar(10) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '资料类型 1-PDF 2-DOC 3-EXCEL 4-PPT 5-链接',
  `data_url` varchar(500) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '资料链接',
  `base_read_num` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '初始看人数',
  `desc` varchar(260) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '资料描述',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=969 DEFAULT CHARSET=utf8mb4 COMMENT='资料包';

CREATE TABLE `data_points_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '埋点数据表主键',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '数据埋点类型 1-按钮类型 2-页面类型',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `module_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '模块类型 1-首页 2-推项目 3-鲸学院 4-工作台 5-注册/登录',
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点位置名称',
  `key` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点关键点key',
  `key_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '埋点关键点key 对应的枚举ID',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '业务ID参数',
  `ip` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT 'ip地址',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '来源渠道 1-安卓、2-IOS 3- h5',
  `month` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '精确到月份',
  `day` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '精确到天',
  `version` varchar(64) NOT NULL DEFAULT '' COMMENT '系统版本号',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_key` (`key`) USING BTREE,
  KEY `idx_biz_id` (`biz_id`) USING BTREE,
  KEY `idx_biz_id_key_id` (`key_id`,`biz_id`) USING BTREE,
  KEY `idx_add_time` (`add_time`) USING BTREE,
  KEY `idx_date` (`channel`,`month`,`day`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数据埋点表';

CREATE TABLE `data_points_log_2023` (
  `id` bigint(20) unsigned NOT NULL COMMENT '埋点数据表主键',
  `user_id` bigint(16) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `key_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '埋点关键点key 对应的枚举ID',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '来源渠道 1-安卓、2-IOS 3- h5',
  `month` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '精确到月份',
  `day` char(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '精确到天',
  `hours` char(5) NOT NULL DEFAULT '' COMMENT '小时',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_biz_id_key_id` (`key_id`) USING BTREE,
  KEY `idx_month` (`month`,`user_id`,`channel`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING HASH,
  KEY `idx_day` (`day`) USING BTREE,
  KEY `idx_user_id_day` (`user_id`,`day`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数据埋点表';

CREATE TABLE `data_points_log_2024` (
  `id` bigint(20) unsigned NOT NULL COMMENT '埋点数据表主键',
  `user_id` bigint(16) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `key_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '埋点关键点key 对应的枚举ID',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '来源渠道 1-安卓、2-IOS 3- h5',
  `month` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '精确到月份',
  `day` char(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '精确到天',
  `hours` char(5) NOT NULL DEFAULT '' COMMENT '小时',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_biz_id_key_id` (`key_id`) USING BTREE,
  KEY `idx_month` (`month`,`user_id`,`channel`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING HASH,
  KEY `idx_day` (`day`) USING BTREE,
  KEY `idx_user_id_day` (`user_id`,`day`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数据埋点表';

CREATE TABLE `data_points_log_2025` (
  `id` bigint(20) unsigned NOT NULL COMMENT '埋点数据表主键',
  `user_id` bigint(16) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `key_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '埋点关键点key 对应的枚举ID',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '来源渠道 1-安卓、2-IOS 3- h5',
  `month` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '精确到月份',
  `day` char(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '精确到天',
  `hours` char(5) NOT NULL DEFAULT '' COMMENT '小时',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_biz_id_key_id` (`key_id`) USING BTREE,
  KEY `idx_month` (`month`,`user_id`,`channel`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING HASH,
  KEY `idx_day` (`day`) USING BTREE,
  KEY `idx_user_id_day` (`user_id`,`day`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数据埋点表';

CREATE TABLE `data_points_log_2026` (
  `id` bigint(20) unsigned NOT NULL COMMENT '埋点数据表主键',
  `user_id` bigint(16) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `key_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '埋点关键点key 对应的枚举ID',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '来源渠道 1-安卓、2-IOS 3- h5',
  `month` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '精确到月份',
  `day` char(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '精确到天',
  `hours` char(5) NOT NULL DEFAULT '' COMMENT '小时',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_biz_id_key_id` (`key_id`) USING BTREE,
  KEY `idx_month` (`month`,`user_id`,`channel`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING HASH,
  KEY `idx_day` (`day`) USING BTREE,
  KEY `idx_user_id_day` (`user_id`,`day`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数据埋点表';

CREATE TABLE `data_point_key` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `key_id` int(11) NOT NULL DEFAULT '0' COMMENT '后期设计的，需要此字段',
  `module_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '模块类型 1-首页 2-推项目 3-鲸学院 4-工作台 5-注册/登录',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '数据埋点类型 1-按钮类型 2-页面类型',
  `key_name` varchar(255) NOT NULL DEFAULT '' COMMENT 'key名称',
  `key` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点关键点key',
  `group` tinyint(3) NOT NULL DEFAULT '0' COMMENT '是否是组合key 0-默认简单key 1-组合key\r\n组合key，意味着在同一个key下面，bizId不同',
  `group_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '组id，设置为该组的keyId',
  `group_tab` tinyint(5) unsigned NOT NULL DEFAULT '0' COMMENT '组中数据需要查询的表 0-默认查询type_icon 1-查询product-classify表',
  `platform` tinyint(5) unsigned NOT NULL DEFAULT '0' COMMENT '平台类型 0-默认蓝鲸纪 1-水母报告 2-官网',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_key` (`key`) USING BTREE,
  KEY `idx_key_id` (`key_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=329 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='埋点key管理表';

CREATE TABLE `data_point_rate_report` (
  `id` bigint(11) unsigned NOT NULL AUTO_INCREMENT,
  `key_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '埋点关键点key 对应的枚举ID',
  `pv` int(20) NOT NULL DEFAULT '0' COMMENT '页面统计数',
  `month` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '精确到月份 yyyy-MM',
  `day` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '精确到天 yyyy-MM-dd',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_key` (`key_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='埋点数据-高频-pv排行';

CREATE TABLE `data_point_rate_sort` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `pv` int(20) NOT NULL DEFAULT '0' COMMENT '页面统计数',
  `uv` int(20) NOT NULL DEFAULT '0' COMMENT '人数统计数',
  `key_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '埋点关键点key 对应的枚举ID',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=600 DEFAULT CHARSET=utf8mb4 COMMENT='数据埋点-统计高低频排行';

CREATE TABLE `data_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `data_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=178 DEFAULT CHARSET=utf8mb4 COMMENT='查询限制用户临时表（勿动）';

CREATE TABLE `date_day` (
  `day` varchar(255) NOT NULL DEFAULT '',
  `month` char(7) NOT NULL DEFAULT '' COMMENT '年月',
  PRIMARY KEY (`day`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='天数表';

CREATE TABLE `date_hours` (
  `hours` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`hours`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='时间表';

CREATE TABLE `date_month` (
  `month` char(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '月份日期主键',
  `year` char(4) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '年',
  PRIMARY KEY (`month`) USING BTREE,
  KEY `idx_year` (`year`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC COMMENT='月份表';

CREATE TABLE `date_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `state` tinyint(1) NOT NULL DEFAULT '1',
  `time` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ind_time` (`time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3459 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `demo` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=55174650 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `demo01` (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `company_name` varchar(255) DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=188 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `dict_info` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `type_id` bigint(20) NOT NULL COMMENT '类型ID',
  `parent_id` bigint(20) DEFAULT NULL COMMENT '父ID',
  `name` varchar(255) NOT NULL COMMENT '名称',
  `code` varchar(255) DEFAULT NULL COMMENT '编码',
  `value` varchar(255) DEFAULT NULL COMMENT '值',
  `order_num` int(11) DEFAULT '0' COMMENT '排序',
  `enable` tinyint(4) DEFAULT '1' COMMENT '状态',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `type_color` varchar(255) DEFAULT 'info' COMMENT '样式',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COMMENT='字典信息';

CREATE TABLE `dict_type` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `name` varchar(255) NOT NULL COMMENT '名称',
  `key` varchar(255) NOT NULL COMMENT '标识',
  PRIMARY KEY (`id`),
  UNIQUE KEY `auto_idx_dict_type_key` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COMMENT='字典类型';

CREATE TABLE `domain_config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `domain` varchar(100) NOT NULL DEFAULT '' COMMENT '域名',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '域名类型 1-生成短链使用',
  `desc` varchar(100) NOT NULL DEFAULT '' COMMENT '域名描述信息',
  `remark` varchar(200) NOT NULL DEFAULT '' COMMENT '备注信息',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`domain`,`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `dynamic_collection_user` (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '代理ID',
  `type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户来源系统： 1-蓝鲸纪 2-蓝海云 3-官网',
  `source` smallint(5) unsigned DEFAULT '0' COMMENT '采集来源：0-微风企 1-百望 2-数宜信',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id_type_source` (`user_id`,`type`,`source`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='动态采集用户配置';

CREATE TABLE `enterprise_info` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `enterprise_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT ' 企业类型（如：央企、国企等）',
  `enterprise_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '企业名称',
  `created_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_enterprise_name` (`enterprise_type`) USING BTREE,
  KEY `idx_enterprise_type` (`enterprise_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1420 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='国央企企业信息表';

CREATE TABLE `enterprise_list` (
  `request_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `enterprise_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `enterprise_code` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `record_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL COMMENT '申请的贷款产品编号',
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '申请的贷款产品名称',
  `admit_approve_flag` tinyint(4) DEFAULT NULL COMMENT '是否准入审批通过：0-否，1-是',
  `admit_approve_amount` decimal(18,4) DEFAULT NULL COMMENT '准入审批额度',
  `actual_loan_amount` decimal(18,4) DEFAULT NULL COMMENT '实际用款额度',
  `apply_status_desc` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '申请状态描述',
  `err` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '错误信息',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `biz_occur_time` datetime DEFAULT NULL COMMENT '实际业务发生时间',
  `add_time` datetime DEFAULT NULL COMMENT '数据导入到Doris到表的日期',
  `update_time` datetime DEFAULT NULL COMMENT '数据更新日期',
  KEY `idx_enterprise_list_code` (`enterprise_code`),
  KEY `idx_enterprise_list_request_idcode` (`request_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='历史企业跑批表';

CREATE TABLE `enterprise_loan_inquiry_black` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='渠道进件查询黑名单配置表';

CREATE TABLE `enterprise_loan_inquiry_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `search_type` char(2) NOT NULL DEFAULT '' COMMENT '查询类型：1-手机号 2-企业名称',
  `search_content` varchar(200) NOT NULL DEFAULT '' COMMENT '查询内容',
  `remark` varchar(64) NOT NULL DEFAULT '' COMMENT '备注',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14546 DEFAULT CHARSET=utf8mb4 COMMENT='渠道进件查询日志记录表';

CREATE TABLE `ent_auth` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `share_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '经纪人',
  `company_name` varchar(60) NOT NULL DEFAULT '' COMMENT '公司名称',
  `tax_no` varchar(50) NOT NULL DEFAULT '' COMMENT '税号',
  `balance_scale` varchar(20) NOT NULL DEFAULT '' COMMENT '结算规模',
  `member_scale` varchar(20) NOT NULL DEFAULT '' COMMENT '人员规模',
  `person` varchar(50) NOT NULL DEFAULT '' COMMENT '联系人',
  `phone` varchar(11) NOT NULL DEFAULT '' COMMENT '联系人手机号',
  `province` varchar(50) NOT NULL DEFAULT '' COMMENT '省',
  `city` varchar(50) NOT NULL DEFAULT '' COMMENT '市',
  `address` varchar(255) NOT NULL DEFAULT '' COMMENT '企业详细地址',
  `coordinate` varchar(128) NOT NULL DEFAULT '' COMMENT '公司坐标',
  `source` tinyint(3) NOT NULL DEFAULT '1' COMMENT '来源 1-后台添加2-企业认证',
  `sys_id` int(20) NOT NULL DEFAULT '0' COMMENT '添加人',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_company_name` (`company_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=527 DEFAULT CHARSET=utf8mb4 COMMENT='企业认证';

CREATE TABLE `ent_search_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `company_name` varchar(60) NOT NULL DEFAULT '' COMMENT '公司名称',
  `address` varchar(255) NOT NULL DEFAULT '' COMMENT '地址',
  `coordinate` varchar(125) NOT NULL DEFAULT '' COMMENT '坐标',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_company_name` (`company_name`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=106 DEFAULT CHARSET=utf8mb4 COMMENT='企业可视化搜索记录';

CREATE TABLE `err_input` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL DEFAULT '0',
  `company_name` varchar(255) DEFAULT NULL,
  `err` varchar(255) DEFAULT NULL,
  `type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '1-风控2-准入',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=369 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `excel_import_log_del` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `batch_number` varchar(15) NOT NULL COMMENT '批次号',
  `user_id` int(11) NOT NULL COMMENT '代理的id',
  `daili_id` int(11) NOT NULL COMMENT '产品ID',
  `phone` char(11) DEFAULT NULL COMMENT '代理手机号',
  `name` varchar(30) DEFAULT NULL COMMENT '代理姓名',
  `rid` int(11) NOT NULL DEFAULT '0' COMMENT 'reg_log主键id',
  `money` float(8,2) NOT NULL COMMENT '发放金额',
  `date` char(11) NOT NULL COMMENT '发放哪个月的工资',
  `time` char(8) DEFAULT NULL COMMENT '玖富工资发放日期',
  `create_time` int(11) DEFAULT NULL COMMENT '批次发放时间',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '工资发放状态 0-未发放 1-已发放',
  `loan_money` float(10,2) NOT NULL DEFAULT '0.00' COMMENT '放款金额',
  `custom_money` float(8,2) NOT NULL DEFAULT '0.00' COMMENT 'C端用户价格',
  `electricityOrderId` int(11) DEFAULT '0' COMMENT '电商订单id',
  `code` smallint(1) NOT NULL DEFAULT '0' COMMENT '0：正常  1：存疑数据',
  `type` smallint(1) NOT NULL DEFAULT '1' COMMENT '类型，1工资，非1 活动类型id',
  `source` smallint(1) NOT NULL DEFAULT '1' COMMENT '来源,1工资匹配，2异常工资，3其它',
  PRIMARY KEY (`id`),
  KEY `idx_batch_number` (`batch_number`) USING BTREE,
  KEY `idx_rid` (`rid`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='工资发放批次表';

CREATE TABLE `export_config` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `count` int(10) NOT NULL DEFAULT '0' COMMENT '设置导出数量',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-不启用',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COMMENT='导出约束表';

CREATE TABLE `external_channel_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `code` varchar(32) NOT NULL DEFAULT '' COMMENT '用户身份标识',
  `key` varchar(64) NOT NULL DEFAULT '' COMMENT '加密字符串和user_id映射关系 https://gather.51idai.com/v6/breezeOutside/',
  `route` varchar(64) NOT NULL DEFAULT '' COMMENT '对路由地址进行控制',
  `domain_name` varchar(64) NOT NULL DEFAULT '' COMMENT '域名',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `hide_status` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '是否隐藏产品匹配 1-是 0-否',
  `search_status` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '公司列表搜索是否隐藏 1-是 0-否',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_key` (`key`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COMMENT='外部大渠道部分页面进行免登录配置表';

CREATE TABLE `external_interface` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `url` varchar(255) NOT NULL DEFAULT '' COMMENT '接口',
  `url_name` varchar(128) NOT NULL DEFAULT '' COMMENT '接口名称',
  `source` varchar(128) NOT NULL DEFAULT '' COMMENT '来源',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COMMENT='外部接口';

CREATE TABLE `external_interface_request_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `external_interface_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '接口id',
  `request_param` text COMMENT '请求参数',
  `request_body` text COMMENT '请求体',
  `response_result` longtext COMMENT '响应结果',
  `request_ip` varchar(32) NOT NULL DEFAULT '' COMMENT '请求IP',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `request_status` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '访问状态（1-成功 0-失败）',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_external_interface_id` (`external_interface_id`,`request_status`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2821498 DEFAULT CHARSET=utf8mb4 COMMENT='外部接口调用记录';

CREATE TABLE `finance_bill_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL COMMENT '用户id',
  `user_name` varchar(50) NOT NULL DEFAULT '' COMMENT '用户名称',
  `phone` char(11) NOT NULL DEFAULT '' COMMENT '手机号',
  `withdraw_category` tinyint(3) NOT NULL DEFAULT '0' COMMENT '提现主体类目 ：1-财金主体 2-小融主体 3-微云智创主体',
  `duties` varchar(32) NOT NULL DEFAULT '' COMMENT '职务',
  `dep` varchar(32) NOT NULL DEFAULT '' COMMENT '部门',
  `status` tinyint(3) NOT NULL DEFAULT '1' COMMENT '离职状态1在职0离职',
  `income_time` varchar(11) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '入职时间yyy-MM-dd',
  `leave_time` varchar(11) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '离职时间yyyy-MM-dd',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '删除状态0删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间（提现时间）',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COMMENT='财务管理订单关联主体运营表';

CREATE TABLE `finance_bill_withdraw` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `withdraw_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '提现纪录id(bill 表id)',
  `bill_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '工资id(bill 表id)',
  `withdraw_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '提现金额',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `balance_amount` bigint(20) NOT NULL DEFAULT '0' COMMENT '结算金额',
  `withdraw_category` tinyint(3) NOT NULL DEFAULT '0' COMMENT '提现主体类目 ：1-财金主体 2-小融主体 3-微云智创主体',
  `date` char(7) NOT NULL DEFAULT '' COMMENT '工资所属月份(yyyy-MM)',
  `residue_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '账单结余金额',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `type` smallint(5) NOT NULL DEFAULT '0' COMMENT '账单类型：参考wage_type表 特殊 -1：提现 -2提现对应的扣税',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `remark` varchar(32) NOT NULL DEFAULT '' COMMENT '备注',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间（提现时间）',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `operate_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '跟进运营人员id',
  `operate_user_name` varchar(50) NOT NULL DEFAULT '',
  `balance_type` tinyint(1) NOT NULL DEFAULT '-1' COMMENT '结算类型 1-授信结算 0-放款结算',
  `current_residue` bigint(20) NOT NULL DEFAULT '0' COMMENT '当前余额',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`user_id`,`withdraw_category`,`date`) USING BTREE,
  KEY `idx_bill_id` (`bill_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=85820 DEFAULT CHARSET=utf8mb4 COMMENT='提现与工资关联表';

CREATE TABLE `finance_forecast` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `bill_month` varchar(7) NOT NULL COMMENT '归属账单月份',
  `product_id` bigint(20) NOT NULL COMMENT '产品 ID',
  `product_name` varchar(100) NOT NULL COMMENT '产品名称',
  `settlement_subject_id` bigint(20) NOT NULL COMMENT '结算主体 ID',
  `settlement_subject` varchar(100) NOT NULL COMMENT '结算主体',
  `estimated_supplier_count` int(11) NOT NULL DEFAULT '0' COMMENT '预估供应商数量',
  `estimated_order_count` int(11) NOT NULL DEFAULT '0' COMMENT '预估订单数',
  `estimated_credit_amount` bigint(18) DEFAULT '0' COMMENT '预估授信额度 (分)',
  `estimated_loan_amount` bigint(18) DEFAULT '0' COMMENT '预估放款额度 (分)',
  `estimated_income` bigint(18) DEFAULT '0' COMMENT '预估收入 (分)',
  `estimated_cost` bigint(18) DEFAULT '0' COMMENT '预估成本 (分)',
  `estimated_gross_profit` bigint(18) DEFAULT '0' COMMENT '预估毛利润 (分)',
  `estimated_gross_margin` decimal(10,4) DEFAULT '0.0000' COMMENT '预估毛利率',
  `actual_supplier_count` int(11) NOT NULL DEFAULT '0' COMMENT '实际供应商数量',
  `actual_order_count` int(11) NOT NULL DEFAULT '0' COMMENT '实际订单数',
  `actual_credit_amount` bigint(18) DEFAULT '0' COMMENT '实际授信额度 (分)',
  `actual_loan_amount` bigint(18) DEFAULT '0' COMMENT '实际放款额度 (分)',
  `actual_income` bigint(18) DEFAULT '0' COMMENT '实际收入 (分)',
  `actual_cost` bigint(18) DEFAULT '0' COMMENT '实际成本 (分)',
  `actual_gross_profit` bigint(18) DEFAULT '0' COMMENT '实际毛利润 (分)',
  `actual_gross_margin` decimal(10,4) DEFAULT '0.0000' COMMENT '实际毛利率',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=247 DEFAULT CHARSET=utf8mb4 COMMENT='财务预测';

CREATE TABLE `finance_income_check` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `order_id` bigint(20) DEFAULT NULL COMMENT '订单 ID',
  `order_no` varchar(64) DEFAULT NULL COMMENT '订单编号',
  `share_id` bigint(20) DEFAULT '0' COMMENT '分享人 id',
  `product_id` int(11) NOT NULL DEFAULT '0' COMMENT '产品 id',
  `product_name` varchar(100) DEFAULT NULL COMMENT '产品名称',
  `customer_id` bigint(20) DEFAULT NULL COMMENT '客户 id',
  `customer_info` varchar(255) DEFAULT NULL COMMENT '客户名称',
  `supplier_id` bigint(20) DEFAULT NULL COMMENT '供应商 id',
  `supplier_name` varchar(255) DEFAULT NULL COMMENT '供应商名称',
  `name` varchar(50) NOT NULL COMMENT '申请人姓名',
  `phone` varchar(11) NOT NULL COMMENT '申请人手机号',
  `id_card` varchar(30) NOT NULL COMMENT '身份证号',
  `company_name` varchar(50) NOT NULL COMMENT '企业名称',
  `tax_no` varchar(50) NOT NULL COMMENT '纳税识别号',
  `credit_date` datetime DEFAULT NULL COMMENT '授信日期',
  `loan_date` datetime DEFAULT NULL COMMENT '放款日期',
  `bill_month` varchar(7) NOT NULL COMMENT '归属账单月份',
  `order_credit_amount` bigint(18) DEFAULT '0' COMMENT '订单台账 - 授信额度 (分)',
  `order_loan_amount` bigint(18) DEFAULT '0' COMMENT '订单台账 - 放款额度 (分)',
  `order_incentive_amount` bigint(18) DEFAULT '0' COMMENT '订单台账 - 激励额度 (分)',
  `order_credit_rate` decimal(10,4) DEFAULT '0.0000' COMMENT '订单台账 - 授信费率',
  `order_loan_rate` decimal(10,4) DEFAULT '0.0000' COMMENT '订单台账 - 放款费率',
  `order_incentive_rate` decimal(10,4) DEFAULT '0.0000' COMMENT '订单台账 - 激励费率',
  `order_credit_fee` bigint(18) DEFAULT '0' COMMENT '订单台账 - 授信费用 (分)',
  `order_loan_fee` bigint(18) DEFAULT '0' COMMENT '订单台账 - 放款费用 (分)',
  `order_incentive_fee` bigint(18) DEFAULT '0' COMMENT '订单台账 - 激励费用 (分)',
  `order_deduct_fee` bigint(18) DEFAULT '0' COMMENT '订单台账 - 扣减费用 (分)',
  `order_income_rate_id` bigint(20) DEFAULT NULL COMMENT '订单台账 - 收入费率 ID',
  `order_credit_income_rule` text COMMENT '订单台账 - 授信收入规则',
  `order_loan_income_rule` text COMMENT '订单台账 - 放款收入规则',
  `order_incentive_income_rule` text COMMENT '订单台账 - 激励收入规则',
  `bill_credit_amount` bigint(18) DEFAULT '0' COMMENT '月度账单 - 授信额度 (分)',
  `bill_loan_amount` bigint(18) DEFAULT '0' COMMENT '月度账单 - 放款额度 (分)',
  `bill_incentive_amount` bigint(18) DEFAULT '0' COMMENT '月度账单 - 激励额度 (分)',
  `bill_credit_rate` decimal(10,4) DEFAULT '0.0000' COMMENT '月度账单 - 授信费率',
  `bill_loan_rate` decimal(10,4) DEFAULT '0.0000' COMMENT '月度账单 - 放款费率',
  `bill_incentive_rate` decimal(10,4) DEFAULT '0.0000' COMMENT '月度账单 - 激励费率',
  `bill_credit_fee` bigint(18) DEFAULT '0' COMMENT '月度账单 - 授信费用 (分)',
  `bill_loan_fee` bigint(18) DEFAULT '0' COMMENT '月度账单 - 放款费用 (分)',
  `bill_incentive_fee` bigint(18) DEFAULT '0' COMMENT '月度账单 - 激励费用 (分)',
  `bill_deduct_fee` bigint(18) DEFAULT '0' COMMENT '月度账单 - 扣减费用 (分)',
  `check_result` varchar(32) DEFAULT NULL COMMENT '核对结果',
  `check_description` text COMMENT '核对说明',
  `import_log_id` bigint(20) DEFAULT NULL COMMENT '导入记录ID',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29081 DEFAULT CHARSET=utf8mb4 COMMENT='收入核对';

CREATE TABLE `finance_income_check_adjust_record` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `check_id` bigint(20) NOT NULL COMMENT '收入核对 ID',
  `order_id` bigint(20) DEFAULT NULL COMMENT '订单 ID',
  `order_no` varchar(64) DEFAULT NULL COMMENT '订单编号',
  `product_id` int(11) DEFAULT '0' COMMENT '产品 id',
  `product_name` varchar(100) DEFAULT NULL COMMENT '产品名称',
  `bill_month` varchar(7) NOT NULL COMMENT '归属账单月份',
  `pre_order_credit_amount` bigint(18) DEFAULT '0' COMMENT '订单台账 - 授信额度 (分)',
  `pre_order_loan_amount` bigint(18) DEFAULT '0' COMMENT '订单台账 - 放款额度 (分)',
  `pre_order_incentive_amount` bigint(18) DEFAULT '0' COMMENT '订单台账 - 激励额度 (分)',
  `pre_order_credit_rate` decimal(10,4) DEFAULT '0.0000' COMMENT '订单台账 - 授信费率',
  `pre_order_loan_rate` decimal(10,4) DEFAULT '0.0000' COMMENT '订单台账 - 放款费率',
  `pre_order_incentive_rate` decimal(10,4) DEFAULT '0.0000' COMMENT '订单台账 - 激励费率',
  `pre_order_credit_fee` bigint(18) DEFAULT '0' COMMENT '订单台账 - 授信费用 (分)',
  `pre_order_loan_fee` bigint(18) DEFAULT '0' COMMENT '订单台账 - 放款费用 (分)',
  `pre_order_incentive_fee` bigint(18) DEFAULT '0' COMMENT '订单台账 - 激励费用 (分)',
  `pre_order_deduct_fee` bigint(18) DEFAULT '0' COMMENT '订单台账 - 扣减费用 (分)',
  `pre_order_income_rate_id` bigint(20) DEFAULT NULL COMMENT '订单台账 - 收入费率 ID',
  `pre_order_credit_income_rule` text COMMENT '订单台账 - 授信收入规则',
  `pre_order_loan_income_rule` text COMMENT '订单台账 - 放款收入规则',
  `pre_order_incentive_income_rule` text COMMENT '订单台账 - 激励收入规则',
  `new_order_credit_amount` bigint(18) DEFAULT '0' COMMENT '月度账单 - 授信额度 (分)',
  `new_order_loan_amount` bigint(18) DEFAULT '0' COMMENT '月度账单 - 放款额度 (分)',
  `new_order_incentive_amount` bigint(18) DEFAULT '0' COMMENT '月度账单 - 激励额度 (分)',
  `new_order_credit_rate` decimal(10,4) DEFAULT '0.0000' COMMENT '月度账单 - 授信费率',
  `new_order_loan_rate` decimal(10,4) DEFAULT '0.0000' COMMENT '月度账单 - 放款费率',
  `new_order_incentive_rate` decimal(10,4) DEFAULT '0.0000' COMMENT '月度账单 - 激励费率',
  `new_order_credit_fee` bigint(18) DEFAULT '0' COMMENT '月度账单 - 授信费用 (分)',
  `new_order_loan_fee` bigint(18) DEFAULT '0' COMMENT '月度账单 - 放款费用 (分)',
  `new_order_incentive_fee` bigint(18) DEFAULT '0' COMMENT '月度账单 - 激励费用 (分)',
  `new_order_deduct_fee` bigint(18) DEFAULT '0' COMMENT '月度账单 - 扣减费用 (分)',
  `check_result` varchar(32) DEFAULT 'PENDING' COMMENT '核对结果',
  `check_description` text COMMENT '核对说明',
  `adjust_description` text,
  `is_delete` bit(1) DEFAULT b'0' COMMENT '逻辑删除字段',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=129 DEFAULT CHARSET=utf8mb4 COMMENT='收入核对调整记录';

CREATE TABLE `finance_income_rate` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `product_id` bigint(20) NOT NULL COMMENT '产品 ID',
  `product_name` varchar(100) DEFAULT NULL COMMENT '产品名称',
  `company_id` varchar(255) DEFAULT NULL COMMENT '企业 ID',
  `company_name` varchar(50) DEFAULT NULL COMMENT '企业名称',
  `tax_no` varchar(50) DEFAULT NULL COMMENT '纳税识别号',
  `customer_subject_id` bigint(20) DEFAULT NULL COMMENT '客户主体ID',
  `institution_type` varchar(50) DEFAULT NULL COMMENT '机构类型',
  `settlement_subject` bigint(20) DEFAULT NULL COMMENT '结算主体 ID',
  `settlement_subject_name` varchar(100) DEFAULT NULL COMMENT '结算主体',
  `credit_income_rule` text COMMENT '授信收入规则',
  `loan_income_rule` text COMMENT '放款收入规则',
  `incentive_income_rule` text COMMENT '激励收入规则',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COMMENT='收入费率';

CREATE TABLE `finance_invoicing_target` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `date` varchar(20) NOT NULL DEFAULT '' COMMENT '日期',
  `target_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '目标金额',
  `reality_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '实际金额',
  `type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '1-小融 2-微云智创',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COMMENT='财务系统开票目标';

CREATE TABLE `finance_metric` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `name` varchar(100) NOT NULL COMMENT '名称',
  `type` varchar(32) NOT NULL COMMENT '类型',
  `calculation_logic` text COMMENT '计算逻辑',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COMMENT='财务指标';

CREATE TABLE `finance_personnel_management` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '1-小融 2-微云智创',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`,`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=668 DEFAULT CHARSET=utf8mb4 COMMENT='财务系统人员管理';

CREATE TABLE `financial_org` (
  `id` bigint(10) NOT NULL AUTO_INCREMENT,
  `org_name` varchar(50) NOT NULL DEFAULT '' COMMENT '机构名称',
  `logo` varchar(500) NOT NULL DEFAULT '' COMMENT 'logo',
  `state` smallint(5) NOT NULL DEFAULT '1' COMMENT '状态：1-启用 0-删除',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=119 DEFAULT CHARSET=utf8mb4 COMMENT='金融机构';

CREATE TABLE `first_input` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0',
  `operate` varchar(20) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1667 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `float_screen` (
  `id` tinyint(3) NOT NULL AUTO_INCREMENT COMMENT '悬浮窗id',
  `icon` varchar(500) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '悬浮窗链接',
  `biz_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '课程、活动、项目的id',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '悬浮窗类型 1-网站链接2-项目3-课程4-vip权益5-活动',
  `land_url` varchar(500) NOT NULL DEFAULT '' COMMENT '跳转 url',
  `scheme` varchar(500) NOT NULL DEFAULT '' COMMENT 'app 跳转 scheme',
  `need_login` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否需要登录 1-登录 0-无需登录',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-关闭',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COMMENT='悬浮窗配置';

CREATE TABLE `fm_order_push` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `custName` varchar(50) DEFAULT NULL COMMENT '客户姓名',
  `cust_no` varchar(50) DEFAULT NULL COMMENT '客户身份证号码',
  `enterpriseIdCardNo` varchar(20) DEFAULT NULL COMMENT '纳税识别号',
  `enterpriseName` varchar(256) DEFAULT NULL COMMENT '公司名称',
  `is_credit_applied` varchar(20) DEFAULT NULL COMMENT '客户是否申请',
  `apply_date` varchar(32) DEFAULT NULL COMMENT '授信申请日期',
  `status_desc` varchar(16) DEFAULT NULL COMMENT '状态描述',
  `status` varchar(32) DEFAULT NULL COMMENT 'S:成功，P:人工审核中，F:失败,R：拒绝，Z:增强效验，N:非本渠道客户',
  `credit_date` varchar(32) DEFAULT NULL COMMENT '授信开始时间',
  `credit_end_date` varchar(32) DEFAULT NULL COMMENT '授信结束时间',
  `credit_line` decimal(16,2) DEFAULT NULL COMMENT '授信额度（单位元）',
  `credit_balance` decimal(16,2) DEFAULT NULL COMMENT '放款金额（单位元）',
  `credit_rate` varchar(16) DEFAULT NULL COMMENT '利率',
  `msg` varchar(300) DEFAULT NULL COMMENT '错误原因',
  `driver_name` varchar(20) DEFAULT NULL COMMENT '渠道号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `business_code` varchar(16) NOT NULL COMMENT '所属产品FSD-FYD:富页贷，FSD-HCD：好彩贷，11406058：富税贷',
  `credit_apply_id` varchar(32) NOT NULL COMMENT '授信唯一标识',
  `is_tax_auth` varchar(20) NOT NULL DEFAULT '' COMMENT '是否税务数据授权',
  `loan_apply_date` varchar(25) NOT NULL DEFAULT '' COMMENT '用信申请日期',
  `start_date` varchar(12) NOT NULL DEFAULT '' COMMENT '借款开始时间',
  `end_date` varchar(12) NOT NULL DEFAULT '' COMMENT '借款结束日期',
  `loan_id` varchar(32) NOT NULL DEFAULT '' COMMENT '唯一借款标识',
  `period` varchar(2) NOT NULL DEFAULT '' COMMENT '期数',
  `loan_date` varchar(12) NOT NULL DEFAULT '' COMMENT '放款时间',
  `platform_cust_id` varchar(32) NOT NULL DEFAULT '' COMMENT '接入方平台会员编号',
  `repay_way` varchar(32) DEFAULT NULL COMMENT '还款方式',
  `verify_time` datetime DEFAULT NULL,
  `loan_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ind_normal` (`enterpriseName`,`business_code`,`credit_apply_id`) USING BTREE,
  KEY `idx_bu` (`business_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=210428 DEFAULT CHARSET=utf8mb4 COMMENT='富民推送记录表';

CREATE TABLE `follow_up_product` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `prov` varchar(32) NOT NULL DEFAULT '' COMMENT '省',
  `city` varchar(32) NOT NULL DEFAULT '' COMMENT '市',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='产品跟进配置产品';

CREATE TABLE `foreign_interface_name` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `url` varchar(255) NOT NULL DEFAULT '' COMMENT '接口',
  `url_name` varchar(128) NOT NULL DEFAULT '' COMMENT '接口名称',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `channel_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '渠道id',
  `limit_num` bigint(20) NOT NULL DEFAULT '0' COMMENT '限制数量',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `warn_num` bigint(20) NOT NULL DEFAULT '0' COMMENT '预警数量',
  `pay_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '支付时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COMMENT='对外API接口表';

CREATE TABLE `foreign_interface_request_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `interface_id` bigint(50) NOT NULL DEFAULT '0' COMMENT '接口id',
  `channel_id` bigint(20) NOT NULL COMMENT '渠道id',
  `request_param` text COMMENT '请求参数',
  `request_body` text COMMENT '请求体',
  `response_result` text COMMENT '响应结果',
  `request_ip` varchar(32) NOT NULL DEFAULT '' COMMENT '请求IP',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `request_status` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '访问状态（1-成功 0-失败）',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_channel_interface` (`interface_id`,`channel_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1752 DEFAULT CHARSET=utf8mb4 COMMENT='对外API访问日志表';

CREATE TABLE `foreign_invoice_auth_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `company_name` varchar(150) NOT NULL DEFAULT '' COMMENT '公司名称',
  `tax_no` varchar(100) NOT NULL DEFAULT '' COMMENT '税号',
  `legal_name` varchar(100) NOT NULL DEFAULT '' COMMENT '法人名称',
  `legal_id_card` varchar(20) NOT NULL DEFAULT '' COMMENT '法人身份证',
  `protocol_tick_time` varchar(30) NOT NULL DEFAULT '' COMMENT '协议勾选时间',
  `protocol_no` varchar(20) NOT NULL DEFAULT '' COMMENT '协议号',
  `auth_url` varchar(1000) NOT NULL DEFAULT '' COMMENT '授权链接',
  `status` tinyint(5) NOT NULL DEFAULT '0' COMMENT '状态：1-获取授权链接成功 2- 登录成功 3- 登录失败 4- 采集成功 5-采集失败 6- 采集无数据 7-数据处理完成',
  `request_id` varchar(100) NOT NULL DEFAULT '' COMMENT '请求标识',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=437 DEFAULT CHARSET=utf8mb4 COMMENT='渠道采集授权记录';

CREATE TABLE `foreign_push_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `type` varchar(16) NOT NULL DEFAULT '' COMMENT 'PRODUCT_STATUS：产品状态变更推送ORDER_STATUS：订单状态变更推送',
  `push_content` varchar(255) NOT NULL DEFAULT '' COMMENT '推送内容',
  `push_result` text COMMENT '推送结果',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '添加时间',
  `foreign_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '所属渠道id',
  `biz_id` bigint(20) unsigned NOT NULL COMMENT '订单id或者产品id',
  `res` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0:成功1:失败',
  `status` bigint(20) unsigned NOT NULL COMMENT '产品或订单状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=54934 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `foreign_speical_user` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '对接渠道名称',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '渠道用户ID',
  `app_key` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '分配给渠道的密钥',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `product_push` varchar(500) NOT NULL DEFAULT '' COMMENT '产品官方信息分推送地址（对接渠道提供）',
  `white_list` varchar(850) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '添加白名单IP，多个用逗号分隔',
  `product_id` bigint(20) NOT NULL,
  `queue_code` text NOT NULL COMMENT '渠道码',
  `limit` int(8) NOT NULL DEFAULT '0' COMMENT '请求间隔毫秒',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='对外渠道对接信息表';

CREATE TABLE `foreign_sub_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '对应蓝鲸纪用户id',
  `sub_code` varchar(20) NOT NULL DEFAULT '' COMMENT '子渠道编码',
  `real_name` varchar(50) NOT NULL DEFAULT '' COMMENT '子渠道名称',
  `phone` varchar(12) NOT NULL DEFAULT '' COMMENT '子渠道手机号',
  `state` tinyint(3) NOT NULL DEFAULT '1',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_user_id_sub_code_state` (`user_id`,`sub_code`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COMMENT='外部渠道的子用户';

CREATE TABLE `foreign_user` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '对接渠道名称',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '渠道用户ID',
  `app_key` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '分配给渠道的密钥',
  `order_push` varchar(500) NOT NULL DEFAULT '' COMMENT '订单状态推送地址（对接渠道提供）',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `product_push` varchar(500) NOT NULL DEFAULT '' COMMENT '产品上下架状态推送地址（对接渠道提供）',
  `white_list` varchar(256) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '添加白名单IP，多个用逗号分隔',
  `common_push_url` varchar(500) NOT NULL COMMENT '公共推送地址',
  `result_domain` varchar(255) NOT NULL DEFAULT '' COMMENT '页面输出-域名配置',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COMMENT='对外渠道对接信息表';

CREATE TABLE `foreign_user_invoice_product_skip` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '对外对接渠道用户id',
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `remark` varchar(255) DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`user_id`,`product_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COMMENT='对外渠道跳过发票贷产品挡板配置';

CREATE TABLE `four_factors_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '姓名',
  `mobile` varchar(19) NOT NULL DEFAULT '' COMMENT '手机号',
  `id_card` varchar(18) NOT NULL DEFAULT '' COMMENT '身份证号',
  `account_no` varchar(19) NOT NULL DEFAULT '' COMMENT '银行卡号',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_name` (`name`,`mobile`,`id_card`,`account_no`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=20456 DEFAULT CHARSET=utf8mb4 COMMENT='四要素信息表';

CREATE TABLE `front_common_config` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `key` varchar(255) NOT NULL,
  `value` varchar(10000) NOT NULL,
  `des` varchar(255) NOT NULL COMMENT '描述字段',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COMMENT='前端公共配置类';

CREATE TABLE `fuming_order_callback` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `apply_id` varchar(32) NOT NULL DEFAULT '' COMMENT '申请单号',
  `name` varchar(50) DEFAULT NULL COMMENT '客户姓名',
  `cust_no` varchar(50) DEFAULT NULL COMMENT '客户身份证号码',
  `driver_type` varchar(20) DEFAULT NULL COMMENT '纳税识别号',
  `employer_name` varchar(256) DEFAULT NULL COMMENT '公司名称',
  `is_cust_exist` varchar(20) DEFAULT NULL COMMENT '客户是否存在',
  `apply_date` varchar(32) DEFAULT NULL COMMENT '申请日期',
  `status` varchar(32) DEFAULT NULL COMMENT '审批结果： 00-授信成功 01-授信失败 02-处理中 03-授信额度已失效 09-风控返回人工处理',
  `credit_date` varchar(32) DEFAULT NULL COMMENT '授信开始时间',
  `credit_end_date` varchar(32) DEFAULT NULL COMMENT '授信结束时间',
  `credit_line` double(16,4) DEFAULT NULL COMMENT '授信额度（单位元）',
  `credit_balance` double(16,4) DEFAULT NULL COMMENT '放款金额（单位元）',
  `credit_rate` varchar(16) DEFAULT NULL COMMENT '利率',
  `msg` varchar(300) DEFAULT NULL COMMENT '公司名称',
  `is_transaction` varchar(20) DEFAULT NULL COMMENT '是否进件 Y-存在 N-不存在',
  `driver_name` varchar(20) DEFAULT NULL COMMENT '渠道号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_apply_id` (`apply_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=150373 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `hanhua` (
  `code` varchar(60) NOT NULL DEFAULT '' COMMENT '渠道编码',
  `company_name` varchar(60) NOT NULL DEFAULT '',
  `loan_no` varchar(60) NOT NULL,
  `name` varchar(60) NOT NULL DEFAULT '',
  `amount` varchar(60) NOT NULL DEFAULT '',
  `date` varchar(60) NOT NULL DEFAULT '',
  `loan_amount` varchar(60) NOT NULL DEFAULT '',
  `source` varchar(60) NOT NULL DEFAULT '',
  `order_no` varchar(60) NOT NULL DEFAULT '',
  `target` varchar(60) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `hanhua_user_tmp` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `id_card` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '身份证号',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '分享人id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `hit_rules_user` (
  `id` int(20) unsigned NOT NULL AUTO_INCREMENT,
  `rules_id` int(11) NOT NULL DEFAULT '0' COMMENT '规则id',
  `invoice_num` int(11) NOT NULL DEFAULT '0' COMMENT '用户采集数据量',
  `hit_num` int(20) NOT NULL DEFAULT '0' COMMENT '击中的用户数',
  `rate` varchar(255) NOT NULL DEFAULT '' COMMENT '命中百分比',
  `user_id` int(11) NOT NULL DEFAULT '0' COMMENT '用户id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `rules_type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '规则类型：0-默认预警规则 1-提醒规则',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `ux_uid_rid` (`rules_id`,`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4484062 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='击中规则的用户';

CREATE TABLE `hit_test` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) DEFAULT NULL,
  `company_name` varchar(60) DEFAULT NULL,
  `tax_no` varchar(60) DEFAULT NULL,
  `hit_status` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_productId` (`product_id`) USING BTREE,
  KEY `idx_companyName` (`company_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=54416 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `home_page_activity_icon` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '是否开启活动配置icon 1-是 0-否',
  `activity_icon` varchar(1500) NOT NULL DEFAULT '' COMMENT '配置活动icon,多个用逗号分割',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1-启用 0-删除',
  `sys_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '后台操作用户id',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COMMENT='首页金刚位活动icon配置';

CREATE TABLE `home_page_type_icon_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `type_icon_id` int(11) unsigned NOT NULL COMMENT 'type_icon 主键ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '自定义展示分类 1-已添加 2-未添加（不展示在首页金刚位）',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '排序字段',
  `hot_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否热门：1-是 0-否',
  `new_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否上新：1-是 0-否',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`type_icon_id`,`user_id`,`type`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2213 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `honghao_push_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `content` text NOT NULL COMMENT '回调内容',
  `url` varchar(35) NOT NULL COMMENT '请求url',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '请求时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=91440605 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `huidaozng_order_record` (
  `applicationNum` varchar(35) NOT NULL DEFAULT '0' COMMENT '外部系统订单号（与内部订单号一致）',
  `eventType` varchar(25) NOT NULL DEFAULT '' COMMENT '请求类型',
  `status` varchar(2) NOT NULL DEFAULT '0' COMMENT '0：处理中 1：成功 2：失败',
  `message` varchar(255) NOT NULL DEFAULT '' COMMENT '返回信息，失败时不为空',
  `applyCode` varchar(50) NOT NULL DEFAULT '' COMMENT '申请单号，成功时必传',
  `approvalResult` varchar(20) NOT NULL DEFAULT '' COMMENT '0：审批中 1：通过 2：拒绝 3：终止 4：挂起 5：待资料采集 6：申请中',
  `approvalAmount` varchar(255) NOT NULL DEFAULT '' COMMENT '授信额度，审批通过时必填，单位元，精确到分（保留两位小数）',
  `rateLevel` varchar(20) NOT NULL DEFAULT '' COMMENT '利率档位，审批通过时必填',
  `rejectReason` varchar(300) NOT NULL DEFAULT '' COMMENT '拒绝原因，result = 2时必传。',
  `remark` varchar(50) NOT NULL DEFAULT '' COMMENT '备注，result = 0时，若有值：\r\n    进入审批阶段 需要财税数据授权 财税数据授权完成 资料采集完成\r\n    result = 5时，若有值： 需要采集客户资料',
  `fileCategories` varchar(100) NOT NULL DEFAULT '' COMMENT '资料采集类型，result=5时必传：\r\n    个人征信 流水1 流水2 其他流水 系统台账 房产 现场环境 其他信息 其他征信 申请人身份证 营业执照',
  `loanResult` varchar(2) NOT NULL DEFAULT '' COMMENT '放款结果： 0：待放款 1：放款成功 2：放款失败',
  `disburseCode` varchar(50) NOT NULL DEFAULT '' COMMENT '支用单号，放款结果为放款成功时必填',
  `loanDate` varchar(20) NOT NULL DEFAULT '' COMMENT '放款时间，yyyy-MM-dd',
  `loanAmount` varchar(20) NOT NULL DEFAULT '' COMMENT '放款额，单位元，保留两位小数（精确到分），放款结果为放款成功时必填',
  `period` varchar(5) NOT NULL DEFAULT '' COMMENT '期数，放款结果为放款成功时必填',
  `repayType` varchar(2) NOT NULL DEFAULT '' COMMENT '还款方式，放款结果为放款成功时必填： 0：等额本息 1：先息后本',
  `repayCard` varchar(30) NOT NULL DEFAULT '' COMMENT '还款卡号，脱敏，放款结果为放款成功时必填',
  `repayBank` varchar(60) NOT NULL DEFAULT '' COMMENT '还款银行，放款结果为放款成功时必填',
  `repayPlans` text NOT NULL COMMENT '还款计划 放款成功必填',
  PRIMARY KEY (`applicationNum`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='慧到帐产品通知记录表';

CREATE TABLE `hw_pre_check` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `out_apply_id` varchar(45) NOT NULL DEFAULT '' COMMENT '申请流水号',
  `customer_name` varchar(50) NOT NULL DEFAULT '' COMMENT '客户名称',
  `id_no` varchar(30) NOT NULL DEFAULT '' COMMENT '客户身份证号',
  `company_name` varchar(50) NOT NULL DEFAULT '' COMMENT '公司名称',
  `company_no` varchar(50) NOT NULL DEFAULT '' COMMENT '统一社会信用码',
  `province` varchar(32) NOT NULL DEFAULT '' COMMENT '省',
  `city` varchar(32) NOT NULL DEFAULT '' COMMENT '市',
  `county` varchar(32) NOT NULL DEFAULT '' COMMENT '区',
  `mobile_no` char(11) NOT NULL DEFAULT '',
  `add_detail` varchar(255) NOT NULL DEFAULT '' COMMENT '详细地址',
  `contract_id` varchar(60) NOT NULL DEFAULT '' COMMENT '合同id',
  `contract_no` varchar(60) NOT NULL DEFAULT '' COMMENT '合同编码',
  `contract_name` varchar(60) NOT NULL DEFAULT '' COMMENT '合同名称',
  `contract_file_id` varchar(60) NOT NULL DEFAULT '' COMMENT '生成合同文件ID',
  `check_status` tinyint(3) NOT NULL DEFAULT '2' COMMENT '预审结果 1-成功，2-预审中，4-预审异常，0-预审拒绝',
  `product_code` varchar(50) NOT NULL DEFAULT '' COMMENT '审批通过产品编码数组',
  `status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '状态 1-提交预审 2-预审完成',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=823 DEFAULT CHARSET=utf8mb4 COMMENT='厚沃宝预审';

CREATE TABLE `import_order` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `share_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '分享人id',
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `company_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '企业名称',
  `verify_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '审核金额 单位元',
  `credit_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '放款金额 单位元',
  `commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '放款佣金',
  `money_unit` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '放款佣金单位（%，元）',
  `loan_rebate` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '放款返点',
  `credit_unit` varchar(10) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '授信单位（%，元）',
  `credit_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '授信直推佣金 (精确到分）',
  `credit_rebate` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '授信返点',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '原代理ID',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '原订单id',
  `match_status` smallint(5) NOT NULL DEFAULT '0' COMMENT '匹配状态： 1-失败 2-成功 ',
  `sys_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `err` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '匹配失败原因',
  `tax_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `province` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '省份',
  `city` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '城市',
  `random_remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '贷后跟进订单备注',
  `can_settle` tinyint(1) DEFAULT NULL COMMENT '是否符合结算 ',
  PRIMARY KEY (`id`),
  KEY `idx_sys_id` (`sys_id`) USING BTREE,
  KEY `idx_companyName_productId` (`product_id`,`company_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=95713 DEFAULT CHARSET=utf8mb4 COMMENT='外部订单导入';

CREATE TABLE `import_wage` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `sys_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
  `sys_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL COMMENT '创建人',
  `wage_status` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '状态: 1-已上传 2-已结算',
  `wage_num` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '上传数量',
  `excel_name` varchar(256) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT 'excel文件名称',
  `excel_size` bigint(20) NOT NULL DEFAULT '0' COMMENT 'excel大小',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `product_id` int(10) unsigned NOT NULL COMMENT '产品ID',
  `product_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '产品名称',
  `balance_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '结算类型 1-授信结算 0-放款结算',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `import_wage_detail` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `wage_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '导入型工资id',
  `user_id` bigint(20) NOT NULL COMMENT '代理id',
  `user_name` varchar(32) NOT NULL DEFAULT '' COMMENT '经纪人名称',
  `month_date` varchar(8) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '月份',
  `match_status` smallint(1) NOT NULL DEFAULT '0' COMMENT '匹配状态；1匹配成功，2匹配失败',
  `err` varchar(256) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '匹配失败原因',
  `wage_status` smallint(5) unsigned NOT NULL COMMENT '发放状态；1-已发放，0-未发放',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1表示未删除，0表示已删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `company_name` varchar(256) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '企业名称',
  `name` varchar(256) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `phone` char(12) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `id_card` varchar(32) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '申请人身份证',
  `verify_amount` varchar(32) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '审批金额（元）',
  `credit_amount` varchar(32) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '放款金额（元）',
  `year_rate` varchar(16) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '年化利率',
  `rs_way` varchar(32) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '还款方式',
  `rs_limit` varchar(32) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '还款期限',
  `commission_rate` varchar(32) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '佣金返点',
  `send_amount` varchar(32) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '发放金额（元）',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '匹配关联的订单ID',
  `apply_time` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '申请时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=70 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `inconsistent_order` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `apply_name` varchar(60) NOT NULL DEFAULT '' COMMENT '申请人',
  `company_name` varchar(60) NOT NULL DEFAULT '' COMMENT '企业名称',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '经纪人id',
  `apply_time` timestamp NULL DEFAULT NULL COMMENT '申请时间',
  `order_status` int(10) NOT NULL DEFAULT '0' COMMENT '状态',
  `credit_time` timestamp NULL DEFAULT NULL COMMENT '授信时间',
  `credit_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '授信金额',
  `loan_time` timestamp NULL DEFAULT NULL COMMENT '放款时间',
  `loan_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '放款金额',
  `credit_composition` varchar(20) NOT NULL DEFAULT '' COMMENT '额度构成',
  `type` smallint(5) NOT NULL DEFAULT '0' COMMENT '不更新类型 1-跨月不更新 2-配置订单不更新 3-分享人变更',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1902 DEFAULT CHARSET=utf8mb4 COMMENT='不符合订单更新推送';

CREATE TABLE `industry` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `category` char(1) NOT NULL COMMENT '本门A(农、林、牧、渔业)B(采矿业)C(制造业)D(电力、热力、燃气及水生产和供应业)E(建筑业)F(批发和零售业)G(交通运输、仓储和邮政业)H(住宿和餐饮业)I(信息传输、软件和信息技术服务业)J(金融业)K(房地产业)L(租赁和商务服务业)M(科学研究和技术服务业)N(水利、环境和公共设施管理业)O(居民服务、修理和其他服务业)P(教育)Q(卫生和社会工作)R(文化、体育和娱乐业)S(公共管理、社会保障和社会组织)T(国际组织)',
  `category_desc` varchar(255) DEFAULT NULL COMMENT '分类描述',
  `big_cla` char(2) NOT NULL COMMENT '大类',
  `big_desc` varchar(64) DEFAULT NULL COMMENT '大类描述',
  `middle_cla` char(3) NOT NULL COMMENT '中类',
  `middle_desc` varchar(64) DEFAULT NULL COMMENT '中类描述',
  `micro` char(4) NOT NULL COMMENT '小类',
  `doc` varchar(64) NOT NULL COMMENT '小类描述',
  `desc` varchar(128) DEFAULT NULL COMMENT '说明',
  `all_desc` varchar(255) DEFAULT NULL COMMENT '组合描述',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1773 DEFAULT CHARSET=utf8mb4 COMMENT='行业';

CREATE TABLE `installment` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) NOT NULL COMMENT '产品',
  `user_name` varchar(50) NOT NULL DEFAULT '' COMMENT '用户名称',
  `phone` varchar(50) NOT NULL DEFAULT '' COMMENT '手机号',
  `company_name` varchar(50) NOT NULL COMMENT '企业名称',
  `loan_id` varchar(50) NOT NULL COMMENT '放款借据编号',
  `amount` varchar(50) NOT NULL COMMENT '放款金额',
  `period` int(10) NOT NULL COMMENT '期序',
  `interest_start_date` timestamp NULL DEFAULT NULL COMMENT '起息日',
  `due_date` timestamp NULL DEFAULT NULL COMMENT '到期日(到期还款日)',
  `repaid_time` timestamp NULL DEFAULT NULL COMMENT '还款日期',
  `grace_date` timestamp NULL DEFAULT NULL COMMENT '宽限期',
  `principal` varchar(50) NOT NULL COMMENT '本金',
  `interest` varchar(50) NOT NULL COMMENT '利息',
  `management` varchar(50) NOT NULL COMMENT '管理费',
  `penalty` varchar(50) DEFAULT NULL COMMENT '罚息',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7007 DEFAULT CHARSET=utf8mb4 COMMENT='还款计划';

CREATE TABLE `invoice_collection_blacklist_user` (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '代理ID',
  `type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户来源系统： 1-蓝鲸纪 2-蓝海云 3-官网',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`user_id`,`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='采集黑名单用户表';

CREATE TABLE `invoice_collection_white_user` (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '代理ID',
  `sys_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '操作人员',
  `type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户来源系统： 1-蓝鲸纪 2-蓝海云 3-官网',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`user_id`,`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8mb4 COMMENT='发票采集（假采）白名单表';

CREATE TABLE `invoice_invite_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `id_card` varchar(255) NOT NULL DEFAULT '' COMMENT '用户身份证号',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `share_id` bigint(20) unsigned NOT NULL COMMENT '分享人id',
  `month` char(7) NOT NULL DEFAULT '' COMMENT '所属月份',
  `status` tinyint(3) unsigned NOT NULL COMMENT '是否已经兑换 ：1-是 0-否',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_status_share_id_month` (`share_id`,`month`,`status`) USING BTREE,
  KEY `idx_user` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1438 DEFAULT CHARSET=utf8mb4 COMMENT='采集拉新用户记录表';

CREATE TABLE `invoice_num_push_log` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `rules_type` tinyint(2) NOT NULL DEFAULT '0' COMMENT '2-申请规则 3-进件规则',
  `month` char(7) NOT NULL DEFAULT '' COMMENT '月份字段',
  `type` tinyint(2) unsigned NOT NULL DEFAULT '0' COMMENT '日志记录类型 1-命中规则的推送记录',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_userId_type_state_month` (`user_id`,`rules_type`,`state`,`month`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=542 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `invoice_order_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `order_info` longtext NOT NULL COMMENT '订单信息',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=35768 DEFAULT CHARSET=utf8mb4 COMMENT='发票贷订单更新为成功状态记录表';

CREATE TABLE `invoice_pay_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `month` char(7) NOT NULL DEFAULT '' COMMENT '所属月份',
  `time_start` timestamp NULL DEFAULT NULL COMMENT '按时付费开始时间',
  `time_end` timestamp NULL DEFAULT NULL COMMENT '按时付费结束时间',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '类型：付费拉新类型：1-单笔付费 2-按次付费 （xx次xx元）3-按周付费 4-按月付费 5-单次拉新人数 7-提醒规则达到条件新增兑换次数',
  `count` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '统计次数 ：1-单次/拉新兑换 按次付费（具体解锁次数）',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '业务 id(关联buy_order主键)',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1265 DEFAULT CHARSET=utf8mb4 COMMENT='采集支付拉新兑换记录表';

CREATE TABLE `invoice_pay_rule` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否开启: 1-开启 0-关闭',
  `count` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '按次付费类型 次数数量/单次拉新人数 数量',
  `amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '付费金额（单位分）',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '付费拉新类型：1-单笔付费 2-按次付费 （xx次xx元）3-按周付费 4-按月付费 5-单次拉新人数',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `operate_user_id` int(20) NOT NULL DEFAULT '0' COMMENT '操作用户id',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_type` (`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COMMENT='付费拉新配置表';

CREATE TABLE `invoice_process` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL COMMENT '订单id',
  `month` varchar(10) NOT NULL COMMENT '月份',
  `status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '0:默认:1：处理中2:处理成功3:处理失败4:无需处理',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `api_result` text COMMENT '结果',
  PRIMARY KEY (`id`),
  KEY `ind_order_id_month` (`order_id`,`month`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=258018 DEFAULT CHARSET=utf8mb4 COMMENT='invoice处理记录';

CREATE TABLE `invoice_waring_rules` (
  `id` int(20) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '规则名称',
  `type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '预警类型 1-采集数 2-申请转化 3-进件转化',
  `threshold` int(20) NOT NULL DEFAULT '0' COMMENT '阀值（基数值）',
  `time_type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '时间粒度 1-日 2-周 3-月',
  `rate` varchar(255) NOT NULL DEFAULT '' COMMENT '转化率(%)',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `operate_user_id` int(20) NOT NULL DEFAULT '0' COMMENT '操作用户id',
  `rules_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '规则类型：0-默认预警规则 1-提醒规则',
  `product_num` smallint(3) unsigned NOT NULL DEFAULT '0' COMMENT '准入产品数量',
  `pay_user_switch` tinyint(2) unsigned NOT NULL DEFAULT '0' COMMENT '付费拉新按钮开启（预警规则-采集数生效） 1-开启 0-关闭',
  `collect_source` smallint(5) DEFAULT '-1' COMMENT '采集方式：0-微风企 1-百望 2-数宜信 3-外部-百望 4-外部-办公逸 5-外部-小麒乖乖 6-外部-用友 7-畅捷通',
  `collect_type` varchar(500) NOT NULL DEFAULT '' COMMENT '采集类型：1-渠道采集 2-申请采集 3-认证采集 4-时效采集 5-机构认证采集 6-机构申请采集7-官网申请采集\r\n8-官网认证采集9-付费采集10-对外api采集11-采集工具采集12-专属链接采集 13-京东预筛页面引导采集',
  `collect_switch` tinyint(3) NOT NULL DEFAULT '0' COMMENT '是否自动切换采集方式 1-是 0-否',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `ux_type_timeType` (`type`,`threshold`,`time_type`,`rules_type`) USING BTREE COMMENT '唯一键'
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COMMENT='预警规则表';

CREATE TABLE `ios_tabbar_config` (
  `id` int(20) unsigned NOT NULL AUTO_INCREMENT,
  `version` varchar(255) NOT NULL COMMENT 'iOS版本号',
  `desc` varchar(1000) NOT NULL DEFAULT '' COMMENT 'Tabbar配置信息',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COMMENT='iOS tabbar配置信息，根据版本信息配置不同的tabbar信息';

CREATE TABLE `ip_access_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键Id',
  `ip` varchar(64) DEFAULT NULL COMMENT '访问者IP',
  `api_path` varchar(512) DEFAULT NULL COMMENT '请求接口',
  `user_id` bigint(20) DEFAULT NULL COMMENT '请求用户ID，未登录为空',
  `intercepted` tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否拦截：1是，0否',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `update_time` datetime DEFAULT NULL COMMENT '数据更新时间',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_ip` (`ip`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_add_time` (`add_time`)
) ENGINE=InnoDB AUTO_INCREMENT=2291413 DEFAULT CHARSET=utf8mb4 COMMENT='接口访问记录';

CREATE TABLE `ip_blacklist` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键Id',
  `ip` varchar(64) NOT NULL COMMENT '黑名单IP',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '1有效，0已删除',
  `update_time` datetime DEFAULT NULL COMMENT '数据更新时间',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ip` (`ip`)
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8mb4 COMMENT='IP黑名单';

CREATE TABLE `ip_whitelist` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键Id',
  `ip` varchar(64) NOT NULL COMMENT '白名单IP',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '1有效，0已删除',
  `update_time` datetime DEFAULT NULL COMMENT '数据更新时间',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ip` (`ip`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COMMENT='IP白名单';

CREATE TABLE `jd_invoice_tax_upload_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `company_name` varchar(50) NOT NULL DEFAULT '' COMMENT '企业名称',
  `tax_no` varchar(50) NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '上传状态 1-成功 2-失败',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_tax_no` (`tax_no`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=45200 DEFAULT CHARSET=utf8mb4 COMMENT='京东上传税票数据记录表';

CREATE TABLE `jd_special_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `jqd_balance_order_push` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `orderId` bigint(20) unsigned NOT NULL COMMENT '订单id',
  `productName` varchar(100) NOT NULL COMMENT '产品名称',
  `companyName` varchar(500) NOT NULL DEFAULT '' COMMENT '公司名称',
  `status` varchar(100) NOT NULL DEFAULT '' COMMENT '订单状态',
  `verifyAmount` varchar(30) NOT NULL DEFAULT '0' COMMENT '审批额度',
  `creditAmount` varchar(30) NOT NULL DEFAULT '0' COMMENT '放款额度',
  `area` varchar(255) NOT NULL DEFAULT '' COMMENT '所在地域',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_productId` (`productName`),
  KEY `idx_orderId` (`orderId`) USING BTREE,
  KEY `idx_companyName` (`companyName`(191)) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=309 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `label` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '视频标签主键',
  `name` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '标签名称',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '标签类型 1-课程标签类型 2-短视频标签类型 3-鲸圈标签类型 4-题库标签 5-后台项目工具标签',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `label_color` varchar(255) NOT NULL DEFAULT '' COMMENT '标签背景颜色',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `type_name` (`type`,`name`),
  KEY `idx_name` (`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1021 DEFAULT CHARSET=utf8mb4 COMMENT='公共标签表';

CREATE TABLE `live_content` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `name` varchar(60) NOT NULL DEFAULT '' COMMENT '直播名称',
  `cover` varchar(256) NOT NULL DEFAULT '' COMMENT '直播封面',
  `live_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '直播状态(1-未开播,2-直播中,3-回放)',
  `live_address` varchar(256) NOT NULL DEFAULT '' COMMENT '直播观看地址',
  `price_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '是否付费(1-收费,2-免费)',
  `show_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '是否展示(1-展示,0-隐藏)',
  `current_price` bigint(20) NOT NULL DEFAULT '0' COMMENT '现价(单位是分)',
  `original_price` bigint(20) NOT NULL DEFAULT '0' COMMENT '原价格(单位是分)',
  `live_start_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '直播开始时间',
  `number` int(10) NOT NULL DEFAULT '0' COMMENT '初始人数',
  `live_finish_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '直播结束时间',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=111 DEFAULT CHARSET=utf8 COMMENT='直播内容表';

CREATE TABLE `loan_control_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `content` varchar(255) DEFAULT '',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1110 DEFAULT CHARSET=utf8mb4 COMMENT='放款控制记录表';

CREATE TABLE `loan_info` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) DEFAULT NULL,
  `company_name` varchar(32) DEFAULT NULL COMMENT '公司名称',
  `product_name` varchar(32) DEFAULT NULL COMMENT '官方返回产品名称',
  `product_id` bigint(20) DEFAULT NULL COMMENT '官方返回产品名称',
  `channel_code` varchar(32) NOT NULL DEFAULT '' COMMENT '渠道编号',
  `loan_type` varchar(32) DEFAULT NULL COMMENT '贷款类型/经营贷',
  `loan_date` datetime DEFAULT NULL COMMENT '借款开始日期yyyy-MM-dd',
  `loan_date_end` date DEFAULT NULL COMMENT '借款结束日志',
  `loan_amount` varchar(32) NOT NULL DEFAULT '' COMMENT '放款金额',
  `repay_type` varchar(32) NOT NULL DEFAULT '' COMMENT '还款方式',
  `repay_status` varchar(32) NOT NULL DEFAULT '' COMMENT '还款状态(正常、逾期、结清)',
  `loan_term` varchar(32) NOT NULL DEFAULT '' COMMENT '借款期限',
  `year_rate` varchar(32) NOT NULL DEFAULT '' COMMENT '年化利率',
  `loan_no` varchar(32) DEFAULT NULL COMMENT '借款编号',
  `user_type` varchar(32) DEFAULT NULL COMMENT '用户类型',
  `jk_type` varchar(32) DEFAULT NULL COMMENT '借款类型',
  `reason` varchar(255) DEFAULT NULL COMMENT '原因',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  `approval_no` varchar(32) DEFAULT NULL COMMENT '授信合同编号(授信流水号)',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `status` tinyint(4) DEFAULT '1' COMMENT '0:作废1:正常',
  `credit_composition` varchar(16) DEFAULT NULL COMMENT '额度构成',
  `cost_status` varchar(16) DEFAULT '' COMMENT '费用状态',
  `bank_accounts` text COMMENT '账户信息：\r\n[\n        {\n            "bankCode":"资方编号",\n            "accountName":"账户名称",\n            "bankCardNo":"账号",\n            "accountType":"01",\n            "accountTypeName":"还款账号",\n            "bankName":"资方名称"\n        }]',
  `order_status` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '订单状态',
  `input_time` timestamp NULL DEFAULT NULL COMMENT '进件时间',
  PRIMARY KEY (`id`),
  KEY `idx_orderid_productid_status` (`order_id`,`status`,`loan_no`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=667379 DEFAULT CHARSET=utf8mb4 COMMENT='订单拓展字段表';

CREATE TABLE `material` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '素材类型 1-进件素材 2-招募素材 3-蓝鲸纪',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '关联产品',
  `content` text NOT NULL COMMENT '文案',
  `posters` varchar(1500) NOT NULL DEFAULT '' COMMENT '海报',
  `related_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '是否关联产品 0-不关联 1-关联',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-不启用',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  `sync_data_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '是否开启同步',
  PRIMARY KEY (`id`),
  KEY `type` (`type`,`state`)
) ENGINE=InnoDB AUTO_INCREMENT=5481 DEFAULT CHARSET=utf8mb4 COMMENT='素材表';

CREATE TABLE `material_type` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '素材类型 1-进件素材 2-招募素材 3-蓝鲸纪',
  `sort` int(4) NOT NULL DEFAULT '1' COMMENT '排序',
  `name` varchar(32) NOT NULL DEFAULT '' COMMENT '名称',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-不启用',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COMMENT='素材分类';

CREATE TABLE `message` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '通知标题',
  `recomm_status` tinyint(3) NOT NULL DEFAULT '2' COMMENT '是否选中 1-推荐 2-取消',
  `biz_id` int(10) NOT NULL COMMENT '所属类别关联 classif表',
  `type` int(4) NOT NULL DEFAULT '1' COMMENT '通知类型固定展示1：活动2产品动态3反馈消息4其他通知',
  `push_status` tinyint(3) NOT NULL COMMENT '是否推送 1-推送 2-不推送',
  `content` longtext COMMENT '通知内容',
  `group_type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '用户分群 1-7天、2-15天、3-30天、4-60天注册',
  `timing_status` tinyint(3) NOT NULL COMMENT '是否开启定时发送 1-开启定时 2-不开启定时',
  `timing_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '定时发送时间',
  `push_by` tinyint(3) NOT NULL DEFAULT '0' COMMENT '推送人群依据0：全部用户 1：普通用户 2：会员用户 3：用户分群 4：个别用户',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `pop` tinyint(2) NOT NULL DEFAULT '0' COMMENT '是否弹窗',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=390 DEFAULT CHARSET=utf8mb4 COMMENT='通知配置表';

CREATE TABLE `mezzanine_authority` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '1-夹层码权限 2-产品生成订单小权限 3-勾选用户使用协议',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id_type` (`user_id`,`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COMMENT='用户夹层码权限表';

CREATE TABLE `mezzanine_code` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '1-经过夹层码 2-不经过夹层码 3-平台产品夹层码',
  `mezzanine_name` varchar(25) NOT NULL DEFAULT '' COMMENT '夹层名称',
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '平台产品id',
  `product_name` varchar(25) NOT NULL DEFAULT '' COMMENT '产品名称(支持自定义)',
  `submission_type` varchar(600) NOT NULL DEFAULT '' COMMENT '提交类型',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '开启状态（1-开启 0-关闭）',
  `qr_code_link` varchar(255) NOT NULL DEFAULT '' COMMENT '进件二维码图片地址',
  `qr_code_url` varchar(500) NOT NULL DEFAULT '' COMMENT '进件二维码解析链接',
  `icon` varchar(255) NOT NULL DEFAULT '' COMMENT '图标',
  `head_img` varchar(255) NOT NULL DEFAULT '' COMMENT '头部图片',
  `upstream` varchar(75) NOT NULL DEFAULT '' COMMENT '上游',
  `remark` varchar(75) NOT NULL DEFAULT '' COMMENT '备注',
  `invalidity_flag` tinyint(3) NOT NULL DEFAULT '0' COMMENT '失效标识（1-设置失效）',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_type` (`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=858 DEFAULT CHARSET=utf8mb4 COMMENT='夹层码信息表';

CREATE TABLE `mezzanine_head_img` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `head_img_manage` varchar(1500) NOT NULL DEFAULT '',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COMMENT='夹层码头部图管理';

CREATE TABLE `mezzanine_push_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `mezzanine_code_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '夹层码id',
  `qr_code_link` varchar(255) NOT NULL DEFAULT '' COMMENT '进件二维码图片地址',
  `qr_code_url` varchar(1000) NOT NULL DEFAULT '' COMMENT '进件二维码解析链接',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1-未命中 0-为空',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_mezzanine_code_id` (`mezzanine_code_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4129 DEFAULT CHARSET=utf8mb4 COMMENT='夹层码异常推送记录';

CREATE TABLE `mezzanine_record` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `mezzanine_code_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '夹层码id',
  `company_name` varchar(50) NOT NULL DEFAULT '' COMMENT '公司名称',
  `tax_no` varchar(50) NOT NULL DEFAULT '' COMMENT '税号',
  `name` varchar(25) NOT NULL DEFAULT '' COMMENT '姓名',
  `id_card` varchar(22) NOT NULL DEFAULT '' COMMENT '身份证号',
  `phone` varchar(11) NOT NULL DEFAULT '' COMMENT '手机号',
  `address` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '申请地区',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_mezzanine_code_id` (`mezzanine_code_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=58056 DEFAULT CHARSET=utf8mb4 COMMENT='夹层码扫描记录';

CREATE TABLE `monitor_hit_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户详情id',
  `inner_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '内部用户id',
  `outer_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '外部用户id',
  `level` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '用户告警等级 1-1级（待排查）  2-2级 （可疑）3-3级（严重可疑）',
  `remark` varchar(255) NOT NULL DEFAULT '',
  `hit_type` tinyint(5) unsigned NOT NULL DEFAULT '1' COMMENT '击中类型 1-ip击中 2-openId击中',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`inner_user_id`,`outer_user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10535 DEFAULT CHARSET=utf8mb4 COMMENT='监控-命中客户表';

CREATE TABLE `monitor_user_operate_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户详情id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `request_ip` varchar(128) NOT NULL DEFAULT '' COMMENT '请求IP',
  `request_location` varchar(255) NOT NULL DEFAULT '' COMMENT '请求Ip所属位置',
  `network_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '网络类型 ： 1-蜂窝数据 2-WiFi ',
  `user_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '用户类型：1-内部用户 2-外部用户',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `province` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '省',
  `city` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '市',
  `district` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '区',
  `open_id` varchar(60) NOT NULL DEFAULT '' COMMENT '微信 open_id',
  `union_id` varchar(60) NOT NULL DEFAULT '' COMMENT '微信 union_id',
  `channel` tinyint(3) NOT NULL DEFAULT '0' COMMENT '来源渠道 1-安卓、2-IOS 3- h5',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_ip` (`request_ip`),
  KEY `idx_oId_uId_type` (`open_id`,`union_id`,`user_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=893881 DEFAULT CHARSET=utf8mb4 COMMENT='监控用户操作记录表（ip,open_id,地理位置信息）';

CREATE TABLE `mq_job` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '调度id',
  `job_time` timestamp NULL DEFAULT NULL COMMENT '调度开始时间',
  `job_name` varchar(255) NOT NULL DEFAULT '' COMMENT '调度名称',
  `content` varchar(100) NOT NULL DEFAULT '' COMMENT '消息内容，要求整个表唯一，通过content定位到触发的接口地址',
  `job_url` varchar(500) NOT NULL DEFAULT '' COMMENT '业务逻辑执行接口url',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '是否启用 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `uk_content` (`content`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=108620 DEFAULT CHARSET=utf8mb4 COMMENT='mq 死信队列控制调度表';

CREATE TABLE `muqia_guangda_order_callback` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `pro_code` varchar(20) NOT NULL COMMENT '链接识别号， 待沐洽提供',
  `saveno` varchar(20) NOT NULL DEFAULT '' COMMENT '客户存档号',
  `cus_name` varchar(20) NOT NULL DEFAULT '' COMMENT '客户姓名',
  `mobile` varchar(11) NOT NULL DEFAULT '' COMMENT '手机号',
  `status` char(5) NOT NULL DEFAULT '' COMMENT '进件状态 0 失败 1 成功',
  `id_status` char(5) NOT NULL DEFAULT '' COMMENT '三元认证结果 0 失败 1 成功',
  `approve` char(5) NOT NULL DEFAULT '' COMMENT '预审批结果 0 失败 1 成功',
  `preinve` char(5) NOT NULL DEFAULT '' COMMENT '互联网初审结果 0 拒绝 1 通过',
  `jk_preinve` char(5) NOT NULL DEFAULT '' COMMENT '极客初审结果 0 拒绝 1 通过(客户预审批通过，销售经理',
  `isinterview` char(5) NOT NULL DEFAULT '' COMMENT '互联网面签 0 未面签 1 已面签',
  `jk_isinterview` char(5) NOT NULL DEFAULT '' COMMENT '极客面签 0 未面签 1 已面签',
  `finalinve` char(5) NOT NULL DEFAULT '' COMMENT '终审结果 0 拒绝 1 通过',
  `firstslot` char(5) NOT NULL DEFAULT '' COMMENT '首刷结果 0 未首刷 1 已首刷',
  `corpno` varchar(20) NOT NULL DEFAULT '' COMMENT '合作方员工编号',
  `userno` varchar(10) NOT NULL DEFAULT '' COMMENT '客户经理推荐代码',
  `isold` char(5) NOT NULL DEFAULT '' COMMENT '是否二卡 0 否 1 是',
  `card_level` char(5) NOT NULL DEFAULT '' COMMENT '卡等级 H 高端 M 中端',
  `bankno` char(4) NOT NULL DEFAULT '' COMMENT '分行行号',
  `asseinfo` varchar(40) NOT NULL DEFAULT '' COMMENT '合作方流水号，与进件链接中的参数一致',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  `success_time` datetime NOT NULL DEFAULT '1970-01-01 08:00:00' COMMENT '成功状态更新时间',
  `wage_status` char(5) NOT NULL DEFAULT '0' COMMENT '结算状态 0 未结算 1 已结算',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_asseinfo` (`asseinfo`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='沐恰光大回调订单记录表';

CREATE TABLE `notif_mgr` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `notice_title` varchar(255) NOT NULL COMMENT '通知标题',
  `notice_type` tinyint(4) NOT NULL DEFAULT '0' COMMENT '通知类型（0-其它 1-产品通知 2-奖励通知 3-用户通知）',
  `user_identity` tinyint(3) DEFAULT '0' COMMENT '0-默认全部用户 1-普通用户 2-高级用户 3-企业用户',
  `scheduled_send` tinyint(4) DEFAULT NULL COMMENT '定时发送（1-是 0-否）',
  `send_time` varchar(30) NOT NULL COMMENT '发送时间',
  `is_send` tinyint(4) DEFAULT NULL COMMENT '是否推送（1-是 0-否）',
  `content` text COMMENT '推送内容',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='通知管理';

CREATE TABLE `notif_read` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `notif_id` bigint(20) DEFAULT '0' COMMENT '消息id',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_user_notif` (`user_id`,`notif_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=391 DEFAULT CHARSET=utf8mb4 COMMENT='用户已读消息';

CREATE TABLE `operate_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '操作类别：1-经纪人操作日志 2-员工权限日志 3-机构权限日志 4-Crm人员管理日志',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `operate_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID操作人',
  `super_class` varchar(1000) NOT NULL DEFAULT '' COMMENT '上级类目',
  `operate_content` varchar(1000) NOT NULL DEFAULT '' COMMENT '具体操作内容',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '业务ID',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_operate_id` (`operate_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3816 DEFAULT CHARSET=utf8mb4 COMMENT='后台用户操作日志表';

CREATE TABLE `order` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '分享人id',
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `id_card` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '身份证号',
  `company_name` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '企业名称',
  `tax_no` varchar(50) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `apply_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '申请额度 单位元',
  `verify_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '审核金额 单位元',
  `credit_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '放款金额 单位元',
  `balance_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '结算金额 单位元',
  `pre_verify_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '预审批金额 单位元',
  `apply_status` int(10) NOT NULL DEFAULT '0' COMMENT '申请状态 对应 order_status 表 id',
  `err` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '备注',
  `address` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '申请地区',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `custom_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否是自定义链接产生的订单 1-是 0-否',
  `apply_type` char(5) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '企业用户申请人身份类型 1-法人 2-股东',
  `hy_compamy_type` varchar(100) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '弘昊行业编码|公司类别',
  `est_date` varchar(12) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '公司成立时间yyyy-MM-dd',
  `credit_balance_amount` varchar(20) COLLATE utf8mb4_vietnamese_ci NOT NULL DEFAULT '0' COMMENT '授信结算金额 单位元',
  `channel_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否是渠道用户的订单 1-是 0-否',
  `operate_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '运营人员id',
  `channel_code` char(8) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '渠道标识',
  `website_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '官网用户id',
  `province` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '(公司注册地)省份',
  `city` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '(公司注册地)城市',
  `district` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '(公司注册地)县城/区',
  `industry` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '所属行业',
  `loan_control` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '放款控制 0-关闭1-开启',
  `change_share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '变更分享人id',
  `pid` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '主账户ID',
  `invoice_status` tinyint(5) unsigned NOT NULL DEFAULT '0' COMMENT '采集状态:0-未采集 1-已采集 2-已过期',
  `org_id` varchar(100) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '对外渠道透传参数',
  `random_remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '贷后跟进订单备注',
  `customer_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT 'C端用户id',
  `order_no` varchar(60) COLLATE utf8mb4_vietnamese_ci NOT NULL DEFAULT '' COMMENT '订单编号',
  `tax_flag` tinyint(3) DEFAULT NULL COMMENT '税票标记 0-有税 1-无税',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`),
  KEY `idx_share_id_product_id` (`share_id`,`product_id`,`apply_status`) USING BTREE,
  KEY `idx_normal` (`share_id`,`product_id`,`apply_amount`,`verify_amount`,`credit_amount`,`balance_amount`),
  KEY `idx_createtime` (`add_time`) USING BTREE,
  KEY `idx_updatetime` (`update_time`) USING BTREE,
  KEY `idx_name` (`name`) USING BTREE,
  KEY `idx_pid_shareId` (`product_id`,`share_id`),
  KEY `idx_productid_addtime` (`product_id`,`add_time`),
  KEY `idx_phone_shareid_companyname` (`phone`,`share_id`,`company_name`),
  KEY `idx_company_name` (`company_name`) USING BTREE,
  KEY `idx_productid_applystatus` (`product_id`,`apply_status`),
  KEY `idx_shareid_state_addtime_companyname_applystatus` (`share_id`,`state`,`add_time`,`company_name`,`apply_status`),
  KEY `idx_productid_updatetime` (`product_id`,`update_time`),
  KEY `idx_state_amount` (`state`,`verify_amount`,`credit_amount`) USING BTREE,
  KEY `idx_operate_user_id` (`operate_user_id`) USING BTREE,
  KEY `idx_share_id_channel_code` (`share_id`,`channel_code`) USING BTREE,
  KEY `idx_website_user_id` (`website_user_id`) USING BTREE,
  KEY `idx_share_id` (`share_id`) USING BTREE,
  KEY `idx_apply_status` (`apply_status`) USING BTREE,
  KEY `idx_pid` (`pid`,`state`) USING BTREE,
  KEY `idx_customer_id` (`customer_id`) USING BTREE,
  KEY `idx_tax_no` (`tax_no`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10900064 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_vietnamese_ci COMMENT='贷款、信用卡、其他产品订单表';

CREATE TABLE `order_all_push` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `occourTime` varchar(20) NOT NULL DEFAULT '' COMMENT '进件时间',
  `refusedReason` varchar(255) NOT NULL DEFAULT '' COMMENT '拒绝原因',
  `custName` varchar(64) NOT NULL DEFAULT '' COMMENT '企业名称',
  `loanAmt` varchar(100) NOT NULL DEFAULT '' COMMENT '放款金额',
  `approveAmt` varchar(100) NOT NULL DEFAULT '' COMMENT '申请金额',
  `status` varchar(10) NOT NULL DEFAULT '' COMMENT '订单状态',
  `recommendChannel` varchar(30) NOT NULL DEFAULT '' COMMENT '渠道码',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  `credit_composition` varchar(16) DEFAULT NULL COMMENT '额度构成',
  `annual_rate` varchar(15) DEFAULT NULL COMMENT '年化利率',
  `preVerifyAmount` varchar(20) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '预授信金额',
  PRIMARY KEY (`id`),
  KEY `idx_custName` (`custName`) USING BTREE,
  KEY `idx_channel` (`recommendChannel`) USING BTREE,
  KEY `idx_occourTime` (`occourTime`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13524 DEFAULT CHARSET=utf8mb4 COMMENT='工单推送全记录表';

CREATE TABLE `order_api_repush` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `push_content` text NOT NULL COMMENT '推送内容',
  `content_md5` varchar(33) NOT NULL COMMENT '推送内容加密',
  `add_time` varchar(32) NOT NULL DEFAULT '' COMMENT '添加时间yyyy-MM-dd HH:mm:ss',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_unique` (`content_md5`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=81228 DEFAULT CHARSET=utf8mb4 COMMENT='订单更新api告警推送防止重推';

CREATE TABLE `order_apply_check_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `mobile` varchar(11) NOT NULL DEFAULT '' COMMENT '手机号',
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '姓名',
  `identification` varchar(255) NOT NULL DEFAULT '' COMMENT '身份证号',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '查询的用户',
  `type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '记录类型 0-默认 1-宜信',
  `result` varchar(1000) NOT NULL DEFAULT '' COMMENT '请求结果信息',
  `product_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '产品id',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=517 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='订单宜信的进件订单核对记录';

CREATE TABLE `order_bank_card` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `order_id` bigint(20) NOT NULL COMMENT '订单id',
  `real_name` varchar(100) NOT NULL COMMENT '卡主实名',
  `account_no` varchar(100) NOT NULL COMMENT '银行账号/卡号',
  `create_sub_org` varchar(100) NOT NULL COMMENT '开户行',
  `account_type` varchar(50) NOT NULL COMMENT '账户类型(对公账户/对私账户)',
  `binding_phone` varchar(20) NOT NULL COMMENT '预留手机号',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '状态 1-有效 0-无效',
  PRIMARY KEY (`id`),
  KEY `auto_idx_order_bank_card_order_id` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='订单绑卡信息专用表';

CREATE TABLE `order_bill_queue` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `batch_number` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '批处理编号',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '工资获得者',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '申请订单号',
  `money` bigint(20) NOT NULL DEFAULT '0' COMMENT '实际发放金额（分）',
  `loan_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '放款金额(单位分)',
  `wage_type` smallint(5) NOT NULL DEFAULT '0' COMMENT '工资类型',
  `wage_status` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '工资状态 0-未发放；1-已发放',
  `date` char(11) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '发放哪个月的工资',
  `code` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '异常补发订单状态：0-成功订单 1-无此订单 2-应发金额待确认 3-其他异常订单发放的',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `rate` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '利率',
  `periods` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '期数',
  `payment` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '还款方式',
  `remark` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '备注',
  `balance_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '结算类型 1-授信结算 0-放款结算',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '工资发放类型： 0-系统自动 1-项目匹配结算 2-异常结算订单型 3-异常结算无订单型 4-客户导入型 5-佣金核验外部导入',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '相关业务表主键ID（子表）',
  `pid` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '相关业务表主表ID',
  `staff_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '发工资的操作人员id(sys_user表user_id)',
  `company_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '企业名称',
  `show_remark` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否展示备注内容字段 ：1-是 0-否',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=199669 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `order_count` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `count_month` varchar(7) NOT NULL COMMENT '统计月份',
  `count_day` varchar(10) NOT NULL DEFAULT '' COMMENT '统计日期',
  `product_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '产品类型1贷款2信用卡,3其他',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品ID',
  `product_name` varchar(64) NOT NULL DEFAULT '' COMMENT '产品名称',
  `apply_num` int(10) NOT NULL DEFAULT '0' COMMENT '申请数量',
  `pass_num` int(10) NOT NULL DEFAULT '0' COMMENT '通过数量',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `count_day` (`count_day`,`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=176191 DEFAULT CHARSET=utf8mb4 COMMENT='蓝鲸纪订单申请数据统计';

CREATE TABLE `order_credit_loan_notify_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品ID',
  `order_id` bigint(20) unsigned NOT NULL COMMENT '关联业务的订单ID',
  `loan_no` varchar(50) NOT NULL DEFAULT '' COMMENT '放款借据编号/提款订单号',
  `type` tinyint(3) NOT NULL COMMENT '0-授信通知 1-放款通知',
  `application_no` varchar(50) NOT NULL DEFAULT '' COMMENT '授信申请编号',
  `available_credit_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '剩余授信额度(单位元 保留两位)',
  `credit_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '授信额度(单位元 保留两位)',
  `credit_status` varchar(30) NOT NULL DEFAULT '' COMMENT '授信结果 (小雨点产品 PENDING_MODEL_AUDIT-授信提交\nAUDIT_APPROVE-审核通过\nCANCEL-取消\nMANUAL_DECLINE-人工拒绝\nMODEL_DECLINE-模型拒绝\nPENDING_FURTHER_INFO-退回补件 )',
  `failure_time` varchar(20) NOT NULL DEFAULT '' COMMENT '额度失效时间(yyyy-MM-dd HH:mm:ss)',
  `pay_jzb_account` varchar(40) NOT NULL DEFAULT '' COMMENT '记账宝账号（借款人还款用）',
  `status_msg` varchar(400) NOT NULL DEFAULT '' COMMENT '授信结果说明',
  `user_no` varchar(50) NOT NULL DEFAULT '' COMMENT '三方平台用户编号（唯一）',
  `year_ratio` varchar(20) NOT NULL DEFAULT '' COMMENT '授信年利率(保留两位)',
  `repayment_types` varchar(500) NOT NULL DEFAULT '' COMMENT '还款方式扩展字段',
  `channel_trade_no` varchar(50) NOT NULL DEFAULT '' COMMENT '渠道交易流水号',
  `credit_rate` varchar(20) NOT NULL DEFAULT '' COMMENT '放款利率',
  `interest` varchar(20) NOT NULL DEFAULT '' COMMENT '贷款利息(单位元 保留两位)',
  `loan_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '放款额度(单位元 保留两位)',
  `loan_limit` char(10) NOT NULL DEFAULT '' COMMENT '贷款期限，贷款天数',
  `loan_status` varchar(30) NOT NULL DEFAULT '' COMMENT '提款结果 (小雨点产品PROCCESSING-处理中\nFAILED-放款失败\nSUCCESSED-放款成功 )',
  `fail_reason` varchar(200) NOT NULL DEFAULT '' COMMENT '提款失败原因',
  `loan_time` varchar(20) NOT NULL DEFAULT '' COMMENT '起息日(yyyy-MM-dd)',
  `pay_time` varchar(20) NOT NULL DEFAULT '' COMMENT '支付时间(yyyy-MM-dd HH:mm:ss)',
  `service_charge` varchar(20) NOT NULL DEFAULT '' COMMENT '贷款手续费(单位元 保留两位)',
  `repayment_mode` varchar(256) NOT NULL DEFAULT '' COMMENT '还款方式(小雨点产品 0：等额本息\n1-等额本金\n2-先息后本\n3-随借随还-到期还本付息\n4-非随借随还-到期还本付息\n5-灵活分期\n6-A+B)',
  `plans` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT '还款计划DTO列表',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=125127 DEFAULT CHARSET=utf8mb4 COMMENT='授信放款通知表';

CREATE TABLE `order_detail` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `phone` char(11) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `input_time` timestamp NULL DEFAULT NULL COMMENT '进件时间',
  `verify_time` timestamp NULL DEFAULT NULL COMMENT '审核时间',
  `loan_time` timestamp NULL DEFAULT NULL COMMENT '放款时间',
  `pre_verify_time` timestamp NULL DEFAULT NULL COMMENT '预审核时间',
  `status_change_time` timestamp NULL DEFAULT NULL COMMENT '状态修改时间',
  `source` tinyint(3) NOT NULL DEFAULT '0' COMMENT '渠道 1-安卓 2-ios 3-公众号 ',
  `is_new` tinyint(3) NOT NULL DEFAULT '0' COMMENT '是否新用户 0 -否 1-是',
  `month_time` char(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '所属月份',
  `day_time` char(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '所属天',
  `singleCard_id` int(10) NOT NULL DEFAULT '0' COMMENT '单卡id',
  `is_first` tinyint(3) DEFAULT NULL COMMENT '是否首次申请 0 否 ；1 是',
  `is_vip` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '是否为会员 0 否 1 是',
  `commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '放款佣金',
  `money_unit` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT '%' COMMENT '佣金单位（%，元）',
  `order_source` tinyint(3) NOT NULL DEFAULT '3' COMMENT '订单来源 1：i代 2：好借 3-蓝鲸纪 4-蓝鲸纪机构渠道 5-对接api渠道 6-后台导入型订单 7-后台客户订单入口外部导入;8.官网',
  `appeal_end_time` timestamp NULL DEFAULT NULL COMMENT '申诉截止时间',
  `invalid_time` timestamp NULL DEFAULT NULL COMMENT '订单失效时间',
  `predict_balance_time` timestamp NULL DEFAULT NULL COMMENT '预计结算截止时间',
  `delay_balance_time` timestamp NULL DEFAULT NULL COMMENT '延迟结算截止时间',
  `grade` tinyint(3) DEFAULT '1' COMMENT '订单生成时用户等级',
  `commission_level` tinyint(3) NOT NULL DEFAULT '1' COMMENT '订单佣金级别（1初始值，2已补差价，3专属返佣）',
  `input_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '进件状态 1-进件 0-未进件',
  `customer_no` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '店铺用户id',
  `ip` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '客户ip',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '备注',
  `extend_field1` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '扩展备用字段(年化利率)',
  `extend_field2` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '扩展备用字段（放贷期数）',
  `extend_field3` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '扩展备用字段（还款方式）',
  `extend_field4` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '扩展备用字段',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `extend_field5` varchar(600) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '扩展备用字段(产品758时 1：走壹帐通接口，0：走弘昊接口),亿数贷：是否大额发票,容易贷：提款余额',
  `approval_time` datetime DEFAULT NULL COMMENT '授信有效期',
  `credit_unit` varchar(10) CHARACTER SET utf8 NOT NULL DEFAULT '%' COMMENT '授信单位（%，元）',
  `credit_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '授信直推佣金 (精确到分）',
  `deduct_unit` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '团队提成单位（%，元）',
  `deduct_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '提成类型 : 0-放款提成 1-授信提成',
  `level_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '出师佣金 精确到分（授信/放款）',
  `great_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '越级佣金 精确到分（授信/放款）',
  `settle_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '直推结算类型 0-放款结算 1-授信结算 2-授信放款结算',
  `repay_status` varchar(32) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '还款状态(正常、逾期、结清)',
  `repay_time` varchar(20) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '还款日期',
  `third_order_num` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '第三方订单号',
  `ladder_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '活动佣金配置id',
  `customer_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '客户类型 1老客户  2新客户',
  `settlement_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '结清状态 1-首提结清 2-部分结清 3-全部结清',
  `channel_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '渠道编码',
  `query_credit` tinyint(3) NOT NULL DEFAULT '-1' COMMENT '是否已查征信, 1是，0否',
  `is_add_credit` char(2) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '是否可追加授信 1-可以 0 或 空 不可以 ，默认0',
  `add_credit_date` varchar(20) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '可追加授信日期 当前时间大于该日期才能追加授信',
  `can_credit_adjust` char(2) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '针对大额产品 是否可提额 1：可提额，空或其他：不可提额',
  `credit_limit_range` varchar(64) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '预授信额度范围：例如：(30, 40]',
  `business_license` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '营业执照图片地址',
  `channel_rate` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '渠道费率',
  `channel_rate_type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '渠道费率类型 1-非年化 2-年化',
  `platform_type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '店铺平台类型 1-拼多多 2-抖音 3-快手',
  `shop_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '店铺名称',
  `account_tax_fag` tinyint(3) DEFAULT NULL COMMENT '有税无税：0：有税；1：无税；2：未知',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_order_id` (`order_id`) USING BTREE,
  KEY `idx_order_id` (`order_id`,`input_status`) USING BTREE,
  KEY `idx_orderid_remark_commission_moneyunit` (`order_id`,`remark`,`commission`,`money_unit`),
  KEY `idxx` (`verify_time`,`loan_time`),
  KEY `idx_statusChangeTime` (`status_change_time`) USING BTREE,
  KEY `idx_third_order_num` (`order_id`,`third_order_num`),
  KEY `idx_order_num` (`third_order_num`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6564680 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='贷款、信用卡、其他产品订单详情';

CREATE TABLE `order_err` (
  `share_id` bigint(20) NOT NULL COMMENT '经纪人ID',
  `company_name` varchar(255) DEFAULT NULL COMMENT '企业名称',
  `name` varchar(255) DEFAULT NULL COMMENT '申请人',
  `phone` char(11) DEFAULT NULL COMMENT '申请人手机号',
  `id_card` varchar(255) DEFAULT NULL COMMENT '申请人身份证',
  `apply_time` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '添加时间',
  `err` varchar(255) DEFAULT NULL COMMENT '拒绝原因',
  `user_id` bigint(20) NOT NULL COMMENT '操作用户id',
  `product_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '产品id',
  `apply_status` varchar(255) NOT NULL DEFAULT '0' COMMENT '产品状态对应order_status'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `order_expansion` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `order_id` varchar(32) NOT NULL COMMENT '订单id',
  `add_enterprise_wechat` varchar(32) DEFAULT NULL COMMENT '是否添加企微',
  `call_verification_result` varchar(32) DEFAULT NULL COMMENT '电核结果',
  `channel_code` varchar(32) DEFAULT NULL COMMENT '渠道码',
  `monthly_new_balance` varchar(32) DEFAULT NULL COMMENT '当月新增余额',
  `sub_channel_code` varchar(255) DEFAULT NULL COMMENT '子渠道码',
  `cooperation_business_type` varchar(32) DEFAULT NULL COMMENT '合作业务类型',
  `credit_amount` varchar(32) DEFAULT NULL COMMENT '授信金额(万)',
  `d7_credit_amount` varchar(32) DEFAULT NULL COMMENT 'D7授信金额(万)',
  `d7_balance` varchar(32) DEFAULT NULL COMMENT 'D7时点余额(万)',
  `credit_households` int(11) DEFAULT NULL COMMENT '授信户数',
  `a2_credit_amount` varchar(32) DEFAULT NULL COMMENT 'A2授信金额(万)',
  `b2_credit_amount` varchar(32) DEFAULT NULL COMMENT 'B2授信金额(万)',
  `c2_credit_amount` varchar(32) DEFAULT NULL COMMENT 'C2授信金额(万)',
  `a2_balance` varchar(32) DEFAULT NULL COMMENT 'A2时点余额(万)',
  `b2_balance` varchar(32) DEFAULT NULL COMMENT 'B2时点余额(万)',
  `approval_amount` varchar(32) DEFAULT NULL COMMENT '批款金额(万)',
  `call_verification_status` varchar(32) DEFAULT NULL COMMENT '电核状态',
  `business_invitation_code` varchar(32) DEFAULT NULL COMMENT '展业邀请码',
  `financing_guarantee_balance` varchar(32) DEFAULT NULL COMMENT '融担余额',
  `settlement_time` varchar(32) DEFAULT NULL COMMENT '结清时间',
  `channel_number` varchar(32) DEFAULT NULL COMMENT '渠道号',
  `old_customer_credit_amount` varchar(64) DEFAULT NULL COMMENT '老客授信金额(万)',
  `current_balance` varchar(64) DEFAULT NULL COMMENT '时点余额(万)',
  `contacted_customers` tinyint(10) DEFAULT '0' COMMENT '联络客户数',
  `a1_credit_amount` varchar(64) DEFAULT NULL COMMENT 'A1授信金额(万)',
  `b1_credit_amount` varchar(64) DEFAULT NULL COMMENT 'B1授信金额(万)',
  `c1_credit_amount` varchar(64) DEFAULT NULL COMMENT 'C1授信金额(万)',
  `a1_balance` varchar(64) DEFAULT NULL COMMENT 'A1时点余额(万)',
  `b1_balance` varchar(64) DEFAULT NULL COMMENT 'B1时点余额(万)',
  `loan_status` varchar(64) DEFAULT NULL COMMENT '提款状态',
  `withdrawal_customer_type` varchar(64) DEFAULT NULL COMMENT '提款客户类型',
  `customer_type` varchar(64) DEFAULT NULL COMMENT '新/老客',
  `contact_status` varchar(64) DEFAULT NULL COMMENT '联络状态',
  `is_lock_period` varchar(64) DEFAULT NULL COMMENT '是否锁期',
  `lock_period_days` varchar(64) DEFAULT NULL COMMENT '锁期天数',
  `application_type` varchar(64) DEFAULT NULL COMMENT '申请类型',
  `remaining_principal` varchar(64) DEFAULT NULL COMMENT '剩余本金',
  `is_amount_greater_than10_w` varchar(64) DEFAULT NULL COMMENT '额度是否大于10W',
  `current_amount_percentage` varchar(255) DEFAULT NULL COMMENT '时点额占',
  `loan_term` varchar(64) DEFAULT NULL COMMENT '借款期数',
  `complaint_reason` varchar(64) DEFAULT NULL COMMENT '投诉原因',
  `complaint_time` varchar(64) DEFAULT NULL COMMENT '投诉时间',
  `is_refund` varchar(64) DEFAULT NULL COMMENT '是否退款',
  `refund_amount` varchar(64) DEFAULT NULL COMMENT '退款金额',
  `complaint_progress_description` varchar(64) DEFAULT NULL COMMENT '投诉处理进度说明',
  `state` tinyint(4) DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1576 DEFAULT CHARSET=utf8mb4 COMMENT='订单信息拓展表';

CREATE TABLE `order_export_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `export_type` varchar(32) NOT NULL COMMENT '导出类型：customer_orders 等',
  `filter_json` json DEFAULT NULL COMMENT '导出时使用的检索过滤条件JSON',
  `record_count` int(11) NOT NULL DEFAULT '0' COMMENT '导出记录数',
  `file_name` varchar(256) DEFAULT NULL COMMENT '导出文件名（若有物理文件）',
  `operator_id` bigint(20) NOT NULL COMMENT '操作人ID',
  `operate_time` varchar(20) DEFAULT NULL COMMENT '操作时间',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `auto_idx_order_export_log_operator_id` (`operator_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='客户订单导出日志';

CREATE TABLE `order_extra` (
  `order_id` bigint(20) unsigned NOT NULL,
  `can_settle` tinyint(1) DEFAULT NULL COMMENT '是否可以结算',
  `month` char(7) NOT NULL DEFAULT '' COMMENT '月份',
  `credit_month` char(7) NOT NULL DEFAULT '' COMMENT '授信月份',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `date` char(7) NOT NULL DEFAULT '' COMMENT '工资所属月份(订单列表展示所属月份字段)',
  PRIMARY KEY (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用于后台订单列表查询的冗余字段';

CREATE TABLE `order_honghao_loans` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '自增id',
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `company_name` varchar(128) NOT NULL DEFAULT '' COMMENT '企业名称',
  `sup_id` varchar(50) NOT NULL DEFAULT '' COMMENT '第三方用户id(纳税识别号)',
  `id_card` varchar(30) NOT NULL DEFAULT '' COMMENT '身份证号',
  `cust_name` varchar(50) NOT NULL DEFAULT '' COMMENT '客户姓名',
  `cust_mobile` varchar(15) NOT NULL DEFAULT '' COMMENT '手机号码',
  `loan_amt` varchar(25) NOT NULL DEFAULT '' COMMENT '贷款金额',
  `loan_bal` varchar(25) NOT NULL DEFAULT '' COMMENT '贷款余额',
  `loan_start_date` varchar(32) NOT NULL DEFAULT '0000-00-00 00:00:00' COMMENT '贷款开始时间',
  `loan_end_date` varchar(32) DEFAULT NULL COMMENT '贷款结束时间',
  `repay_type` char(1) DEFAULT NULL COMMENT '1 等额本息,3 一次还本付息,4 分次付息一次还本',
  `exec_rate` varchar(20) NOT NULL DEFAULT '' COMMENT '执行利率',
  `credit_id` varchar(30) NOT NULL DEFAULT '' COMMENT '合同编号',
  `cont_status` varchar(4) NOT NULL COMMENT '105 已放款,106 已结清,107 逾期',
  `loan_clear_date` varchar(32) DEFAULT '' COMMENT '贷款结清日期',
  `channel_type` char(1) DEFAULT '1' COMMENT '渠道来源:1、蓝鲸纪',
  `mod_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `index_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1472173 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `order_houwobao_query` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '关联订单ID',
  `status` char(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '订单状态描述',
  `agent_code` varchar(255) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '代理编码',
  `agent_id` varchar(255) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '代理编码',
  `agent_login_no` varchar(32) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '经纪人账户',
  `agent_name` varchar(32) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '经纪人名称',
  `company_name` varchar(32) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '公司名称',
  `credit_amt` decimal(12,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '授信额度（万）',
  `pre_limit_amt` decimal(12,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '预授信额度（万）',
  `grant_amt` decimal(12,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '首笔放款金额（万）',
  `customer_id` varchar(32) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '客户订单ID',
  `customer_name` varchar(32) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '客户名称',
  `grant_time` varchar(64) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '首笔放款时间',
  `loan_status` char(5) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '当前贷款状态: 1-未授信 2-授信中 3-授信成功 4-授信拒绝 5-授信异常 6-重新开放 7-支用处理中 8-支用成功 9-支用失败 10-放款中 11-放款成功 12-放款失败 ',
  `loan_step` char(5) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '当前贷款阶段: 1-授信 2-用款 3-个人认证 4-中断',
  `login_no` varchar(32) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '客户手机号码',
  `platform_id` varchar(32) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '平台ID',
  `platform_login_no` varchar(32) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '平台登录账号',
  `platform_name` varchar(32) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '平台名称',
  `product_name` varchar(32) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '产品名称',
  `product_code` varchar(32) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '产品code',
  `reg_time` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '注册时间戳',
  `supplier_login_no` varchar(32) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '供应商登录账号',
  `seq_id` varchar(128) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '未知ID',
  `current_node` varchar(64) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '当前节点',
  `node_name` varchar(64) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '节点名称',
  `error_reason` varchar(64) CHARACTER SET utf8mb4 NOT NULL DEFAULT '' COMMENT '失败原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1981 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `order_import_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `file_name` varchar(256) NOT NULL COMMENT '上传文件名',
  `file_path` varchar(512) DEFAULT NULL COMMENT '服务器存储路径（如有）',
  `product_id` bigint(20) DEFAULT NULL COMMENT '归属产品ID',
  `success_count` int(11) NOT NULL DEFAULT '0' COMMENT '导入成功条数',
  `fail_count` int(11) NOT NULL DEFAULT '0' COMMENT '导入失败条数',
  `matched_count` int(11) NOT NULL DEFAULT '0' COMMENT '撞库匹配订单成功条数',
  `unmatched_count` int(11) NOT NULL DEFAULT '0' COMMENT '撞库未匹配条数',
  `ledger_type` smallint(6) DEFAULT NULL COMMENT '台账类型 1-订单 2-结算',
  `data_day` varchar(20) DEFAULT NULL COMMENT '数据归属日期 yyyy-MM-dd',
  `status` smallint(6) NOT NULL DEFAULT '0' COMMENT '导入状态：0-进行中 1-完成 2-失败',
  `error_message` text COMMENT '整体错误信息/解析异常',
  `operator_id` bigint(20) NOT NULL COMMENT '操作人ID',
  `operate_time` varchar(20) DEFAULT NULL COMMENT '操作时间',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `auto_idx_order_import_log_product_id` (`product_id`),
  KEY `auto_idx_order_import_log_operator_id` (`operator_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='客户订单导入日志';

CREATE TABLE `order_industry` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL,
  `industry` varchar(32) NOT NULL COMMENT '行业',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28632 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `order_info` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `source_type` int(4) DEFAULT '0' COMMENT '订单来源：1-系统推荐/意向转化 2-手工新建 3-外部导入 4-API',
  `day` varchar(20) DEFAULT NULL COMMENT '数据归属期（台账日期）',
  `month` varchar(20) NOT NULL COMMENT '数据日期',
  `other_fee` varchar(32) DEFAULT '' COMMENT '其他费用合计(元)',
  `verify_fee` varchar(32) DEFAULT '' COMMENT '授信费用（元）',
  `loan_fee` varchar(32) DEFAULT '' COMMENT '放款费用（元）',
  `tax_fee` varchar(32) DEFAULT '' COMMENT '税费（元）',
  `total_fee` varchar(32) DEFAULT '' COMMENT '费用合计（元）',
  `real_total_fee` varchar(32) DEFAULT '' COMMENT '实际费用合计（元）',
  `adjustment_type` tinyint(3) DEFAULT '0' COMMENT '订单调整类型：1-补单 2-拆单 3-退单 4-费改',
  `adjustment_sub_type` tinyint(3) DEFAULT '0' COMMENT '订单调整子类型：1-费率 2-额度 ',
  `settlement_status` tinyint(4) DEFAULT '0' COMMENT '结算类型：1-待结算 2-已结算 3-已发放',
  `audit_status` tinyint(3) DEFAULT '0' COMMENT '审核状态：1-待审核 2-确认结算 3-审核拒绝 4-不予结算',
  `audit_reason` varchar(512) DEFAULT '' COMMENT '审核意见/驳回原因',
  `settlement_method` tinyint(4) DEFAULT NULL COMMENT '结算方式枚举（按供应商类型自动推荐）1:灵工平台-对私结算，2：对公结算',
  `withdraw_category` tinyint(3) DEFAULT '0' COMMENT '公司主体 ：1-财金主体 2-小融主体 3-微云智创主体',
  `settlement_note` varchar(512) DEFAULT '' COMMENT '结算补充说明',
  `analysis_note` varchar(512) DEFAULT '' COMMENT '台账解析说明',
  `order_note` varchar(512) DEFAULT '' COMMENT '订单说明',
  `sub_status` tinyint(4) DEFAULT '0' COMMENT '副状态/次级状态：1.已退单 2.已退客诉 3.首逾',
  `has_complaint` tinyint(1) DEFAULT '0' COMMENT '是否存在客诉记录：0-否 1-是',
  `has_sub` tinyint(3) DEFAULT '0' COMMENT '主订单是否有子订单 1-是 0-否',
  `sub_pid` bigint(20) DEFAULT '0' COMMENT '该子订单来源订单id',
  `order_remark` varchar(512) DEFAULT '' COMMENT '订单备注',
  `state` tinyint(4) DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `mod_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  `create_by` bigint(20) DEFAULT '0' COMMENT '创建人ID',
  `update_by` bigint(20) DEFAULT NULL COMMENT '最近更新人ID',
  `user_type` tinyint(4) DEFAULT '0' COMMENT '客户类型 1-企业客户  2-个人客户',
  `attachments` varchar(3000) DEFAULT '' COMMENT '附件地址',
  `audit_matter` varchar(64) DEFAULT '' COMMENT '调整事项',
  PRIMARY KEY (`id`),
  KEY `idx__data_date` (`day`),
  KEY `auto_idx_order_info_day` (`day`),
  KEY `idx_order_id` (`order_id`) USING BTREE,
  KEY `idx_order_info_child_exclude` (`order_id`,`state`,`sub_pid`)
) ENGINE=InnoDB AUTO_INCREMENT=27116 DEFAULT CHARSET=utf8mb4 COMMENT='订单信息表';

CREATE TABLE `order_invoice_order_callback` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `orgNo` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '机构编号',
  `userNo` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '合作方用户号',
  `userName` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '用户名称',
  `idNumber` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '身份证号',
  `flowNo` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '流水号',
  `orderNo` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '订单编号（i代系统的）',
  `applyStatus` varchar(10) CHARACTER SET utf8 DEFAULT '' COMMENT '申请状态 4 授信中，5 授信通过，6 授信拒绝，12 放款成功 ，15 还款完成',
  `creditAmount` varchar(20) CHARACTER SET utf8 DEFAULT '' COMMENT '授信金额 小微贷授信金额（分）',
  `creditRate` varchar(20) CHARACTER SET utf8 DEFAULT '' COMMENT '授信利率',
  `creditTime` varchar(20) CHARACTER SET utf8 DEFAULT '' COMMENT '授信时间 授信通过时间yyyy-MM-dd HH:mm:ss',
  `creditStartTime` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '授信有效期起始时间',
  `creditEndTime` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '授信有效期结束时间',
  `refuseReason` varchar(20) CHARACTER SET utf8 DEFAULT '' COMMENT '拒绝原因',
  `cancelReason` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '取消原因',
  `loanNo` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '放款编号',
  `remainingAmount` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '剩余额度（分）',
  `notifyRepayPlan` varchar(6000) CHARACTER SET utf8 DEFAULT '' COMMENT '还款计划数组',
  `mobileNo` varchar(12) CHARACTER SET utf8 DEFAULT '' COMMENT '用户脱敏手机号码',
  `updateTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `addTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  `method` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '方法名',
  PRIMARY KEY (`id`),
  KEY `idx_orderNo` (`orderNo`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=41282 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='360发票贷、税易贷回调推送订单表';

CREATE TABLE `order_jdyzd_callback_credit_progress` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `requestNo` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '请求流水号(i代订单号)',
  `partnerApplyId` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '合作方申请单号（i代订单号）',
  `partnerUserId` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '合作方用户ID（i代订单分享人ID）',
  `creditStatus` varchar(10) CHARACTER SET utf8 DEFAULT '' COMMENT '授信状态 51风控申请中 52风控人审中',
  `subStatus` varchar(30) CHARACTER SET utf8 DEFAULT '' COMMENT 'creditStatus=52时有值（人审：MANUAL_AUDIT，机审MACHINE_AUDIT）',
  `updateTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `addTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  `modTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_requestNo` (`requestNo`) USING BTREE,
  KEY `idx_partnerApplyId` (`partnerApplyId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4217 DEFAULT CHARSET=utf8mb4 COMMENT='京东业主贷授信进度通知';

CREATE TABLE `order_jdyzd_callback_loan` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `requestNo` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '请求流水号(i代订单号)',
  `partnerApplyId` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '合作方申请单号（i代订单号）',
  `loanId` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '贷款单号',
  `partnerUserId` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '合作方用户ID（i代订单分享人ID）',
  `productCode` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '产品编号',
  `loanAmount` decimal(12,2) DEFAULT NULL COMMENT '放款金额',
  `loanTerm` int(10) DEFAULT NULL COMMENT '放款期限',
  `loanTermType` int(11) DEFAULT NULL COMMENT '放款期限类型',
  `loanTime` datetime DEFAULT NULL COMMENT '放时间款',
  `updateTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `addTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  `modTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_requestNo` (`requestNo`) USING BTREE,
  KEY `idx_partnerApplyId` (`partnerApplyId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8866 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='京东业主贷放款通知';

CREATE TABLE `order_jdyzd_callback_notify` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `requestNo` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '请求流水号(i代订单号)',
  `partnerApplyId` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '合作方申请单号（i代订单号）',
  `applyId` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '准入申请单号',
  `partnerUserId` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '合作方用户ID（i代订单分享人ID）',
  `productCode` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '产品编号',
  `creditStatus` varchar(16) CHARACTER SET utf8 DEFAULT '' COMMENT '授信状态 00-授信成功 01-授信拒绝',
  `creditAmount` decimal(12,2) DEFAULT NULL COMMENT '授信金额',
  `availableLimit` decimal(12,2) DEFAULT NULL COMMENT '可用额度',
  `creditTime` datetime DEFAULT NULL COMMENT '授信时间',
  `creditStartTime` datetime DEFAULT NULL COMMENT '授信有效期起始时间',
  `creditEndTime` datetime DEFAULT NULL COMMENT '授信有效期结束时间',
  `yearRate` varchar(16) CHARACTER SET utf8 DEFAULT '' COMMENT '年利率',
  `updateTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `addTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  `modTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_requestNo` (`requestNo`) USING BTREE,
  KEY `idx_partnerApplyId` (`partnerApplyId`) USING BTREE,
  KEY `idx_partnerId_credit_amount` (`partnerApplyId`,`creditAmount`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=47526 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='京东业主贷授信通知';

CREATE TABLE `order_jdyzd_callback_repay` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `requestNo` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '请求流水号(i代订单号)',
  `partnerApplyId` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '合作方申请单号（i代订单号）',
  `repayId` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '还款单号',
  `partnerUserId` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '合作方用户ID（i代订单分享人ID）',
  `productCode` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '产品编号',
  `repayAmount` decimal(12,2) DEFAULT NULL COMMENT '还款金额',
  `repayTime` datetime DEFAULT NULL COMMENT '还款时间',
  `updateTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `addTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  `modTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_requestNo` (`requestNo`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=112673 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='京东业主贷还款通知';

CREATE TABLE `order_ledger_match_rule` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `product_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '产品ID，0表示全局默认',
  `ledger_type` smallint(6) NOT NULL DEFAULT '1' COMMENT '台账类型 1-订单 2-结算',
  `rule_json` mediumtext NOT NULL COMMENT '规则JSON：steps 数组',
  `remark` varchar(256) DEFAULT NULL COMMENT '备注',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  PRIMARY KEY (`id`),
  KEY `auto_idx_order_ledger_match_rule_ledger_type` (`ledger_type`),
  KEY `auto_idx_order_ledger_match_rule_product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='台账订单撞库规则';

CREATE TABLE `order_link_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `type` smallint(5) NOT NULL COMMENT '类型：1-获取链接',
  `remark` varchar(500) NOT NULL DEFAULT '' COMMENT '备注',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=51123 DEFAULT CHARSET=utf8mb4 COMMENT='获取申请链接记录表';

CREATE TABLE `order_loan_repayment_plan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `order_id` bigint(20) DEFAULT NULL COMMENT '关联订单ID',
  `period` int(11) DEFAULT NULL COMMENT '期数',
  `expected_repayment_date` varchar(20) DEFAULT NULL COMMENT '应还日期 (yyyy-MM-dd)',
  `expected_total_amount` varchar(32) DEFAULT NULL COMMENT '应还总额',
  `expected_principal` varchar(32) DEFAULT NULL COMMENT '应还本金',
  `actual_principal` varchar(32) DEFAULT NULL COMMENT '实还本金',
  `expected_interest` varchar(32) DEFAULT NULL COMMENT '应还利息',
  `actual_interest` varchar(32) DEFAULT NULL COMMENT '实还利息',
  `expected_penalty` varchar(32) DEFAULT NULL COMMENT '应还罚息',
  `actual_penalty` varchar(32) DEFAULT NULL COMMENT '实还罚息',
  `repayment_status` varchar(20) DEFAULT NULL COMMENT '还款状态 (例如：待还、已还)',
  `is_settled` varchar(10) DEFAULT '' COMMENT '是否结清 (例如：是、否)',
  `overdue_days` int(11) DEFAULT '0' COMMENT '逾期天数',
  PRIMARY KEY (`id`),
  KEY `auto_idx_order_loan_repayment_plan_order_id` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='贷款还款计划专属表';

CREATE TABLE `order_none_update` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `config` varchar(25) NOT NULL DEFAULT '' COMMENT '配置值',
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  PRIMARY KEY (`id`),
  KEY `idx_order` (`order_id`) USING BTREE,
  KEY `idx_other` (`product_id`,`config`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COMMENT='api产品配置不更新';

CREATE TABLE `order_notes` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `share_id` bigint(20) NOT NULL COMMENT '分享人id',
  `product_id` bigint(20) DEFAULT NULL COMMENT '产品id',
  `apply_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '申请时间',
  `company_name` varchar(255) DEFAULT NULL COMMENT '公司名称',
  `order_id` bigint(20) NOT NULL COMMENT '申请人手机号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2356729 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `order_operate_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `order_id` bigint(20) NOT NULL COMMENT '订单ID ord_customer_order.id',
  `order_no` varchar(64) NOT NULL COMMENT '订单编号快照',
  `op_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '操作类型：1-订单新增 2-订单修改 3-订单删除 4-订单调整 5-客诉登记 6-订单审核',
  `op_detail` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '操作详情简述（如变更字段、金额差异）',
  `status_before` varchar(32) DEFAULT NULL COMMENT '操作前状态',
  `status_after` varchar(32) DEFAULT NULL COMMENT '操作后状态',
  `operator_id` bigint(20) NOT NULL COMMENT '操作人ID',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`),
  KEY `auto_idx_order_operate_log_order_id` (`order_id`),
  KEY `auto_idx_order_operate_log_operator_id` (`operator_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2772 DEFAULT CHARSET=utf8mb4 COMMENT='客户订单操作日志（按钮级）';

CREATE TABLE `order_operate_log_detail` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `log_id` bigint(20) NOT NULL COMMENT '主日志 order_operate_log.id',
  `order_id` bigint(20) NOT NULL COMMENT '订单ID',
  `module` varchar(32) NOT NULL COMMENT '模块 order / order_detail / order_info',
  `field_name` varchar(64) NOT NULL COMMENT '字段名',
  `field_label` varchar(128) NOT NULL COMMENT '中文说明',
  `before_value` varchar(512) DEFAULT NULL COMMENT '变更前',
  `after_value` varchar(512) DEFAULT NULL COMMENT '变更后',
  `change_type` varchar(16) NOT NULL COMMENT 'ADD / UPDATE / DELETE',
  `operator_id` bigint(20) NOT NULL COMMENT '操作人ID',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-有效 0-删除',
  PRIMARY KEY (`id`),
  KEY `auto_idx_order_operate_log_detail_log_id` (`log_id`),
  KEY `auto_idx_order_operate_log_detail_operator_id` (`operator_id`),
  KEY `auto_idx_order_operate_log_detail_order_id` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12050 DEFAULT CHARSET=utf8mb4 COMMENT='订单操作字段级明细';

CREATE TABLE `order_operate_record` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `field_id` bigint(20) NOT NULL COMMENT '匹配id',
  `product_id` int(11) NOT NULL COMMENT '产品id',
  `product_name` varchar(64) COLLATE utf8_bin NOT NULL COMMENT '产品名称',
  `batch_num` varchar(64) COLLATE utf8_bin NOT NULL COMMENT '批次号',
  `sys_id` int(11) NOT NULL COMMENT '管理id',
  `sys_name` varchar(64) COLLATE utf8_bin NOT NULL COMMENT '管理人姓名',
  `order_status` int(10) NOT NULL DEFAULT '0' COMMENT '订单状态--对应order_status表',
  `record_status` tinyint(3) NOT NULL COMMENT '状态，0已上传，1已完成',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '操作类型 1-修改失败 2-修改进行中',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2985 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

CREATE TABLE `order_product_match` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '匹配类型 1-订单更新 0-订单工资发放',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `match_field` varchar(500) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '身份匹配字段，多个匹配用“|”分割',
  `field_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '关联payment_sendwage_field 主键',
  `batch_number` varchar(20) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '本次上传Excel的批次号',
  `loan_amount` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '放款金额(单位分)',
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `wage_status` smallint(5) NOT NULL DEFAULT '0' COMMENT '工资发放状态：0-未发放  1-发放',
  `match_status` smallint(5) NOT NULL DEFAULT '0' COMMENT '匹配状态： 1-失败 2-成功 ',
  `update_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '确认更新状态 1-已更新 2-未更新',
  `date` char(11) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '发放哪个月的工资',
  `err` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '匹配失败原因',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '代理ID',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '记录状态 1-正常 0-删除',
  `commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '佣金（百分位）',
  `commision_unit` char(5) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '佣金单位（元、%）',
  `money` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '实际发放佣金（单位分）',
  `reason` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '订单失败原因',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `rate` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '利率',
  `periods` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '期数',
  `payment` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '还款方式',
  `remark` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '备注',
  `balance_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '结算类型 1-授信结算 2-放款结算',
  `platform_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '平台佣金（百分位）',
  `platform_unit` char(5) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '平台佣金单位（元、%）',
  `ladder_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '活动保存在订单里的活动佣金',
  PRIMARY KEY (`id`),
  KEY `idx_batch_number` (`batch_number`) USING BTREE,
  KEY `idx_field_id` (`field_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=190069 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='产品匹配工资记录';

CREATE TABLE `order_push` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `productId` varchar(15) NOT NULL DEFAULT '' COMMENT '产品id',
  `occourTime` varchar(20) NOT NULL DEFAULT '' COMMENT '进件时间',
  `refusedReason` varchar(355) NOT NULL DEFAULT '' COMMENT '拒绝原因',
  `custName` varchar(255) NOT NULL DEFAULT '' COMMENT '企业名称',
  `loanAmt` varchar(100) NOT NULL DEFAULT '' COMMENT '放款金额',
  `approveAmt` varchar(100) NOT NULL DEFAULT '' COMMENT '申请金额',
  `status` varchar(10) NOT NULL DEFAULT '' COMMENT '订单状态',
  `recommendChannel` varchar(30) NOT NULL DEFAULT '' COMMENT '渠道码',
  `push_time` varchar(20) NOT NULL DEFAULT '' COMMENT '推送时间',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  `prov` varchar(32) DEFAULT '' COMMENT '公司所在省',
  `city` varchar(32) DEFAULT '' COMMENT '公司所在市',
  `credit_composition` varchar(16) DEFAULT NULL COMMENT '额度构成',
  `annual_rate` varchar(15) DEFAULT NULL COMMENT '年化利率',
  PRIMARY KEY (`id`),
  KEY `idx_productId` (`productId`),
  KEY `idx_push_time` (`push_time`),
  KEY `idx_custName` (`custName`(191)) USING BTREE,
  KEY `idx_channel` (`recommendChannel`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=104484 DEFAULT CHARSET=utf8mb4 COMMENT='工单推送记录表';

CREATE TABLE `order_repayment_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '还款计划表主键ID',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品ID',
  `order_id` bigint(20) unsigned NOT NULL COMMENT '关联业务的订单ID',
  `loan_no` varchar(50) NOT NULL DEFAULT '' COMMENT '放款借据编号/提款订单号',
  `day_in_default` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '逾期天数',
  `due_date` varchar(20) NOT NULL DEFAULT '' COMMENT '还款日(yyyy-MM-dd)',
  `due_date_actual` varchar(20) NOT NULL DEFAULT '' COMMENT '实际还款日(yyyy-MM-dd)',
  `installment_interest_start_date` varchar(50) NOT NULL DEFAULT '' COMMENT '起息日(yyyy-MM-dd)',
  `installment_number` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '期数',
  `interest` varchar(20) NOT NULL DEFAULT '' COMMENT '该期未付利息(单位元 保留两位)',
  `interest_paid` varchar(20) NOT NULL DEFAULT '' COMMENT '该期实付利息(单位元 保留两位)',
  `late_fee` varchar(20) NOT NULL DEFAULT '' COMMENT '该期未付逾期费(单位元 保留两位)',
  `late_fee_paid` varchar(20) NOT NULL DEFAULT '' COMMENT '该期实付逾期费(单位元 保留两位)',
  `status` char(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '状态 1-正常 0-逾期',
  `paid_off` tinyint(3) DEFAULT NULL COMMENT '是否结清 1-结清 0-未结清',
  `principal` varchar(20) NOT NULL DEFAULT '' COMMENT '该期未付本金(单位元 保留两位)',
  `principal_paid` varchar(20) NOT NULL DEFAULT '' COMMENT '该期实付本金(单位元 保留两位)',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `pre_fee` varchar(20) NOT NULL DEFAULT '' COMMENT '手续费',
  `pay_amt` varchar(20) NOT NULL DEFAULT '' COMMENT '已还金额\n',
  `delay_amt` varchar(20) NOT NULL DEFAULT '' COMMENT '逾期金额',
  `delay_pay_amt` varchar(20) NOT NULL DEFAULT '' COMMENT '应还金额',
  `other_fee` varchar(20) NOT NULL DEFAULT '' COMMENT '未还其它费用',
  `other_fee_paid` varchar(20) NOT NULL DEFAULT '' COMMENT '已还其它费用',
  `compound_interest` varchar(20) NOT NULL DEFAULT '' COMMENT '未还复利',
  `compound_interest_paid` varchar(20) NOT NULL DEFAULT '' COMMENT '已还复利',
  PRIMARY KEY (`id`),
  KEY `idx_order` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=85696 DEFAULT CHARSET=utf8mb4 COMMENT='还款计划表';

CREATE TABLE `order_repayment_notify_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '还款计划表主键ID',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品ID',
  `order_id` bigint(20) unsigned NOT NULL COMMENT '关联业务的订单ID',
  `loan_no` varchar(50) NOT NULL DEFAULT '' COMMENT '放款借据编号/提款订单号',
  `installment_no_list` varchar(50) NOT NULL DEFAULT '' COMMENT '还款期数 ',
  `notify_type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '通知类型',
  `overdue_day` char(10) NOT NULL DEFAULT '' COMMENT '逾期天数',
  `paid_off` tinyint(3) NOT NULL COMMENT '是否结清 1-结清 0-未结清',
  `prefee` varchar(20) NOT NULL DEFAULT '' COMMENT '手续费(单位元 保留两位)',
  `repay_interest` varchar(20) NOT NULL DEFAULT '' COMMENT '已还利息(单位元 保留两位)',
  `repay_loan_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '已还本金(单位元 保留两位)',
  `repay_penalty` varchar(20) NOT NULL DEFAULT '' COMMENT '已还罚息(单位元 保留两位)',
  `repay_time` varchar(20) NOT NULL DEFAULT '' COMMENT '还款日期',
  `opt_status` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '操作结果 0-失败 1-成功',
  `sequence_number` varchar(100) NOT NULL DEFAULT '' COMMENT '三方平台请求序列号',
  `subsidy_days` char(10) NOT NULL DEFAULT '' COMMENT '贴息天数',
  `subsidy_interest` varchar(20) NOT NULL DEFAULT '' COMMENT '贴息金额(单位元 保留两位)',
  `repayment_type` varchar(50) NOT NULL DEFAULT '' COMMENT '还款类型',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=513955 DEFAULT CHARSET=utf8mb4 COMMENT='还款通知结果表';

CREATE TABLE `order_report_rel` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `report_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '对应基本信息表的id',
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`report_id`,`order_id`),
  KEY `auto_idx_order_report_rel_report_id` (`report_id`),
  KEY `auto_idx_order_report_rel_order_id` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COMMENT='订单报告关联关系表';

CREATE TABLE `order_sendwage_field` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '代理产品ID',
  `product_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '产品类别 ',
  `wage_status` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '工资发放状态 1-匹配中 2-匹配完成 3-发放中 4-已完成',
  `batch_number` varchar(15) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '批次号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `balance_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '结算类型 1-授信结算 0-放款结算',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=246 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='对应产品匹配规则主表';

CREATE TABLE `order_sendwage_field_rule` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `field_id` bigint(20) unsigned NOT NULL COMMENT '关联sp_idai_sendwage_rule的id',
  `wage_type` smallint(5) unsigned NOT NULL DEFAULT '1' COMMENT '1-身份核对类型，2-工资核对类型',
  `rule_key` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '字段key，当type为1即身份验证类型时，有\r\nuser_name: 用户姓名\r\nuser_idcard: 用户身份证\r\nuser_mobile: 用户手机号\r\ndaili_name: 代理姓名\r\ndaili_mobile: 代理手机号\r\nregister_time: 注册时间\r\n当type为2即工资核对类型时，有\r\nloans: 放款金额\r\nregister: 注册\r\nverified_register: 有效注册',
  `priority` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT 'excel模板中字段顺序，越小越靠前',
  `match_field_1` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '存储字段匹配规则内容，根据不同key有不同意义。\r\nuser_name: 为1表示姓名，为2表示姓氏\r\nuser_id_card: 为1表示匹配全部，为2表示匹配前X后X\r\nuser_mobile: 为1表示匹配全部，为2表示匹配前X后X\r\ndaili_name: 为1表示姓名，为2表示姓氏\r\ndaili_mobile: 为1表示匹配全部，为2表示匹配前X后X\r\nregister_time: 此处为空\r\nloans: 返点的数字\r\nregister: 工资金额数字\r\nverified_register: 工资金额数字',
  `match_field_2` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '存储字段匹配规则内容，根据不同key有不同意义，只写有意义的key，不写表示此处应为空。\r\nuser_id_card: match_field_1为2，此处表示匹配的前X位\r\nuser_mobile: match_field_1为2，此处表示匹配的前X位\r\ndaili_mobile: match_field_1为2，此处表示匹配的前X位\r\n',
  `match_field_3` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '存储字段匹配规则内容，根据不同key有不同意义，只写有意义的key，不写表示此处应为空。\r\nuser_id_card: match_field_1为2，此处表示匹配的后X位\r\nuser_mobile: match_field_1为2，此处表示匹配的后X位\r\ndaili_mobile: match_field_1为2，此处表示匹配的后X位\r\n',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '记录状态 1-正常 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='对应每种产品发放工资匹配规则表';

CREATE TABLE `order_sendwage_rule` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `rule_key` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '身份匹配规则字段',
  `rule_name` varchar(100) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '规则字段名称',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-有效 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `order_status` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) unsigned NOT NULL COMMENT '产品id',
  `status_desc` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '订单状态描述',
  `status_class` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '所属状态分类 ： 1-申请中 2-处理中 3-已结算 4-已失败 5-延迟结算（信用卡单独使用）',
  `amount_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否有额度  0 -无 1-申请额度 2-审批额度 3-放款额度 4-结算额度',
  `b_enable` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '是否可用 1-可用 0-不可用',
  `product_group` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '相同状态产品组',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '备注',
  `sort` int(20) NOT NULL DEFAULT '0' COMMENT '排序值 降序排列',
  `expire` int(4) NOT NULL DEFAULT '1' COMMENT '状态是否可失效：0否1是',
  `expire_time` int(11) unsigned NOT NULL DEFAULT '30' COMMENT '过期时间(天)',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `order_state` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '订单状态新分类: 1-申请中  2-授信成功 3-放款成功 4-已失败',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1529 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单状态表';

CREATE TABLE `order_status_process_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `product_id` int(10) unsigned NOT NULL COMMENT '产品id',
  `status_id` int(10) unsigned NOT NULL COMMENT 'order_status 主键id',
  `expire_time` int(11) unsigned NOT NULL DEFAULT '30' COMMENT '过期时间(天)',
  `classify_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否自定义状态 1-是 0-否',
  `status_class` tinyint(3) NOT NULL COMMENT '所属状态分类 ： 1-申请中 2-处理中 3-已结算 4-已失败 5-延迟结算（信用卡单独使用）',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `expire_push` tinyint(5) NOT NULL DEFAULT '0' COMMENT '过期crm推送状态',
  `push_days` varchar(255) NOT NULL DEFAULT '' COMMENT '推送的天数-提前推送1,5',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_product_id_status_id` (`product_id`,`status_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2645 DEFAULT CHARSET=utf8mb4 COMMENT='产品处理中订单过期时间配置表';

CREATE TABLE `order_stay_update_push_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) NOT NULL COMMENT '产品id',
  `order_id` bigint(20) NOT NULL COMMENT '订单id',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '推送时间',
  `content` varchar(255) NOT NULL DEFAULT '' COMMENT '推送内容',
  `result` varchar(64) NOT NULL DEFAULT '' COMMENT '推送结果',
  `status_desc` varchar(20) NOT NULL DEFAULT '' COMMENT '推送状态',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `ind` (`product_id`,`order_id`,`status_desc`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=38344 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='待更新状态订单推送';

CREATE TABLE `order_test` (
  `company_name` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `order_unusual_batch_number` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `batch_number` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '批处理编号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '是否启用 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `balance_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '结算类型 1-授信结算 2-放款结算',
  `sys_id` bigint(20) NOT NULL COMMENT '操作人员id',
  `sys_name` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '操作人员',
  `wage_status` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '工资状态 0-未发放；1-已发放',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4016 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `order_update_commission_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单佣金（百分位）',
  `unit` char(5) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '订单佣金单位（元、%）',
  `platform_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '平台佣金（百分位）',
  `platform_unit` char(5) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '平台佣金单位（元、%）',
  `sys_id` int(11) NOT NULL COMMENT '操作人员id',
  `sys_name` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '操作人员',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `inx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COMMENT='后台工资匹配佣金更新记录表';

CREATE TABLE `order_xinwang_callback_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `partner_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '渠道码',
  `product_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '产品码',
  `merchant_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '商户号',
  `org_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '机构名称',
  `org_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '机构码',
  `employee_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '员工姓名',
  `employee_phone` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '员工手机',
  `customer_number` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '客户号',
  `credit_results` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '授信结果',
  `credit_pass_date` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '授信通过日期',
  `credit_amount` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '授信金额',
  `credit_status` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '授信状态',
  `first_loan_date` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '首次放款日期',
  `first_loan_amount` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '首次放款金额',
  `applicate_date` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '授信申请日期',
  `biz_date` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '业务日期yyyy-MM-dd',
  `business_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '企业名称',
  `credit_results_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '授信结果 0-通过；1-否决；2-审批中;3-待面签',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE,
  KEY `idx_business_name` (`business_name`) USING BTREE,
  KEY `idx_biz_date` (`biz_date`) USING BTREE,
  KEY `idx_employee_name` (`employee_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=135071 DEFAULT CHARSET=utf8mb4 COMMENT='新网推送记录表';

CREATE TABLE `org_sync_data` (
  `id` int(10) NOT NULL,
  `type` tinyint(3) NOT NULL COMMENT '1-产品 2-素材 3-产品分类 4-海报 5-产品准入规则',
  `org_team_id` int(10) NOT NULL COMMENT 'org_team表id',
  `sync_data` varchar(800) NOT NULL DEFAULT '',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='同步机构运营表（存储同步失败数据）';

CREATE TABLE `org_team` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `sign` varchar(500) NOT NULL DEFAULT '' COMMENT '机构签名',
  `org_rpc` varchar(255) NOT NULL DEFAULT '' COMMENT '合作机构运营后台rpc',
  `org_name` varchar(255) NOT NULL DEFAULT '' COMMENT '机构运营后台名称',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='运营机构合作表';

CREATE TABLE `overdue_customer` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `company_name` varchar(50) NOT NULL DEFAULT '' COMMENT '产品名称',
  `tax_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `province` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '(公司注册地)省份',
  `city` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '(公司注册地)城市',
  `industry` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '行业',
  `apply_name` varchar(50) NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `apply_phone` char(11) NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `verify_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '审核额度(万)',
  `loan_amount` varchar(20) NOT NULL DEFAULT '' COMMENT '放款额度(万)',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '经纪人id',
  `status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '校验状态：1-校验失败 2-校验成功',
  `err` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '核验失败原因',
  `month` char(7) NOT NULL DEFAULT '' COMMENT '所属月份',
  `overdue_status` tinyint(3) DEFAULT NULL COMMENT '逾期状态：0-正常 1-已还款 2-逾期 ',
  `due_time` char(11) NOT NULL DEFAULT '' COMMENT '应还款时间',
  `record_num` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '记录次数',
  `remark` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '运营备注',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `operate_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '运营人员id',
  `sys_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '后台操作者ID',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '更新时间',
  `record_time` timestamp NULL DEFAULT NULL COMMENT '最新纪录时间',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`) USING BTREE,
  KEY `idx_common` (`product_id`,`company_name`) USING BTREE,
  KEY `idx_add_time` (`add_time`) USING BTREE,
  KEY `idx_order_id` (`order_id`) USING BTREE,
  KEY `idx_share_id` (`share_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7129 DEFAULT CHARSET=utf8mb4 COMMENT='逾期客户表';

CREATE TABLE `overdue_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `overdue_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '逾期客户表主键ID',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `due_time` char(16) NOT NULL DEFAULT '' COMMENT '应还款时间',
  `repayment_time` varchar(20) NOT NULL DEFAULT '' COMMENT '还款时间',
  `overdue_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '逾期状态：0-正常 1-已还款 2-逾期 ',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_overdue_id` (`overdue_id`) USING BTREE,
  KEY `idx_add_time` (`add_time`) USING BTREE,
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=301740 DEFAULT CHARSET=utf8mb4 COMMENT='逾期记录表';

CREATE TABLE `person_enterprise_base` (
  `id` bigint(16) NOT NULL AUTO_INCREMENT,
  `id_card` varchar(20) NOT NULL DEFAULT '' COMMENT '身份证号码',
  `content` text COMMENT '人企接口官方返回的json数据',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `latest_time` varchar(32) NOT NULL DEFAULT '' COMMENT '最新调用官方接口时间',
  PRIMARY KEY (`id`),
  KEY `idx_id_card` (`id_card`) USING BTREE,
  KEY `idx_latest_time` (`latest_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=24350 DEFAULT CHARSET=utf8mb4 COMMENT='调用三方人企接口原始数据';

CREATE TABLE `person_enterprise_info` (
  `id` bigint(16) NOT NULL AUTO_INCREMENT,
  `id_card` varchar(20) NOT NULL DEFAULT '' COMMENT '身份证号码',
  `company_name` varchar(100) NOT NULL DEFAULT '' COMMENT '公司名称',
  `credit_code` varchar(64) NOT NULL DEFAULT '' COMMENT '社会统一信用编码',
  `legal_person_name` varchar(64) NOT NULL DEFAULT '' COMMENT '法定代表人名称',
  `relationship` varchar(128) NOT NULL DEFAULT '' COMMENT '查询人与企业关联',
  `relationship_desc` varchar(256) NOT NULL DEFAULT '' COMMENT '查询人与企业关联 描述信息',
  `estiblish_time` varchar(64) NOT NULL DEFAULT '' COMMENT '注册时间',
  `reg_status` varchar(64) NOT NULL DEFAULT '' COMMENT '企业状态',
  `industry` varchar(64) NOT NULL DEFAULT '' COMMENT '行业',
  `company_org_type` varchar(64) NOT NULL DEFAULT '' COMMENT '企业类型',
  `reg_number` varchar(64) NOT NULL DEFAULT '' COMMENT '注册号',
  `reg_capital` varchar(64) NOT NULL DEFAULT '' COMMENT '注册资本',
  `reg_capital_currency` varchar(64) NOT NULL DEFAULT '' COMMENT '注册币种',
  `invest_rate` varchar(32) NOT NULL DEFAULT '' COMMENT '股份占比',
  `stockholder` varchar(1000) NOT NULL DEFAULT '' COMMENT '股份信息',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `latest_time` varchar(32) NOT NULL DEFAULT '' COMMENT '最新调用官方接口时间',
  `base` varchar(32) NOT NULL DEFAULT '' COMMENT '省份简称',
  PRIMARY KEY (`id`),
  KEY `idx_id_card` (`id_card`) USING BTREE,
  KEY `idx_latest_time` (`latest_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=79852 DEFAULT CHARSET=utf8mb4 COMMENT='查询人关联企业信息';

CREATE TABLE `person_message` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) NOT NULL COMMENT '操作用户',
  `classif_id` int(10) NOT NULL DEFAULT '0' COMMENT '分类id',
  `message_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '消息id',
  `content` varchar(8000) NOT NULL DEFAULT '' COMMENT '消息内容',
  `jump_url` varchar(255) NOT NULL DEFAULT '' COMMENT '跳转url',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_userid_state_addtime_messageid_classifid` (`user_id`,`state`,`add_time`,`message_id`,`classif_id`)
) ENGINE=InnoDB AUTO_INCREMENT=358272 DEFAULT CHARSET=utf8mb4 COMMENT='消息推送记录表';

CREATE TABLE `plus_order_apply_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `phone` varchar(15) NOT NULL DEFAULT '' COMMENT '手机号',
  `name` varchar(50) NOT NULL DEFAULT '' COMMENT '姓名',
  `idCard` varchar(30) NOT NULL DEFAULT '' COMMENT '身份证号',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26479 DEFAULT CHARSET=utf8mb4 COMMENT='蓝经纪+订单申请信息记录';

CREATE TABLE `pop` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `adv_type` int(11) NOT NULL COMMENT '广告图位置类别 1-首页 2-推项目 3-商学院 4-工作台 5-项目详情页',
  `product_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '产品id',
  `b_enable` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否开启弹窗 1-开启 0-关闭',
  `popup_type` int(11) NOT NULL COMMENT '弹窗类型 1-网站连接 2-文章获客 3-项目 4-课程  5-活动 6-VIP权益 7-app下载 8-通知',
  `scheme` varchar(255) NOT NULL DEFAULT '',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '关联业务id (例如 根据产品id 跳转到对应的页面等)',
  `url` varchar(500) NOT NULL DEFAULT '' COMMENT '跳转链接',
  `group_type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '用户分群 1-7天、2-15天、3-30天、4-60天注册',
  `appear_times` int(11) NOT NULL DEFAULT '0' COMMENT '出现次数 仅首次打开出现-1 刷新后出现-2 一天一次-3',
  `timing_status` tinyint(3) NOT NULL COMMENT '是否开启定时 1-开启定时 2-不开启定时',
  `start_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '开始时间',
  `end_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '结束时间',
  `pop_url` varchar(500) NOT NULL DEFAULT '' COMMENT 'banner图',
  `push_by` tinyint(3) NOT NULL DEFAULT '0' COMMENT '推送人群依据0：全部用户 1：普通用户 2：会员用户 3：用户分群 4：个别用户',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=370 DEFAULT CHARSET=utf8mb4 COMMENT='弹窗配置表';

CREATE TABLE `popup_mgr` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `popup_location` tinyint(3) DEFAULT NULL COMMENT '弹窗位置（1-产品中心 2-工作台）',
  `popup_type` tinyint(3) DEFAULT NULL COMMENT '弹窗类型（1-产品 2-网站链接 3-通知）',
  `user_identity` tinyint(3) DEFAULT '0' COMMENT '0-默认全部用户 1-普通用户 2-高级用户 3-企业用户',
  `appear_count` tinyint(3) DEFAULT NULL COMMENT '出现次数（1-刷新后出现 2-仅首次打开后出现 3-一天一次）',
  `start_time` varchar(30) NOT NULL COMMENT '开始时间',
  `end_time` varchar(30) NOT NULL COMMENT '结束时间',
  `popup_img` varchar(255) DEFAULT NULL COMMENT '上传弹窗图片',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '状态',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='弹窗管理';

CREATE TABLE `pop_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `biz_type` tinyint(3) NOT NULL COMMENT '业务种类 1-弹窗 2-通知',
  `third_id` int(11) NOT NULL DEFAULT '0' COMMENT '第三方id（此处为消息id）',
  `biz_id` int(11) NOT NULL,
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=41778 DEFAULT CHARSET=utf8mb4 COMMENT='用户弹窗表';

CREATE TABLE `poster` (
  `id` bigint(5) unsigned NOT NULL AUTO_INCREMENT COMMENT '霸屏海报Id',
  `covers` varchar(255) NOT NULL COMMENT '海报封面',
  `recomm_status` tinyint(3) NOT NULL DEFAULT '2' COMMENT '是否推荐 1-推荐 2-不推荐',
  `type` int(5) NOT NULL DEFAULT '0' COMMENT '区别不同海报 霸屏海报1 项目进件海报2 招募海报3',
  `biz_id` int(10) NOT NULL COMMENT '所属类别关联 classif表',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `slave_status` tinyint(5) unsigned NOT NULL DEFAULT '1' COMMENT '子账户显示状态 1-显示 2-不显示',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '排序字段 默认-0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=820 DEFAULT CHARSET=utf8mb4 COMMENT='海报表';

CREATE TABLE `process_apply_flow_config` (
  `id` bigint(10) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `name` varchar(255) NOT NULL COMMENT '标题头',
  `sort` tinyint(5) NOT NULL DEFAULT '0' COMMENT '排序',
  `order_status` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '对应 order_status 主键id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COMMENT='产品申请的流程配置信息';

CREATE TABLE `process_bank_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL COMMENT '订单id',
  `bank_no` varchar(100) NOT NULL DEFAULT '' COMMENT '个人银行卡号',
  `bank_name` varchar(100) NOT NULL DEFAULT '' COMMENT '银行卡所属机构',
  `bank_of_open` varchar(100) NOT NULL DEFAULT '' COMMENT '开户支行',
  `bank_mobile` varchar(100) NOT NULL DEFAULT '' COMMENT '银行卡预留手机号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=18667 DEFAULT CHARSET=utf8mb4 COMMENT='银行卡信息';

CREATE TABLE `process_customer_card_rel` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` bigint(20) NOT NULL COMMENT 'C端用户id',
  `card_id` bigint(20) NOT NULL COMMENT 'process_ocr_id_card 主键id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_customer_id` (`customer_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=19715 DEFAULT CHARSET=utf8mb4 COMMENT='用户身份证信息关联表';

CREATE TABLE `process_customer_face` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `customer_id` bigint(20) NOT NULL DEFAULT '0' COMMENT 'C端用户id',
  `name` varchar(50) NOT NULL DEFAULT '' COMMENT '姓名',
  `id_card` varchar(20) NOT NULL DEFAULT '' COMMENT '身份证号码',
  `face_img` varchar(255) NOT NULL DEFAULT '' COMMENT '人脸照片地址',
  `face_check_status` varchar(10) NOT NULL DEFAULT '0' COMMENT '人脸核验状态 1-是 0-否',
  `state` tinyint(11) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `customer_id` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1468 DEFAULT CHARSET=utf8mb4 COMMENT='用户人脸识别信息';

CREATE TABLE `process_customer_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '分享人id',
  `phone` char(11) NOT NULL DEFAULT '' COMMENT '用户手机号',
  `open_id` varchar(60) NOT NULL DEFAULT '' COMMENT '微信 open_id',
  `union_id` varchar(60) NOT NULL DEFAULT '' COMMENT '微信 union_id',
  `code` varchar(32) NOT NULL DEFAULT '' COMMENT '用户身份标识',
  `nick_name` varchar(255) NOT NULL DEFAULT '' COMMENT '用户昵称',
  `real_name` varchar(255) NOT NULL DEFAULT '' COMMENT '用户真实姓名',
  `id_card` varchar(255) NOT NULL DEFAULT '' COMMENT '用户身份证号',
  `wechat_id` varchar(50) NOT NULL DEFAULT '' COMMENT '微信号',
  `head_img` varchar(255) NOT NULL DEFAULT '' COMMENT '用户头像',
  `user_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '用户状态 0-默认 1-正常 ',
  `product_id` int(11) NOT NULL DEFAULT '0' COMMENT '产品id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=29983 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='c端用户表';

CREATE TABLE `process_login_out_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` bigint(20) NOT NULL COMMENT 'C端用户id',
  `remark` varchar(32) NOT NULL DEFAULT '' COMMENT '备注',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_customer_id` (`customer_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='全流程C端用户退出登录日志';

CREATE TABLE `process_ocr_business_license` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL COMMENT '订单id',
  `company_name` varchar(100) NOT NULL DEFAULT '' COMMENT '公司名称',
  `tax_no` varchar(64) NOT NULL DEFAULT '' COMMENT '社会信用代码',
  `legal_person` varchar(64) NOT NULL DEFAULT '' COMMENT '法人',
  `business_scope` text NOT NULL COMMENT '经营范围',
  `composition_form` varchar(255) NOT NULL DEFAULT '' COMMENT '组成形式',
  `card_number` varchar(128) NOT NULL DEFAULT '' COMMENT '证件编号',
  `registered_capital` varchar(32) NOT NULL DEFAULT '' COMMENT '注册资本',
  `valid_period` varchar(32) NOT NULL DEFAULT '' COMMENT '有效期',
  `actual_capital` varchar(32) NOT NULL DEFAULT '' COMMENT '实收资本',
  `valid_period_start_date` varchar(32) NOT NULL DEFAULT '' COMMENT '有效期起始日期',
  `valid_period_end_date` varchar(32) NOT NULL DEFAULT '' COMMENT '有效期终止日期',
  `approval_date` varchar(32) NOT NULL DEFAULT '' COMMENT '核准日期',
  `establishment_date` varchar(32) NOT NULL DEFAULT '' COMMENT '成立日期',
  `tax_registration_number` varchar(128) NOT NULL DEFAULT '' COMMENT '税务登记号',
  `address` varchar(128) NOT NULL DEFAULT '' COMMENT '详细经营地址',
  `registration_authority` varchar(128) NOT NULL DEFAULT '' COMMENT '登记机关',
  `enterprise_ype` varchar(128) NOT NULL DEFAULT '' COMMENT '企业类型',
  `img_url` varchar(128) NOT NULL DEFAULT '' COMMENT '营业执照图片地址',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `business_address_code` varchar(128) NOT NULL DEFAULT '' COMMENT '只传递省市区中区的编码即可\n例如：220000-220200-220201(吉林省吉林市市辖区)，则只传递220201即可',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=19259 DEFAULT CHARSET=utf8mb4 COMMENT='C端用户营业执照识别信息';

CREATE TABLE `process_ocr_id_card` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` bigint(20) NOT NULL COMMENT 'C端用户id',
  `name` varchar(50) NOT NULL DEFAULT '' COMMENT '姓名',
  `id_card` varchar(20) NOT NULL DEFAULT '' COMMENT '身份证号码',
  `nation` varchar(50) NOT NULL DEFAULT '' COMMENT '民族',
  `address` varchar(128) NOT NULL DEFAULT '' COMMENT '身份证籍贯地址',
  `birthday` varchar(32) NOT NULL DEFAULT '' COMMENT '出生日期',
  `gender` char(3) NOT NULL DEFAULT '' COMMENT '性别',
  `expiry_date` varchar(32) NOT NULL DEFAULT '9999-12-31' COMMENT '失效日期',
  `issuing_authority` varchar(50) NOT NULL DEFAULT '' COMMENT '签发机关',
  `issuing_date` varchar(32) NOT NULL DEFAULT '' COMMENT '签发日期',
  `front_card_img` varchar(128) NOT NULL DEFAULT '' COMMENT '身份证正面图片地址',
  `back_card_img` varchar(128) NOT NULL DEFAULT '' COMMENT '身份证反面图片地址',
  `islong_term_valid` char(2) NOT NULL DEFAULT '' COMMENT '证件有效期是否长期 1-是 0-否',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`customer_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=20198 DEFAULT CHARSET=utf8mb4 COMMENT='用户身份证ocr 识别信息';

CREATE TABLE `process_order_collect_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6730 DEFAULT CHARSET=utf8mb4 COMMENT='全流程 点击采集查询进度按钮日志表';

CREATE TABLE `process_order_err_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `opt_status` smallint(5) NOT NULL COMMENT '执行结果 0-成功 1-失败 2-处理中',
  `status_code` varchar(50) NOT NULL DEFAULT '' COMMENT '状态码',
  `status_msg` varchar(200) NOT NULL DEFAULT '' COMMENT '结果说明',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `opt_type` varchar(20) DEFAULT '' COMMENT '执行类型：空/xyd-小雨点；jd-collection-京东税票采集；jd-credit-京东授信申请',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE,
  KEY `idx_add_time` (`add_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=25741 DEFAULT CHARSET=utf8mb4 COMMENT='全流程 同步信息官方同步接口给与失败记录';

CREATE TABLE `process_order_flow_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `flow_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '流程id',
  `status` tinyint(5) NOT NULL DEFAULT '0' COMMENT '完成状态 0-默认未填写 1-已完成 2-未完成',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE COMMENT '订单id索引'
) ENGINE=InnoDB AUTO_INCREMENT=99937 DEFAULT CHARSET=utf8mb4 COMMENT='订单信息填写流程记录表';

CREATE TABLE `process_product_apply_dict` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `key_name` varchar(120) NOT NULL DEFAULT '' COMMENT '描述信息',
  `key_value` varchar(255) NOT NULL DEFAULT '' COMMENT '编码',
  `sort` tinyint(255) NOT NULL DEFAULT '0' COMMENT '排序',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `group_name` varchar(255) NOT NULL DEFAULT '' COMMENT '分组的名称',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_group_name_and_product_id` (`product_id`,`group_name`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='产品申请配置字典（用于前端下拉选择填写的）';

CREATE TABLE `process_product_area` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `code` varchar(20) NOT NULL DEFAULT '' COMMENT '地区code值',
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '地区名称',
  `level` char(3) NOT NULL DEFAULT '' COMMENT '地区级别',
  `name_en` varchar(100) NOT NULL DEFAULT '' COMMENT '地区英文名称',
  `name_abbr` varchar(100) NOT NULL DEFAULT '' COMMENT '地区简称',
  `city_code` varchar(20) NOT NULL DEFAULT '' COMMENT '城市code值',
  `province_code` varchar(20) NOT NULL DEFAULT '' COMMENT '省份code值',
  `is_available` smallint(3) unsigned NOT NULL DEFAULT '1' COMMENT '是否展示 1-是 0-否',
  `version` varchar(20) NOT NULL DEFAULT '' COMMENT '版本',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `ux_code` (`code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3645 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='全流程产品地区';

CREATE TABLE `process_product_bank` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `code` varchar(64) NOT NULL DEFAULT '' COMMENT '银行编码',
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '银行名称',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=492 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='全流程产品银行卡信息';

CREATE TABLE `process_product_user_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`product_id`,`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COMMENT='经纪人不走营销注册页面配置';

CREATE TABLE `process_relation_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `person_contact_name` varchar(100) NOT NULL DEFAULT '' COMMENT '联系人姓名',
  `person_contact_phone` varchar(100) NOT NULL DEFAULT '' COMMENT '联系人手机号',
  `person_contact_relation` varchar(100) NOT NULL DEFAULT '' COMMENT '联系人与借款人关系',
  `company_contact_relation` varchar(100) NOT NULL DEFAULT '' COMMENT '联系人与企业关系',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=17944 DEFAULT CHARSET=utf8mb4 COMMENT='紧急联系人信息';

CREATE TABLE `process_spare_relation_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `contact_reserve_name` varchar(100) NOT NULL DEFAULT '' COMMENT '财务联系人姓名',
  `contact_reserve_phone` varchar(100) NOT NULL DEFAULT '' COMMENT '财务联系人手机号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=17944 DEFAULT CHARSET=utf8mb4 COMMENT='备用联系人信息';

CREATE TABLE `process_supplementary_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `residential_address_code` varchar(100) NOT NULL DEFAULT '' COMMENT '借款人居住地区(地区/县 码值)',
  `residential_address` varchar(200) NOT NULL DEFAULT '' COMMENT '借款人详细地址(精确至门牌号)',
  `marital_status` varchar(200) NOT NULL DEFAULT '' COMMENT '婚姻状况：10-未婚\n 20-已婚 \n40-离异\n 30-丧偶',
  `living_conditions` varchar(200) NOT NULL DEFAULT '' COMMENT '是否有本地房产/现居住地属性：1-自有 \n3-租赁\n 5-亲属所有 \n7-其他',
  `education` varchar(200) NOT NULL DEFAULT '' COMMENT '学历: \n10-研究生 \n20-本科 \n30-大专\n 40-中专、职高、技校 \n60-高中\n 70-初中 \n80-小学 \n90-其它',
  `degree` varchar(200) NOT NULL DEFAULT '' COMMENT '学位： \n5-无 \n4-学士\n 3-硕士 \n2-博士 \n1-名誉博士',
  `occupation` varchar(200) NOT NULL DEFAULT '' COMMENT '职业： \n11-国家公务员 13-专业技术人员 17-职员 21-企业管理人员 24-工人 27-农民 31-学生 37-现役军人 51-自由职业者 54-个体经营者 70-无业人员 80-退（离）休人员 90-其他',
  `city_code` varchar(20) NOT NULL DEFAULT '' COMMENT '城市code值',
  `province_code` varchar(20) NOT NULL DEFAULT '' COMMENT '省份code值',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=17944 DEFAULT CHARSET=utf8mb4 COMMENT='补充资料信息';

CREATE TABLE `product` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `product_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '产品名称',
  `p_classif` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '父分类',
  `child_classif` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '子分类',
  `product_type` tinyint(4) DEFAULT '0' COMMENT '蓝鲸纪plus产品分类: 1 企业贷款, 2 个人贷款',
  `logo` varchar(500) NOT NULL DEFAULT '' COMMENT 'logo',
  `product_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '产品状态：1-上架 2-维护中 3-下架',
  `customer_desc` varchar(64) NOT NULL DEFAULT '' COMMENT '项目特点（针对申请客户群体展示）',
  `broker_desc` varchar(64) NOT NULL DEFAULT '' COMMENT '项目特点（针对经纪人群体展示）',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '排序值 越大越靠前(逆序）',
  `broker_num` decimal(12,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '经纪人推广基数（万）',
  `wage_num` decimal(12,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '发放工资初始值（万）',
  `credit_num` decimal(12,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '已放款（万）',
  `success_customer_num` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '成功客户数量',
  `promote_num` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '月推数量',
  `average_lines` decimal(12,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '件均额度',
  `high_lines` decimal(12,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '最高额度',
  `year_rate` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '年化利率',
  `rs_way` varchar(16) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '还款方式',
  `rs_limit` varchar(16) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '还款期限',
  `product_label_str` varchar(500) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '选中的项目标签json字符串 [{"name":"单笔最高5000","value":""},{"name":"最高额度","value":"50"}]',
  `show_data_str` varchar(500) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '展示数据json字符串productLabelStr [{"name":"单笔最高8000","value":"","labelType":0,"unit":""},{"name":"经纪人推广","value":"80","labelType":2,"unit":"万"}]',
  `singlecard_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否是单卡链接 1-是 0-否',
  `link` varchar(500) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '输入的跳转链接',
  `link_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '推广链接类型 0-链接 1-二维码或小程序码 2-三方平台',
  `threshold` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '申请阀值',
  `apply_threshold` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '申请阀值状态 0-无限制 1-有限制',
  `apply_limit_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '申请限制状态 1-开启 0-关闭',
  `notice` varchar(255) NOT NULL DEFAULT '' COMMENT '提示通知',
  `notice_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否开启提示，0-未开启，1开启',
  `apply_poster` varchar(1500) NOT NULL DEFAULT '' COMMENT '进件海报，多个用逗号分割',
  `recruiting_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '招募海报状态，0-未开启，1开启',
  `recruiting_poster` varchar(1500) NOT NULL DEFAULT '' COMMENT '招募海报，多个用逗号分割',
  `apply_field` varchar(600) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '申请表单字段json串  {"companyField":["company","texNo"],"personalField":["userName","phone"]}',
  `order_overdue_time` int(11) unsigned NOT NULL DEFAULT '30' COMMENT '过期时间(天)',
  `process_overdue_time` int(11) NOT NULL DEFAULT '30' COMMENT '处理中的过期时间',
  `apply_top_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '申请头部图，0-未开启，1开启',
  `apply_top_img` varchar(500) NOT NULL DEFAULT '' COMMENT '申请头部图片地址',
  `channel_top_status` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `channel_top_img` varchar(500) NOT NULL DEFAULT '' COMMENT '渠道商头部图',
  `reg_top_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '项目注册头部图，0-未开启，1开启',
  `reg_top_img` varchar(500) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '项目注册头部图片地址',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `foreign_status` smallint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否给第三方使用',
  `api_status` smallint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否api对接 1-是 0-否',
  `login_url` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '联合登录产品的注册url',
  `apply_address` varchar(2000) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '申请地区字段json串',
  `limit_age` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '风控年龄范围字符串',
  `limit_phone_head` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '风控手机号码头部',
  `limit_address` varchar(2000) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '申请限制地区字段json串（回显用）',
  `banner_status` smallint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否已添加banner图 1-是 0-否',
  `banner_img` varchar(500) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '添加banner图片地址路径',
  `project_status` smallint(3) unsigned NOT NULL DEFAULT '0' COMMENT '项目特点是否开启状态 1-是 0-否',
  `tax_receipt_path` varchar(600) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '税票采集工具地址',
  `show` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '是否显示默认显示',
  `fixed_repay` varchar(255) DEFAULT NULL COMMENT '固定还款日',
  `need_check_invoice` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '产品是否需要校验发票 1-是 0-否',
  `status_up_time` datetime DEFAULT NULL COMMENT '产品变更为上架状态的时候变更时间',
  `special_repayment_url` varchar(255) DEFAULT '' COMMENT '定制化还款链接',
  `financial_org_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '金融机构id',
  `channel_poster` varchar(1500) NOT NULL DEFAULT '' COMMENT '\r\n设置渠道&机构专属海报，多个用逗号分割',
  `pc_apply_set` tinyint(5) NOT NULL DEFAULT '1' COMMENT 'pc端申请设置 1-二维码申请 2-链接申请（默认用的二维码申请）',
  `jump_product` varchar(10) NOT NULL DEFAULT '' COMMENT '跳转产品',
  `loan_control` tinyint(3) NOT NULL DEFAULT '0' COMMENT '放款控制 0-关闭1-开启',
  `high_judge` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0:不走优质1走优质判断',
  `link_paper_work` text CHARACTER SET utf32 COMMENT '链接文案配置',
  `institution_name` varchar(60) DEFAULT NULL COMMENT '机构名称',
  `product_code` varchar(3) DEFAULT NULL COMMENT '产品编码',
  `withdraw_category` varchar(30) DEFAULT NULL COMMENT '结算主体 1-财金 2-小融 3-微云',
  `is_api_get_loan_progress` tinyint(3) DEFAULT NULL COMMENT '是否API获取贷款进度 1-是 0-否',
  `channel_code` varchar(255) DEFAULT '' COMMENT '进件渠道码,多个用逗号分隔',
  `platform_code` varchar(1500) DEFAULT NULL COMMENT '平台码',
  PRIMARY KEY (`id`),
  KEY `idx_pclass_over` (`p_classif`,`order_overdue_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=973 DEFAULT CHARSET=utf8mb4 COMMENT='产品表';

CREATE TABLE `product_area_link` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `product_id` int(10) unsigned NOT NULL COMMENT '产品id',
  `province` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '省',
  `city` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '市',
  `link` varchar(500) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '输入的跳转链接',
  `link_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '推广链接类型 0-链接 1-二维码或小程序码 2-三方平台',
  `remark` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `link_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '链接状态类型： 0-默认（不区分其他状态） 1-申请状态链接 2-提款状态链接 3-还款状态链接',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`product_id`,`province`) USING BTREE,
  KEY `idx_product_id` (`product_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=128 DEFAULT CHARSET=utf8mb4 COMMENT='产品多地区申请链接（二维码）配置';

CREATE TABLE `product_blacklist` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '产品黑名单 id',
  `product_id` int(10) unsigned DEFAULT NULL COMMENT '产品id',
  `user_id` int(10) unsigned DEFAULT NULL COMMENT '用户id',
  `black_status` tinyint(1) unsigned DEFAULT '1' COMMENT '是否拉黑 0：否 1：是',
  `type` smallint(2) NOT NULL DEFAULT '0' COMMENT '限制类型 0：单个产品推广 1：产品推广 2：登录 3：提现 4：限制申请量',
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '备注',
  `value` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'type为4时，存储申请量',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `index_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='黑名单表';

CREATE TABLE `product_classif` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '项目分类id',
  `pid` int(10) NOT NULL COMMENT '父级编号',
  `banner` varchar(255) NOT NULL DEFAULT '' COMMENT 'banner图',
  `name` varchar(190) NOT NULL DEFAULT '' COMMENT '分类名称',
  `logo` varchar(255) NOT NULL DEFAULT '' COMMENT 'logo',
  `category` int(11) DEFAULT '0' COMMENT '客群（产品大类） 1-企业 2-个人',
  `sort` int(10) NOT NULL DEFAULT '0' COMMENT '排序值',
  `desc` varchar(255) DEFAULT NULL COMMENT '产品分类描述',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='产品分类表';

CREATE TABLE `product_commission` (
  `product_id` int(10) unsigned NOT NULL COMMENT '产品id',
  `commission_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否开启佣金配置（0否,1是）',
  `direct_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '直推佣金 精确到分）',
  `level_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '出师佣金 精确到分',
  `great_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '越级佣金 精确到分',
  `unit` varchar(10) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '单位（%，元）',
  `vip_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT 'vip直推奖 精确到分',
  `special_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否开启专属返佣（0否，1是）',
  `special_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '专属返佣佣金 精确到分',
  `special_trigger_unit` tinyint(3) NOT NULL DEFAULT '0' COMMENT '专属返佣触发类型：0 结算订单（笔），1 放款总金额（元）',
  `special_trigger_price` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '专属返佣触发价格',
  `special_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '专属返佣开启设置时间',
  `balance_type` varchar(100) NOT NULL DEFAULT '' COMMENT '结算类型 实时结，T+1结',
  `report_time` timestamp NULL DEFAULT NULL COMMENT '报备时间',
  `report_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否开启报备结算（0否，1是）',
  `vip_commission_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否开启vip直推奖（0否，1是）',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `units` varchar(10) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '出师、越级 单位（%，元）',
  `credit_direct_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '授信直推佣金 精确到分',
  `deduct_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '提成类型 : 0-放款提成 1-授信提成',
  `credit_unit` varchar(10) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '授信单位（%，元）',
  `credit_vip_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '授信vip直推奖 精确到分',
  `settle_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '直推结算类型 0-放款结算 1-授信结算 2-授信放款结算',
  `credit_direct_commission_rule` varchar(255) DEFAULT NULL COMMENT '授信直推佣金 奖励规则',
  `reward_rule` text COMMENT '奖励规则',
  `is_partner_reward` tinyint(3) DEFAULT NULL COMMENT '是否合伙人奖励(1-是 0-否)',
  `direct_commission_rule` varchar(255) DEFAULT NULL COMMENT '放款直推佣金 奖励条件',
  `level_commission_rule` varchar(255) DEFAULT NULL COMMENT '出师佣金 奖励规则',
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='产品佣金配置表';

CREATE TABLE `product_commission_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '视频标签主键',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '关联项目',
  `special_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '专属返佣佣金',
  `direct_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '直推佣金',
  `level_commission` bigint(20) NOT NULL DEFAULT '0' COMMENT '出师佣金',
  `great_commission` bigint(20) NOT NULL DEFAULT '0' COMMENT '越级佣金',
  `vip_commission` bigint(20) NOT NULL DEFAULT '0' COMMENT 'vip直推佣金',
  `special_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否开启专属返佣（0否，1是）',
  `vip_commission_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否开启vip直推奖（0否，1是）',
  `unit` varchar(10) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '单位（%，元）',
  `sys_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '后台系统用户ID',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `units` varchar(10) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '出师、越级 单位（%，元）',
  `credit_direct_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '授信直推佣金 精确到分）',
  `deduct_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '提成类型 : 0-放款提成 1-授信提成',
  `credit_unit` varchar(10) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '授信单位（%，元）',
  `credit_vip_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '授信vip直推奖 精确到分',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1468 DEFAULT CHARSET=utf8mb4 COMMENT='产品佣金配置日志表';

CREATE TABLE `product_count` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `commission_num` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '产品佣金（贷款产品设置返点的需要通过件均额度*返佣比例）',
  `promote_num` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '月推推广次数（近一个月的）',
  `broker_num` decimal(12,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '经纪人推广(万)',
  `success_customer_num` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '成功客户数量',
  `average_lines` decimal(12,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '件均额度(万)',
  `wage_num` decimal(12,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '发放工资总数（万）',
  `credit_lines` decimal(12,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '已放款（万）',
  `up_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '佣金上调状态 1-是 0-否 （近5天展示，超过时间后则不再展示）',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '佣金调价时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `up_status_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `promote_count` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '月推推广次数（近一个月的）【注水+真实的】',
  `success_count` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '成功客户数量【注水+真实的】',
  `credit_count` decimal(12,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '已放款（万）【注水+真实的】',
  `amount_policy` bigint(20) NOT NULL DEFAULT '0' COMMENT '最高佣金政策',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_product_id` (`product_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=701 DEFAULT CHARSET=utf8mb4 COMMENT='产品数据统计表';

CREATE TABLE `product_desc` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int(10) unsigned NOT NULL COMMENT '产品ID',
  `desc_link` varchar(255) NOT NULL DEFAULT '' COMMENT '产品介绍详情链接',
  `settlement_link` varchar(255) NOT NULL DEFAULT '' COMMENT '产品结算链接',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COMMENT='产品说明在线文档配置表';

CREATE TABLE `product_drainage_area_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `province` varchar(32) NOT NULL DEFAULT '' COMMENT '省',
  `city` varchar(32) NOT NULL DEFAULT '' COMMENT '市',
  `remark` varchar(255) DEFAULT '',
  `source_product_id` int(10) unsigned NOT NULL COMMENT '源 产品ID',
  `target_product_id` int(10) unsigned NOT NULL COMMENT '目标 产品ID',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`province`,`source_product_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COMMENT='产品引流地区自定义配置';

CREATE TABLE `product_drainage_user_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `remark` varchar(255) DEFAULT '',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `source_product_id` int(10) unsigned NOT NULL COMMENT '源 产品ID',
  `target_product_id` int(10) unsigned NOT NULL COMMENT '目标 产品ID',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COMMENT='产品引流用户自定义配置（908引流到920 如果配置了就不引流）';

CREATE TABLE `product_filter_query_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '分享人id',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `id_card` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '身份证号',
  `company_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '企业名称',
  `tax_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `notice` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '通知原因等',
  `official_status` int(5) NOT NULL DEFAULT '-1' COMMENT '官方预筛选状态 0-评估中 1-强烈推荐 2-一般推荐 3-不推荐4-超级推荐 5-较推荐',
  `status` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '页面筛选（公共挡板）状态 1-不推荐 2-推荐 3-强烈推荐 4-告警通知（进一步调用官方接口判断）',
  `remark` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '备注',
  `province` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '(公司注册地)省份',
  `city` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '(公司注册地)城市',
  `age` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '申请人年龄',
  `legal_name` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '企业法人',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '官方预筛选查询方式：1-申请预筛查询 2-预筛页面查询 3-采集完成后查询',
  `est_date` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '公司成立日期',
  `pre_model` tinyint(5) NOT NULL DEFAULT '0' COMMENT '1-精准筛选 2-精简筛选',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_` (`company_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=687756 DEFAULT CHARSET=utf8mb4 COMMENT='产品预筛查询页面';

CREATE TABLE `product_high_invoice_rule` (
  `product_id` bigint(20) NOT NULL COMMENT '产品id',
  `reality_month` tinyint(3) DEFAULT NULL COMMENT '企业实际经营月份数',
  `kp_money` varchar(255) DEFAULT NULL COMMENT '开票金额',
  `money_state` tinyint(1) DEFAULT NULL COMMENT '开票金额 1-且&2-或',
  `billing_receipts_time` tinyint(2) DEFAULT NULL COMMENT '开票收入 - 月',
  `billing_receipts_money_one` varchar(255) DEFAULT NULL COMMENT '开票收入 - 金额',
  `billing_receipts_money_two` varchar(255) DEFAULT NULL COMMENT '开票收入 - 金额',
  `billing_same_time` tinyint(2) DEFAULT NULL COMMENT '开票同比下滑率 - 月',
  `billing_same_money` varchar(255) DEFAULT NULL COMMENT '开票同比下滑率 - 百分比',
  `billing_ring_time` tinyint(2) DEFAULT NULL COMMENT '开票环比下滑率 - 月',
  `billing_ring_money` varchar(255) DEFAULT NULL COMMENT '开票环比下滑率 - 百分比',
  `downstream_num` tinyint(3) DEFAULT NULL COMMENT '下游开票企业数',
  `company_invoice` tinyint(2) DEFAULT NULL COMMENT '开票满足时长月',
  `billing_month_min` tinyint(2) DEFAULT NULL COMMENT '开票月份',
  `billing_month_max` tinyint(2) DEFAULT NULL COMMENT '开票月份',
  `billing_years_time_one` tinyint(2) DEFAULT NULL COMMENT '开票年限及金额',
  `billing_years_time_two` tinyint(2) DEFAULT NULL COMMENT '开票年限及金额',
  `billing_years_money_one` varchar(255) DEFAULT NULL COMMENT '开票年限及金额',
  `billing_years_time_tre` tinyint(2) DEFAULT NULL COMMENT '开票年限及金额',
  `billing_years_money_two` varchar(255) DEFAULT NULL COMMENT '开票年限及金额',
  `apply_days` tinyint(3) DEFAULT NULL COMMENT '申请人经营实体',
  `scale_month` tinyint(2) DEFAULT NULL COMMENT '开票规模',
  `scale_money_one` varchar(255) DEFAULT NULL COMMENT '开票规模',
  `scale_money_two` varchar(255) DEFAULT NULL COMMENT '开票规模',
  `effect_month` tinyint(3) DEFAULT NULL COMMENT '有效开票月份',
  `break_state` tinyint(1) DEFAULT NULL COMMENT '断票月份数 且&或',
  `billing_break_ary` varchar(255) DEFAULT NULL COMMENT '[{ minTime: '''', maxTime: '''' }] //断票月份',
  `effect_days` tinyint(3) DEFAULT NULL COMMENT '有效开票 -  天数',
  `company_apply_month` tinyint(3) DEFAULT NULL COMMENT ' 企业申请 - 月',
  `company_apply_money` varchar(255) DEFAULT NULL COMMENT '企业申请 - 金额',
  `sles_ring_ary` varchar(255) DEFAULT NULL COMMENT '[{ month: '''', money: '''' }]销售额环比',
  `sles_state` tinyint(1) DEFAULT NULL COMMENT '1, //销售额环比 且&或',
  `break_month` tinyint(2) DEFAULT NULL COMMENT '连续断票天数 - 月',
  `break_days` tinyint(3) DEFAULT NULL COMMENT '连续断票天数 - 天数',
  `down_company_month` tinyint(2) DEFAULT NULL COMMENT '下游企业数 - 月',
  `down_company_num` tinyint(3) DEFAULT NULL COMMENT '下游企业数 - 企业数',
  `billing_record_month` tinyint(2) DEFAULT NULL COMMENT '开票记录',
  `billing_first_month` tinyint(2) DEFAULT NULL COMMENT '首次开票',
  `red_punch_month` tinyint(2) DEFAULT NULL COMMENT ' 红冲比例 - 月',
  `red_punch_money` varchar(5) DEFAULT NULL COMMENT '红冲比例 - 百分比',
  `billing_status_month_min` tinyint(2) DEFAULT NULL COMMENT '开票情况 - 月',
  `billing_status_money_min` varchar(255) DEFAULT NULL COMMENT '开票情况 - 金额',
  `billing_status_month_max` tinyint(2) DEFAULT NULL COMMENT '开票情况 - 月',
  `billing_status_money_max` varchar(255) DEFAULT NULL COMMENT '开票情况 - 金额',
  `abandon_month` tinyint(2) DEFAULT NULL COMMENT '废票开票金额占比 - 月',
  `abandon_money` varchar(5) DEFAULT NULL COMMENT '废票开票金额占比 - 百分比',
  `billing_last_month` tinyint(2) DEFAULT NULL COMMENT '最晚开票',
  `billing_not_days` tinyint(3) DEFAULT NULL COMMENT '企业未开票时间天',
  `company_set` int(4) DEFAULT NULL COMMENT '企业成立时长',
  `billing_month` tinyint(2) DEFAULT NULL COMMENT '开票张数 - 月',
  `billing_num` tinyint(3) DEFAULT NULL COMMENT '开票张数 - 张数',
  `average_time_min` tinyint(2) DEFAULT NULL COMMENT '月均开票情况 - 月',
  `average_money_min` varchar(255) DEFAULT NULL COMMENT '月均开票情况 - 金额',
  `average_time_max` tinyint(2) DEFAULT NULL COMMENT '月均开票情况 - 月',
  `average_money_max` varchar(255) DEFAULT NULL COMMENT '月均开票情况 - 金额',
  `continuous_not_days` tinyint(3) DEFAULT NULL COMMENT '连续未开票天数',
  `tax_income_ary` varchar(255) DEFAULT NULL COMMENT '[{ month: '''', money: '''' }], //应税销售收入',
  `tax_income_state` tinyint(1) DEFAULT NULL COMMENT '1, //应税销售收入 且&或',
  `tax_total_one` tinyint(2) DEFAULT NULL COMMENT '应税销售收入累计 - 月',
  `tax_total_two` tinyint(2) DEFAULT NULL COMMENT '应税销售收入累计 - 月',
  `tax_total_tre` tinyint(2) DEFAULT NULL COMMENT '应税销售收入累计 - 月',
  `tax_total_four` tinyint(2) DEFAULT NULL COMMENT '应税销售收入累计 - 月',
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='优质客户发票规则';

CREATE TABLE `product_high_tax_rule` (
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '主键',
  `company_money` varchar(32) DEFAULT '' COMMENT '企业月收入',
  `company_tax` varchar(16) CHARACTER SET utf8 DEFAULT '' COMMENT '企业纳税类型（1-时长，2-连续纳税）',
  `company_tax_num` int(5) DEFAULT NULL COMMENT '连续纳税时长',
  `company_lines` varchar(32) DEFAULT NULL COMMENT '企业纳税额',
  `company_rating` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '企业纳税评级',
  `company_invoice` int(5) unsigned DEFAULT NULL COMMENT '企业开票时长',
  `company_amount` varchar(32) DEFAULT '' COMMENT '企业开票额度',
  `company_increa` smallint(3) unsigned DEFAULT '0' COMMENT '企业最近一月与上一月相比是上升状态（0-否，1是）',
  `legal_person` varchar(50) DEFAULT '' COMMENT '企业近多长时间内不能发生企业变更',
  `break_state` tinyint(3) unsigned DEFAULT '0' COMMENT '''断票月份数 1-且, 2-或 ''',
  `add_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `last_modify_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '最后更新时间',
  `overdue_require` varchar(16) CHARACTER SET utf8 DEFAULT '' COMMENT ' 逾期要求 1 2',
  `require_number` int(5) unsigned DEFAULT NULL COMMENT '逾期要求次数',
  `stake_show` tinyint(3) DEFAULT NULL COMMENT '贷款人的身份选择',
  `billing_ring_time` int(5) DEFAULT NULL COMMENT '开票环比率月份',
  `billing_ring_money` varchar(32) DEFAULT '' COMMENT '开票环比率',
  `billing_same_time` int(5) DEFAULT NULL COMMENT '开票同比率月份',
  `billing_same_money` varchar(32) DEFAULT '' COMMENT '开票同比率',
  `billing_average_time` int(5) DEFAULT NULL COMMENT '月平均开票月份',
  `billing_average_money` varchar(32) DEFAULT '' COMMENT '月平均开票金额',
  `billing_time_one` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '月开票金额月份 1',
  `billing_money_one` varchar(32) DEFAULT '' COMMENT '月开票金额 1',
  `billing_time_two` int(5) DEFAULT NULL COMMENT '月开票金额月份 2',
  `billing_time_tre` int(5) DEFAULT NULL COMMENT '月开票金额月份3',
  `business_data` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '下游交易数据',
  `billing_num_month` int(5) DEFAULT NULL COMMENT '开票数量 月份',
  `billing_num` int(5) unsigned DEFAULT NULL COMMENT '开票数量 张数',
  `invalid_ticket_time` int(5) DEFAULT NULL COMMENT '废票月份',
  `invalid_ticket_num` int(5) DEFAULT NULL COMMENT '废票数量',
  `tax_ring_time` int(5) DEFAULT NULL COMMENT '应税收入环比 月份',
  `tax_ring_money` varchar(32) DEFAULT '' COMMENT '应税收入环比 金额',
  `added_tax_time` int(5) DEFAULT NULL COMMENT '增值税 月份',
  `added_tax_money` varchar(32) DEFAULT '' COMMENT '增值税 金额',
  `added_company_time` int(5) DEFAULT NULL COMMENT '增值税+企业所得税 月份',
  `added_company_money` varchar(32) DEFAULT '' COMMENT '增值税+企业所得税 金额',
  `arrears_time` int(5) DEFAULT NULL COMMENT '欠税记录 月份',
  `arrears_num` int(5) DEFAULT NULL COMMENT '欠税记录 次数',
  `billing_break_ary` varchar(500) CHARACTER SET utf8 DEFAULT '' COMMENT '断票月份数',
  `taxable_ary` varchar(500) CHARACTER SET utf8 DEFAULT '' COMMENT '应税收入',
  `billing_money_ary` varchar(500) CHARACTER SET utf8 DEFAULT '' COMMENT '开票金额',
  `latefee_ary` varchar(500) CHARACTER SET utf8 DEFAULT '' COMMENT '滞纳金',
  `money_state` tinyint(3) unsigned DEFAULT NULL COMMENT '开票金额 1-且, 2-或 ',
  `latefee_state` tinyint(3) unsigned DEFAULT NULL COMMENT '滞纳金  且&或',
  `taxable_state` tinyint(3) unsigned DEFAULT NULL COMMENT '应税收入 且&或',
  `pay_tax_status` tinyint(3) DEFAULT NULL COMMENT '企业纳税人状态 0-不正常 1-正常',
  `tax_arrears_status` varchar(10) DEFAULT NULL COMMENT '企业欠税要求 数组格式【1,1】1-当前无欠税 1-历史无欠税',
  `tax_zero_apply_month` smallint(5) DEFAULT NULL COMMENT '企业连续零申报要求小于等于月份',
  `tax_zero_apply_desc` varchar(500) DEFAULT NULL COMMENT '零申报要求-数组格式',
  `tax_taxable_desc` varchar(500) DEFAULT NULL COMMENT '应税收入同比-数组格式',
  `tax_late_free_desc` varchar(500) DEFAULT NULL COMMENT '滞纳金要求-数组格式',
  `tax_asserts_liabilities` varchar(500) DEFAULT NULL COMMENT '资产负债率要求，最新一期资产负债低于%',
  `tax_add_desc` varchar(500) DEFAULT NULL COMMENT '增值税描述-数组格式',
  `tax_add_company_desc` varchar(500) DEFAULT NULL COMMENT '增值税+企业所得税描述-数组格式',
  `tax_arrears_desc` varchar(500) DEFAULT NULL COMMENT '欠税记录描述-数组格式',
  `credit_inquiry` varchar(50) CHARACTER SET utf8 DEFAULT '' COMMENT '征信查询次数类型：1 —1个月《=,   2—3个月《=，  3—6个月《=',
  `age_min` smallint(5) unsigned DEFAULT '0' COMMENT '最小年龄',
  `age_max` smallint(5) unsigned DEFAULT '0' COMMENT '最大年龄',
  `stake` varchar(32) DEFAULT '' COMMENT '企业股东持股比例（%）',
  `loan_identity` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '贷款人身份（1-企业法人,2-企业股东）',
  `company_set` int(5) unsigned DEFAULT '0' COMMENT '企业成立时间',
  `phones` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '手机号实名类型：0-无，1*实名3月以内，2*3-6个月实名，3*实名6个月以上',
  `overdue` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '允许逾期记录:0-无，1-至少有3次企鹅少过30天的逾期，3-有超过3次或超过30天逾期',
  `due_number` smallint(3) unsigned DEFAULT '0' COMMENT '逾期要求次数',
  `credit_overdue` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '征信逾期记录类型（1-征信良好，2-次数限制）',
  `credit_overdue_next` varchar(3) CHARACTER SET utf8 DEFAULT '' COMMENT '征信逾期记录-下拉选项[''M1'',''M2'',''M3'',''M4'']',
  `zm_points_number` int(11) unsigned DEFAULT NULL COMMENT '芝麻分',
  `certification` varchar(128) CHARACTER SET utf8 DEFAULT '' COMMENT '认证项：1-芝麻分,2-信用卡，3-打卡工资。4-公积金，5-社保。6-微粒贷，7-淘宝。8-按揭房/抵押房 ，9-车辆。10-营业执照',
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='准入规则表';

CREATE TABLE `product_information` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `sys_id` bigint(10) NOT NULL DEFAULT '0' COMMENT '后台用户id sysUser表id',
  `content` longtext COMMENT '动态内容',
  `change_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '官方变更时间',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_product` (`product_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=79 DEFAULT CHARSET=utf8mb4 COMMENT='产品动态';

CREATE TABLE `product_in_query_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '视频标签主键',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '关联项目',
  `msg` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '进件失败原因',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否支持进件 1-支持 0-不支持',
  `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `id_card` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COMMENT='360 系列 查询进件日志表';

CREATE TABLE `product_label` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '视频标签主键',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '关联项目',
  `name` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '标签名称',
  `value` decimal(12,2) unsigned NOT NULL DEFAULT '0.00' COMMENT '标签计算总值（通过后台定时器统计数量+初始值）',
  `type` smallint(5) NOT NULL DEFAULT '0' COMMENT '标签类型 1-项目标签 2-展示数据',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `label_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '标签类型类别 1-发放工资 2-经纪人推广 3-件均额度 4-最高额度 5-月推 6-成功客户 7- 已放款 8-年化利率 9-还款方式 10-还款期限',
  `unit` varchar(16) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '单位',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=79130 DEFAULT CHARSET=utf8mb4 COMMENT='选中的产品标签表';

CREATE TABLE `product_ladder_commission` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int(10) unsigned NOT NULL COMMENT '产品id',
  `commission_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否开启阶梯佣金配置 0-否 1-是',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '出师返佣类型 0-放款 1-授信',
  `unit` varchar(10) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '出师返佣单位（%，元）',
  `rebate_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '出师返佣价格 精确到分',
  `sys_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '后台系统用户ID',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='产品阶梯佣金配置主表';

CREATE TABLE `product_ladder_commission_detail` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `ladder_id` bigint(20) NOT NULL COMMENT 'product_ladder_commission 表主键ID',
  `start_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '阶梯额度开始额度 单位元',
  `end_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '阶梯额度结束额度 单位元',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '阶梯额度类型 0-放款 1-授信',
  `unit` varchar(10) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '阶梯额度单位（%，元）',
  `ladder_commission` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '阶梯额度价格 精确到分',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_ladder_id` (`ladder_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COMMENT='产品阶梯佣金配置明细表';

CREATE TABLE `product_ledger_parse_config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `product_id` bigint(20) NOT NULL COMMENT '产品ID',
  `ledger_type` tinyint(4) NOT NULL DEFAULT '1' COMMENT '台账类型 1-订单解析 2-账单解析',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '状态 1-启用 0-禁用',
  `excel_headers` mediumtext COMMENT 'Excel列名JSON数组',
  `field_mapping` mediumtext COMMENT '字段映射JSON对象',
  `column_parse_script` longtext COMMENT '列名解析脚本',
  `data_parse_script` longtext COMMENT '数据解析脚本',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `create_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人ID',
  `update_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '更新人ID',
  `add_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `field` mediumtext COMMENT '数据库表字段 JSON数组',
  `files` varchar(5000) DEFAULT '' COMMENT '文件下载地址，多个用逗号分隔',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_product_ledger_type` (`product_id`,`ledger_type`),
  KEY `idx_product_id` (`product_id`),
  KEY `idx_ledger_type` (`ledger_type`),
  KEY `idx_status` (`status`),
  KEY `idx_state` (`state`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='产品台账解析配置';

CREATE TABLE `product_ledger_record` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `order_id` bigint(20) NOT NULL COMMENT '订单id',
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `import_id` bigint(20) NOT NULL COMMENT 'order_import_log 表id',
  `add_enterprise_wechat` varchar(32) NOT NULL COMMENT '是否添加企微',
  `call_verification_result` varchar(32) NOT NULL COMMENT '电核结果',
  `channel_code` varchar(32) NOT NULL COMMENT '渠道码',
  `monthly_new_balance` varchar(32) NOT NULL COMMENT '当月新增余额',
  `sub_channel_code` varchar(255) DEFAULT NULL COMMENT '子渠道码',
  `cooperation_business_type` varchar(32) NOT NULL COMMENT '合作业务类型',
  `credit_amount` varchar(32) NOT NULL COMMENT '授信金额(万)',
  `d7_credit_amount` varchar(32) NOT NULL COMMENT 'D7授信金额(万)',
  `d7_balance` varchar(32) NOT NULL COMMENT 'D7时点余额(万)',
  `credit_households` int(11) DEFAULT NULL COMMENT '授信户数',
  `a2_credit_amount` varchar(32) NOT NULL COMMENT 'A2授信金额(万)',
  `b2_credit_amount` varchar(32) NOT NULL COMMENT 'B2授信金额(万)',
  `c2_credit_amount` varchar(32) NOT NULL COMMENT 'C2授信金额(万)',
  `a2_balance` varchar(32) NOT NULL COMMENT 'A2时点余额(万)',
  `b2_balance` varchar(32) NOT NULL COMMENT 'B2时点余额(万)',
  `approval_amount` varchar(32) NOT NULL COMMENT '批款金额(万)',
  `call_verification_status` varchar(32) NOT NULL COMMENT '电核状态',
  `business_invitation_code` varchar(32) NOT NULL COMMENT '展业邀请码',
  `financing_guarantee_balance` varchar(32) NOT NULL COMMENT '融担余额',
  `settlement_time` varchar(32) NOT NULL COMMENT '结清时间',
  `channel_number` varchar(32) NOT NULL COMMENT '渠道号',
  `old_customer_credit_amount` varchar(64) NOT NULL COMMENT '老客授信金额(万)',
  `current_balance` varchar(64) NOT NULL COMMENT '时点余额(万)',
  `contacted_customers` tinyint(10) NOT NULL DEFAULT '0' COMMENT '联络客户数',
  `a1_credit_amount` varchar(64) NOT NULL COMMENT 'A1授信金额(万)',
  `b1_credit_amount` varchar(64) NOT NULL COMMENT 'B1授信金额(万)',
  `c1_credit_amount` varchar(64) NOT NULL COMMENT 'C1授信金额(万)',
  `a1_balance` varchar(64) NOT NULL COMMENT 'A1时点余额(万)',
  `b1_balance` varchar(64) NOT NULL COMMENT 'B1时点余额(万)',
  `loan_status` varchar(64) NOT NULL COMMENT '提款状态',
  `withdrawal_customer_type` varchar(64) NOT NULL COMMENT '提款客户类型',
  `customer_type` varchar(64) NOT NULL COMMENT '新/老客',
  `contact_status` varchar(64) NOT NULL COMMENT '联络状态',
  `is_lock_period` varchar(64) NOT NULL COMMENT '是否锁期',
  `lock_period_days` varchar(64) NOT NULL COMMENT '锁期天数',
  `application_type` varchar(64) NOT NULL COMMENT '申请类型',
  `remaining_principal` varchar(64) NOT NULL COMMENT '剩余本金',
  `is_amount_greater_than10_w` varchar(64) NOT NULL COMMENT '额度是否大于10W',
  `current_amount_percentage` varchar(255) DEFAULT NULL COMMENT '时点额占',
  `loan_term` varchar(64) NOT NULL COMMENT '借款期数',
  `complaint_reason` varchar(64) NOT NULL COMMENT '投诉原因',
  `complaint_time` varchar(64) NOT NULL DEFAULT '' COMMENT '投诉时间',
  `is_refund` varchar(64) NOT NULL COMMENT '是否退款',
  `refund_amount` varchar(64) NOT NULL COMMENT '退款金额',
  `complaint_progress_description` varchar(64) NOT NULL COMMENT '投诉处理进度说明',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `apply_code` varchar(64) NOT NULL DEFAULT '' COMMENT '申请编号',
  `product_name` varchar(64) NOT NULL DEFAULT '' COMMENT '产品名称',
  `ledger_type` smallint(5) DEFAULT NULL COMMENT '台账类型 1-订单 2-结算',
  `company_name` varchar(64) NOT NULL DEFAULT '' COMMENT '企业名称',
  `credit_status` varchar(32) NOT NULL DEFAULT '' COMMENT '授信状态',
  `credit_time` varchar(32) NOT NULL DEFAULT '' COMMENT '授信时间',
  `approval_date` varchar(32) NOT NULL DEFAULT '' COMMENT '批款日期',
  `status` varchar(32) NOT NULL DEFAULT '' COMMENT '状态',
  `effective_amount` varchar(32) NOT NULL COMMENT '生效金额(万)',
  `remark` varchar(32) NOT NULL DEFAULT '' COMMENT '备注',
  `is_repeat_settlement` varchar(64) NOT NULL COMMENT '是否重复结算',
  `loan_amount` varchar(32) NOT NULL COMMENT '提款金额(万)',
  `loan_time` varchar(32) NOT NULL DEFAULT '' COMMENT '提款时间',
  `day` varchar(20) NOT NULL COMMENT '数据归属日期',
  `month` varchar(20) NOT NULL COMMENT '数据归属月份',
  `is_duration` varchar(64) NOT NULL COMMENT '时长满足需求',
  `is_amount` varchar(64) NOT NULL COMMENT '金额满足需求',
  `is_loan` varchar(64) NOT NULL COMMENT '提款满足需求',
  `is_company_auth` varchar(64) NOT NULL COMMENT '是否满足企业认证',
  `incentive_amount` varchar(64) DEFAULT NULL COMMENT '激励额度(元)',
  `credit_rate` varchar(64) DEFAULT NULL COMMENT '授信费率',
  `loan_rate` varchar(64) DEFAULT NULL COMMENT '提款费率',
  `incentive_rate` varchar(64) DEFAULT NULL COMMENT '激励费率',
  `credit_fee` varchar(64) DEFAULT NULL COMMENT '授信费用(元)',
  `loan_fee` varchar(64) DEFAULT NULL COMMENT '提款费用(元)',
  `incentive_fee` varchar(64) DEFAULT NULL COMMENT '激励费用(元)',
  `deduct_fee` varchar(64) DEFAULT NULL COMMENT '扣减费用(元)',
  `credit_code` varchar(64) DEFAULT NULL COMMENT '统一社会信用代码',
  `supplier_id` varchar(64) DEFAULT NULL COMMENT '供应商id',
  `supplier_name` varchar(64) DEFAULT NULL COMMENT '供应商名称',
  `supplier_type` varchar(64) DEFAULT NULL COMMENT '供应商类型',
  `marketing_manager` varchar(64) DEFAULT NULL COMMENT '营销经理',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='产品台账明细记录表';

CREATE TABLE `product_limit_link` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int(10) unsigned NOT NULL COMMENT '产品ID',
  `link` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '产品申请URL(链接)',
  `max_apply_count` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '最大允许申请数',
  `choose_type` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT 'url选取规则 0-限量切换；1-随机切换；2-随机限量切换',
  `sort` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '排序',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=746 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `product_limit_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '产品id',
  `user_id` bigint(20) DEFAULT NULL COMMENT '用户id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_product` (`product_id`,`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COMMENT='特殊产品用户展示限制表-后台准入列表\r\n1、使用需要先配置一个userId=0的产品，配置完，表示所有人都不可见\r\n2、配置一个state = 1的用户id，表示该用户可见';

CREATE TABLE `product_link` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '关联项目',
  `link_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '推广链接类型 0-链接 1-二维码或小程序码 2-三方平台',
  `sys_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '后台系统用户ID',
  `link_name` varchar(6000) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '链接内容',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7884 DEFAULT CHARSET=utf8mb4 COMMENT='配置产品链接日志表';

CREATE TABLE `product_loan_standard` (
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '主键',
  `product_type` smallint(2) DEFAULT '0' COMMENT '贷款类型：1-个人贷，2-企业贷',
  `age_min` smallint(5) unsigned DEFAULT '0' COMMENT '最小年龄',
  `age_max` smallint(5) unsigned DEFAULT '0' COMMENT '最大年龄',
  `loan_area` text CHARACTER SET utf8 COMMENT '可贷区域',
  `unloan_area` text CHARACTER SET utf8 COMMENT '不可货区域',
  `is_country` smallint(3) unsigned DEFAULT '0' COMMENT '是否全国可贷（0-否，1-是）',
  `phones` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '手机号实名类型：0-无，1*实名3月以内，2*3-6个月实名，3*实名6个月以上',
  `overdue` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '允许逾期记录:0-无，1-至少有3次企鹅少过30天的逾期，3-有超过3次或超过30天逾期',
  `certification` varchar(128) CHARACTER SET utf8 DEFAULT '' COMMENT '认证项：1-芝麻分,2-信用卡，3-打卡工资。4-公积金，5-社保。6-微粒贷，7-淘宝。8-按揭房/抵押房 ，9-车辆。10-营业执照',
  `zm_points_number` int(11) unsigned DEFAULT '0' COMMENT '芝麻分',
  `credit_overdue` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '征信逾期记录类型（1-征信良好，2-次数限制）',
  `credit_overdue_next` varchar(3) CHARACTER SET utf8 DEFAULT '' COMMENT '征信逾期记录-下拉选项[''M1'',''M2'',''M3'',''M4'']',
  `due_number` smallint(3) unsigned DEFAULT '0' COMMENT '逾期要求次数',
  `credit_inquiry` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '征信查询次数类型：1 —1个月《=,   2—3个月《=，  3—6个月《=',
  `loan_identity` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '贷款人身份（1-企业法人,2-企业股东）',
  `stake` double(5,2) unsigned DEFAULT '0.00' COMMENT '企业股东持股比例（%）',
  `legal_stake` double(5,2) unsigned DEFAULT '0.00' COMMENT '企业法人持股比例（%）',
  `company_set` int(5) unsigned DEFAULT '0' COMMENT '企业成立时间',
  `company_money` double(11,2) unsigned DEFAULT '0.00' COMMENT '企业月收入',
  `company_tax` varchar(16) CHARACTER SET utf8 DEFAULT '' COMMENT '企业纳税类型（1-时长，2-连续纳税）',
  `company_tax_num` int(5) DEFAULT '0' COMMENT '连续纳税时长',
  `company_lines` double(11,2) unsigned DEFAULT '0.00' COMMENT '企业纳税额',
  `company_rating` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '企业纳税评级',
  `company_invoice` int(5) unsigned DEFAULT '0' COMMENT '企业开票时长',
  `company_amount` double(11,2) unsigned DEFAULT '0.00' COMMENT '企业开票额度',
  `company_increa` smallint(3) unsigned DEFAULT '0' COMMENT '企业最近一月与上一月相比是上升状态（0-否，1是）',
  `legal_person` varchar(50) DEFAULT '' COMMENT '企业近多长时间内不能发生企业变更',
  `break_state` tinyint(3) unsigned DEFAULT '0' COMMENT '''断票月份数 1-且, 2-或 ''',
  `add_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `last_modify_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '最后更新时间',
  `overdue_require` varchar(16) CHARACTER SET utf8 DEFAULT '' COMMENT ' 逾期要求 1 2',
  `require_number` int(5) unsigned DEFAULT '0' COMMENT '逾期要求次数',
  `ch_loan_area` text CHARACTER SET utf8 COMMENT '(中文名称)可贷区域',
  `ch_unloan_area` text CHARACTER SET utf8 COMMENT '(中文名称)不可货区域',
  `stake_show` tinyint(3) DEFAULT NULL COMMENT '贷款人的身份选择',
  `billing_ring_time` int(5) DEFAULT NULL COMMENT '开票环比率月份',
  `billing_ring_money` double(10,2) DEFAULT NULL COMMENT '开票环比率金额',
  `billing_same_time` int(5) DEFAULT NULL COMMENT '开票同比率月份',
  `billing_same_money` double(10,2) DEFAULT NULL COMMENT '开票同比率金额',
  `billing_average_time` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '月平均开票月份',
  `billing_average_money` double(10,2) DEFAULT NULL COMMENT '月平均开票金额',
  `billing_time_one` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '月开票金额月份 1',
  `billing_money_one` double(10,2) DEFAULT NULL COMMENT '月开票金额 1',
  `billing_time_two` int(5) DEFAULT NULL COMMENT '月开票金额月份 2',
  `billing_time_tre` int(5) DEFAULT NULL COMMENT '月开票金额月份3',
  `business_data` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '下游交易数据',
  `billing_num_month` int(5) DEFAULT NULL COMMENT '开票数量 月份',
  `billing_num` int(5) unsigned DEFAULT NULL COMMENT '开票数量 张数',
  `invalid_ticket_time` int(5) DEFAULT NULL COMMENT '废票数量',
  `invalid_ticket_num` int(5) DEFAULT NULL COMMENT '废票数量',
  `tax_ring_time` int(5) DEFAULT NULL COMMENT '应税收入环比 月份',
  `tax_ring_money` double(10,2) DEFAULT NULL COMMENT '应税收入环比 金额',
  `added_tax_time` int(5) DEFAULT NULL COMMENT '增值税 月份',
  `added_tax_money` double(10,2) DEFAULT NULL COMMENT '增值税 金额',
  `added_company_time` int(5) DEFAULT NULL COMMENT '增值税+企业所得税 月份',
  `added_company_money` double(10,2) DEFAULT NULL COMMENT '增值税+企业所得税 金额',
  `arrears_time` int(5) DEFAULT NULL COMMENT '欠税记录 月份',
  `arrears_num` int(5) DEFAULT NULL COMMENT '欠税记录 次数',
  `billing_break_ary` varchar(500) CHARACTER SET utf8 DEFAULT '' COMMENT '断票月份数',
  `taxable_ary` varchar(500) CHARACTER SET utf8 DEFAULT '' COMMENT '应税收入',
  `billing_money_ary` varchar(500) CHARACTER SET utf8 DEFAULT '' COMMENT '开票金额',
  `latefee_ary` varchar(500) CHARACTER SET utf8 DEFAULT '' COMMENT '滞纳金',
  `money_state` tinyint(3) unsigned DEFAULT NULL COMMENT '开票金额 1-且, 2-或 ',
  `latefee_state` tinyint(3) unsigned DEFAULT NULL COMMENT '滞纳金  且&或',
  `taxable_state` tinyint(3) unsigned DEFAULT NULL COMMENT '应税收入 且&或',
  `area` text CHARACTER SET utf8 COMMENT '不可货区域',
  `un_area` text CHARACTER SET utf8 COMMENT '不可货区域',
  `pay_tax_status` tinyint(3) DEFAULT NULL COMMENT '企业纳税人状态 0-不正常 1-正常',
  `tax_arrears_status` varchar(10) DEFAULT NULL COMMENT '企业欠税要求 数组格式【1,1】1-当前无欠税 1-历史无欠税',
  `tax_zero_apply_month` smallint(5) DEFAULT NULL COMMENT '企业连续零申报要求小于等于月份',
  `tax_zero_apply_desc` varchar(500) DEFAULT NULL COMMENT '零申报要求-数组格式',
  `tax_taxable_desc` varchar(500) DEFAULT NULL COMMENT '应税收入同比-数组格式',
  `tax_late_free_desc` varchar(500) DEFAULT NULL COMMENT '滞纳金要求-数组格式',
  `tax_asserts_liabilities` varchar(500) DEFAULT NULL COMMENT '资产负债率要求，最新一期资产负债低于%',
  `tax_add_desc` varchar(500) DEFAULT NULL COMMENT '增值税描述-数组格式',
  `tax_add_company_desc` varchar(500) DEFAULT NULL COMMENT '增值税+企业所得税描述-数组格式',
  `tax_arrears_desc` varchar(500) DEFAULT NULL COMMENT '欠税记录描述-数组格式',
  `un_loan_district` text CHARACTER SET utf8 COMMENT '不可贷（区/县）',
  `loan_district` text CHARACTER SET utf8 COMMENT '可贷区（区/县）',
  `un_company_type` text COMMENT '不可申请公司类型',
  `un_industry` text COMMENT '不可申请行业',
  `un_echo_industry` text COMMENT '不可申请行业(前端回显字段)',
  `billing_same_str` varchar(256) DEFAULT NULL COMMENT '开票同比率',
  `billing_same_type` tinyint(1) DEFAULT NULL COMMENT '开票同比率类型 1：增长 2：下降',
  `business_num` varchar(256) DEFAULT NULL COMMENT '下游数量',
  `billing_near` varchar(256) DEFAULT NULL COMMENT '最近开票',
  `ent_type` varchar(60) DEFAULT NULL COMMENT '企业类型',
  `reject_after_reaudit` int(11) DEFAULT NULL COMMENT '是否拒贷后重审（0-否，1-是）',
  `reaudit_interval` int(11) DEFAULT NULL COMMENT '重申间隔期限（天）',
  `applicable_area` text COMMENT '可申请区域',
  `not_applicable_area` text COMMENT '不可申请区域',
  `ent_register_duration` varchar(30) DEFAULT NULL COMMENT '企业注册时长',
  `ent_change_duration` varchar(30) DEFAULT NULL COMMENT '企业变更时长',
  `current_tax_arrears` varchar(30) DEFAULT NULL COMMENT '当前欠税不高于',
  `applicant_hukou` varchar(30) DEFAULT NULL COMMENT '申请人户籍',
  `applicant_age` varchar(30) DEFAULT NULL COMMENT '申请人年龄',
  PRIMARY KEY (`product_id`),
  KEY `idx_product_type` (`product_type`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='准入规则表';

CREATE TABLE `product_match_result` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '产品匹配表id',
  `productIds` varchar(1000) NOT NULL DEFAULT '' COMMENT '匹配结果产品id集合',
  `chooseProductIds` varchar(800) NOT NULL DEFAULT '' COMMENT '勾选的产品id集合',
  `type` tinyint(3) NOT NULL DEFAULT '1' COMMENT '1-贷款匹配 2-一键推广',
  `contents` varchar(1000) NOT NULL DEFAULT '' COMMENT '用户匹配内容',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `company_name` varchar(255) NOT NULL DEFAULT '' COMMENT '公司名称',
  `tax_no` varchar(100) NOT NULL DEFAULT '' COMMENT '税号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=138089 DEFAULT CHARSET=utf8mb4 COMMENT='用户产品匹配表';

CREATE TABLE `product_module` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '视频标签主键',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '关联项目',
  `name` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '模块名称',
  `desc` text NOT NULL COMMENT '模块内容描述',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=67091 DEFAULT CHARSET=utf8mb4 COMMENT='产品模块配置表（产品简介、佣金说明、常见问题等）';

CREATE TABLE `product_not_show_user` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int(10) unsigned NOT NULL COMMENT '产品ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_product_id_user_id` (`product_id`,`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COMMENT='配置产品经纪人不可见';

CREATE TABLE `product_order_quota_expired` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int(10) unsigned NOT NULL COMMENT '产品ID',
  `apply_status` varchar(255) NOT NULL DEFAULT '' COMMENT '额度失效订单状态配置',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='产品额度失效订单状态配置';

CREATE TABLE `product_outline` (
  `id` bigint(10) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COMMENT='产品大纲';

CREATE TABLE `product_outline_field` (
  `id` bigint(10) unsigned NOT NULL AUTO_INCREMENT,
  `field` varchar(30) NOT NULL DEFAULT '' COMMENT '字段',
  `field_desc` varchar(30) NOT NULL DEFAULT '' COMMENT '字段名称',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '排序值',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COMMENT='产品大纲字段表';

CREATE TABLE `product_outline_value` (
  `id` bigint(10) unsigned NOT NULL AUTO_INCREMENT,
  `p_id` bigint(10) NOT NULL DEFAULT '0' COMMENT '主表id',
  `field_id` bigint(10) NOT NULL DEFAULT '0' COMMENT '字段表id',
  `value` varchar(60) NOT NULL DEFAULT '' COMMENT '字段对应值',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_p_id_field_id` (`p_id`,`field_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1168 DEFAULT CHARSET=utf8mb4 COMMENT='产品大纲字段对应值表';

CREATE TABLE `product_process` (
  `id` bigint(16) NOT NULL AUTO_INCREMENT,
  `search_type` tinyint(3) NOT NULL COMMENT '1.公司名称\n2.公司税号\n3.手机号\n4.身份证号码',
  `result_type` tinyint(3) NOT NULL COMMENT '1.对象\n2.数组',
  `limit_type` varchar(16) DEFAULT NULL COMMENT '限制类型1.不展示公司名称\n2.不展示申请人姓名',
  `product_id` bigint(20) NOT NULL COMMENT '产品id',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '产品进度更新类型 1-推送 2-主动查询 3-推送+查询',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '排序',
  `state` tinyint(2) NOT NULL DEFAULT '1' COMMENT '0:删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `remark` varchar(64) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COMMENT='进度查询产品设置';

CREATE TABLE `product_process_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单ID',
  `phone` char(12) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '手机号码',
  `company_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '公司名称',
  `result_json` text CHARACTER SET utf8 COLLATE utf8_bin NOT NULL COMMENT '查询结果',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  `remark` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `product_query_address_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `province` varchar(10) NOT NULL COMMENT '省',
  `city` varchar(20) NOT NULL COMMENT '市',
  `district` varchar(20) DEFAULT NULL COMMENT '区',
  `search_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '搜索时间',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_province_city_district` (`province`,`city`,`district`)
) ENGINE=InnoDB AUTO_INCREMENT=29035 DEFAULT CHARSET=utf8mb4 COMMENT='根据地址搜索产品日志';

CREATE TABLE `product_recommend` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `share_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '经纪人id',
  `product_source` bigint(20) NOT NULL DEFAULT '0' COMMENT '产品id',
  `company_name` varchar(50) NOT NULL DEFAULT '' COMMENT '公司名称',
  `tax_no` varchar(50) NOT NULL DEFAULT '' COMMENT '税号',
  `status` tinyint(5) DEFAULT NULL COMMENT '推荐状态 1-强烈推荐 2-一般推荐',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=75008 DEFAULT CHARSET=utf8mb4 COMMENT='产品推荐';

CREATE TABLE `product_rule` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `rule_name` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '规则名称',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '规则状态 1-是 0-否',
  `classify_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '规则分类状态 1-开启 0-关闭',
  `rule_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '规则内容类型 0-添加产品（关联产品） 1-添加内容（文本内容）',
  `rule_content` varchar(1000) NOT NULL DEFAULT '' COMMENT '规则内容文本（添加内容类型）',
  `sort` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '排序字段，越大越靠前',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '佣金调价时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `un_lock` varchar(255) NOT NULL DEFAULT '' COMMENT '解锁规则',
  PRIMARY KEY (`id`),
  KEY `idx_rule_name` (`rule_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8mb4 COMMENT='产品规则表';

CREATE TABLE `product_rule_classify` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '规则小分类主键ID',
  `rule_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '规则ID',
  `classify_name` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '规则小分类名称',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '佣金调价时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_rule_id` (`rule_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2887 DEFAULT CHARSET=utf8mb4 COMMENT='规则分类表';

CREATE TABLE `product_rule_detail` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '规则明细表主键ID',
  `rule_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '规则ID',
  `classify_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '规则小分类ID',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品ID',
  `product_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '产品名称',
  `logo` varchar(500) NOT NULL DEFAULT '' COMMENT 'logo',
  `product_remark` varchar(1000) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '产品备注',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '佣金调价时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_rule_id` (`rule_id`) USING BTREE,
  KEY `idx_classify_id` (`classify_id`) USING BTREE,
  KEY `idx_rule_classify_id` (`rule_id`,`classify_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=33591 DEFAULT CHARSET=utf8mb4 COMMENT='规则明细表（关联产品信息）';

CREATE TABLE `product_rule_detail_order_status` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `detail_id` bigint(20) NOT NULL COMMENT '规则详情id',
  `rule_id` bigint(20) NOT NULL COMMENT '规则id',
  `classify_id` bigint(20) NOT NULL COMMENT '规则小分类id',
  `apply_status` int(10) NOT NULL COMMENT '订单状态',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品ID',
  `state` tinyint(3) DEFAULT '1' COMMENT '1',
  `add_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4398 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `product_rule_user_choose_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `rule_flag` char(5) NOT NULL DEFAULT '' COMMENT '是否代表多规则：1-代表多规则',
  `product_rule_str` varchar(1000) NOT NULL DEFAULT '' COMMENT '代理选择的匹配规则字符串例如：[{"ruleId":19,"classifyId":0}]',
  `province` varchar(32) NOT NULL DEFAULT '' COMMENT '省份',
  `city` varchar(64) NOT NULL DEFAULT '' COMMENT '市区',
  `district` varchar(64) NOT NULL DEFAULT '' COMMENT '县区',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3169 DEFAULT CHARSET=utf8mb4 COMMENT='记录用户产品匹配规则筛选条件';

CREATE TABLE `product_show_user` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int(10) unsigned NOT NULL COMMENT '产品ID(-1代表对头授权查询产品)',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=166093 DEFAULT CHARSET=utf8mb4 COMMENT='上架产品给特定群体用户进行展示';

CREATE TABLE `product_tool_show` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '项目工具名称',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '关联项目ID',
  `biz_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '业务id',
  `logo` varchar(500) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '项目工具展示logo',
  `jump_url` varchar(500) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '跳转链接',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否展示 1-是 0-否',
  `jump_type` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '跳转种类 1-固定url 2-路由跳转 3-二维码跳转',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`,`product_id`,`biz_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=71672 DEFAULT CHARSET=utf8mb4 COMMENT='产品工具展示表';

CREATE TABLE `product_union` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '视频标签主键',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '关联项目',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '产品类型：1-普通产品类型申请  2-弘昊类型产品申请  3-百望类型产品申请',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `phone_code` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否需要手机验证码：0-否 1-是',
  `process` tinyint(3) NOT NULL DEFAULT '0' COMMENT '发票缓冲页：0-否 1-是',
  `identity_check_process` tinyint(3) NOT NULL DEFAULT '0' COMMENT '身份校验缓冲页：0-否 1-是',
  `area_drainage` tinyint(3) NOT NULL DEFAULT '0' COMMENT '是否需要地区引流：0-否 1-是',
  `wfq_collect` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否必需微风企采集：0-否 1-是',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COMMENT='联合登录产品配置';

CREATE TABLE `product_wxwork_push_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品ID',
  `statistical_push` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '企业微信群产品统计推送地址',
  `real_time_push` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '企业微信群产品成功订单实时推送地址',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '推送类型：1-蓝鲸纪平台 2-全平台',
  `remark` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注',
  `status_ids` varchar(20) NOT NULL DEFAULT '' COMMENT '需要推送的订单状态，以逗号分割',
  `config_type` tinyint(5) NOT NULL DEFAULT '1' COMMENT '推送群配置类型：默认 1-所有状态 2-成功状态',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COMMENT='产品企业微信群推送配置表';

CREATE TABLE `product_wxwork_push_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品ID',
  `company_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '企业名称',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '推送类型：1-授信推送 2-放款推送',
  `remark` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`product_id`,`company_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=25545 DEFAULT CHARSET=utf8mb4 COMMENT='产品成功订单微信群推送记录';

CREATE TABLE `project_deployment` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `project_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '项目名',
  `project_desc` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '项目描述',
  `module_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '模块简称',
  `jar_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '上传jar包名称',
  `active` smallint(5) NOT NULL COMMENT '对应环境类型 1-测试 2-预生产 3-生产',
  `project_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否是多模块项目类型 1-是 0-否',
  `git_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '远程拉取项目地址',
  `branch_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '从远程切的分支名称',
  `remark` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注',
  `bag_path` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '上传项目包路径',
  `startup_script` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '启动脚本',
  `log_path` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '控制台日志路径',
  `server_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '服务器配置ID，多个，用逗号分割',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_module_name_active` (`module_name`,`active`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COMMENT='项目部署配置信息表';

CREATE TABLE `project_deployment_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `project_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '项目名',
  `bag_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '上传项目包名,多个用逗号分割',
  `bag_path` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '上传项目包路径',
  `active` smallint(5) NOT NULL COMMENT '对应环境类型 1-测试 2-预生产 3-生产',
  `cdn_info` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT 'CDN刷新链接',
  `cdn_hw_info` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT 'CDN华为刷新链接',
  `server_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '服务器配置ID，多个，用逗号分割',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `remark` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注',
  `biz_path` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '上传biz包路径',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`project_name`,`active`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COMMENT='自动上传项目包配置表';

CREATE TABLE `promote_order_verify` (
  `id` bigint(11) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '订单id',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `id_card` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '身份证号',
  `verify_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '审核金额 单位万',
  `credit_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '放款金额 单位元',
  `batch_no` varchar(50) NOT NULL DEFAULT '' COMMENT '操作批次号',
  `assign_status` tinyint(2) NOT NULL DEFAULT '0' COMMENT '跟进状态 0-默认 1-已促提 2-待促提',
  `imp_status` tinyint(2) NOT NULL DEFAULT '0' COMMENT '导入状态 0-默认 1-导入成功 2-导入失败',
  `status` tinyint(2) NOT NULL DEFAULT '0' COMMENT '核验状态 0-默认 1-核验成功 2-核验失败',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `err` varchar(255) NOT NULL DEFAULT '' COMMENT '核验失败原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE,
  KEY `idx_status` (`assign_status`,`imp_status`,`status`) USING BTREE,
  KEY `idx_batch_no` (`batch_no`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='促提核验表';

CREATE TABLE `psd_recommend_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL COMMENT '关联订单id',
  `company_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '企业名称',
  `tax_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `type` varchar(32) NOT NULL DEFAULT '' COMMENT '推荐类型1：评分2：审批',
  `product_code` varchar(32) DEFAULT '' COMMENT '推荐产品编码',
  `product_name` varchar(16) DEFAULT '' COMMENT '产品名称',
  `vaild_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '可贷额度 单位元',
  `add_time` datetime NOT NULL COMMENT '添加时间',
  `apply` tinyint(3) NOT NULL DEFAULT '0' COMMENT '是否申请0否1是',
  `apply_time` datetime DEFAULT NULL COMMENT '申请时间',
  `verify_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '审核金额 单位元',
  `credit_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '放款金额 单位元',
  `new_order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '如果申请蓝鲸纪订单id',
  `mod_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `source_type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '0:拒量1:过量',
  `application_num` varchar(32) NOT NULL DEFAULT '' COMMENT '官方订单号',
  `verify_time` datetime DEFAULT NULL COMMENT '授信时间',
  `bank_rate` varchar(10) DEFAULT NULL COMMENT '利率',
  `putout_loan_term` varchar(4) DEFAULT '' COMMENT '贷款期限',
  `putout_no` varchar(32) DEFAULT NULL COMMENT '贷款编号防重复放款推送',
  `out_application_num` varchar(32) NOT NULL DEFAULT '' COMMENT '官方外部订单号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6900 DEFAULT CHARSET=utf8mb4 COMMENT='浦数贷推荐记录';

CREATE TABLE `push_msg_follow_up` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '经纪人id',
  `company_name` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '企业名称',
  `tax_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `operate_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '运营人员id',
  `type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '推送类型 1-准入跟进 2-预筛跟进',
  `status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '跟进状态 0-待跟进 1-已跟进 2-无需跟进',
  `follow_result` varchar(255) NOT NULL DEFAULT '' COMMENT '跟进结果',
  `collect_source` tinyint(5) DEFAULT NULL COMMENT '采集来源 0-微风企 1-百望 2-数宜信',
  `pre_choice_status` tinyint(5) NOT NULL DEFAULT '-1' COMMENT '预筛结果',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_shareid_companyname` (`share_id`,`company_name`) USING BTREE,
  KEY `idx_company_name` (`company_name`),
  KEY `idx_share_id` (`share_id`),
  KEY `idx_operate_user_id` (`operate_user_id`) USING BTREE,
  KEY `idx_product_id` (`product_id`,`state`,`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=215363 DEFAULT CHARSET=utf8mb4 COMMENT='推送跟进表';

CREATE TABLE `push_test` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `companyName` varchar(32) NOT NULL COMMENT '公司名称',
  `shareId` bigint(20) NOT NULL COMMENT '推送人id',
  `shareName` varchar(32) NOT NULL DEFAULT '' COMMENT '推送人名称',
  `taxNo` varchar(32) NOT NULL DEFAULT '' COMMENT '公司税号',
  `phone` varchar(15) NOT NULL DEFAULT '' COMMENT '手机号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=362 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `push_user_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL COMMENT '已经推送的经纪人id',
  `push_time` datetime NOT NULL COMMENT '推送时间',
  `input_time` datetime NOT NULL COMMENT '进件时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `indx_user` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=985 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `push_wx_work_count_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `input_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '进件数',
  `verify_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '审批数',
  `verify_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '审核金额 单位元',
  `credit_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '放款金额 单位元',
  `channel_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '渠道标识',
  `withdrawal_rate` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '提款率',
  `push_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '推送数据类型：1-本月数据 2-昨日数据 3-今日数据',
  `push_day` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '推送日期（yyyy-MM-dd）',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_product_id_type` (`product_id`,`push_type`,`push_day`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=20744 DEFAULT CHARSET=utf8mb4 COMMENT='产品订单统计企业微信群推送表';

CREATE TABLE `qrtz_blob_triggers` (
  `SCHED_NAME` varchar(120) NOT NULL,
  `TRIGGER_NAME` varchar(190) NOT NULL,
  `TRIGGER_GROUP` varchar(190) NOT NULL,
  `BLOB_DATA` blob,
  PRIMARY KEY (`SCHED_NAME`,`TRIGGER_NAME`,`TRIGGER_GROUP`),
  KEY `SCHED_NAME` (`SCHED_NAME`,`TRIGGER_NAME`,`TRIGGER_GROUP`),
  CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`) REFERENCES `qrtz_triggers` (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `qrtz_calendars` (
  `SCHED_NAME` varchar(120) NOT NULL,
  `CALENDAR_NAME` varchar(190) NOT NULL,
  `CALENDAR` blob NOT NULL,
  PRIMARY KEY (`SCHED_NAME`,`CALENDAR_NAME`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `qrtz_cron_triggers` (
  `SCHED_NAME` varchar(120) NOT NULL,
  `TRIGGER_NAME` varchar(190) NOT NULL,
  `TRIGGER_GROUP` varchar(190) NOT NULL,
  `CRON_EXPRESSION` varchar(120) NOT NULL,
  `TIME_ZONE_ID` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`SCHED_NAME`,`TRIGGER_NAME`,`TRIGGER_GROUP`),
  CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`) REFERENCES `qrtz_triggers` (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `qrtz_fired_triggers` (
  `SCHED_NAME` varchar(120) NOT NULL,
  `ENTRY_ID` varchar(95) NOT NULL,
  `TRIGGER_NAME` varchar(190) NOT NULL,
  `TRIGGER_GROUP` varchar(190) NOT NULL,
  `INSTANCE_NAME` varchar(190) NOT NULL,
  `FIRED_TIME` bigint(13) NOT NULL,
  `SCHED_TIME` bigint(13) NOT NULL,
  `PRIORITY` int(11) NOT NULL,
  `STATE` varchar(16) NOT NULL,
  `JOB_NAME` varchar(190) DEFAULT NULL,
  `JOB_GROUP` varchar(190) DEFAULT NULL,
  `IS_NONCONCURRENT` varchar(1) DEFAULT NULL,
  `REQUESTS_RECOVERY` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`SCHED_NAME`,`ENTRY_ID`),
  KEY `IDX_QRTZ_FT_TRIG_INST_NAME` (`SCHED_NAME`,`INSTANCE_NAME`),
  KEY `IDX_QRTZ_FT_INST_JOB_REQ_RCVRY` (`SCHED_NAME`,`INSTANCE_NAME`,`REQUESTS_RECOVERY`),
  KEY `IDX_QRTZ_FT_J_G` (`SCHED_NAME`,`JOB_NAME`,`JOB_GROUP`),
  KEY `IDX_QRTZ_FT_JG` (`SCHED_NAME`,`JOB_GROUP`),
  KEY `IDX_QRTZ_FT_T_G` (`SCHED_NAME`,`TRIGGER_NAME`,`TRIGGER_GROUP`),
  KEY `IDX_QRTZ_FT_TG` (`SCHED_NAME`,`TRIGGER_GROUP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `qrtz_job_details` (
  `SCHED_NAME` varchar(120) NOT NULL,
  `JOB_NAME` varchar(190) NOT NULL,
  `JOB_GROUP` varchar(190) NOT NULL,
  `DESCRIPTION` varchar(250) DEFAULT NULL,
  `JOB_CLASS_NAME` varchar(250) NOT NULL,
  `IS_DURABLE` varchar(1) NOT NULL,
  `IS_NONCONCURRENT` varchar(1) NOT NULL,
  `IS_UPDATE_DATA` varchar(1) NOT NULL,
  `REQUESTS_RECOVERY` varchar(1) NOT NULL,
  `JOB_DATA` blob,
  PRIMARY KEY (`SCHED_NAME`,`JOB_NAME`,`JOB_GROUP`),
  KEY `IDX_QRTZ_J_REQ_RECOVERY` (`SCHED_NAME`,`REQUESTS_RECOVERY`),
  KEY `IDX_QRTZ_J_GRP` (`SCHED_NAME`,`JOB_GROUP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `qrtz_locks` (
  `SCHED_NAME` varchar(120) NOT NULL,
  `LOCK_NAME` varchar(40) NOT NULL,
  PRIMARY KEY (`SCHED_NAME`,`LOCK_NAME`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `qrtz_paused_trigger_grps` (
  `SCHED_NAME` varchar(120) NOT NULL,
  `TRIGGER_GROUP` varchar(190) NOT NULL,
  PRIMARY KEY (`SCHED_NAME`,`TRIGGER_GROUP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `qrtz_scheduler_state` (
  `SCHED_NAME` varchar(120) NOT NULL,
  `INSTANCE_NAME` varchar(190) NOT NULL,
  `LAST_CHECKIN_TIME` bigint(13) NOT NULL,
  `CHECKIN_INTERVAL` bigint(13) NOT NULL,
  PRIMARY KEY (`SCHED_NAME`,`INSTANCE_NAME`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `qrtz_simple_triggers` (
  `SCHED_NAME` varchar(120) NOT NULL,
  `TRIGGER_NAME` varchar(190) NOT NULL,
  `TRIGGER_GROUP` varchar(190) NOT NULL,
  `REPEAT_COUNT` bigint(7) NOT NULL,
  `REPEAT_INTERVAL` bigint(12) NOT NULL,
  `TIMES_TRIGGERED` bigint(10) NOT NULL,
  PRIMARY KEY (`SCHED_NAME`,`TRIGGER_NAME`,`TRIGGER_GROUP`),
  CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`) REFERENCES `qrtz_triggers` (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `qrtz_simprop_triggers` (
  `SCHED_NAME` varchar(120) NOT NULL,
  `TRIGGER_NAME` varchar(190) NOT NULL,
  `TRIGGER_GROUP` varchar(190) NOT NULL,
  `STR_PROP_1` varchar(512) DEFAULT NULL,
  `STR_PROP_2` varchar(512) DEFAULT NULL,
  `STR_PROP_3` varchar(512) DEFAULT NULL,
  `INT_PROP_1` int(11) DEFAULT NULL,
  `INT_PROP_2` int(11) DEFAULT NULL,
  `LONG_PROP_1` bigint(20) DEFAULT NULL,
  `LONG_PROP_2` bigint(20) DEFAULT NULL,
  `DEC_PROP_1` decimal(13,4) DEFAULT NULL,
  `DEC_PROP_2` decimal(13,4) DEFAULT NULL,
  `BOOL_PROP_1` varchar(1) DEFAULT NULL,
  `BOOL_PROP_2` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`SCHED_NAME`,`TRIGGER_NAME`,`TRIGGER_GROUP`),
  CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`) REFERENCES `qrtz_triggers` (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `qrtz_triggers` (
  `SCHED_NAME` varchar(120) NOT NULL,
  `TRIGGER_NAME` varchar(190) NOT NULL,
  `TRIGGER_GROUP` varchar(190) NOT NULL,
  `JOB_NAME` varchar(190) NOT NULL,
  `JOB_GROUP` varchar(190) NOT NULL,
  `DESCRIPTION` varchar(250) DEFAULT NULL,
  `NEXT_FIRE_TIME` bigint(13) DEFAULT NULL,
  `PREV_FIRE_TIME` bigint(13) DEFAULT NULL,
  `PRIORITY` int(11) DEFAULT NULL,
  `TRIGGER_STATE` varchar(16) NOT NULL,
  `TRIGGER_TYPE` varchar(8) NOT NULL,
  `START_TIME` bigint(13) NOT NULL,
  `END_TIME` bigint(13) DEFAULT NULL,
  `CALENDAR_NAME` varchar(190) DEFAULT NULL,
  `MISFIRE_INSTR` smallint(2) DEFAULT NULL,
  `JOB_DATA` blob,
  PRIMARY KEY (`SCHED_NAME`,`TRIGGER_NAME`,`TRIGGER_GROUP`),
  KEY `IDX_QRTZ_T_J` (`SCHED_NAME`,`JOB_NAME`,`JOB_GROUP`),
  KEY `IDX_QRTZ_T_JG` (`SCHED_NAME`,`JOB_GROUP`),
  KEY `IDX_QRTZ_T_C` (`SCHED_NAME`,`CALENDAR_NAME`),
  KEY `IDX_QRTZ_T_G` (`SCHED_NAME`,`TRIGGER_GROUP`),
  KEY `IDX_QRTZ_T_STATE` (`SCHED_NAME`,`TRIGGER_STATE`),
  KEY `IDX_QRTZ_T_N_STATE` (`SCHED_NAME`,`TRIGGER_NAME`,`TRIGGER_GROUP`,`TRIGGER_STATE`),
  KEY `IDX_QRTZ_T_N_G_STATE` (`SCHED_NAME`,`TRIGGER_GROUP`,`TRIGGER_STATE`),
  KEY `IDX_QRTZ_T_NEXT_FIRE_TIME` (`SCHED_NAME`,`NEXT_FIRE_TIME`),
  KEY `IDX_QRTZ_T_NFT_ST` (`SCHED_NAME`,`TRIGGER_STATE`,`NEXT_FIRE_TIME`),
  KEY `IDX_QRTZ_T_NFT_MISFIRE` (`SCHED_NAME`,`MISFIRE_INSTR`,`NEXT_FIRE_TIME`),
  KEY `IDX_QRTZ_T_NFT_ST_MISFIRE` (`SCHED_NAME`,`MISFIRE_INSTR`,`NEXT_FIRE_TIME`,`TRIGGER_STATE`),
  KEY `IDX_QRTZ_T_NFT_ST_MISFIRE_GRP` (`SCHED_NAME`,`MISFIRE_INSTR`,`NEXT_FIRE_TIME`,`TRIGGER_GROUP`,`TRIGGER_STATE`),
  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`SCHED_NAME`, `JOB_NAME`, `JOB_GROUP`) REFERENCES `qrtz_job_details` (`SCHED_NAME`, `JOB_NAME`, `JOB_GROUP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `qr_code_common_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `page_desc` varchar(500) NOT NULL DEFAULT '' COMMENT '页面描述信息',
  `type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '页面类型',
  `expire_day` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '过期天数',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_type` (`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COMMENT='针对配置页面通用二维码过期设置';

CREATE TABLE `qr_code_upload` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `qr_code` varchar(100) NOT NULL DEFAULT '' COMMENT '员工二维码',
  `media_id` varchar(100) NOT NULL DEFAULT '' COMMENT '上传图片返回对应的media_id',
  `wx_user_id` varchar(40) NOT NULL DEFAULT '' COMMENT '员工企微id',
  `identity` tinyint(5) DEFAULT NULL COMMENT '员工身份 1-客服',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `qr_code` (`qr_code`) USING BTREE,
  KEY `idx_wx_uid` (`wx_user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6037 DEFAULT CHARSET=utf8mb4 COMMENT='员工个人二维码上传公众号';

CREATE TABLE `qr_code_upload_copy` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `qr_code` varchar(100) NOT NULL DEFAULT '' COMMENT '员工二维码',
  `media_id` varchar(100) NOT NULL DEFAULT '' COMMENT '上传图片返回对应的media_id',
  `wx_user_id` varchar(40) NOT NULL DEFAULT '' COMMENT '员工企微id',
  `identity` tinyint(5) DEFAULT NULL COMMENT '员工身份 1-客服',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `qr_code` (`qr_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1269 DEFAULT CHARSET=utf8mb4 COMMENT='员工个人二维码上传公众号';

CREATE TABLE `refund_verify` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL COMMENT '订单id',
  `company_name` varchar(100) NOT NULL DEFAULT '' COMMENT '公司名称',
  `product_name` varchar(100) NOT NULL DEFAULT '' COMMENT '产品名称',
  `batch_no` varchar(50) NOT NULL DEFAULT '' COMMENT '操作批次号',
  `refund_amount` bigint(20) NOT NULL DEFAULT '0' COMMENT '应退还金额（万分位）',
  `status` tinyint(2) NOT NULL DEFAULT '0' COMMENT '核验状态 0-默认 1-核验成功 2-核验失败',
  `err` varchar(255) NOT NULL DEFAULT '' COMMENT '错误原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `imp_status` tinyint(2) NOT NULL DEFAULT '0' COMMENT '导入状态 0-默认 1-导入成功 2-导入失败',
  PRIMARY KEY (`id`),
  KEY `idx_batchNo_status` (`order_id`,`batch_no`,`status`) USING BTREE,
  KEY `idx_batchNo` (`batch_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `reg_operate_log` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `userName` varchar(55) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '操作人',
  `reason` varchar(55) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '原因',
  `addTime` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `status` smallint(5) NOT NULL DEFAULT '0' COMMENT '订单状态',
  `err` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '错误原因',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26509 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `report_data` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `report_id` bigint(20) DEFAULT NULL COMMENT '报告ID',
  `data` longtext,
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17736 DEFAULT CHARSET=utf8mb4 COMMENT='报告数据';

CREATE TABLE `report_intelli_choice` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `report_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '报告记录id',
  `product_id` int(11) NOT NULL DEFAULT '0' COMMENT '产品id',
  `p_classify` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '父分类',
  `child_classify` int(10) unsigned DEFAULT '0' COMMENT '子分类',
  `product_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT '' COMMENT '产品名称',
  `sort` int(11) NOT NULL DEFAULT '0' COMMENT '排序',
  `access_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '准入结果 1-准入 0-不准入',
  `down_stream_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '核企命中1-命中 0-未命中',
  `err` varchar(1000) NOT NULL DEFAULT '' COMMENT '拒绝原因',
  `recommend_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '推荐结果 1-强烈推荐 2-一般推荐 3-较推荐 4-超级推荐',
  `quality_category` tinyint(3) NOT NULL DEFAULT '0' COMMENT '资质标签 0-未命中 1-特质 2-优质',
  `credit_limit_range` varchar(50) NOT NULL DEFAULT '' COMMENT '初审额度',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `report_data_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '报告id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=412720 DEFAULT CHARSET=utf8mb4 COMMENT='智选结果';

CREATE TABLE `report_recommend_product` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `record_id` bigint(20) NOT NULL DEFAULT '0' COMMENT 'report_record 表 id',
  `product_id` int(11) NOT NULL DEFAULT '0' COMMENT '产品id',
  `recommend_status` smallint(6) NOT NULL DEFAULT '0' COMMENT '推荐状态 0-默认值 1-不推荐 2-一般推荐 3-较推荐 4-超级推荐',
  `amount` varchar(32) NOT NULL COMMENT '模型推荐额度（万）',
  `pass_rate` varchar(64) NOT NULL COMMENT '通过率',
  `desc` varchar(255) NOT NULL COMMENT '说明描述',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT 'state',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`record_id`,`product_id`) USING BTREE,
  KEY `auto_idx_report_recommend_product_record_id` (`record_id`),
  KEY `auto_idx_report_recommend_product_product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='报告推荐产品关联表';

CREATE TABLE `report_record` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `report_no` varchar(30) NOT NULL COMMENT '报告编号',
  `company_name` varchar(30) DEFAULT '' COMMENT '公司名称',
  `tax_no` varchar(30) DEFAULT '' COMMENT '税号',
  `name` varchar(15) DEFAULT '' COMMENT '姓名',
  `report_status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '报告状态 1-解析中 2-解析成功 3-解析失败 4-授权中 5-授权失败 6-报告已过期',
  `status_change_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '报告状态变更时间',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `report_type` tinyint(4) NOT NULL DEFAULT '0' COMMENT '报告类型 1-税票简版 TAJ 2-税票详版 TAX  3-企业征信 ECR 4-个人征信简版 PCJ 5-个人征信详版 PCX 6-房屋 HSE 7-车辆 CAR 8-企业流水 EFL',
  `request_id` varchar(60) NOT NULL DEFAULT '' COMMENT '采集唯一标识',
  `report_data_id` bigint(20) DEFAULT NULL COMMENT '报告数据表id',
  `collect_time` timestamp NULL DEFAULT NULL COMMENT '采集时间',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `unlock_status` tinyint(5) unsigned NOT NULL DEFAULT '0' COMMENT '解锁状态： 0-默认 1-已解锁 2-未解锁',
  `deadline` varchar(20) NOT NULL DEFAULT '' COMMENT '过期时间',
  `remark` varchar(500) NOT NULL DEFAULT '' COMMENT '备注',
  `scc_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '商查查用户id',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_report_no` (`report_no`),
  UNIQUE KEY `auto_idx_report_record_report_no` (`report_no`),
  KEY `auto_idx_report_record_user_id` (`user_id`),
  KEY `idx_request_id` (`request_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=45913 DEFAULT CHARSET=utf8mb4 COMMENT='报告列表';

CREATE TABLE `report_tool_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '分享人id',
  `phone` char(11) NOT NULL DEFAULT '' COMMENT '用户手机号',
  `open_id` varchar(60) NOT NULL DEFAULT '' COMMENT '微信 open_id',
  `union_id` varchar(60) NOT NULL DEFAULT '' COMMENT '微信 union_id',
  `nick_name` varchar(255) NOT NULL DEFAULT '' COMMENT '用户昵称',
  `head_img` varchar(255) NOT NULL DEFAULT '' COMMENT '用户头像',
  `grade` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '用户等级 1-普通用户 2-超级合伙人',
  `user_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '用户状态 1-正常 5-禁止登录',
  `whale_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '蓝鲸纪用户id',
  `subscribe` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '订阅状态 1-订阅 2-未订阅',
  `subscribe_time` varchar(20) NOT NULL DEFAULT '' COMMENT '关注或取关时间',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_whale_user_id` (`whale_user_id`) USING BTREE,
  KEY `idx_share_id` (`share_id`) USING BTREE,
  KEY `idx_phone` (`phone`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8623 DEFAULT CHARSET=utf8mb4 COMMENT='水母用户表';

CREATE TABLE `report_tool_user_report_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL COMMENT 'sm_user表id(实际采集的用户id)',
  `virtually_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '虚拟采集的用户id',
  `company_name` varchar(255) NOT NULL COMMENT '公司名称',
  `request_id` varchar(50) NOT NULL DEFAULT '' COMMENT '报告id',
  `status` tinyint(5) NOT NULL DEFAULT '0' COMMENT '报告状态 -1授权中 0-默认采集中 1-完成 2-失败',
  `lock_status` tinyint(5) NOT NULL DEFAULT '0' COMMENT '解锁状态 1-解锁 2-未解锁',
  `unlock_type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '解锁原因类型 0-默认解锁 1-关注公众号解锁 2-超级合伙人解锁',
  `finish_time` varchar(20) NOT NULL DEFAULT '' COMMENT '报告完成时间',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_request_id` (`request_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3122 DEFAULT CHARSET=utf8mb4 COMMENT='水母用户报告信息';

CREATE TABLE `report_white_company` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `report_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '报告记录id',
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '产品id',
  `company_name` varchar(50) NOT NULL DEFAULT '' COMMENT '公司名称',
  `tax_no` varchar(60) NOT NULL DEFAULT '' COMMENT '税号',
  `child_classify` int(10) NOT NULL DEFAULT '0' COMMENT '子分类',
  `rate` varchar(10) NOT NULL DEFAULT '' COMMENT '该企业所占的比例',
  `amount` varchar(10) NOT NULL DEFAULT '' COMMENT '交易金额（万元）',
  `type` tinyint(5) NOT NULL DEFAULT '1' COMMENT '类型：默认1  1-下游白名单 2-上游白名单',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22373 DEFAULT CHARSET=utf8mb4 COMMENT='命中核企';

CREATE TABLE `rpa_question` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `question` varchar(255) NOT NULL DEFAULT '' COMMENT '问题',
  `answer` varchar(1000) NOT NULL DEFAULT '' COMMENT '答案',
  `product_name` varchar(100) NOT NULL DEFAULT '' COMMENT '产品名称',
  `type` varchar(100) NOT NULL DEFAULT '' COMMENT '问题描述类型',
  `simple` tinyint(2) NOT NULL DEFAULT '0' COMMENT '是否是默认回答 1-是 0-否',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`type`,`product_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=235 DEFAULT CHARSET=utf8mb4 COMMENT='rpa的简单问题表';

CREATE TABLE `ryd_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `apply_name` varchar(20) DEFAULT NULL COMMENT '申请人',
  `channel_num` varchar(20) DEFAULT NULL COMMENT '渠道号',
  `customer_name` varchar(32) DEFAULT NULL COMMENT '企业名称',
  `product_name` varchar(16) DEFAULT NULL COMMENT '产品名称',
  `limit_status` varchar(4) NOT NULL COMMENT '状态',
  `status_desc` varchar(16) DEFAULT NULL COMMENT '状态描述',
  `apply_time` datetime DEFAULT NULL COMMENT '申请时间',
  `limit_time` datetime DEFAULT NULL COMMENT '授信时间',
  `limit_amount` varchar(20) DEFAULT NULL COMMENT '授信额度',
  `limit_end_time` datetime DEFAULT NULL COMMENT '额度到期日',
  `sec_channel_num` varchar(20) DEFAULT NULL COMMENT '2级渠道编号',
  `id_card` varchar(32) DEFAULT NULL COMMENT '身份证号',
  `add_time` datetime NOT NULL,
  `yrym_captain_code` varchar(32) DEFAULT '' COMMENT '团长邀请码',
  `yrym_invitation_code` varchar(32) DEFAULT NULL COMMENT '推荐官邀请码',
  `yrym_admin_code` varchar(32) DEFAULT NULL COMMENT '管理员邀请码',
  `efficient_amount` varchar(32) DEFAULT NULL COMMENT '生效额度，格式：元，两位小数',
  `settle_flag` varchar(4) DEFAULT NULL COMMENT '结算状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9719 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `scc_report_data` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `report_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '报告ID',
  `est_date` varchar(50) NOT NULL DEFAULT '' COMMENT '成立时间',
  `investor_type` varchar(255) NOT NULL DEFAULT '' COMMENT '资本来源',
  `registered_address` varchar(500) NOT NULL DEFAULT '' COMMENT '注册地',
  `industry` varchar(200) NOT NULL DEFAULT '' COMMENT '行业',
  `grade` varchar(10) NOT NULL DEFAULT '' COMMENT '评级',
  `score` varchar(10) NOT NULL DEFAULT '' COMMENT '分数',
  `business_evaluation` text COMMENT '经营评价',
  `index_data` text COMMENT '首页信息',
  `ent_overview` text COMMENT '企业概况',
  `invoice_analysis` longtext COMMENT '开票分析',
  `tax_analysis` longtext COMMENT '纳税分析',
  `funding_analysis` longtext COMMENT '融资分析',
  `counterparty_analysis` longtext COMMENT '交易对手分析',
  `judicial_analysis` longtext COMMENT '司法分析',
  `financial_analysis` longtext COMMENT '财务分析',
  `ent_credit_analysis` longtext COMMENT '企业征信分析',
  `legal_credit_analysis` text COMMENT '法人征信分析',
  `intel_match` text COMMENT '智能匹配',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  `report_data_type` varchar(16) NOT NULL DEFAULT 'report' COMMENT '报告数据类型：report-在线报告；file-纸质报告',
  PRIMARY KEY (`id`),
  KEY `idx_report_id` (`report_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12176 DEFAULT CHARSET=utf8mb4 COMMENT='商查查-报告内容';

CREATE TABLE `scc_report_debt_detail` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `report_id` bigint(20) unsigned NOT NULL COMMENT '报告ID',
  `debt_type` varchar(128) NOT NULL DEFAULT '' COMMENT '分类名称，如：中长期借款（未结清）',
  `credit_institution` varchar(255) NOT NULL DEFAULT '' COMMENT '授信机构名称',
  `opening_date` varchar(32) NOT NULL DEFAULT '' COMMENT '开立日期',
  `settle_status` varchar(64) NOT NULL DEFAULT '' COMMENT '结清状态',
  `business_type` varchar(128) NOT NULL DEFAULT '' COMMENT '业务类型，如：流动资金贷款、综合授信',
  `guarantee_method` varchar(64) NOT NULL DEFAULT '' COMMENT '担保方式，如：组合、抵押、信用',
  `disbursement_type` varchar(64) NOT NULL DEFAULT '' COMMENT '发放形式，如：新增',
  `loan_amount_wan` varchar(32) NOT NULL DEFAULT '' COMMENT '贷款金额（万元）',
  `loan_balance_wan` varchar(32) NOT NULL DEFAULT '' COMMENT '贷款余额（万元）',
  `term_months` varchar(32) NOT NULL DEFAULT '' COMMENT '期限（月）',
  `latest_repayment_amount_wan` varchar(32) NOT NULL DEFAULT '' COMMENT '最近一次还款额（万元）',
  `risk_classification_desc` varchar(512) NOT NULL DEFAULT '' COMMENT '状态描述，如：三级分类正常 历史无逾期',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_report_id` (`report_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商查查-报告债务明细表';

CREATE TABLE `scc_report_fund_detail` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `business_type_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '报告id',
  `registration_code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '登记编号',
  `initial_registration_code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '初始登记编号',
  `registration_type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '登记类型；如"初始登记""变更登记""展期登记""注销登记"',
  `registration_date` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '登记日期，格式：yyyy-MM-dd',
  `registration_due_date` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '登记到期日期，格式：yyyy-MM-dd',
  `registration_period` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '登记期限；如"37个月"',
  `performance_period` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '主合同履行期限',
  `registration_status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '有效' COMMENT '登记状态；如"有效""已到期""已注销"',
  `subject_role` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '登记主体角色；如"承租人""抵押人""出质人"',
  `subject_type` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '登记主体类型；如"企业""个人"',
  `subject_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '登记主体名称',
  `subject_certificate_no` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '登记主体证件号码',
  `subject_address` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '登记主体地址',
  `subject_legal_representative` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '登记主体法定代表人',
  `right_holder_role` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '权利人角色；如"出租人""抵押权人""质权人"',
  `right_holder_type` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '权利人类型；如"企业""个人"',
  `right_holder_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '权利人名称',
  `right_holder_certificate_no` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '权利人证件号码',
  `right_holder_address` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '权利人地址',
  `right_holder_legal_representative` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '权利人法定代表人',
  `main_contract_number` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '主合同编号',
  `main_contract_currency` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '主合同币种；如"人民币"',
  `amount_type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '登记金额类型；如"租赁财产价值""主合同金额"',
  `registration_amount_wan` decimal(18,2) DEFAULT NULL COMMENT '登记金额，单位：万元',
  `guarantee_contract_number` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '担保合同编号',
  `guarantee_contract_currency` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '担保合同币种',
  `collateral_value_wan` decimal(18,2) DEFAULT NULL COMMENT '抵押物或担保物价值，单位：万元',
  `collateral_description_or_cancellation_remark` text COLLATE utf8mb4_unicode_ci COMMENT '抵押物描述或注销登记备注',
  `leased_asset_unique_code` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '租赁财产唯一识别码',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12814 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商查查-报告融资明细';

CREATE TABLE `scc_report_fund_type` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `report_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '报告id',
  `business_type_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '融资业务类型名称（如：融资租赁、动产抵押）',
  `registration_count` int(11) NOT NULL DEFAULT '0' COMMENT '该业务类型登记笔数',
  `total_amount_wan` decimal(18,4) DEFAULT '0.0000' COMMENT '该业务类型登记总金额（单位：万元）',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_report_id` (`report_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3236 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商查查-融资类型';

CREATE TABLE `scrm_customer` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `operate_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '负责人ID',
  `source_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '来源id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '客户注册蓝鲸纪ID',
  `company_name` varchar(150) NOT NULL DEFAULT '' COMMENT '公司名称',
  `short_name` varchar(150) NOT NULL DEFAULT '' COMMENT '公司简称',
  `tax_no` varchar(50) NOT NULL DEFAULT '' COMMENT '公司税号',
  `display_mode` varchar(150) NOT NULL DEFAULT '' COMMENT '展业模式',
  `province` varchar(50) NOT NULL DEFAULT '' COMMENT '企业所在省',
  `city` varchar(50) NOT NULL DEFAULT '' COMMENT '企业所在市',
  `district` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '企业所在县城/区',
  `address` varchar(150) NOT NULL DEFAULT '' COMMENT '企业详细地址',
  `intention_level` varchar(32) NOT NULL DEFAULT '' COMMENT '意向等级',
  `customer_type` varchar(32) NOT NULL DEFAULT '' COMMENT '客户类型：\r\n潜在客户 \r\n初步接触 \r\n持续跟进 \r\n成交客户 \r\n忠诚客户 \r\n停滞客户 \r\n流失客户 \r\n',
  `scale` varchar(64) NOT NULL DEFAULT '' COMMENT '公司规模 ',
  `main_business` varchar(2000) NOT NULL DEFAULT '' COMMENT '主营业务',
  `remark` varchar(500) NOT NULL DEFAULT '' COMMENT '备注',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_operate_user_id` (`operate_user_id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=321 DEFAULT CHARSET=utf8mb4 COMMENT='Scrm 客户池记录表';

CREATE TABLE `scrm_customer_communication_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT 'scrm_customer 主键ID',
  `operate_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '操作人员ID',
  `communication` varchar(512) NOT NULL DEFAULT '' COMMENT '沟通内容',
  `attachments` varchar(2000) NOT NULL DEFAULT '' COMMENT '附件 （文件或图片地址）多个用逗号分割',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_customer_id` (`customer_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=324 DEFAULT CHARSET=utf8mb4 COMMENT='scrm 客户池 沟通记录';

CREATE TABLE `scrm_customer_contact_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT 'scrm_customer 主键ID',
  `operate_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '操作人员ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '客户注册蓝鲸纪ID',
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '联系人姓名',
  `position` varchar(64) NOT NULL DEFAULT '' COMMENT '联系人职务',
  `phone` varchar(11) NOT NULL DEFAULT '' COMMENT '联系人手机号码',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注信息',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_customer_id` (`customer_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=223 DEFAULT CHARSET=utf8mb4 COMMENT='scrm 客户池联系信息';

CREATE TABLE `scrm_customer_exhibition_area` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT 'scrm_customer 主键ID',
  `operate_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '操作人员ID',
  `province` varchar(50) NOT NULL DEFAULT '' COMMENT '省',
  `city` varchar(50) NOT NULL DEFAULT '' COMMENT '市',
  `district` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '县城/区',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_customer_id` (`customer_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=344 DEFAULT CHARSET=utf8mb4 COMMENT='Scrm 客户池 展业地区';

CREATE TABLE `scrm_customer_operate_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` bigint(20) unsigned NOT NULL COMMENT 'scrm_customer 主键ID',
  `operate_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '操作人员ID',
  `type` tinyint(3) DEFAULT NULL COMMENT '变更类型 1、沟通记录的变更；\n2、联系人的变更；\n3、公司名称、公司简称的变更；\n4、意向等级的变更；',
  `before_change` text COMMENT '变更前',
  `after_change` text COMMENT '变更后',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_customer_id` (`customer_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=115 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `scrm_upload_transfer_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '蓝鲸纪的用户id',
  `phone` char(11) NOT NULL DEFAULT '' COMMENT '用户手机号',
  `nick_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '用户昵称',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '地区',
  `current_level` char(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '当前等级',
  `max_level` char(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '最高等级',
  `wechat_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '企微号',
  `follow_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '跟进人',
  `follow_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '跟进时间',
  `trade` varchar(255) NOT NULL DEFAULT '' COMMENT '所属行业',
  `operate_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '蓝鲸纪对应的运营人员的用户id',
  `operate_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '分配人员名称',
  `wx_user_id` varchar(50) NOT NULL DEFAULT '0' COMMENT '企业微信内部联系人的userid',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否已操作 1-是 0-否',
  `batch_no` varchar(50) NOT NULL DEFAULT '' COMMENT '操作批次号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=180 DEFAULT CHARSET=utf8mb4 COMMENT='上传需要操作继承关系用户表';

CREATE TABLE `scroller_notify_config` (
  `id` int(20) unsigned NOT NULL AUTO_INCREMENT,
  `content` varchar(255) NOT NULL DEFAULT '' COMMENT '内容',
  `sys_id` int(20) NOT NULL DEFAULT '0' COMMENT '操作人',
  `type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '类型 0-默认 1-关联产品 2-外链',
  `biz_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '业务id',
  `url` varchar(255) NOT NULL DEFAULT '' COMMENT 'url链接',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '更新时间',
  `location` tinyint(5) unsigned NOT NULL DEFAULT '1' COMMENT '显示位置 1-h5 2-官网',
  `h_show` tinyint(5) unsigned NOT NULL DEFAULT '1' COMMENT 'h5是否显示 0-默认 1-显示 2-不显示',
  `w_show` tinyint(5) NOT NULL DEFAULT '2' COMMENT '官网是否显示0-默认 1-显示 2-不显示',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=75 DEFAULT CHARSET=utf8mb4 COMMENT='滚动条通知配置表';

CREATE TABLE `search_warn_process_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) NOT NULL,
  `company_name` varchar(50) DEFAULT NULL,
  `id_card` varchar(50) DEFAULT NULL,
  `tax_no` varchar(50) DEFAULT NULL,
  `sign` varchar(32) DEFAULT NULL,
  `ip` text,
  `phone` varchar(15) DEFAULT NULL,
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='进度查询告警';

CREATE TABLE `send_queue_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `queue_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '队列名称',
  `msg` text COMMENT '消息内容',
  `status` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '发送消息状态：0-待发放消息 1-已发放消息 ',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后修改时间',
  `balance_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '结算类型 1-授信结算 0-放款结算',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '队列类型：1-蓝海云工资发放',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE,
  KEY `idx_queue_name` (`queue_name`(191)) USING BTREE,
  KEY `idx_add_time` (`add_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1343990 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `sensitive_plain_query_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` bigint(20) DEFAULT NULL COMMENT '后台用户ID',
  `username` varchar(100) DEFAULT NULL COMMENT '登录名',
  `name` varchar(100) DEFAULT NULL COMMENT '姓名',
  `role_ids` varchar(200) DEFAULT NULL COMMENT '角色ID，逗号分隔',
  `http_method` varchar(10) DEFAULT NULL COMMENT '请求方法',
  `request_uri` varchar(255) DEFAULT NULL COMMENT '请求地址',
  `params` text COMMENT '请求参数',
  `ip` varchar(64) DEFAULT NULL COMMENT '客户端IP',
  `success` tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否放行 1-是 0-否',
  `error_msg` varchar(500) DEFAULT NULL COMMENT '失败原因',
  `add_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_add_time` (`add_time`)
) ENGINE=InnoDB AUTO_INCREMENT=5684 DEFAULT CHARSET=utf8mb4 COMMENT='脱敏字段明文查询日志';

CREATE TABLE `server_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `inet_host` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '内网地址',
  `host` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '地址',
  `username` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '用户名',
  `password` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '密码',
  `port` smallint(5) unsigned NOT NULL DEFAULT '22' COMMENT '端口',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COMMENT='服务器配置信息';

CREATE TABLE `settle_report_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '订单id',
  `video_file_name` varchar(256) DEFAULT '' COMMENT '视频文件名',
  `video_link` varchar(256) DEFAULT '' COMMENT '视频地址',
  `picture_url` varchar(2048) DEFAULT '' COMMENT '图片地址（多张图片数组形式保存）',
  `audit_status` tinyint(3) DEFAULT '0' COMMENT '审核状态（0-待审核 1-审核通过 2-审核被拒 3-资料提交不足） 4 -申诉中',
  `reason` varchar(255) DEFAULT '' COMMENT '原因：audit_status需要注明原因',
  `audit_user_id` int(11) DEFAULT '0' COMMENT '审核人id',
  `example_url` varchar(2048) DEFAULT '' COMMENT '示例图片',
  `use_flag` tinyint(2) NOT NULL DEFAULT '1' COMMENT '定时结算开启状态，1-不开启，2-开启',
  `settling_time` timestamp NULL DEFAULT NULL COMMENT '定时结算时间',
  `loan_money` varchar(255) DEFAULT '' COMMENT '放款金额',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `verify_money` varchar(255) DEFAULT '' COMMENT '授信金额',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10899977 DEFAULT CHARSET=utf8 COMMENT='订单报备申请记录表';

CREATE TABLE `share_change` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `ex_share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '原上级id',
  `new_share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '现上级id',
  `id_card_front` varchar(255) NOT NULL DEFAULT '' COMMENT '身份证正面',
  `id_card_back` varchar(255) NOT NULL DEFAULT '' COMMENT '身份证背面',
  `unbind_reason` varchar(255) NOT NULL DEFAULT '' COMMENT '解绑原因',
  `audit_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '审核状态 0-待审核 1-审核通过 2-审核否决',
  `err` varchar(255) NOT NULL DEFAULT '' COMMENT '否决原因',
  `audit_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '审核人员id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COMMENT='用户上级变更表';

CREATE TABLE `short_url_host_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `host` varchar(255) NOT NULL DEFAULT '' COMMENT '短链主域名',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `plat` int(10) unsigned NOT NULL DEFAULT '1' COMMENT '来源系统： 1-蓝鲸纪 2-蓝海云 3-官网',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COMMENT='短链-主域名配置表';

CREATE TABLE `short_url_record` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `short_key` varchar(20) NOT NULL DEFAULT '' COMMENT '短链的key',
  `long_url` varchar(3000) NOT NULL DEFAULT '' COMMENT '长连接',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '短链类型 1-长期有效 2-存在有效期',
  `expire_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  `plat` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源系统： 1-蓝鲸纪 2-蓝海云 3-官网',
  `domain` varchar(200) NOT NULL DEFAULT '' COMMENT '域名',
  `module` varchar(20) NOT NULL DEFAULT '' COMMENT '模块： p-产品 d-订单 c-公共 t-采集 r-rpa自动回复 z-招募 t1-报告',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1-可用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `host_id` bigint(20) NOT NULL DEFAULT '0' COMMENT 'short_url_host_config表id',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_short_key` (`short_key`)
) ENGINE=InnoDB AUTO_INCREMENT=4223267 DEFAULT CHARSET=utf8mb4 COMMENT='短链接记录表';

CREATE TABLE `short_video` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '短视频id',
  `name` varchar(255) NOT NULL COMMENT '短视频名称',
  `label_ids` varchar(50) NOT NULL DEFAULT '0' COMMENT '标签id',
  `user_id` bigint(20) unsigned NOT NULL COMMENT '用户ID（运营后台人员随机取）',
  `cover_path` varchar(300) NOT NULL DEFAULT '' COMMENT '视频封面路径',
  `path` varchar(255) NOT NULL DEFAULT '' COMMENT '视频文件路径',
  `status` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '视频状态：0-禁用 1-启用',
  `like_num` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '点赞次数',
  `share_num` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '分享次数',
  `state` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `video_name_index` (`name`(191)),
  KEY `label_id_index` (`label_ids`),
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COMMENT='短视频表';

CREATE TABLE `show_user_tmp` (
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `product_id` int(10) unsigned NOT NULL COMMENT '产品ID',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `sign_in` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '签到表主键ID',
  `user_id` bigint(20) unsigned NOT NULL COMMENT '用户ID',
  `sign_count` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '连续签到次数',
  `count` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '签到次数',
  `chance_count` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '抽奖机会',
  `cash` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '现金红包（单位分）',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后修改时间',
  `last_mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后签到更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6752 DEFAULT CHARSET=utf8mb4 COMMENT='签到表';

CREATE TABLE `sign_in_price` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '奖品表主键ID',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '关联项目',
  `name` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '奖品名称',
  `desc` varchar(100) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '奖品描述',
  `price` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '奖励金额(分)',
  `start_time` char(16) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '开始时间',
  `end_time` char(16) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '结束时间',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '奖品类型 1-加佣卡 2-现金红包 3-其他奖品',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COMMENT='奖品表';

CREATE TABLE `sign_in_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '签到记录表主键ID',
  `sign_id` bigint(20) unsigned NOT NULL COMMENT '签到ID',
  `date` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '精确到日期（天）',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '签到时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12940 DEFAULT CHARSET=utf8mb4 COMMENT='签到记录表';

CREATE TABLE `sign_in_remind` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint(20) unsigned NOT NULL COMMENT '用户ID',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_uid_unique` (`user_id`) USING BTREE COMMENT 'userId唯一索引'
) ENGINE=InnoDB AUTO_INCREMENT=1221 DEFAULT CHARSET=utf8mb4 COMMENT='签到提醒表';

CREATE TABLE `sign_in_user_price` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '我的奖品主键ID',
  `price_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '奖品主键ID',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '奖励状态 1-未使用 2-已使用 3-已失效',
  `double_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '加佣卡是否翻倍 1-是 0-否',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '奖品来源类型 1-签到 2-抽奖',
  `start_time` char(12) NOT NULL DEFAULT '' COMMENT '加佣卡开始时间',
  `end_time` char(12) NOT NULL DEFAULT '' COMMENT '加佣卡结束时间',
  `cash` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '现金金额（分）',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `commission_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否已完成翻倍 1-是 0-否',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_price_id` (`price_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9469 DEFAULT CHARSET=utf8mb4 COMMENT='领取奖励表';

CREATE TABLE `site_msg_group` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `sys_user_id` int(11) NOT NULL DEFAULT '0' COMMENT '用户id',
  `group_name` varchar(30) NOT NULL DEFAULT '' COMMENT '分组名称',
  `group_member` varchar(500) NOT NULL DEFAULT '' COMMENT '分组成员',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COMMENT='站内信个人分组';

CREATE TABLE `site_msg_receive` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `notice_type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '通知类型 1-产品变动2-提款需求3-日常通知 4-采集通知',
  `title` varchar(50) NOT NULL DEFAULT '' COMMENT '标题',
  `content` varchar(500) NOT NULL DEFAULT '' COMMENT '内容',
  `read_state` tinyint(3) NOT NULL DEFAULT '0' COMMENT '已读状态 0-未读1-已读',
  `sender` int(20) DEFAULT NULL COMMENT '发件人',
  `recipient` int(20) DEFAULT NULL COMMENT '收件人',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=43245 DEFAULT CHARSET=utf8mb4 COMMENT='站内信（收件）';

CREATE TABLE `site_msg_send` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `notice_type` tinyint(3) NOT NULL DEFAULT '0',
  `sender` int(20) NOT NULL DEFAULT '0' COMMENT '发件人',
  `title` varchar(50) NOT NULL DEFAULT '' COMMENT '标题',
  `content` varchar(500) NOT NULL DEFAULT '',
  `send_status` tinyint(3) NOT NULL DEFAULT '1' COMMENT '发送状态 0-失败1-成功',
  `receivers` varchar(255) NOT NULL DEFAULT '' COMMENT '接收人员',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=43238 DEFAULT CHARSET=utf8mb4 COMMENT='站内信（发送）';

CREATE TABLE `sms_config` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '短信验证码渠道配置id',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '渠道 1-蓝经纪 2-河马推 3-合华驰 4-个贷',
  `sms_platform` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '1-创瑞云 2-卓见云',
  `sign_code` varchar(50) NOT NULL COMMENT '短息签名',
  `template` varchar(50) NOT NULL DEFAULT '' COMMENT '模板',
  `pic_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否需要验证图形验证码 1-需要 2-不需要',
  `send_limit` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '单天允许单手机号发放条数',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '1-启用 0-删除',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '配置描述',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `special_product` (
  `product` bigint(20) NOT NULL COMMENT '产品id -1企业授权付费',
  `amount` bigint(20) NOT NULL DEFAULT '0' COMMENT '产品价格，默认0',
  `commission` bigint(20) NOT NULL DEFAULT '0' COMMENT '佣金',
  `type` tinyint(2) NOT NULL DEFAULT '1' COMMENT '类型默认1',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '特定人群单独定价策略 0代表所有人',
  PRIMARY KEY (`product`,`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='付费授权价格配置表';

CREATE TABLE `special_user_list` (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `operate_user_id` int(20) NOT NULL DEFAULT '0' COMMENT '操作用户id',
  `user_type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '用户类型 1-白名单 2-黑名单',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `ux_uid` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=634 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='预警的用户黑白名单';

CREATE TABLE `sp_common_config` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(40) DEFAULT NULL COMMENT '配置编码',
  `value` varchar(500) DEFAULT NULL COMMENT '配置值',
  `desc` varchar(500) DEFAULT NULL COMMENT '配置描述',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `status` tinyint(2) DEFAULT '1' COMMENT '状态： 1：正常 0：删除',
  `type` smallint(2) DEFAULT NULL COMMENT '配置类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=217 DEFAULT CHARSET=utf8 COMMENT='通用配置表';

CREATE TABLE `sp_idai_activity_config` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `activity_name` varchar(255) NOT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `content` text COMMENT '活动的扩展内容，配置购买和赠送的产品id',
  `b_enable` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `activity_name` (`activity_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='活动时间配置表';

CREATE TABLE `sp_idai_live_record` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `active_name` varchar(126) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '活动名称',
  `share_id` int(11) NOT NULL DEFAULT '0',
  `open_id` varchar(128) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `header_img` varchar(1000) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT '' COMMENT '头像',
  `nick_name` varchar(128) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '昵称',
  `follow_status` smallint(1) NOT NULL DEFAULT '0' COMMENT '是否关注;0未关注；1已关注',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_open_id` (`open_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=17650 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

CREATE TABLE `sp_idai_wechart_keyword` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `match_type` int(11) DEFAULT NULL COMMENT '匹配方式;1精确匹配，2模糊匹配,3默认回复,4关注回复',
  `key_word` varchar(64) DEFAULT NULL COMMENT '关键字',
  `reply_content` text COMMENT '回复内容',
  `reply_num` int(11) DEFAULT '0' COMMENT '回复次数',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='关键字回复';

CREATE TABLE `sp_user_activity_result` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '标记用户是否完成活动任务表id',
  `user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `is_finished` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否完成 0 ： 默认 1：是  2： 否',
  `activity_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '活动类型（根据活动添加） 1：领取资料包活动',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `IDX_USER_ID` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12853 DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC;

CREATE TABLE `strategy` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `strategy_name` varchar(64) CHARACTER SET utf8 NOT NULL COMMENT '策略名称',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '业务ID',
  `strategy_bean_id` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '策略执行beanid',
  `type` smallint(3) unsigned NOT NULL DEFAULT '0' COMMENT '策略类型 1-联合登录策略 2-支付策略 3-各个模块支付价格策略',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=884 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `subject` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `subject_name` varchar(255) NOT NULL DEFAULT '' COMMENT '题库名称',
  `label_ids` varchar(50) NOT NULL DEFAULT '' COMMENT '标签id，多个，以英文逗号区分',
  `product_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '产品ID',
  `file_name` varchar(255) NOT NULL DEFAULT '' COMMENT '上传表格名称',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否展示： 0-否 1-是',
  `state` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`) USING BTREE,
  KEY `idx_label_id` (`label_ids`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=66218519 DEFAULT CHARSET=utf8mb4 COMMENT='题库表';

CREATE TABLE `subject_course_rel` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '题库-课程关联表 id',
  `subject_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '题库id',
  `course_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '课程id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动更新检查时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='题库课程关联表';

CREATE TABLE `subject_detail` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `subject_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '题库ID',
  `question_name` varchar(255) NOT NULL DEFAULT '' COMMENT '题目名称',
  `item_a` varchar(255) NOT NULL DEFAULT '' COMMENT '选项A',
  `item_b` varchar(255) NOT NULL DEFAULT '' COMMENT '选项B',
  `item_c` varchar(255) NOT NULL DEFAULT '' COMMENT '选项C',
  `item_d` varchar(255) NOT NULL DEFAULT '' COMMENT '选项D',
  `item_e` varchar(255) NOT NULL DEFAULT '' COMMENT '选项E',
  `right` varchar(20) NOT NULL DEFAULT '' COMMENT '正确答案',
  `batch_num` bigint(20) NOT NULL DEFAULT '0' COMMENT '题目批次号',
  `analysis` varchar(600) NOT NULL DEFAULT '' COMMENT '题目解析',
  `sort` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '试题排序值',
  `state` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `choice_status` tinyint(5) NOT NULL DEFAULT '1' COMMENT '选择状态：1-单选 2-多选',
  PRIMARY KEY (`id`),
  KEY `idx_subject_id` (`subject_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2082 DEFAULT CHARSET=utf8mb4 COMMENT='题目表';

CREATE TABLE `supply_white_company_product` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `company_name` varchar(600) NOT NULL DEFAULT '' COMMENT '公司名称',
  `tax_no` varchar(100) NOT NULL DEFAULT '' COMMENT '公司税号',
  `product_id` int(20) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_tax_product` (`tax_no`,`product_id`) USING BTREE,
  KEY `idx_product_id` (`product_id`,`state`) USING BTREE,
  KEY `idx_company_name` (`company_name`(191)) USING BTREE,
  KEY `idx_company_pid_state` (`company_name`(191),`product_id`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6683792 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='供应链-产品-企业白名单';

CREATE TABLE `sx_auth_data_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `auth_code` varchar(255) NOT NULL DEFAULT '' COMMENT '授权编号',
  `id_number` varchar(20) NOT NULL DEFAULT '' COMMENT '身份证号或者税号',
  `type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '类型 1-个人 2-企业',
  `status` tinyint(5) NOT NULL DEFAULT '0' COMMENT '授权状态 1-有效 2-失效',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=205 DEFAULT CHARSET=utf8mb4 COMMENT='授权记录表';

CREATE TABLE `sx_company_sb_info` (
  `id` bigint(10) unsigned NOT NULL AUTO_INCREMENT,
  `tax_no` varchar(20) NOT NULL DEFAULT '' COMMENT '统一信用代码',
  `auth_code` varchar(255) NOT NULL DEFAULT '' COMMENT '用户授权书编号',
  `DWMC` varchar(255) NOT NULL DEFAULT '' COMMENT '单位名称：如果最近3个⽉⽆社保记录，所\r\n有字段均返回“三个⽉内⽆缴\r\n纳记录”',
  `DWSCCBRQ` varchar(255) NOT NULL DEFAULT '' COMMENT '单位⾸次参保⽇期',
  `CBZT` varchar(255) NOT NULL DEFAULT '' COMMENT '参保状态',
  `CBRQ` varchar(255) NOT NULL DEFAULT '' COMMENT '参保⽇期',
  `XZLXZWMC` varchar(255) NOT NULL DEFAULT '' COMMENT '险种类型（中⽂名\r\n称）',
  `JFZQ` varchar(255) NOT NULL DEFAULT '' COMMENT '缴费账期',
  `CBJE` varchar(255) NOT NULL DEFAULT '' COMMENT '参保⾦额',
  `CBRS` varchar(255) NOT NULL DEFAULT '' COMMENT '参保⼈数',
  `SBJBJG` varchar(255) NOT NULL DEFAULT '' COMMENT '社保经办机构',
  `XZQH` varchar(255) NOT NULL DEFAULT '' COMMENT '⾏政区划',
  `CBRSBD` varchar(255) NOT NULL DEFAULT '' COMMENT '参保⼈数变动',
  `status` tinyint(5) NOT NULL DEFAULT '0' COMMENT '状态 1-有数据 2-无数据',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=199 DEFAULT CHARSET=utf8mb4 COMMENT='数信-公司社保信息';

CREATE TABLE `sx_user_base_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_card` varchar(20) NOT NULL DEFAULT '' COMMENT '身份证号',
  `auth_code` varchar(255) NOT NULL DEFAULT '' COMMENT '授权编号',
  `HJD` varchar(255) NOT NULL DEFAULT '' COMMENT '户籍地',
  `SBJFJS` varchar(255) DEFAULT '' COMMENT '社保缴费基数\r\n若上个⽉⽆社保缴费记录，返\r\n回“上⽉⽆缴纳记录”，若有，返\r\n回缴费基数',
  `LJJFYS` tinyint(10) NOT NULL DEFAULT '0' COMMENT '近三年累计缴费⽉数',
  `ZJJNZT` tinyint(10) NOT NULL DEFAULT '0' COMMENT '最近⼀个⽉缴纳状态 1:已缴纳，0:未缴纳',
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '姓名',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=103 DEFAULT CHARSET=utf8mb4 COMMENT='数信-用户基本信息';

CREATE TABLE `sx_user_car_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_number` varchar(50) NOT NULL DEFAULT '' COMMENT '⾝份证号码/社会统一信用编码',
  `auth_code` varchar(255) NOT NULL DEFAULT '' COMMENT '⽤⼾授权书编号',
  `user_type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '用户性质 1-人员 2-企业',
  `syr` varchar(255) NOT NULL DEFAULT '' COMMENT '所有⼈名称',
  `sfzmhm` varchar(255) NOT NULL DEFAULT '' COMMENT '所有⼈证件号',
  `cllx` varchar(255) NOT NULL DEFAULT '' COMMENT '⻋辆类型',
  `clpp` varchar(255) NOT NULL DEFAULT '' COMMENT '⻋辆品牌',
  `hphm` varchar(255) NOT NULL DEFAULT '' COMMENT '号牌号码',
  `ccdjrq` varchar(255) NOT NULL DEFAULT '' COMMENT '初次登记时间',
  `fprq` varchar(255) NOT NULL DEFAULT '' COMMENT '发牌⽇期',
  `fzrq` varchar(255) NOT NULL DEFAULT '' COMMENT '发证⽇期',
  `sf` varchar(255) NOT NULL DEFAULT '' COMMENT '省份',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数信-用户车辆信息';

CREATE TABLE `sx_user_marry_register_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_card` varchar(20) NOT NULL DEFAULT '' COMMENT '身份证号',
  `auth_code` varchar(255) NOT NULL DEFAULT '' COMMENT '授权编号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  `YWLXMC` varchar(255) NOT NULL DEFAULT '' COMMENT '婚姻状况名称',
  `DJRQ` varchar(255) NOT NULL DEFAULT '' COMMENT '登记日期',
  `POXM` varchar(255) NOT NULL DEFAULT '' COMMENT '配偶姓名',
  `POSFZHM` varchar(255) NOT NULL DEFAULT '' COMMENT '配偶⾝份证号码',
  `DJJGMC` varchar(255) NOT NULL DEFAULT '' COMMENT '登记机构名称',
  `DJJGDM` varchar(255) NOT NULL DEFAULT '' COMMENT '登记机构代码',
  `DJH` varchar(255) NOT NULL DEFAULT '' COMMENT '登记号',
  `DJZ` varchar(255) NOT NULL DEFAULT '' COMMENT '登记字',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COMMENT='数信-用户婚姻登记记录-最新的记录';

CREATE TABLE `sx_user_real_estate_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_number` varchar(50) NOT NULL DEFAULT '' COMMENT '⾝份证号码/社会统一信用编码',
  `auth_code` varchar(255) NOT NULL DEFAULT '' COMMENT '⽤⼾授权书编号',
  `user_type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '用户性质 1-人员 2-企业',
  `djsj` varchar(255) NOT NULL DEFAULT '' COMMENT '登记时间',
  `fwxz` varchar(255) NOT NULL DEFAULT '' COMMENT '房屋性质\r\n0 市场化商品房\r\n1 动迁房\r\n2 配套商品房\r\n3 公共租赁住房\r\n4 廉租住房\r\n5 限价普通商品住房\r\n6 经济适⽤住房\r\n7 定销商品房\r\n8 集资建房\r\n9 福利房\r\n10 保障性住房\r\n11 房改房\r\n12 ⾃建房\r\n13 易地搬迁安置房\r\n99 其它',
  `fdcjyjg` varchar(255) NOT NULL DEFAULT '' COMMENT '房地产交易价格-单位: 万元',
  `qlrmc` varchar(255) NOT NULL DEFAULT '' COMMENT '权利⼈名称',
  `qlrlx` varchar(255) NOT NULL DEFAULT '' COMMENT '权利类型\r\n1 集体⼟地所有权\r\n2 国家⼟地所有权\r\n3 国有建设⽤地使⽤权\r\n4 国有建设⽤地使⽤权/房屋所有权\r\n5 宅基地使⽤权\r\n6 宅基地使⽤权/房屋所有权\r\n7 集体建设⽤地使⽤权\r\n8 集体建设⽤地使⽤权/房屋所有权\r\n9 ⼟地承包经营权\r\n11 林地使⽤权\r\n12 林地使⽤权/森林、林⽊使⽤权\r\n13 草原使⽤权\r\n14 ⽔域滩涂养殖权\r\n15 海域使⽤权\r\n16 海域使⽤权/构筑物所有权\r\n17 ⽆居⺠海岛使⽤权\r\n18 ⽆居⺠海岛使⽤权/构筑物所有权\r\n19 地役权\r\n20 取⽔权\r\n21 探矿权\r\n22 采矿权\r\n23 国有农⽤地的使⽤权\r\n24 国有建设⽤地使⽤权/构筑物所有权\r\n25 宅基地使⽤权/构筑物所有权\r\n26 集体建设⽤地使⽤权/构筑物所有权\r\n29 国有未利⽤地的使⽤权\r\n30 集体农⽤地使⽤权\r\n31 ⼟地承包经营权/森林、林⽊使⽤权\r\n33 林地经营权/林地所有权\r\n34 林地经营权/林地使⽤权\r\n35 林地承包经营权/林地所有权\r\n36 林地使⽤权/林地所有权\r\n37 抵押权\r\n99 其它权利',
  `qszt` varchar(255) NOT NULL DEFAULT '' COMMENT '权属状态\r\n0 ⽆效\r\n1 有效\r\n2 待定\r\n释义：当不动产单元存在时其状态为有效，当不动\r\n产单元灭失时其状态为⽆效，当不知道不动产单元\r\n是否存在时为待定。',
  `gyqk` varchar(255) NOT NULL DEFAULT '' COMMENT '共有情况\r\n0 单独所有\r\n1 共同共有\r\n2 按份共有\r\n3 其它共有',
  `fdzl` varchar(255) NOT NULL DEFAULT '' COMMENT '不动产位置-详细地址',
  `jzmj` varchar(255) NOT NULL DEFAULT '' COMMENT '建筑⾯积-单位: 平⽅⽶，保留2位⼩数',
  `bdcqzh` varchar(255) NOT NULL DEFAULT '' COMMENT '不动产编号',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=72 DEFAULT CHARSET=utf8mb4 COMMENT='数信-用户不动产信息';

CREATE TABLE `sys_login_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '登录日志ID',
  `user_ip` varchar(20) NOT NULL COMMENT '登录IP',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `operating_system` varchar(50) NOT NULL DEFAULT '' COMMENT '操作系统',
  `browser` varchar(50) NOT NULL DEFAULT '' COMMENT '浏览器',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '登录时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13613 DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='后台用户登录日志';

CREATE TABLE `sys_menu` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `parent_id` int(11) NOT NULL,
  `menu_name` varchar(64) COLLATE utf8mb4_bin NOT NULL COMMENT '菜单名称',
  `menu_icon` varchar(64) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '菜单icon',
  `menu_level` smallint(5) NOT NULL COMMENT '菜单级别:1：一级菜单，2：二级菜单；3：三级菜单',
  `menu_sort` smallint(5) NOT NULL COMMENT '菜单排序',
  `menu_href` varchar(128) COLLATE utf8mb4_bin NOT NULL COMMENT '菜单链接',
  `menu_status` tinyint(3) NOT NULL DEFAULT '1' COMMENT '菜单状态0禁止，1正常',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-使用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=488 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='菜单';

CREATE TABLE `sys_menu_push_config` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` int(11) NOT NULL DEFAULT '0',
  `menu_name` varchar(64) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '菜单名称',
  `title` varchar(64) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '推送标题',
  `menu_level` smallint(5) NOT NULL DEFAULT '0' COMMENT '菜单级别:1：一级菜单，2：二级菜单；3：三级菜单',
  `menu_sort` smallint(5) NOT NULL DEFAULT '0' COMMENT '菜单排序',
  `api_path` varchar(128) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '后台接口路径地址',
  `push_status` tinyint(3) NOT NULL DEFAULT '1' COMMENT '是否进行推送：1-是 0-否',
  `push_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '推送ID',
  `module` varchar(64) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '所属模块描述',
  `module_type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '模块类型 0-默认 1-产品模块 2-订单模块 3-用户模块 4-内容模块 5-查询规则 6-运营人员',
  `remark` varchar(128) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注',
  `content` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '修改内容文本',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-使用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `h5_param` varchar(255) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '前端必传参数',
  `menu_id` int(11) NOT NULL DEFAULT '0' COMMENT 'sys_menu表id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC COMMENT='菜单功能点推送配置表';

CREATE TABLE `sys_menu_user` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `menu_id` int(10) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_menu_user` (`user_id`,`menu_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=134469 DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='用户菜单关联表';

CREATE TABLE `sys_operate_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `biz_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '修改业务id',
  `biz_type` int(2) NOT NULL COMMENT '被修改的主体类型：1-定制化推广,2-更换手机号 3-注销手机号 4-清除实名 5-添加会员 6-生成页面链接日志 7-更新提现金额  8-自动化部署 9-更改订单运营人员 10-BI-修改放款额',
  `sys_id` int(11) NOT NULL COMMENT '操作人员id',
  `sys_name` varchar(64) NOT NULL DEFAULT '' COMMENT '操作人员',
  `update_content` text NOT NULL COMMENT '变更记录内容',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `state` tinyint(2) NOT NULL DEFAULT '1' COMMENT '日志状态 0-删除 1-默认',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`biz_id`,`biz_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=47969 DEFAULT CHARSET=utf8 COMMENT='系统用户修改表';

CREATE TABLE `sys_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `phone` char(12) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '用户手机号码（登录用户名）',
  `realname` varchar(50) NOT NULL DEFAULT '' COMMENT '用户真实姓名',
  `head_img` varchar(500) NOT NULL DEFAULT '' COMMENT '头像信息',
  `user_id` bigint(20) unsigned NOT NULL COMMENT '用户ID',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '系统用户状态 0-默认 1-正常 2-禁用 3-离职',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `department_id` int(10) unsigned NOT NULL DEFAULT '1' COMMENT '部门id',
  `com_wechat_user` varchar(50) NOT NULL DEFAULT '' COMMENT '企业微信 userId',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=260 DEFAULT CHARSET=utf8mb4 COMMENT='后台用户表';

CREATE TABLE `sys_wx_work_push_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '企业微信推送群名称',
  `push_url` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '企业微信群推送地址',
  `remark` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-使用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='企业微信群推送';

CREATE TABLE `syx_collection_user` (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '代理ID',
  `type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户来源系统： 1-蓝鲸纪 2-蓝海云 3-官网',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_common` (`user_id`,`type`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=18391 DEFAULT CHARSET=utf8mb4 COMMENT='配置数宜信渠道采集用户';

CREATE TABLE `tab001` (
  `eid` varchar(100) DEFAULT NULL,
  `zyry` varchar(100) DEFAULT NULL,
  `job` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `task_info` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `name` varchar(255) NOT NULL COMMENT '名称',
  `job_id` varchar(255) DEFAULT NULL COMMENT '任务 ID',
  `repeat_count` int(11) DEFAULT NULL COMMENT '最大执行次数 不传为无限次',
  `every` int(11) DEFAULT NULL COMMENT '每间隔多少毫秒执行一次 如果 cron 设置了 这项设置就无效',
  `status` int(11) NOT NULL DEFAULT '1' COMMENT '状态 0:停止 1：运行',
  `service` varchar(255) DEFAULT NULL COMMENT '服务实例名称',
  `task_type` int(11) DEFAULT '0' COMMENT '状态 0:cron 1：时间间隔',
  `type` int(11) DEFAULT '0' COMMENT '状态 0:系统 1：用户',
  `data` varchar(255) DEFAULT NULL COMMENT '任务数据',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `cron` varchar(255) DEFAULT NULL COMMENT 'cron',
  `next_run_time` datetime DEFAULT NULL COMMENT '下一次执行时间',
  `start_date` datetime DEFAULT NULL COMMENT '开始时间',
  `end_date` datetime DEFAULT NULL COMMENT '结束时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COMMENT='任务信息';

CREATE TABLE `task_job` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `class_name` varchar(100) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '定时任务示例的 class路径',
  `cron` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT 'cron表达式',
  `job_name` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '定时任务名称',
  `job_group` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '所属组',
  `trigger_name` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '触发器名称',
  `trigger_group` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '触发器组',
  `remark` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '备注',
  `data` varchar(256) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '携带参数 json串',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否暂停 1-是暂停 0-否',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_class_name` (`class_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='定时器配置表';

CREATE TABLE `task_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `task_id` bigint(20) NOT NULL COMMENT '任务 ID',
  `status` int(11) DEFAULT '0' COMMENT '状态 0：失败 1：成功',
  `detail` text COMMENT '详情',
  PRIMARY KEY (`id`),
  KEY `auto_idx_task_log_task_id` (`task_id`)
) ENGINE=InnoDB AUTO_INCREMENT=160541 DEFAULT CHARSET=utf8mb4 COMMENT='任务日志';

CREATE TABLE `tax_no_tmp` (
  `tax_no` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '纳税识别号'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `test` (
  `id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `test12` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `company_name` varchar(60) NOT NULL DEFAULT '',
  `tax_no` varchar(40) NOT NULL DEFAULT '',
  `name` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `idx_company_name` (`company_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=456 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `test_0701` (
  `id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `test_channel` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2879 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `test_company` (
  `company` varchar(255) NOT NULL,
  PRIMARY KEY (`company`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `test_hx` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comapny` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT '' COMMENT '申请人姓名',
  `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '申请人手机号',
  `add_time` varchar(32) DEFAULT '' COMMENT '创建时间',
  `orderId` bigint(20) DEFAULT NULL,
  `product_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '产品名称',
  `verify_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '审核金额 单位元',
  `credit_amount` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '放款金额 单位元',
  PRIMARY KEY (`id`),
  KEY `idx_company` (`comapny`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=169181 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `test_jd` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `company_name` varchar(255) DEFAULT NULL,
  `tax_no` varchar(60) DEFAULT NULL,
  `phone` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_companyName` (`company_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=639099 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `test_operator` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint(20) unsigned NOT NULL COMMENT '用户id',
  `name` varchar(32) NOT NULL DEFAULT '' COMMENT '代理名称',
  `operator` varchar(32) NOT NULL DEFAULT '' COMMENT '所属运营',
  `total` varchar(32) NOT NULL DEFAULT '' COMMENT '汇总',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=172 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `test_order` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL COMMENT '订单id',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '申请人姓名',
  `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `id_card` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '身份证号',
  `company_name` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '企业名称',
  `tax_no` varchar(50) NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `test_phone_v` (
  `phone` varchar(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `test_statistics` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2913 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `third_abnormal_opt` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `ent_id` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '公司ID',
  `spe_causeCN` varchar(500) CHARACTER SET utf8 DEFAULT '' COMMENT '列入原因',
  `abntime` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '列入日期',
  `dec_orgCN` varchar(1000) CHARACTER SET utf8 DEFAULT '' COMMENT '列入决定机构',
  `rem_excp_resCN` varchar(2000) CHARACTER SET utf8 DEFAULT '' COMMENT '移除原因',
  `rem_date` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '移除日期',
  `re_dec_orgCN` varchar(2000) CHARACTER SET utf8 DEFAULT '' COMMENT '移出决定机构',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '佣金调价时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_ent_id` (`ent_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=87102 DEFAULT CHARSET=utf8mb4 COMMENT='加拓宝接口（风险信息-经营异常）';

CREATE TABLE `third_company_search` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `ent_id` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '公司ID',
  `company_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '企业名称utf-8mb4编码',
  `ent_name` varchar(200) CHARACTER SET utf8 DEFAULT '' COMMENT '企业名称',
  `legal_name` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '法人',
  `unisc_id` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '统一信用代码',
  `industry_category` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '行业分类',
  `reg_prov` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '省',
  `reg_city` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '市',
  `reg_district` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '市',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '佣金调价时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  `est_date` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '成立日期',
  `ent_typeCN` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '企业类型中文描述',
  `reg_caption` double(12,2) DEFAULT '0.00' COMMENT '注册资本数值(万元)',
  `reg_cap_curCN` varchar(16) CHARACTER SET utf8 DEFAULT '' COMMENT '注册资本货币单位: 人民币',
  `corp_status_string` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '经营状态',
  `dom` varchar(500) CHARACTER SET utf8 DEFAULT '' COMMENT '公司详细地址',
  `age` tinyint(3) NOT NULL DEFAULT '0' COMMENT '申请年龄',
  `user_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '用户身份：0-默认 1-法人 2-股东',
  `rate` double(5,2) DEFAULT '0.00' COMMENT '占股比例',
  `legal_rate` double(5,2) unsigned DEFAULT '0.00' COMMENT '法人占股比例',
  `user_change_time` varchar(20) NOT NULL DEFAULT '' COMMENT '法人变更时间',
  `type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '数据类型：0-加托宝 1-企查查 2-天眼查 3-融信',
  `belong_org` varchar(255) NOT NULL DEFAULT '' COMMENT '登记机关',
  `end_date` varchar(100) NOT NULL DEFAULT '' COMMENT '吊销日期',
  `updated_date` varchar(100) NOT NULL DEFAULT '' COMMENT '更新日期',
  `term_start` varchar(100) NOT NULL DEFAULT '' COMMENT '营业期限始',
  `term_end` varchar(255) NOT NULL DEFAULT '' COMMENT '营业期限至',
  `check_date` varchar(30) NOT NULL DEFAULT '' COMMENT '核准日期',
  `is_on_stock` varchar(10) NOT NULL DEFAULT '' COMMENT '是否上市（0-未上市，1-上市）',
  `stock_number` varchar(20) NOT NULL DEFAULT '' COMMENT '股票代码（如A股和港股同时存在，优先显示A股代码）',
  `stock_type` varchar(10) NOT NULL DEFAULT '' COMMENT '上市类型（A股、港股、美股、新三板、新四板）',
  `original_name` varchar(255) NOT NULL DEFAULT '' COMMENT '曾用名',
  `image_url` varchar(500) NOT NULL DEFAULT '' COMMENT '企业Logo地址',
  `ent_type` varchar(10) NOT NULL DEFAULT '' COMMENT '企业性质，0-大陆企业，1-社会组织 ，3-中国香港公司，4-事业单位，5-中国台湾公司，6-基金会，7-医院，8-海外公司，9-律师事务所，10-学校 ，11-机关单位，-1-其他',
  `rec_cap` varchar(100) NOT NULL DEFAULT '' COMMENT '实缴资本',
  `is_micro_ent` tinyint(2) NOT NULL DEFAULT '0' COMMENT '是否是小微企业 0不是 1是',
  `staff_num_range` varchar(100) NOT NULL DEFAULT '' COMMENT '人员规模',
  `percentile_score` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '综合评分 万分制',
  `social_staff_num` int(20) unsigned NOT NULL DEFAULT '0' COMMENT '参保人数',
  `industry_category_door` varchar(100) NOT NULL DEFAULT '' COMMENT '行业分类门类',
  `industry_category_big` varchar(100) NOT NULL DEFAULT '' COMMENT '行业分类大类',
  `industry_category_middle` varchar(100) NOT NULL DEFAULT '' COMMENT '行业分类中类',
  `industry_category_small` varchar(100) NOT NULL DEFAULT '' COMMENT '行业分类小类',
  `tax_number` varchar(100) NOT NULL DEFAULT '' COMMENT '纳税人识别号',
  `sn_entp_cert` varchar(2500) DEFAULT '' COMMENT '其他证书信息 (取自接口 sn_entp_cert，JSON格式存储)',
  `sn_little_giant_cert_json` varchar(2500) DEFAULT '' COMMENT '专精特新小巨人证书列表 (取自接口 sn_little_giant_cert，以JSON数组形式存储)',
  `is_pat` tinyint(2) DEFAULT '0' COMMENT '是否有专利 0-否 1-是',
  `pat_cnt` int(20) DEFAULT '0' COMMENT '专利数量',
  `is_bid` tinyint(2) DEFAULT '0' COMMENT '是否有中标经历 0-否 1-是',
  `license` varchar(500) DEFAULT NULL COMMENT '资质证书，多个,隔开',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_ent_name` (`ent_name`) USING BTREE,
  KEY `idx_ent_id` (`ent_id`) USING BTREE,
  KEY `idx_company_name` (`company_name`) USING BTREE,
  KEY `idx_unisc_id` (`unisc_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1213883 DEFAULT CHARSET=utf8mb4 COMMENT='加拓宝接口-企业工商模糊搜索';

CREATE TABLE `third_court_notice` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `ent_id` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '公司ID',
  `plaintiff` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '起诉方',
  `defendant` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '被诉方',
  `pub_dep` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '公告人',
  `pub_date` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '公告日期',
  `case_no` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '关联案号',
  `case_desc` varchar(2000) CHARACTER SET utf8 DEFAULT '' COMMENT '公告内容',
  `notice_type` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '公告类别',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '佣金调价时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_ent_id` (`ent_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=320074 DEFAULT CHARSET=utf8mb4 COMMENT='风险信息-法院公告';

CREATE TABLE `third_court_operator` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `ent_id` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '公司ID',
  `pub_dep` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '执行法院',
  `case_no` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '案号',
  `date` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '立案日期',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '佣金调价时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_ent_id` (`ent_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8192 DEFAULT CHARSET=utf8mb4 COMMENT='风险信息-被执行人';

CREATE TABLE `third_court_paper` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `ent_id` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '公司ID',
  `case_name` varchar(1000) CHARACTER SET utf8 DEFAULT '' COMMENT '案件名称',
  `pub_dep` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '判决法院',
  `pub_date` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '公告日期',
  `case_no` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '案号',
  `case_desc` varchar(2000) CHARACTER SET utf8 DEFAULT '' COMMENT '公告内容',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '佣金调价时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_end_id` (`ent_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1459466 DEFAULT CHARSET=utf8mb4 COMMENT='风险信息-裁判文书';

CREATE TABLE `third_dishonesty_operator` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `ent_id` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '公司ID',
  `exec_cur_status` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '履行情况',
  `exec_status` text CHARACTER SET utf8 COMMENT '行为具体情形',
  `case_no` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '案号',
  `pub_dep` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '执行法院',
  `exec_no` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '执行法院',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '佣金调价时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_ent_id` (`ent_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1731 DEFAULT CHARSET=utf8mb4 COMMENT='风险信息-失信被执行人';

CREATE TABLE `third_equity_pledged` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `ent_id` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '公司ID',
  `equity_no` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '股权登记编号',
  `impam` double(12,2) unsigned DEFAULT '0.00' COMMENT '出质股权数额 (数值，小数万元)',
  `currencyCN` varchar(1000) CHARACTER SET utf8 DEFAULT '' COMMENT '出质股权数额币种（中文名称）',
  `imp_org` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '质权人',
  `reg_date` varchar(32) CHARACTER SET utf8 DEFAULT '' COMMENT '股权出质登记日期',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '佣金调价时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_ent_id` (`ent_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5892 DEFAULT CHARSET=utf8mb4 COMMENT='风险信息-股权出资';

CREATE TABLE `third_punishment` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `ent_id` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '公司ID',
  `public_date` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '处罚公示日期',
  `dec_no` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '文件编号',
  `illegal_type` varchar(512) CHARACTER SET utf8 DEFAULT '' COMMENT '违法类型/违法行为类型',
  `issue_date` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '处罚决定日期',
  `decision` text CHARACTER SET utf8 COMMENT '处罚內容',
  `dep_cn` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '决定机关',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '佣金调价时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_ent_id` (`ent_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=221122 DEFAULT CHARSET=utf8mb4 COMMENT='风险信息-行政处罚';

CREATE TABLE `third_share_holders` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `ent_id` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '公司ID',
  `company_id` bigint(10) NOT NULL DEFAULT '0' COMMENT '公司id',
  `inv` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '股东姓名',
  `ratio` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '持股比例',
  `li_sub_con_am` varchar(256) CHARACTER SET utf8 DEFAULT '' COMMENT '认缴出资金额',
  `con_date` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '认缴出资日期',
  `type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '股东类型 1-公司 2-人 3-其它',
  `state` tinyint(3) unsigned DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '佣金调价时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_ent_id` (`ent_id`) USING BTREE,
  KEY `idx_companyId` (`company_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1644926 DEFAULT CHARSET=utf8mb4 COMMENT='加拓宝接口-股东信息';

CREATE TABLE `three_factors_info` (
  `id` bigint(32) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '姓名',
  `mobile` varchar(19) NOT NULL DEFAULT '' COMMENT '手机号',
  `id_card` varchar(18) NOT NULL DEFAULT '' COMMENT '身份证号',
  `carrier` varchar(22) NOT NULL DEFAULT '' COMMENT '运营商',
  `req_result` varchar(500) NOT NULL COMMENT '三要素接口响应结果',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_name` (`name`,`mobile`,`id_card`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1679 DEFAULT CHARSET=utf8mb4 COMMENT='三要素信息表';

CREATE TABLE `three_factors_info_log` (
  `id` bigint(32) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '姓名',
  `mobile` varchar(19) NOT NULL DEFAULT '' COMMENT '手机号',
  `id_card` varchar(18) NOT NULL DEFAULT '' COMMENT '身份证号',
  `req_result` varchar(1000) NOT NULL COMMENT '三要素接口响应结果',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  PRIMARY KEY (`id`),
  KEY `ix_name_mobile_idcard` (`name`,`mobile`,`id_card`)
) ENGINE=InnoDB AUTO_INCREMENT=1746 DEFAULT CHARSET=utf8mb4 COMMENT='三要素信息表请求日志表';

CREATE TABLE `tj` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `company_name` varchar(255) NOT NULL COMMENT '公司名称',
  `sj` varchar(255) DEFAULT NULL,
  `zc` varchar(255) DEFAULT NULL,
  `va` varchar(255) DEFAULT NULL,
  `order_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2444 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `tool_collection_invoice` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `fpzl_dm` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发票种类代码',
  `fpdm` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发票代码',
  `fphm` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发票号码',
  `kpjh` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '开票机号',
  `skpbh` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '税控盘编号',
  `skm` varchar(500) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '税控码',
  `kprq` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '开票日期',
  `hjje` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '合计金额',
  `sl` varchar(20) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '税率',
  `se` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '税额',
  `jshj` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '加税合计',
  `fpzt` varchar(2) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发票状态（0/正常 1/作废 2/红票）',
  `kpr` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '开票人',
  `zyspmc` varchar(200) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '主要商品名称',
  `gf_nsrmc` varchar(200) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '购方名称',
  `gf_nsrsbh` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '购方税号',
  `gf_dzdh` varchar(200) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '购方地址电话',
  `gf_yhzh` varchar(200) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '购方银行账户',
  `gf_province` varchar(200) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '购方省份',
  `xf_nsrmc` varchar(200) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '销方名称',
  `xf_nsrsbh` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '销方税号',
  `xf_dzdh` varchar(200) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '销方地址电话',
  `xf_yhzh` varchar(200) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '销方银行账户',
  `bz` varchar(500) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注',
  `app_type` varchar(5) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '开票软件 1-航信 2-百望',
  `request_id` varchar(50) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '请求ID，每次采集生成不一样的数据',
  `jym` varchar(50) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '校验码',
  `state` tinyint(4) NOT NULL DEFAULT '1',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `key_fpdm` (`fpdm`) USING BTREE,
  KEY `key_fphm` (`fphm`) USING BTREE,
  KEY `key_kprq` (`kprq`) USING BTREE,
  KEY `key_requestId` (`request_id`) USING BTREE,
  KEY `key_fpzt` (`fpzt`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3803916 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

CREATE TABLE `tool_collection_invoice_detail` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `fpzl_dm` varchar(20) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发票种类代码',
  `fpdm` varchar(20) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发票代码',
  `fphm` varchar(20) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发票号码',
  `fpmxxh` varchar(20) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '行号',
  `sl` varchar(20) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '商品税率',
  `se` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '商品税额',
  `je` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '商品金额',
  `fphxz` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '发票行性质',
  `spmc` varchar(100) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '商品名称',
  `scbm` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '税收分类编码',
  `jldw` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '计量单位',
  `spsl` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '商品数量',
  `spdj` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '商品单价',
  `spsm` varchar(30) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '商品sm（税目？）',
  `ggxh` varchar(1000) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '商品规格型号',
  `request_id` varchar(50) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '请求ID，每次采集生成不一样的数据',
  `state` tinyint(4) NOT NULL DEFAULT '1',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `key_spmc` (`spmc`),
  KEY `key_request_id` (`request_id`),
  KEY `key_fpdm` (`fpdm`),
  KEY `key_fphm` (`fphm`)
) ENGINE=InnoDB AUTO_INCREMENT=5754275 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

CREATE TABLE `top_count` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '统计分类1-产品受欢迎度 2- 通过率 3-放款额度 4-项目佣金 5-经纪人佣金',
  `period` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '1-昨天 2-近7天 3-近30天',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '统计主体id  可能是产品id或用户id',
  `count_data` varchar(20) NOT NULL DEFAULT '' COMMENT '统计数据',
  `sort` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '排序',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '启用状态 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=214587 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `to_b_bill` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `settlement_no` varchar(60) NOT NULL COMMENT '结算单编号',
  `month` varchar(30) NOT NULL COMMENT '归属月份',
  `withdraw_category` tinyint(4) NOT NULL DEFAULT '0' COMMENT '结算主体（1-财金主体 2-小融主体 3-微云智创主体）',
  `share_id` bigint(20) DEFAULT '0' COMMENT '经济人id',
  `settlement_fee` varchar(32) DEFAULT NULL COMMENT '结算费用（元）',
  `supplement_fee` varchar(32) DEFAULT NULL COMMENT '补单费用（元）',
  `split_fee` varchar(32) DEFAULT NULL COMMENT '拆单费用（元）',
  `refund_fee` varchar(32) DEFAULT NULL COMMENT '退单费用（元）',
  `tax_rate` double(10,2) DEFAULT NULL COMMENT '税率（%）',
  `tax_fee` varchar(32) DEFAULT NULL COMMENT '税费（元）',
  `real_fee` varchar(32) DEFAULT NULL COMMENT '实际费用（元）',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `settle_time` datetime DEFAULT NULL COMMENT '结算时间',
  `reviewer_id` bigint(20) DEFAULT '0' COMMENT '审核人id',
  `status` tinyint(3) DEFAULT '0' COMMENT '状态（1-待结算 2-已结算）',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `voucher_url` varchar(500) DEFAULT NULL COMMENT '结算凭证',
  `bank_name` varchar(255) DEFAULT NULL COMMENT '开户行',
  `account` varchar(255) DEFAULT NULL COMMENT '账号',
  `order_ids` json DEFAULT NULL COMMENT '关联订单id',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COMMENT='结算单B2B';

CREATE TABLE `to_b_bill_to_order` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `bill_id` bigint(20) DEFAULT NULL,
  `order_id` bigint(20) DEFAULT NULL,
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除标志 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '记录创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '记录更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_bill_id` (`bill_id`) USING BTREE,
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COMMENT='toB结算单与订单关联表';

CREATE TABLE `track_event_log` (
  `id` bigint(20) unsigned NOT NULL COMMENT '主键',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '来源渠道 1-安卓、2-IOS 3-h5 4-pc',
  `module_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '模块类型 1-尽调中心 2-产品中心 3-客户中心 4-后台中心',
  `version` varchar(32) NOT NULL DEFAULT '' COMMENT '系统版本号',
  `ip` varchar(64) NOT NULL DEFAULT '' COMMENT 'ip地址',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '数据埋点类型 1-按钮类型 2-页面类型',
  `key` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点关键点key (如: VIEW_PRODUCT)',
  `key_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '埋点关键点对应枚举ID (提速用)',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '业务ID参数(如: 产品ID、订单ID)',
  `event_param` json DEFAULT NULL COMMENT '扩展参数(如: {"duration": 120, "keyword": "基金"})，应对灵活埋点',
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点位置名称',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `partition_month` int(10) unsigned DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_add_time` (`add_time`),
  KEY `idx_user_time` (`user_id`,`add_time`),
  KEY `idx_biz_key` (`biz_id`,`key_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数据埋点日志表';

CREATE TABLE `track_event_log_202606` (
  `id` bigint(20) unsigned NOT NULL COMMENT '主键',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '来源渠道 1-安卓、2-IOS 3-h5 4-pc',
  `module_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '模块类型 1-尽调中心 2-产品中心 3-客户中心 4-后台中心',
  `version` varchar(32) NOT NULL DEFAULT '' COMMENT '系统版本号',
  `ip` varchar(64) NOT NULL DEFAULT '' COMMENT 'ip地址',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '数据埋点类型 1-按钮类型 2-页面类型',
  `key` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点关键点key (如: VIEW_PRODUCT)',
  `key_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '埋点关键点对应枚举ID (提速用)',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '业务ID参数(如: 产品ID、订单ID)',
  `event_param` json DEFAULT NULL COMMENT '扩展参数(如: {"duration": 120, "keyword": "基金"})，应对灵活埋点',
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点位置名称',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `partition_month` int(10) unsigned DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_add_time` (`add_time`),
  KEY `idx_user_time` (`user_id`,`add_time`),
  KEY `idx_biz_key` (`biz_id`,`key_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数据埋点日志表';

CREATE TABLE `track_event_log_202607` (
  `id` bigint(20) unsigned NOT NULL COMMENT '主键',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '来源渠道 1-安卓、2-IOS 3-h5 4-pc',
  `module_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '模块类型 1-尽调中心 2-产品中心 3-客户中心 4-后台中心',
  `version` varchar(32) NOT NULL DEFAULT '' COMMENT '系统版本号',
  `ip` varchar(64) NOT NULL DEFAULT '' COMMENT 'ip地址',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '数据埋点类型 1-按钮类型 2-页面类型',
  `key` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点关键点key (如: VIEW_PRODUCT)',
  `key_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '埋点关键点对应枚举ID (提速用)',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '业务ID参数(如: 产品ID、订单ID)',
  `event_param` json DEFAULT NULL COMMENT '扩展参数(如: {"duration": 120, "keyword": "基金"})，应对灵活埋点',
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点位置名称',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `partition_month` int(10) unsigned DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_add_time` (`add_time`),
  KEY `idx_user_time` (`user_id`,`add_time`),
  KEY `idx_biz_key` (`biz_id`,`key_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数据埋点日志表';

CREATE TABLE `track_event_log_202608` (
  `id` bigint(20) unsigned NOT NULL COMMENT '主键',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '来源渠道 1-安卓、2-IOS 3-h5 4-pc',
  `module_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '模块类型 1-尽调中心 2-产品中心 3-客户中心 4-后台中心',
  `version` varchar(32) NOT NULL DEFAULT '' COMMENT '系统版本号',
  `ip` varchar(64) NOT NULL DEFAULT '' COMMENT 'ip地址',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '数据埋点类型 1-按钮类型 2-页面类型',
  `key` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点关键点key (如: VIEW_PRODUCT)',
  `key_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '埋点关键点对应枚举ID (提速用)',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '业务ID参数(如: 产品ID、订单ID)',
  `event_param` json DEFAULT NULL COMMENT '扩展参数(如: {"duration": 120, "keyword": "基金"})，应对灵活埋点',
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点位置名称',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `partition_month` int(10) unsigned DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_add_time` (`add_time`),
  KEY `idx_user_time` (`user_id`,`add_time`),
  KEY `idx_biz_key` (`biz_id`,`key_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数据埋点日志表';

CREATE TABLE `track_event_log_202609` (
  `id` bigint(20) unsigned NOT NULL COMMENT '主键',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '来源渠道 1-安卓、2-IOS 3-h5 4-pc',
  `module_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '模块类型 1-尽调中心 2-产品中心 3-客户中心 4-后台中心',
  `version` varchar(32) NOT NULL DEFAULT '' COMMENT '系统版本号',
  `ip` varchar(64) NOT NULL DEFAULT '' COMMENT 'ip地址',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '数据埋点类型 1-按钮类型 2-页面类型',
  `key` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点关键点key (如: VIEW_PRODUCT)',
  `key_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '埋点关键点对应枚举ID (提速用)',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '业务ID参数(如: 产品ID、订单ID)',
  `event_param` json DEFAULT NULL COMMENT '扩展参数(如: {"duration": 120, "keyword": "基金"})，应对灵活埋点',
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点位置名称',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `partition_month` int(10) unsigned DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_add_time` (`add_time`),
  KEY `idx_user_time` (`user_id`,`add_time`),
  KEY `idx_biz_key` (`biz_id`,`key_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数据埋点日志表';

CREATE TABLE `track_event_log_202610` (
  `id` bigint(20) unsigned NOT NULL COMMENT '主键',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '来源渠道 1-安卓、2-IOS 3-h5 4-pc',
  `module_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '模块类型 1-尽调中心 2-产品中心 3-客户中心 4-后台中心',
  `version` varchar(32) NOT NULL DEFAULT '' COMMENT '系统版本号',
  `ip` varchar(64) NOT NULL DEFAULT '' COMMENT 'ip地址',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '数据埋点类型 1-按钮类型 2-页面类型',
  `key` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点关键点key (如: VIEW_PRODUCT)',
  `key_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '埋点关键点对应枚举ID (提速用)',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '业务ID参数(如: 产品ID、订单ID)',
  `event_param` json DEFAULT NULL COMMENT '扩展参数(如: {"duration": 120, "keyword": "基金"})，应对灵活埋点',
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点位置名称',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `partition_month` int(10) unsigned DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_add_time` (`add_time`),
  KEY `idx_user_time` (`user_id`,`add_time`),
  KEY `idx_biz_key` (`biz_id`,`key_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数据埋点日志表';

CREATE TABLE `track_event_log_202611` (
  `id` bigint(20) unsigned NOT NULL COMMENT '主键',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '来源渠道 1-安卓、2-IOS 3-h5 4-pc',
  `module_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '模块类型 1-尽调中心 2-产品中心 3-客户中心 4-后台中心',
  `version` varchar(32) NOT NULL DEFAULT '' COMMENT '系统版本号',
  `ip` varchar(64) NOT NULL DEFAULT '' COMMENT 'ip地址',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '数据埋点类型 1-按钮类型 2-页面类型',
  `key` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点关键点key (如: VIEW_PRODUCT)',
  `key_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '埋点关键点对应枚举ID (提速用)',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '业务ID参数(如: 产品ID、订单ID)',
  `event_param` json DEFAULT NULL COMMENT '扩展参数(如: {"duration": 120, "keyword": "基金"})，应对灵活埋点',
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点位置名称',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `partition_month` int(10) unsigned DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_add_time` (`add_time`),
  KEY `idx_user_time` (`user_id`,`add_time`),
  KEY `idx_biz_key` (`biz_id`,`key_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数据埋点日志表';

CREATE TABLE `track_event_log_202612` (
  `id` bigint(20) unsigned NOT NULL COMMENT '主键',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '来源渠道 1-安卓、2-IOS 3-h5 4-pc',
  `module_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '模块类型 1-尽调中心 2-产品中心 3-客户中心 4-后台中心',
  `version` varchar(32) NOT NULL DEFAULT '' COMMENT '系统版本号',
  `ip` varchar(64) NOT NULL DEFAULT '' COMMENT 'ip地址',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '数据埋点类型 1-按钮类型 2-页面类型',
  `key` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点关键点key (如: VIEW_PRODUCT)',
  `key_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '埋点关键点对应枚举ID (提速用)',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '业务ID参数(如: 产品ID、订单ID)',
  `event_param` json DEFAULT NULL COMMENT '扩展参数(如: {"duration": 120, "keyword": "基金"})，应对灵活埋点',
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '埋点位置名称',
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `partition_month` int(10) unsigned DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_add_time` (`add_time`),
  KEY `idx_user_time` (`user_id`,`add_time`),
  KEY `idx_biz_key` (`biz_id`,`key_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数据埋点日志表';

CREATE TABLE `track_point_key` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键，直接作为日志表中的 key_id 使用',
  `key` varchar(64) NOT NULL COMMENT '埋点唯一标识 (如: VIEW_INDEX_BANNER)',
  `key_name` varchar(128) NOT NULL COMMENT '埋点中文描述 (如: 首页Banner曝光)',
  `platform` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '平台类型 0-蓝鲸纪 1-水母报告 2-官网 3-公众号',
  `module_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '模块类型 1-尽调中心 2-产品中心 3-客户中心 4-后台中心',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '数据埋点类型 1-按钮点击类 2-页面曝光类 3-业务操作类',
  `is_group` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否为组合埋点 0-否(简单key) 1-是(表示biz_id对应着具体业务)',
  `group_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '父级组ID，实现埋点层级关系',
  `biz_table` varchar(64) DEFAULT '' COMMENT '当is_group=1时，指示biz_id需要去哪张业务表查名称 (如: product_classify, 替代原来的 group_tab)',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '生命周期状态：1-正常使用 0-已废弃 (界面迭代后废弃)',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_platform_key` (`platform`,`key`),
  KEY `idx_module` (`module_type`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COMMENT='埋点字典/元数据管理表';

CREATE TABLE `treefinance_draw_order` (
  `drawId` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `bizId` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '额度编号',
  `cstId` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `cstNm` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '公司名称',
  `fncBgDt` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '放款日期',
  `fncExDt` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '放款日期',
  `fncCaptitalAmt` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '提现金额（放款金额）',
  `orderId` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT 'i代系统订单ID',
  `contractNumber` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '合同编号',
  `createTime` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '进件时间',
  `addTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  `updateTime` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '更新时间',
  `modTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`drawId`),
  UNIQUE KEY `idx_contractNumber` (`contractNumber`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=191 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `treefinance_order` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID主键',
  `dmsnName` varchar(200) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '公司名称',
  `dmsnVal` varchar(100) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `preLmtAmt` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '预审额度（元）',
  `lmtAmt` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '终审额度（元）',
  `lmtStCd` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '订单状态 例如：{code: "1", name: "生效"}',
  `lmtId` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '额度编号',
  `createTime` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '进件时间',
  `stDt` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '生效日',
  `edDt` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '到期日',
  `orderId` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT 'i代系统订单ID',
  `addTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  `updateTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `modTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_lmtId` (`lmtId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=40071 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='大树金融后台进度查询爬取订单记录';

CREATE TABLE `two_factors_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '姓名',
  `id_card` varchar(18) NOT NULL DEFAULT '' COMMENT '身份证号',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_name` (`name`,`id_card`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=349830 DEFAULT CHARSET=utf8mb4 COMMENT='二要素信息表';

CREATE TABLE `type_icon` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '名称',
  `icon` varchar(255) NOT NULL DEFAULT '' COMMENT '图片',
  `type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '类型：2-商学院金刚位 3-商学院头部 4-首页展业神器 5-首页小工具 6-工作台金刚位',
  `sub_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '副分类 0- 默认 1- h5地址 2-小程序',
  `url` varchar(255) NOT NULL COMMENT '跳转url',
  `scheme` varchar(255) NOT NULL DEFAULT '' COMMENT 'App 跳转scheme 配置全路径',
  `need_login` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否需要登录',
  `sort` int(11) NOT NULL DEFAULT '0' COMMENT '排序\n',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `deploy_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '0-数据库配置 1-前端自定义配置（可删除）',
  `biz_id` int(11) NOT NULL DEFAULT '0' COMMENT '活动id',
  `link_type` tinyint(3) DEFAULT '1' COMMENT '1-网站链接 2-活动',
  `show_status` tinyint(3) DEFAULT '1' COMMENT '1-展示 0-不展示',
  `app_sort` int(11) NOT NULL DEFAULT '999' COMMENT '排序\n',
  `slave_status` tinyint(5) unsigned NOT NULL DEFAULT '1' COMMENT '子账户显示状态 1-显示 2-不显示',
  `hot_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否热门：1-是 0-否',
  `new_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否上新：1-是 0-否',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=79 DEFAULT CHARSET=utf8mb4 COMMENT='icon配置表';

CREATE TABLE `type_icon_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `type_icon_id` int(11) unsigned NOT NULL COMMENT 'type_icon 主键ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `sys_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '后台操作用户id',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`type_icon_id`,`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COMMENT='展业工具用户配置表（部分用户可见）';

CREATE TABLE `t_base_area_city` (
  `CURRENT_CODE` varchar(6) COLLATE utf8mb4_bin NOT NULL COMMENT '当前代码',
  `CODE_FLAG` char(1) COLLATE utf8mb4_bin NOT NULL COMMENT '代码标识。1-省；2-城市；3-区/县；',
  `TELE_CODE` varchar(10) COLLATE utf8mb4_bin DEFAULT NULL,
  `CURRENT_NAME` varchar(100) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '当前名字',
  `PARENT_CODE` varchar(6) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '父亲代码',
  PRIMARY KEY (`CURRENT_CODE`,`CODE_FLAG`),
  KEY `Index_24` (`PARENT_CODE`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='【基础数据】国家行政区划信息';

CREATE TABLE `unregistered_user_collection_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户来源系统： 1-蓝鲸纪 2-蓝海云 3-官网',
  `operate_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '运营人员ID',
  `name` varchar(32) NOT NULL DEFAULT '' COMMENT '渠道昵称',
  `operator` varchar(32) NOT NULL DEFAULT '' COMMENT '运营人员名称',
  `company_name` varchar(64) NOT NULL DEFAULT '' COMMENT '公司名称',
  `day` char(12) NOT NULL DEFAULT '' COMMENT '所属日期',
  `collection_time` varchar(32) NOT NULL DEFAULT '' COMMENT '采集时间',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`user_id`,`company_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=35690 DEFAULT CHARSET=utf8mb4 COMMENT='未实名用户采集记录信息';

CREATE TABLE `unusual_wage` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `batch_no` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL COMMENT '批次号',
  `sys_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '创建人id',
  `sys_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL COMMENT '创建人',
  `wage_status` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '状态: 1已上传 2已完成 9已放弃',
  `wage_num` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '上传数量',
  `wage_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '工资类型，1直推工资，2非直推',
  `wage_type_id` int(11) NOT NULL DEFAULT '0' COMMENT '关联id，类型1为关联产品，2关联类型',
  `wage_amount` bigint(20) NOT NULL DEFAULT '0' COMMENT '发放金额',
  `excel_name` varchar(256) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT 'excel文件名称',
  `excel_size` bigint(20) NOT NULL DEFAULT '0' COMMENT 'excel大小',
  `product_id` int(10) unsigned DEFAULT NULL COMMENT '产品ID',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10046 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `unusual_wage_detail` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `wage_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '工资id',
  `user_id` bigint(20) NOT NULL COMMENT '代理id',
  `wage_month` varchar(8) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '月份',
  `wage_amount` int(11) NOT NULL DEFAULT '0' COMMENT '金额',
  `match_status` smallint(1) NOT NULL DEFAULT '0' COMMENT '匹配状态；1匹配成功，2匹配失败',
  `err` varchar(256) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '匹配失败原因',
  `wage_status` smallint(5) unsigned NOT NULL COMMENT '发放状态；1已发放，0未发放',
  `company_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL DEFAULT '' COMMENT '企业名称',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `order_id` bigint(20) DEFAULT NULL COMMENT '订单id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1表示未删除，0表示已删除',
  `share_id` bigint(20) DEFAULT NULL COMMENT '订单分享人ID',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25051 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `unusual_wage_type` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `wage_type_name` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '工资类型名称',
  `sys_name` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '操作用户名称',
  `state` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态： 1：正常  0：删除',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=213 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `update_table_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `content` longtext NOT NULL COMMENT '更新的内容',
  `operater` varchar(30) NOT NULL DEFAULT '' COMMENT '操作人',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=390 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '分享人id',
  `register_code` varchar(20) NOT NULL DEFAULT '' COMMENT '注册用户 code',
  `phone` char(11) NOT NULL DEFAULT '' COMMENT '用户手机号',
  `open_id` varchar(60) NOT NULL DEFAULT '' COMMENT '微信 open_id',
  `union_id` varchar(60) NOT NULL DEFAULT '' COMMENT '微信 union_id',
  `nick_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '用户昵称',
  `real_name` varchar(255) NOT NULL DEFAULT '' COMMENT '用户真实姓名',
  `id_card` varchar(255) NOT NULL DEFAULT '' COMMENT '用户身份证号',
  `wechat_id` varchar(50) NOT NULL DEFAULT '' COMMENT '微信号',
  `head_img` varchar(255) NOT NULL DEFAULT '' COMMENT '用户头像',
  `user_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '用户状态 1-正常 2-禁止提现  3- 禁止推广产品 4-禁止发展下级  5-禁止登录',
  `trade` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '所属行业',
  `region` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '地域id',
  `region_desc` varchar(50) NOT NULL DEFAULT '' COMMENT '城市名称',
  `grade` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '用户等级 1-普通用户 2-vip',
  `user_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '用户类型:1-保险中介、2-平安保险中介、3-房产行业、4-信用卡行业、5-汽车行业、6-贷款行业、7-电信行业、8-信息咨询、9-贸易行业、10-互联网/IT行业、11-教育/培训/科研、12-公共管理/专业服务行业、13其他（需手动输入经纪人类型）',
  `user_type_desc` varchar(50) NOT NULL DEFAULT '' COMMENT '用户类型描述',
  `supply_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '补充信息是否填写 1-已填写 2-未填写',
  `work_year` int(20) NOT NULL DEFAULT '0' COMMENT '从业年限',
  `whale_id` varchar(20) NOT NULL DEFAULT '' COMMENT '应用id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `contact_phone` char(11) DEFAULT NULL COMMENT '联系人电话',
  `costom_scope` varchar(255) DEFAULT NULL COMMENT '客户范围',
  `get_type` varchar(255) DEFAULT NULL COMMENT '获取方式',
  `sys_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '所属渠道员工',
  `dep_id` bigint(20) DEFAULT NULL,
  `bind` tinyint(2) NOT NULL DEFAULT '0' COMMENT '是否是绑定了其他平台添加的经纪人（0：默认，1：绑定运营后台经纪人）',
  `bind_time` timestamp NULL DEFAULT NULL COMMENT '绑定时间',
  `trade_str` varchar(255) NOT NULL DEFAULT '' COMMENT '所属行业描述',
  `contact` varchar(50) DEFAULT NULL COMMENT '联系人',
  `invoice_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '渠道用户是否配置发票采集链接 1-是 0-否',
  `code` varchar(32) NOT NULL DEFAULT '' COMMENT '用户身份标识',
  `channel_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '渠道后台是否展示企业准入管理模块 1-是 0-否',
  `user_nature` char(6) NOT NULL DEFAULT '1' COMMENT '用户性质',
  `company_name` varchar(32) DEFAULT '' COMMENT '公司名称',
  `zy_type` varchar(32) DEFAULT NULL COMMENT '展业方式',
  `company_auth_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '公司认证状态 0-未认证 1-审核中 2-审核通过 3-审核未通过-可提交 4-审核未通过-不可提交(显示) 5-审核未通过-不可提交(不显示) ',
  `auto_status` tinyint(5) NOT NULL DEFAULT '0' COMMENT '生成用户状态 0-系统生成 1-绑卡自动生成',
  `change_share` tinyint(5) NOT NULL DEFAULT '0' COMMENT '提现用户是否变更过分享人 0-否 1-是',
  `user_status_extra` tinyint(5) NOT NULL DEFAULT '0' COMMENT '用户状态扩展字段，为禁止推广时，0-限制全部 1-限制部分',
  `reason` varchar(255) DEFAULT '' COMMENT '限制提现原因',
  `user_level` varchar(5) DEFAULT 'L1' COMMENT '用户等级: L1,L2,L3,L4,L5',
  `account_level` tinyint(3) DEFAULT '1' COMMENT '账号级别：1 普通用户，2 高级用户，3 企业用户',
  `in_sea` tinyint(3) DEFAULT '0' COMMENT '是否在公海池: 1 是，0 否， 默认0',
  `in_sea_time` datetime DEFAULT NULL COMMENT '进入公海池时间',
  `in_blacklist` tinyint(3) DEFAULT '0' COMMENT '是否在黑名单：1 是，0 否，默认0',
  `blacklist_operator` bigint(20) DEFAULT NULL COMMENT '拉黑操作人',
  `in_blacklist_time` datetime DEFAULT NULL COMMENT '进入黑名单时间',
  `blacklist_reason` varchar(500) DEFAULT NULL COMMENT '加入黑名单原因',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `bid_start_time` datetime DEFAULT NULL COMMENT '竞价开始时间',
  `bid_end_time` datetime DEFAULT NULL COMMENT '竞价截止时间',
  `bid_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '竞价状态：0：未竞价，1：竞价中，2：已竞价',
  `blacklist_source` tinyint(3) DEFAULT NULL COMMENT '来源：1-用户查询，2-公海池',
  PRIMARY KEY (`id`),
  KEY `idx_share_id` (`share_id`,`state`),
  KEY `idx_sys_user_id` (`sys_user_id`) USING BTREE,
  KEY `idx_phone_state` (`phone`,`state`),
  KEY `idx_openid_whaleid` (`open_id`,`whale_id`),
  KEY `idx_unionid_whaleid` (`union_id`,`whale_id`),
  KEY `idx_code` (`code`),
  KEY `idx_region` (`region`),
  KEY `idx_id_card` (`id_card`,`state`) USING BTREE,
  KEY `idx_add_time` (`add_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=55185397 DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

CREATE TABLE `user_abnormal_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `open_id` varchar(32) NOT NULL DEFAULT '',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `latest_show_time` datetime DEFAULT NULL COMMENT '最后一次弹框时间',
  `close_status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0关闭1开启',
  `count` tinyint(10) NOT NULL DEFAULT '1' COMMENT '匹配次数',
  `whale_time` datetime DEFAULT NULL COMMENT '最近一次从公众号点进去的时间',
  `security_entrance` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否走蓝鲸纪公众号进入，0-否；1-是',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=52892 DEFAULT CHARSET=utf8mb4 COMMENT='用户访问监控表';

CREATE TABLE `user_account_level_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `user_id` bigint(20) DEFAULT NULL COMMENT '被修改用户的ID',
  `mod_id` bigint(20) DEFAULT NULL COMMENT '执行修改操作的管理员ID',
  `mod_type` int(11) DEFAULT NULL COMMENT '修改类型 1-修改为普通用户 2-修改为高级用户 3-修改为企业用户',
  `before_mod_data` text COMMENT '修改前的数据(JSON格式)',
  `after_mod_data` text COMMENT '修改后的数据(JSON格式)',
  `state` int(11) DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `mod_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注信息',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_modifier_id` (`mod_id`),
  KEY `idx_add_time` (`add_time`),
  KEY `auto_idx_user_account_level_log_user_id` (`user_id`),
  KEY `auto_idx_user_account_level_log_mod_id` (`mod_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COMMENT='用户账户登记修改日志表';

CREATE TABLE `user_area_rel` (
  `id` bigint(11) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `area_name` varchar(100) NOT NULL DEFAULT '' COMMENT '城市名称',
  `area_code` varchar(10) NOT NULL DEFAULT '' COMMENT '城市code',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_userId_code` (`user_id`,`area_name`) USING BTREE,
  KEY `idx_userId_name` (`user_id`,`area_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=77237 DEFAULT CHARSET=utf8mb4 COMMENT='用户区域关系表（1v多）';

CREATE TABLE `user_channel_tmp` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `channel_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '推荐渠道',
  `company_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '企业名称',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=171 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `user_collection` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '我的收藏 id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '类型 1-题库 2-课程 3-内容 4-短视频 5-项目（产品）',
  `biz_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '关联具体收藏业务id',
  `module_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '课程模块id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`user_id`,`type`,`biz_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12994 DEFAULT CHARSET=utf8mb4 COMMENT='用户收藏表';

CREATE TABLE `user_complaints` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `covers` varchar(2000) NOT NULL DEFAULT '' COMMENT '截图',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `status` tinyint(5) NOT NULL DEFAULT '0' COMMENT '处理状态：0-待处理 1-已处理',
  `desc` varchar(400) NOT NULL DEFAULT '' COMMENT '投诉描述',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=124 DEFAULT CHARSET=utf8mb4 COMMENT='用户投诉记录表';

CREATE TABLE `user_copy` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `share_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '分享人id',
  `register_code` varchar(20) NOT NULL DEFAULT '' COMMENT '注册用户 code',
  `phone` char(11) NOT NULL DEFAULT '' COMMENT '用户手机号',
  `open_id` varchar(60) NOT NULL DEFAULT '' COMMENT '微信 open_id',
  `union_id` varchar(60) NOT NULL DEFAULT '' COMMENT '微信 union_id',
  `nick_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '用户昵称',
  `real_name` varchar(255) NOT NULL DEFAULT '' COMMENT '用户真实姓名',
  `id_card` varchar(255) NOT NULL DEFAULT '' COMMENT '用户身份证号',
  `wechat_id` varchar(50) NOT NULL DEFAULT '' COMMENT '微信号',
  `head_img` varchar(255) NOT NULL DEFAULT '' COMMENT '用户头像',
  `user_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '用户状态 1-正常 2-禁止提现  3- 禁止推广产品 4-禁止发展下级  5-禁止登录',
  `trade` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '所属行业',
  `region` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '地域id',
  `region_desc` varchar(50) NOT NULL DEFAULT '' COMMENT '城市名称',
  `grade` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '用户等级 1-普通用户 2-vip',
  `user_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '用户类型:1-保险中介、2-平安保险中介、3-房产行业、4-信用卡行业、5-汽车行业、6-贷款行业、7-电信行业、8-信息咨询、9-贸易行业、10-互联网/IT行业、11-教育/培训/科研、12-公共管理/专业服务行业、13其他（需手动输入经纪人类型）',
  `user_type_desc` varchar(50) NOT NULL DEFAULT '' COMMENT '用户类型描述',
  `supply_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '补充信息是否填写 1-已填写 2-未填写',
  `work_year` int(20) NOT NULL DEFAULT '0' COMMENT '从业年限',
  `whale_id` varchar(20) NOT NULL DEFAULT '' COMMENT '应用id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `contact_phone` char(11) DEFAULT NULL COMMENT '联系人电话',
  `costom_scope` varchar(255) DEFAULT NULL COMMENT '客户范围',
  `get_type` varchar(255) DEFAULT NULL COMMENT '获取方式',
  `sys_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '所属渠道员工',
  `dep_id` bigint(20) DEFAULT NULL,
  `bind` tinyint(2) NOT NULL DEFAULT '0' COMMENT '是否是绑定了其他平台添加的经纪人（0：默认，1：绑定运营后台经纪人）',
  `bind_time` timestamp NULL DEFAULT NULL COMMENT '绑定时间',
  `trade_str` varchar(255) NOT NULL DEFAULT '' COMMENT '所属行业描述',
  `contact` varchar(50) DEFAULT NULL COMMENT '联系人',
  `invoice_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '渠道用户是否配置发票采集链接 1-是 0-否',
  `code` varchar(32) NOT NULL DEFAULT '' COMMENT '用户身份标识',
  `channel_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '渠道后台是否展示企业准入管理模块 1-是 0-否',
  `user_nature` char(6) NOT NULL DEFAULT '1' COMMENT '用户性质',
  `company_name` varchar(32) DEFAULT '' COMMENT '公司名称',
  `zy_type` varchar(32) DEFAULT NULL COMMENT '展业方式',
  `company_auth_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '公司认证状态 0-未认证 1-审核中 2-审核通过 3-审核未通过-可提交 4-审核未通过-不可提交(显示) 5-审核未通过-不可提交(不显示) ',
  PRIMARY KEY (`id`),
  KEY `idx_share_id` (`share_id`,`state`),
  KEY `idx_state` (`state`),
  KEY `idx_sys_user_id` (`sys_user_id`) USING BTREE,
  KEY `idx_phone_state` (`phone`,`state`),
  KEY `idx_openid_whaleid` (`open_id`,`whale_id`),
  KEY `idx_unionid_whaleid` (`union_id`,`whale_id`),
  KEY `idx_code` (`code`),
  KEY `idx_region` (`region`)
) ENGINE=InnoDB AUTO_INCREMENT=55152565 DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

CREATE TABLE `user_feedback` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '问题类型：1-功能异常 2-产品体验 3-业务问题 4-其他',
  `desc` varchar(512) NOT NULL DEFAULT '' COMMENT '反馈描述',
  `img_video` varchar(6000) NOT NULL DEFAULT '' COMMENT '描述补充资料（图片，视频）',
  `reply_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '回复状态：1-回复 0-未回复',
  `reply_desc` varchar(512) NOT NULL DEFAULT '' COMMENT '回复描述',
  `reply_img_video` varchar(6000) NOT NULL DEFAULT '' COMMENT '回复资料（图片，视频）',
  `read_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否已读：1-是 0-否',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id_type` (`user_id`,`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COMMENT='用户反馈表';

CREATE TABLE `user_guide_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '标题',
  `type` tinyint(3) NOT NULL COMMENT '类型',
  `content` text NOT NULL COMMENT '内容',
  `show` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否展示0否1是',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间（提现时间）',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_type` (`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COMMENT='新手指引内容配置表';

CREATE TABLE `user_history_promotion` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `user_id` bigint(20) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `total_order_count` int(11) DEFAULT NULL,
  `order_pass_rate` varchar(255) DEFAULT NULL,
  `total_reward_amount` varchar(255) DEFAULT NULL,
  `total_estimated_amount` varchar(255) DEFAULT NULL,
  `total_credit_amount` varchar(255) DEFAULT NULL,
  `product_distribution` varchar(255) DEFAULT NULL,
  `state` int(11) DEFAULT NULL,
  `mod_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COMMENT='历史推广表现统计表';

CREATE TABLE `user_id_card_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(50) NOT NULL DEFAULT '' COMMENT '姓名',
  `id_card` varchar(20) NOT NULL DEFAULT '' COMMENT '身份证号码',
  `nation` varchar(50) NOT NULL DEFAULT '' COMMENT '民族',
  `address` varchar(128) NOT NULL DEFAULT '' COMMENT '身份证籍贯地址',
  `birthday` varchar(32) NOT NULL DEFAULT '' COMMENT '出生日期',
  `gender` char(3) NOT NULL DEFAULT '' COMMENT '性别',
  `expiry_date` varchar(32) NOT NULL DEFAULT '' COMMENT '失效日期',
  `issuing_authority` varchar(50) NOT NULL DEFAULT '' COMMENT '签发机关',
  `issuing_date` varchar(32) NOT NULL DEFAULT '' COMMENT '签发日期',
  `front_card_img` varchar(128) NOT NULL DEFAULT '' COMMENT '身份证正面图片地址',
  `back_card_img` varchar(128) NOT NULL DEFAULT '' COMMENT '身份证反面图片地址',
  `card_status` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '是否上传身份证图片信息 1-是 0-否',
  `status` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '是否上传给运或平台 1-是 0-否',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `ux_id_card` (`id_card`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=159567 DEFAULT CHARSET=utf8mb4 COMMENT='用户身份证信息表';

CREATE TABLE `user_id_card_rel` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `card_id` bigint(20) unsigned NOT NULL COMMENT 'user_id_card_info 表主键ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '代理ID',
  `type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户来源系统： 1-蓝鲸纪 2-蓝海云 3-官网',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `ux_card_id_user_id_type_state` (`card_id`,`user_id`,`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=170676 DEFAULT CHARSET=utf8mb4 COMMENT='经纪人和用户身份证信息关联表';

CREATE TABLE `user_id_card_white` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '代理ID',
  `type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户来源系统： 1-蓝鲸纪 2-蓝海云 3-官网',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='用户实名不强制走上传身份证信息配置白名单用户表';

CREATE TABLE `user_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户详情id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `phone` char(11) NOT NULL DEFAULT '' COMMENT '手机号',
  `gender` char(1) NOT NULL DEFAULT '0' COMMENT '性别 1-男 2-女',
  `wechat_country` varchar(50) NOT NULL DEFAULT '' COMMENT '微信国家',
  `wechat_province` varchar(50) NOT NULL DEFAULT '' COMMENT '微信省份',
  `wechat_nick_name` varchar(50) NOT NULL DEFAULT '' COMMENT '微信昵称',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '修改备注',
  `wechat_city` varchar(50) NOT NULL DEFAULT '' COMMENT '微信城市',
  `version_code` varchar(20) NOT NULL DEFAULT '' COMMENT '版本号',
  `channel` tinyint(3) NOT NULL DEFAULT '0' COMMENT '来源渠道 1-安卓、2-IOS 3- h5',
  `source` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '注册来源 1-项目 2-公共邀请注册 5-中秋活动邀请注册',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源项目id',
  `uuid_broker` varchar(100) NOT NULL DEFAULT '' COMMENT '设备号',
  `subscribe` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '订阅状态 0-未订阅 1-订阅  2-取关',
  `subscribe_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '关注或取关时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `activity_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否获得活动奖励 1-是 0-否',
  `phone_province` varchar(50) NOT NULL DEFAULT '' COMMENT '手机号码归属地省份',
  `phone_city` varchar(50) NOT NULL DEFAULT '' COMMENT '手机号码归属地城市',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=542514 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `user_info_count` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` bigint(20) NOT NULL COMMENT '用户编号',
  `apprentice_amount` int(11) DEFAULT '0' COMMENT '出师人数',
  `leapfrog_amount` int(11) DEFAULT '0' COMMENT '越级人数',
  `balance` bigint(20) DEFAULT '0' COMMENT '余额 单位分',
  `total_amount` bigint(20) DEFAULT '0' COMMENT '总收入 单位分',
  `team_amount` int(11) DEFAULT '0' COMMENT '团队人数',
  `month_amount_one` bigint(20) DEFAULT '0' COMMENT '月收入(近一个月有收入)',
  `month_amount_two` bigint(20) DEFAULT '0' COMMENT '月收入(近两个月有收入)',
  `month_amount_three` bigint(20) DEFAULT '0' COMMENT '月收入(近三个月有收入)',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2825190929 DEFAULT CHARSET=utf8mb4 COMMENT='user调度记录信息表';

CREATE TABLE `user_like` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户点赞id',
  `biz_id` int(10) NOT NULL DEFAULT '0' COMMENT '业务id',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '点赞的业务类型，1为短视频',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_common` (`biz_id`,`user_id`,`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=525 DEFAULT CHARSET=utf8mb4 COMMENT='用户点赞表';

CREATE TABLE `user_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `content` varchar(255) NOT NULL DEFAULT '' COMMENT '日志内容',
  `type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '1-登录日志 2-退出时间  3-提现日志 4-推广日志 5-退出登录日志 6-手机更换日志7-清除身份证信息',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '渠道 1-安卓 2-ios 3-h5',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2418377 DEFAULT CHARSET=utf8mb4 COMMENT='用户日志表';

CREATE TABLE `user_look_message` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `look_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '用户查看消息时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '记录创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_user` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=194230 DEFAULT CHARSET=utf8mb4 COMMENT='用户观看消息记录表';

CREATE TABLE `user_manager` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `manager_name` varchar(50) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '渠道经理名称',
  `manager_phone` varchar(18) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '手机号',
  `manager_code` varchar(50) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '渠道经理编码',
  `address` varchar(16) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '客户经理所属分行地区',
  `state` tinyint(4) NOT NULL DEFAULT '1' COMMENT '0-否 1-是',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '绑定的用户ID',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

CREATE TABLE `user_master_rel` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `pid` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '主账户ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '员工（子账户）ID',
  `commission_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否开启展示佣金 1-是 0-否',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `untying_time` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '解绑时间',
  `status` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '解绑状态： 1-绑定（在职） 2-解绑（离职）',
  `pop_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '员工解绑后 是否弹窗过 1-是 0-否',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `manager` tinyint(2) unsigned NOT NULL DEFAULT '0' COMMENT '是否是管理员 0-默认（否） 1-是',
  `look_master` tinyint(2) unsigned NOT NULL DEFAULT '0' COMMENT '是否允许查看主账户数据 0-默认（否）1-是',
  PRIMARY KEY (`id`),
  KEY `idx_pid_user_id` (`pid`,`user_id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=695 DEFAULT CHARSET=utf8mb4 COMMENT='主账号和子账号关联表';

CREATE TABLE `user_master_rel_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `pid` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '主账户ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '员工（子账户）ID',
  `status` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '解绑状态： 1-绑定（在职） 2-解绑（离职）',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_pid_user_id` (`pid`,`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=864 DEFAULT CHARSET=utf8mb4 COMMENT='主子账户日志记录表';

CREATE TABLE `user_operate_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '操作日志主键',
  `user_id` bigint(20) unsigned DEFAULT NULL COMMENT '用户编号',
  `phone` char(11) DEFAULT '' COMMENT '用户号码',
  `user_type` tinyint(1) DEFAULT NULL COMMENT '用户类型 1-h5用户 2-后台用户',
  `request_url` varchar(255) NOT NULL DEFAULT '' COMMENT '请求地址',
  `request_ip` varchar(128) DEFAULT '' COMMENT '请求IP',
  `request_location` varchar(255) DEFAULT '' COMMENT '请求所属位置',
  `request_param` varchar(2000) DEFAULT '' COMMENT '请求参数',
  `request_body` varchar(2000) DEFAULT '' COMMENT '请求体',
  `response_result` varchar(2000) DEFAULT '' COMMENT '响应结果',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `sys_user_id` bigint(20) unsigned DEFAULT NULL COMMENT '营销经理ID',
  `reason` varchar(255) DEFAULT NULL COMMENT '操作原因记录',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_request_url` (`request_url`(191)) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1367095 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='用户操作行为记录日志';

CREATE TABLE `user_product_attention` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `product_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '产品id',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`,`product_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5895 DEFAULT CHARSET=utf8mb4 COMMENT='记录关注产品佣金涨幅的用户数据表';

CREATE TABLE `user_product_qrcode_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `product_id` varchar(1000) NOT NULL DEFAULT '' COMMENT '选择的产品id，多个用逗号分隔',
  `choose_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '选中产品的jsonStr',
  `province` varchar(32) NOT NULL DEFAULT '' COMMENT '省份',
  `city` varchar(64) NOT NULL DEFAULT '' COMMENT '市区',
  `district` varchar(64) NOT NULL DEFAULT '' COMMENT '区',
  `channel_code` char(8) NOT NULL DEFAULT '' COMMENT '渠道标识',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  `type` tinyint(3) NOT NULL DEFAULT '2' COMMENT '1:产品专码2:一码通',
  `id_card` varchar(20) NOT NULL DEFAULT '' COMMENT '身份证号',
  `company_name` varchar(255) NOT NULL DEFAULT '' COMMENT '公司名称',
  `tax_no` varchar(50) NOT NULL DEFAULT '' COMMENT '税号',
  `phone` varchar(11) NOT NULL DEFAULT '' COMMENT '手机号',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`,`product_id`(191)) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=32487 DEFAULT CHARSET=utf8mb4 COMMENT='用户生成一码通记录表';

CREATE TABLE `user_product_qrcode_vaild` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL COMMENT '用户id',
  `qr_id` char(11) NOT NULL COMMENT '二维码id',
  `type` tinyint(2) NOT NULL COMMENT '时效：1-1小时；2-12小时；3-24小时；4-3天；5-10天；6-15天；7-无限制；8-10分钟',
  `add_time` datetime NOT NULL COMMENT '创建时间',
  `end_time` datetime DEFAULT NULL COMMENT '有效期截止',
  PRIMARY KEY (`id`),
  KEY `ind_only_idx` (`qr_id`,`end_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4567 DEFAULT CHARSET=utf8mb4 COMMENT='后台推广码记录表（有效期）';

CREATE TABLE `user_qrcode_expire` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '经纪人id',
  `qrcode_expire_type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '产品申请二维码过期时间类型 1-1小时 2-12小时 3-24小时 4-3天 5-10天 6-15天 7-无限期 8-10分钟',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '设置时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=60465 DEFAULT CHARSET=utf8mb4 COMMENT='用户二维码过期设置记录表';

CREATE TABLE `user_qrcode_set_expire` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `expire_day` int(10) unsigned DEFAULT NULL COMMENT '过期天数',
  `expire_hour` int(10) DEFAULT NULL COMMENT '天、小时',
  `key` varchar(32) NOT NULL COMMENT '码标示',
  `type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '页面类型',
  `expire_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '自定义的具体到期日期yyyy-MM-dd HH:mm:ss',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `default_flag` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0默认1用户自定义',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `sys_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '后台操作的用户',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=598796 DEFAULT CHARSET=utf8mb4 COMMENT='用户2维玛有效期设置记录表';

CREATE TABLE `user_read_message` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `msg_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '消息id',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '记录创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_user_msg` (`user_id`,`msg_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2569858 DEFAULT CHARSET=utf8mb4 COMMENT='用户观看消息记录表';

CREATE TABLE `user_request_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '操作日志主键',
  `user_id` bigint(20) unsigned DEFAULT NULL COMMENT '用户编号',
  `phone` char(11) DEFAULT '' COMMENT '用户号码',
  `user_type` tinyint(1) DEFAULT NULL COMMENT '用户类型 1-h5用户 2-后台用户',
  `request_url` varchar(255) NOT NULL DEFAULT '' COMMENT '请求地址',
  `request_ip` varchar(32) DEFAULT '' COMMENT '请求IP',
  `request_location` varchar(128) DEFAULT '' COMMENT '请求所属位置',
  `request_param` text COMMENT '请求参数',
  `request_body` text COMMENT '请求体',
  `response_result` text COMMENT '响应结果',
  `request_use_time` bigint(20) DEFAULT NULL,
  `add_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_request_url` (`request_url`(191)) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=178107158 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='用户请求行为记录日志';

CREATE TABLE `user_search_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) NOT NULL COMMENT '用户id',
  `search` varchar(300) NOT NULL DEFAULT '' COMMENT '搜索内容',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '搜索type 0-一键搜索 1-一键推广',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_type` (`user_id`,`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=339117 DEFAULT CHARSET=utf8mb4 COMMENT='用户搜索记录表';

CREATE TABLE `user_sign` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `platform` tinyint(3) NOT NULL DEFAULT '0' COMMENT '打款平台：1-工猫 2-云获 3-汇企云 4-云账户',
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '姓名',
  `id_card` varchar(18) NOT NULL DEFAULT '' COMMENT '身份证号',
  `phone` char(11) NOT NULL DEFAULT '' COMMENT '手机号',
  `front_card_img` varchar(128) NOT NULL DEFAULT '' COMMENT '身份证正面图片地址',
  `back_card_img` varchar(128) NOT NULL DEFAULT '' COMMENT '身份证反面图片地址',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '自动更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_common` (`name`,`id_card`,`phone`,`platform`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2381 DEFAULT CHARSET=utf8mb4 COMMENT='汇企云用户签约成功记录表';

CREATE TABLE `user_subject_question` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `subject_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '题库ID',
  `question_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '题目ID',
  `answer` char(20) NOT NULL DEFAULT '' COMMENT '用户回答问题的答案',
  `right_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否答对：1-是 0-否',
  `state` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47443 DEFAULT CHARSET=utf8mb4 COMMENT='用户答题表';

CREATE TABLE `user_submit` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL COMMENT '用户id',
  `type` tinyint(3) NOT NULL COMMENT '1:用户使用引导',
  `status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '确认状态0未确认1已确认',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间（提现时间）',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id_type` (`user_id`,`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11586 DEFAULT CHARSET=utf8mb4 COMMENT='新手指引操作表';

CREATE TABLE `user_team` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `master_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '团队根节点用户Id',
  `member_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '团队成员节点用户Id',
  `member_level` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '成员距离根节点的距离',
  `whale_id` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '鲸ID',
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '备注',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `manager_status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '经纪人是否为平安客户经理 1-是 0-否',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `idx_master_member_user_id` (`master_user_id`,`member_user_id`) USING BTREE,
  KEY `index_member_user_id` (`member_user_id`) USING BTREE,
  KEY `index_master_user_id` (`master_user_id`),
  KEY `index_member_level` (`member_level`)
) ENGINE=InnoDB AUTO_INCREMENT=1862464 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='团队关系表';

CREATE TABLE `user_tixian_limit` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户提现限制设置表id',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `one_min_limit` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '单次最小提现限制',
  `one_max_limit` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '单次提现最大限制',
  `max_limit` bigint(20) unsigned NOT NULL COMMENT '单日最大提现额度',
  `limit_status` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '限制状态：0 ： 默认， 1： 启用， 2：不启用',
  `remark` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '备注',
  `sys_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '后台用户id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1544 DEFAULT CHARSET=utf8mb4 COMMENT='提现限额';

CREATE TABLE `user_tmp` (
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `user_whale_tag` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `user_id` bigint(20) DEFAULT NULL COMMENT '用户id(建标签用户)',
  `tag` varchar(255) DEFAULT NULL COMMENT '标签',
  `state` int(11) DEFAULT '1' COMMENT '逻辑删除字段 1-正常，0-已删',
  `mod_time` datetime DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=608 DEFAULT CHARSET=utf8mb4 COMMENT='蓝鲸纪+用户标签';

CREATE TABLE `user_white_list` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` varchar(15) NOT NULL DEFAULT '' COMMENT '用户id',
  `type` tinyint(2) NOT NULL DEFAULT '0' COMMENT '类型1:采集必须添加客户经理企业微信，2采集工具子渠道黑名单3:蓝鲸纪h5入口异常白名单4:h5蓝鲸纪h5入口异常黑名单',
  `state` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1有效0无效',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_normal` (`user_id`,`type`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COMMENT='用户白名单';

CREATE TABLE `user_white_real_name` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(20) NOT NULL DEFAULT '' COMMENT '姓名',
  `id_card` varchar(30) NOT NULL DEFAULT '' COMMENT '身份证号',
  `sys_user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '操作人员id',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '白名单类型：0-默认 1-实名 2-绑卡',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_idCard_type` (`id_card`,`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COMMENT='用户实名--白名单表';

CREATE TABLE `verify_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `phone` varchar(20) NOT NULL DEFAULT '' COMMENT '手机号',
  `verify` varchar(10) NOT NULL DEFAULT '' COMMENT '验证码',
  `time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '当前时间',
  `ip` varchar(50) NOT NULL DEFAULT '' COMMENT '客户端ip',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '渠道 1-蓝经纪 2-河马推 3-合华驰 4-个贷',
  PRIMARY KEY (`id`),
  KEY `phone` (`phone`) USING BTREE,
  KEY `time` (`time`)
) ENGINE=InnoDB AUTO_INCREMENT=6545 DEFAULT CHARSET=utf8 COMMENT='验证码记录';

CREATE TABLE `video_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `group_name` varchar(126) COLLATE utf8mb4_bin NOT NULL COMMENT '组合名称',
  `group_cover` varchar(256) COLLATE utf8mb4_bin NOT NULL COMMENT '组合封面图',
  `group_type` smallint(1) NOT NULL COMMENT '类型：1-视频，2-内容',
  `group_status` smallint(1) NOT NULL COMMENT '组合状态；0关闭，1开启',
  `group_pay_type` smallint(1) NOT NULL COMMENT '付费类型，0免费，1付费',
  `group_price` int(11) NOT NULL COMMENT '组合价格',
  `group_sale_one_price` int(11) NOT NULL COMMENT '一级销售价格',
  `group_sale_two_price` int(11) NOT NULL COMMENT '二级销售价格',
  `group_people_init_num` int(11) NOT NULL COMMENT '初始人数',
  `group_people_share_num` int(11) NOT NULL COMMENT '初始分享人数',
  `group_sort` int(11) NOT NULL COMMENT '排序值',
  `group_desc` varchar(256) COLLATE utf8mb4_bin NOT NULL COMMENT '组合描述',
  `group_desc_pic` varchar(256) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '介绍长图',
  `group_video_num` int(11) NOT NULL DEFAULT '0' COMMENT '组合视频数',
  `group_poster` varchar(500) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '海报图片路径,多张图片用|分割',
  `group_unlock_num` int(11) DEFAULT '0' COMMENT '解锁或订阅人数',
  `group_unlock_uv` int(11) DEFAULT '0' COMMENT '解锁uv',
  `group_share_uv` int(11) DEFAULT '0' COMMENT '分享uv',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `total_periods` int(11) NOT NULL DEFAULT '0' COMMENT '总期数',
  `is_module` smallint(1) NOT NULL DEFAULT '0' COMMENT '模块状态0未开启，1已开启',
  `group_attribute` int(11) DEFAULT NULL COMMENT '专栏标签',
  `group_selected` tinyint(4) DEFAULT NULL COMMENT '精选，0未，1是',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='视频专栏';

CREATE TABLE `video_order` (
  `order_num` varchar(126) NOT NULL COMMENT '订单id',
  `group_id` int(11) NOT NULL DEFAULT '0' COMMENT '组合id',
  `vip_id` bigint(20) NOT NULL DEFAULT '0' COMMENT 'vip支付id',
  `user_id` int(11) NOT NULL COMMENT '用户id',
  `share_id` int(11) NOT NULL COMMENT '分享人Id',
  `coupon_id` int(11) NOT NULL DEFAULT '0' COMMENT '优惠券id',
  `total_amount` int(20) NOT NULL COMMENT '支付总金额',
  `coupon_amount` int(20) NOT NULL DEFAULT '0' COMMENT '优惠券面额',
  `real_amount` int(20) NOT NULL COMMENT '实际支付金额',
  `pay_type` tinyint(1) NOT NULL COMMENT '支付类型;1壹钱包；2支付宝；3微信',
  `pay_status` tinyint(1) NOT NULL COMMENT '支付状态；0待支付，1已支付，2支付失败，3支付取消超时',
  `pay_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '支付时间',
  `order_source` tinyint(1) NOT NULL COMMENT '订单来源，0- H5,1-安卓，2-ios',
  `pay_success_time` timestamp NULL DEFAULT NULL COMMENT '支付成功时间',
  `pay_fail_time` timestamp NULL DEFAULT NULL COMMENT '支付失败时间',
  `transaction_num` varchar(126) DEFAULT NULL COMMENT '第三方交易号',
  `vip_commission` bigint(20) NOT NULL DEFAULT '0' COMMENT '购买VIP返佣(单位分)',
  `vip_type` smallint(4) NOT NULL DEFAULT '0' COMMENT 'vip付费类型 1-月度 2-季度 3-年度',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`order_num`),
  KEY `idx_vip_id` (`vip_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='组合支付记录';

CREATE TABLE `vip_management` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `vip_name` varchar(60) NOT NULL DEFAULT '' COMMENT 'vip名称',
  `vip_banner` varchar(256) NOT NULL DEFAULT '' COMMENT 'vip banner',
  `vip_content` longtext COMMENT 'vip权益(富文本内容)',
  `price` varchar(255) NOT NULL DEFAULT '' COMMENT '付费配置 时间 ，价格(分)，是否推荐\r\nkey单位 1/3个月\r\nkey - 1 value - {time:"",price:"",isrecommend:""}\r\nkey - 4 value - {time:"",price:"",isrecommend:""}\r\nkey - 8 value - {time:"",price:"",isrecommend:""}\r\nkey - 12value -{time:"",price:"",isrecommend:""}',
  `one_level_banner` varchar(256) NOT NULL DEFAULT '' COMMENT '一级分销banner',
  `one_level_poster` varchar(2000) NOT NULL DEFAULT '' COMMENT '一级分销海报url,英文逗号分隔',
  `one_level_commission` varchar(255) NOT NULL DEFAULT '' COMMENT '佣金\r\nkey单位 1/3个月\r\nkey - 1 value - {time:"",price:""}\r\nkey - 4 value - {time:"",price:""}\r\nkey - 8 value - {time:"",price:""}\r\nkey - 12 value-{time:"",price:""}',
  `one_level_choice` varchar(2000) NOT NULL DEFAULT '' COMMENT '一级分销的精选配置,课程/产品ID,上传配图，区别产品还是课程【1-课程 2-产品】\r\n[{key=courseId,value=url,type=}]',
  `state` tinyint(3) NOT NULL DEFAULT '1' COMMENT '逻辑删除 1- 启用 0- 删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '手动修改时间字段',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COMMENT='vip管理配置表';

CREATE TABLE `visit_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '统计id',
  `biz_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '业务ID',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '访问页面类型 1-短视频 2-鲸圈 3-直播  4-课程 5-文章内容(内容获客) 6-轮播 7-通知 8-申请页面 9-活动界面',
  `day` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '日期（例如：2021-03-20）',
  `month` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '月份（例如：2021-03）',
  `ip` varchar(64) NOT NULL DEFAULT '' COMMENT 'IP地址',
  `classify_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '小分类ID',
  `state` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `course_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '课程下面的分类 1-内容 2-资料包 3-题库',
  PRIMARY KEY (`id`),
  KEY `index_user_id` (`user_id`),
  KEY `index_biz_id` (`biz_id`),
  KEY `index_type` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='短视频统计表';

CREATE TABLE `wage_channel` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '工资渠道id',
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '渠道名称',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1表示未删除，0表示已删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `index_name` (`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8 COMMENT='工资渠道表';

CREATE TABLE `wage_type` (
  `id` smallint(5) unsigned NOT NULL AUTO_INCREMENT COMMENT '工资类型',
  `type` smallint(5) NOT NULL DEFAULT '0' COMMENT '对应工资表中type',
  `type_desc` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '工资类型描述',
  `state` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态： 1：正常  0：删除',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `channel_id` int(11) NOT NULL COMMENT '工资渠道id',
  PRIMARY KEY (`id`),
  KEY `idx_type` (`type`),
  KEY `idx_channelId` (`channel_id`)
) ENGINE=InnoDB AUTO_INCREMENT=437 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='工资类型';

CREATE TABLE `website_open_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `logo` varchar(255) NOT NULL DEFAULT '' COMMENT '背景图片',
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '标题',
  `content` varchar(255) NOT NULL DEFAULT '' COMMENT '描述',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COMMENT='官网开放api文档的外层配置';

CREATE TABLE `website_potential_clients` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '姓名',
  `phone` char(11) NOT NULL DEFAULT '' COMMENT '手机号',
  `trade` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '所属行业',
  `company_name` varchar(32) NOT NULL DEFAULT '' COMMENT '公司名称',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '系统类型：1-蓝海云',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后修改时间',
  `remark` varchar(100) NOT NULL DEFAULT '' COMMENT '处理备注字段',
  `status` tinyint(5) unsigned NOT NULL DEFAULT '0' COMMENT '处理状态 1-已处理 2-未处理',
  `sys_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '操作人员id',
  `remark_status` tinyint(5) unsigned NOT NULL DEFAULT '0' COMMENT '备注状态 0-默认 1-已备注 2-未备注',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_phone` (`phone`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COMMENT='官网系统意向客户表';

CREATE TABLE `website_push_template` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `template_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '模版名称',
  `template_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '模板标题',
  `msg_content` varchar(1000) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '站内信内容',
  `msg_jump_url` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '站内信跳转url',
  `type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '消息对应的分类0-默认 1-首页动态 2-状态通知 3-采集通知 4-付费通知',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uq_name` (`template_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COMMENT='用户推送模版';

CREATE TABLE `website_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `whale_user_id` bigint(20) DEFAULT NULL COMMENT '蓝鲸纪账号',
  `phone` char(11) NOT NULL DEFAULT '' COMMENT '手机号',
  `real_name` varchar(32) NOT NULL DEFAULT '' COMMENT '用户真实姓名',
  `id_card` char(20) NOT NULL DEFAULT '' COMMENT '用户身份证号',
  `user_status` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '用户状态 1-正常 2-限制登录 3-限制申请',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `password` varchar(64) NOT NULL DEFAULT '' COMMENT '密码',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_id` (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=537 DEFAULT CHARSET=utf8mb4 COMMENT='蓝鲸纪数科官网用户表';

CREATE TABLE `website_user_count` (
  `id` bigint(20) NOT NULL,
  `website_user_id` bigint(20) NOT NULL COMMENT '官网用户id',
  `customer_count` int(12) DEFAULT '0' COMMENT '客户数',
  `input_customer_count` int(12) DEFAULT '0' COMMENT '进件客户数',
  `credit_amount` varchar(20) DEFAULT NULL COMMENT '审批额度（万）',
  `loan_amount` varchar(20) DEFAULT NULL COMMENT '放款额度（万）',
  `collect_ent` int(12) DEFAULT NULL COMMENT '采集企业',
  `payment` bigint(20) DEFAULT NULL COMMENT '付费金额',
  `pay_out` bigint(20) DEFAULT NULL COMMENT '支出佣金',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `website_user_id` (`website_user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='官网用户数据统计';

CREATE TABLE `website_user_msg` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '官网消息主键ID',
  `website_user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '官网用户ID',
  `notice_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '消息通知分类名称（与notice_type 一一对应）',
  `notice_type` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '消息通知分类类型 ：1-状态通知 2-采集通知 3-付费通知',
  `content` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '消息内容',
  `read_state` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '已读状态：1-已读 0-未读',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_website_user_id` (`website_user_id`) USING BTREE,
  KEY `idx_notice_type` (`notice_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1811 DEFAULT CHARSET=utf8mb4 COMMENT='官网消息通知表';

CREATE TABLE `wechat_auth_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `open_id` varchar(100) NOT NULL DEFAULT '' COMMENT 'open_id',
  `nick_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '昵称',
  `sex` varchar(5) NOT NULL DEFAULT '' COMMENT '性别',
  `province` varchar(30) NOT NULL DEFAULT '' COMMENT '省',
  `city` varchar(50) NOT NULL DEFAULT '' COMMENT '城市',
  `head_img_url` varchar(500) NOT NULL DEFAULT '' COMMENT '微信头像',
  `union_id` varchar(100) NOT NULL DEFAULT '' COMMENT 'unionId',
  `real_name` varchar(50) NOT NULL DEFAULT '' COMMENT '真实姓名',
  `id_card` varchar(50) NOT NULL DEFAULT '' COMMENT '身份证号',
  `amount` bigint(50) NOT NULL DEFAULT '0' COMMENT '剩余提现金额（分）',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '是否有效 1-有效 0-无效',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_open_id_id_card_user_id` (`user_id`,`open_id`,`id_card`)
) ENGINE=InnoDB AUTO_INCREMENT=103185 DEFAULT CHARSET=utf8mb4 COMMENT='微信授权日志表';

CREATE TABLE `wechat_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `wechat_state` varchar(50) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '微信号对应编码（唯一）',
  `wechat_name` varchar(50) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '微信名称',
  `wechat_account` varchar(50) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '微信帐号',
  `app_id` varchar(50) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '微信appid',
  `app_secret` varchar(50) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '微信secret',
  `auth_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '认证类型 0：静默授权；1：普通授权',
  `whale_id` varchar(50) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '应用标识',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-有效 0-删除',
  `remark` varchar(1000) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

CREATE TABLE `wechat_push` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `push_type` tinyint(1) DEFAULT NULL COMMENT '1:微信推送 2:app推送',
  `subject` varchar(255) DEFAULT NULL COMMENT '推送主题',
  `template_id` varchar(255) DEFAULT NULL COMMENT '模板Id',
  `first` varchar(255) DEFAULT NULL,
  `keyword_one` varchar(255) DEFAULT NULL,
  `keyword_two` varchar(255) DEFAULT NULL,
  `keyword_three` varchar(255) DEFAULT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `push_title` varchar(255) DEFAULT NULL,
  `push_desc` varchar(255) DEFAULT NULL,
  `push_img` varchar(255) DEFAULT NULL,
  `jump_by` tinyint(11) DEFAULT NULL COMMENT '跳转类型 \r\n1：h5链接 \r\n2：头条内容 3：产品 \r\n5：活动\r\n  6：收支明细 7：我的团队 \r\n8：个人中心',
  `param` varchar(255) DEFAULT NULL,
  `push_by` tinyint(1) DEFAULT NULL COMMENT '推送人群依据 0：全部用户 1：普通用户 2：会员用户 3：用户分群 4：个别用户',
  `group_type` int(11) DEFAULT NULL,
  `user_ids` varchar(255) DEFAULT NULL,
  `b_enable` tinyint(1) DEFAULT NULL COMMENT '是否启用',
  `file_name` varchar(255) DEFAULT NULL,
  `state` tinyint(3) DEFAULT '1' COMMENT '1',
  `add_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `mod_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_create_time` (`add_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=702 DEFAULT CHARSET=utf8 COMMENT='消息推送管理表';

CREATE TABLE `wfq_collection_user` (
  `id` int(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '代理ID',
  `type` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户来源系统： 1-蓝鲸纪 2-蓝海云 3-官网',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_common` (`user_id`,`type`,`state`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COMMENT='配置走微分企采集用户';

CREATE TABLE `whale_circle` (
  `id` bigint(5) unsigned NOT NULL AUTO_INCREMENT COMMENT '鲸圈id',
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '鲸圈名称',
  `cover` varchar(255) NOT NULL DEFAULT '' COMMENT '鲸圈封面',
  `label_id` varchar(225) NOT NULL DEFAULT '0' COMMENT '标签id',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '鲸圈状态：0-禁用 1-启用',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '鲸圈类型：0-免费 1-付费 2-开通vip',
  `price` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '价格(分)',
  `open_num` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '开通人数（基数）',
  `intro` longtext CHARACTER SET utf8 NOT NULL COMMENT '鲸圈介绍',
  `share_num` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '分享人数',
  `visit_num` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '浏览人数（基数）',
  `assistant_wechat` varchar(255) NOT NULL DEFAULT '' COMMENT '助理微信',
  `group_code` varchar(255) NOT NULL DEFAULT '' COMMENT '入群码',
  `group_imgs` varchar(1000) NOT NULL DEFAULT '' COMMENT '群精华图片集合 多个用逗号分隔',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1未删除，0已删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_name` (`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=83 DEFAULT CHARSET=utf8mb4 COMMENT='鲸圈表';

CREATE TABLE `withdraw_user_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '代理ID',
  `payment_platform` smallint(3) NOT NULL DEFAULT '0' COMMENT '打款平台：1-工猫 2-云获 3-汇企云 4-云账户',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注原因',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COMMENT='提现用户走哪个打款平台配置';

CREATE TABLE `wx_menu_create` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `menu_on_line` text COMMENT '获取线上的菜单',
  `menu` text COMMENT '处理后的菜单',
  `user_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '添加人id',
  `state` tinyint(5) NOT NULL DEFAULT '1' COMMENT '状态 1-编辑 2-发布',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4639 DEFAULT CHARSET=utf8mb4 COMMENT='微信菜单创建';

CREATE TABLE `wx_push_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `template_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '模版名称',
  `template_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '模板标题',
  `whale_id` varchar(50) NOT NULL DEFAULT '' COMMENT '产品id',
  `template_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '微信模版code',
  `template_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '模板id',
  `first_word` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '第一行描述',
  `first_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '第一行颜色',
  `keyword_one` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词1',
  `one_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词1颜色',
  `keyword_two` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词2',
  `two_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词2颜色',
  `keyword_three` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词3',
  `three_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词3颜色',
  `keyword_four` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词4',
  `four_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词4颜色',
  `keyword_five` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词5',
  `five_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词5颜色',
  `wx_remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '微信备注字段',
  `remark_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注颜色',
  `wx_jump_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '微信跳转url',
  `msg_content` varchar(1000) NOT NULL DEFAULT '' COMMENT '站内信内容',
  `app_push_content` varchar(1000) NOT NULL DEFAULT '' COMMENT 'app 推送 内容',
  `msg_jump_url` varchar(255) NOT NULL DEFAULT '' COMMENT '站内信跳转url',
  `app_push_url` varchar(255) NOT NULL DEFAULT '' COMMENT 'app push 跳转 url',
  `classif_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '消息对应的分类id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=121 DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='微信推送模版配置';

CREATE TABLE `wx_push_config_copy` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `template_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '模版名称',
  `template_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '模板标题',
  `whale_id` varchar(50) NOT NULL DEFAULT '' COMMENT '产品id',
  `template_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '微信模版code',
  `template_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '模板id',
  `first_word` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '第一行描述',
  `first_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '第一行颜色',
  `keyword_one` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词1',
  `one_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词1颜色',
  `keyword_two` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词2',
  `two_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词2颜色',
  `keyword_three` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词3',
  `three_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词3颜色',
  `keyword_four` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词4',
  `four_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词4颜色',
  `keyword_five` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词5',
  `five_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '关键词5颜色',
  `wx_remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '微信备注字段',
  `remark_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '备注颜色',
  `wx_jump_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '微信跳转url',
  `msg_content` varchar(1000) NOT NULL DEFAULT '' COMMENT '站内信内容',
  `app_push_content` varchar(1000) NOT NULL DEFAULT '' COMMENT 'app 推送 内容',
  `msg_jump_url` varchar(255) NOT NULL DEFAULT '' COMMENT '站内信跳转url',
  `app_push_url` varchar(255) NOT NULL DEFAULT '' COMMENT 'app push 跳转 url',
  `classif_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '消息对应的分类id',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '0-删除 1-正常',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC;

CREATE TABLE `wx_user_push_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `template_id` varchar(100) NOT NULL DEFAULT '' COMMENT '模版id',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `push_content` varchar(1000) NOT NULL DEFAULT '' COMMENT '推送内容',
  `result` varchar(500) NOT NULL DEFAULT '' COMMENT '推送返回结果',
  `err_code` int(10) NOT NULL DEFAULT '0' COMMENT '错误码',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COMMENT='推送微信模板消息给指定用户日志';

CREATE TABLE `wz_apply_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(20) NOT NULL DEFAULT '0' COMMENT '产品id',
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '分享人id',
  `app_status` tinyint(5) NOT NULL DEFAULT '0' COMMENT '申请的类型(微众产品专用，其他产品不用考虑此字段) 1-app申请 2-链接申请 3-app和链接同时申请 4-普通链接',
  `apply_url` varchar(255) NOT NULL DEFAULT '' COMMENT '申请链接（app_status = 1 || 3时，取此字段） app申请=http://www.lanjingji.com/activityWeb/summary/wzApply?shareId= ；apph5申请=https://www.lanjingji.com/activityWeb/summary/wzDirect?shareId=',
  `channel_code` varchar(10) NOT NULL DEFAULT '' COMMENT '渠道code',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `sys_id` int(11) NOT NULL DEFAULT '0' COMMENT '后台操作人员id',
  `link_type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '推广链接类型 0-链接 1-二维码或小程序码 2-三方平台',
  `order_no` bigint(20) NOT NULL COMMENT '批次号',
  PRIMARY KEY (`id`),
  KEY `uq_userId_productId` (`user_id`,`product_id`,`state`) USING BTREE,
  KEY `index_order_no` (`order_no`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COMMENT='申请链接配置表（按人配置）';

CREATE TABLE `wz_change_link_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_id` bigint(20) NOT NULL COMMENT '订单号',
  `link` varchar(200) DEFAULT '' COMMENT '被切换的链接',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1326 DEFAULT CHARSET=utf8mb4 COMMENT='微众更换切量链接';

CREATE TABLE `wz_invoice_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `company_name` varchar(255) NOT NULL DEFAULT '' COMMENT '公司名称',
  `tax_no` varchar(50) NOT NULL DEFAULT '' COMMENT '纳税识别号',
  `order_id` varchar(50) NOT NULL DEFAULT '' COMMENT '订单id',
  `auth_complete` tinyint(5) NOT NULL DEFAULT '0' COMMENT '授权完成状态 1-成功 0-默认',
  `auth_complete_time` varchar(20) NOT NULL DEFAULT '' COMMENT '认证授权完成时间',
  `result` longtext COMMENT '返回结果',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=120 DEFAULT CHARSET=utf8mb4 COMMENT='微众采集记录表';

CREATE TABLE `xiao_lan_product_config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `product_id` int(10) NOT NULL DEFAULT '0' COMMENT '蓝鲸记产品id',
  `primary_product_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '官方一级产品编码',
  `name` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '官方产品名称',
  `channel_sub` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '二级渠道编码',
  `api_key` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '',
  `api_secret` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '',
  `token_key` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '',
  `auto_paid` tinyint(3) NOT NULL DEFAULT '0' COMMENT '自动结算',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `xiao_lan_push_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `event_type` varchar(65) DEFAULT NULL COMMENT '推送通知类型(效验成功)',
  `notice_content` text COMMENT '解密后是json类型，sign效验失败是string',
  `api_key` varchar(128) NOT NULL COMMENT '参数apikey',
  `time` bigint(16) NOT NULL COMMENT '参数time',
  `sign` varchar(255) NOT NULL COMMENT '参数sign',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '推送时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=316187 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `xinwang_channel_config` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `phone` char(11) NOT NULL DEFAULT '' COMMENT '申请人手机号',
  `partner_name` varchar(64) NOT NULL DEFAULT '' COMMENT '合伙人名称',
  `channel_name` varchar(64) NOT NULL DEFAULT '' COMMENT '渠道名称',
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_partner_name` (`partner_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='新网银行渠道配置';

CREATE TABLE `yizhangtong_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `content` longtext,
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `biz_content` longtext,
  `type` varchar(35) NOT NULL DEFAULT '',
  `biz_id` varchar(32) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `inx_biz_id` (`biz_id`,`type`) USING BTREE,
  KEY `idx_type` (`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3793353 DEFAULT CHARSET=utf8mb4;

CREATE TABLE `ys_protocol_agree_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '订单id',
  `protocol_name` varchar(255) NOT NULL DEFAULT '' COMMENT '协议名称',
  `version` varchar(15) NOT NULL DEFAULT '' COMMENT '版本号',
  `agree_time` timestamp NULL DEFAULT NULL COMMENT '同意的时间',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=99922 DEFAULT CHARSET=utf8mb4 COMMENT='雨商协议勾选记录';

CREATE TABLE `yx_call` (
  `order_id` bigint(20) NOT NULL COMMENT '订单id',
  `yx_call` varchar(500) NOT NULL DEFAULT '' COMMENT '宜信回调',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='宜信回调记录表';

CREATE TABLE `yx_call_copy` (
  `order_id` bigint(20) NOT NULL COMMENT '订单id',
  `yx_call` varchar(500) NOT NULL DEFAULT '' COMMENT '宜信回调',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除 1-启用 0-删除',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='宜信回调记录表';

CREATE TABLE `yzt_xwd_query_order_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_name` varchar(100) NOT NULL DEFAULT '' COMMENT '产品名称',
  `putout_no` varchar(50) NOT NULL DEFAULT '' COMMENT '借据编号',
  `loan_corp_name` varchar(100) NOT NULL DEFAULT '' COMMENT '企业名称',
  `loan_user_name` varchar(255) NOT NULL DEFAULT '' COMMENT '客户姓名',
  `mobile` varchar(11) NOT NULL DEFAULT '' COMMENT '手机号',
  `id_card` varchar(20) NOT NULL DEFAULT '' COMMENT '证件号',
  `channel_agent` varchar(100) NOT NULL DEFAULT '' COMMENT '渠道编号',
  `apply_amount` varchar(30) NOT NULL DEFAULT '' COMMENT '申请金额',
  `branch` varchar(100) NOT NULL DEFAULT '' COMMENT '客户经理所属一级分行',
  `loan_status` varchar(10) NOT NULL DEFAULT '' COMMENT '订单状态',
  `first_lend_amt` varchar(255) NOT NULL DEFAULT '' COMMENT '放款金额',
  `putout_rate` varchar(20) NOT NULL DEFAULT '' COMMENT '放款利率',
  `first_lend_date` varchar(50) NOT NULL DEFAULT '' COMMENT '放款时间',
  `apply_date` varchar(50) NOT NULL DEFAULT '' COMMENT '申请时间',
  `credit_Time` varchar(50) NOT NULL DEFAULT '' COMMENT '授信时间',
  `apply_amt` varchar(255) NOT NULL DEFAULT '' COMMENT '授信金额（元）',
  `is_settlement` varchar(255) NOT NULL DEFAULT '' COMMENT '结算状态',
  `settlement_sum` varchar(255) NOT NULL DEFAULT '' COMMENT '结算金额（元）',
  `loan_order_code` varchar(100) NOT NULL DEFAULT '' COMMENT '订单号 \r\n同一个订单号可能会返回多条数据（如循环额度类产品，同一订单项下发生多次提款，则每次提款对应一笔数据）',
  `bar_code_no` varchar(100) NOT NULL DEFAULT '' COMMENT '平安银行kb码',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 1-启用 0-删除',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '检查手动更新时间',
  `whale_order_status` int(10) NOT NULL DEFAULT '0' COMMENT '对应蓝鲸纪订单状态（为0说明映射失败，需要查看）',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`loan_order_code`) USING BTREE,
  KEY `idx_id_status` (`putout_no`,`loan_order_code`,`bar_code_no`,`whale_order_status`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=423279 DEFAULT CHARSET=utf8mb4 COMMENT='壹账通-新微贷-更新订单日志表';

CREATE TABLE `zb_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `sbm_cnl_no` varchar(15) DEFAULT '' COMMENT '子渠道',
  `rqst_seq_no` varchar(120) DEFAULT '' COMMENT '申请流水号',
  `pply_tm` varchar(20) NOT NULL DEFAULT '' COMMENT '授信时间(授信返回)',
  `aply_sts` varchar(3) DEFAULT '' COMMENT '用信申请状态',
  `apl_create_amt` varchar(25) DEFAULT '' COMMENT '用信申请金额',
  `apl_dt` varchar(10) DEFAULT '' COMMENT '放款申请日期',
  `apl_trm` varchar(10) DEFAULT '' COMMENT '用信期限',
  `corp_nm` varchar(255) CHARACTER SET utf8 DEFAULT '' COMMENT '公司名称',
  `crdt_pydr_no` varchar(55) DEFAULT '' COMMENT '授信申请流水号',
  `apl_amt` varchar(255) DEFAULT '' COMMENT '授信申请金额',
  `ret_inf` varchar(1000) DEFAULT '' COMMENT '返回信息',
  `id_card` varchar(35) DEFAULT '' COMMENT '身份证号',
  `tax_no` varchar(50) DEFAULT '' COMMENT '纳税识别号',
  `add_time` datetime NOT NULL COMMENT '添加时间',
  `apply_status` int(4) NOT NULL COMMENT '蓝鲸纪订单状态',
  `pply_tm_loan` varchar(20) DEFAULT '' COMMENT '放款时间(放款返回)',
  `product_name` varchar(16) DEFAULT '' COMMENT '产品名称',
  `name` varchar(15) DEFAULT '' COMMENT '申请人姓名',
  `loan_no` varchar(32) DEFAULT '' COMMENT '拮据号',
  `end_date` varchar(15) DEFAULT NULL COMMENT '结清日期',
  `verify_time` varchar(15) DEFAULT '' COMMENT '授信时间文件返回',
  `product_id` int(10) DEFAULT NULL COMMENT '个人贷818企业贷819',
  `push_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '推送状态默认0 1授信2放款',
  `partner_code` varchar(32) DEFAULT '' COMMENT '合伙人ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=75384 DEFAULT CHARSET=utf8mb4 COMMENT='众邦记录表';

CREATE TABLE `zx_report_base` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '用户id',
  `report_id` varchar(40) NOT NULL DEFAULT '' COMMENT '批次id',
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '姓名',
  `report_date_time` varchar(255) NOT NULL DEFAULT '' COMMENT '报告时间',
  `url` varchar(500) NOT NULL DEFAULT '' COMMENT '报告原始url',
  `card_type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '证件类型 0-身份证 1-护照 2-港澳台居民身份证 3-机构信用代码 9-其他',
  `card_no` varchar(255) NOT NULL DEFAULT '' COMMENT '报告主体的证件号码',
  `marital_status` tinyint(5) NOT NULL DEFAULT '1' COMMENT '0-未婚\n 1-已婚\n 2-离异\n 3-丧偶',
  `other_card_info` varchar(1000) NOT NULL DEFAULT '' COMMENT '包含报告主体其他证件的信息',
  `state` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '逻辑删除字段 0-已删',
  `add_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '数据更新时间',
  `mod_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '修改时间',
  `assert_disposal_info` int(20) NOT NULL DEFAULT '0' COMMENT '信贷信息-资产处置信息',
  `advance_payment_Info` int(20) NOT NULL DEFAULT '0' COMMENT '信贷信息-垫款信息',
  `repayment_Account_person` int(20) NOT NULL DEFAULT '0' COMMENT '相关还款责任账户数-为个人',
  `repayment_Account_company` int(20) NOT NULL DEFAULT '0' COMMENT '相关还款责任账户数-为企业',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=155 DEFAULT CHARSET=utf8mb4 COMMENT='征信报告基本信息';

CREATE TABLE `zx_report_loan_record_asset_disposal` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `report_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '对应基本信息表的id',
  `debtAcceptanceDate` varchar(10) NOT NULL DEFAULT '' COMMENT '债务接受日期',
  `managementOrganization` varchar(200) NOT NULL DEFAULT '' COMMENT '管理机构',
  `debtAmount` varchar(255) NOT NULL DEFAULT '' COMMENT '债务金额',
  `latestUpdate` varchar(100) NOT NULL DEFAULT '' COMMENT '最新更新日期',
  `accountStatus` varchar(2) NOT NULL DEFAULT '0' COMMENT '账户状态 0-已经清 1-未结清',
  `balance` varchar(20) NOT NULL DEFAULT '' COMMENT '余额',
  `lastPaymentDate` varchar(10) NOT NULL DEFAULT '' COMMENT '最后还款日期',
  `originalText` varchar(500) NOT NULL DEFAULT '' COMMENT '原文',
  `type` tinyint(2) NOT NULL DEFAULT '0' COMMENT '类型 1-资产处置信息 2-垫款信息',
  PRIMARY KEY (`id`),
  KEY `idx_report_id` (`report_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COMMENT='征信报告-信贷信息-资产处置信息/垫款信息';

CREATE TABLE `zx_report_loan_record_card_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `report_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '对应基本信息表的id',
  `accountSign` varchar(2) NOT NULL DEFAULT '' COMMENT '账户标识 信用卡时：1|发生过逾期的贷记卡账户、2|透支超过60天的准贷记卡账户、3|从未逾期过的贷记卡及透支未超过60天的准贷记卡账户\r\n贷款时：1|发生过逾期、2|从未逾期\r\n其它业务：1|发生过逾期、2|从未逾期\r\n相关还款责任：1|为个人、2|为企业',
  `accountType` varchar(2) NOT NULL DEFAULT '' COMMENT '账户类型 信用卡：1|贷记卡、2|准贷记卡',
  `issueDate` varchar(10) NOT NULL DEFAULT '' COMMENT '发行日期',
  `cardIssuer` varchar(150) NOT NULL DEFAULT '' COMMENT '发卡机构',
  `currency` varchar(2) NOT NULL DEFAULT '' COMMENT '货币 1-人民币 2-美元',
  `cardNumber` varchar(25) NOT NULL DEFAULT '' COMMENT '卡片尾号',
  `lastDate` varchar(10) NOT NULL DEFAULT '' COMMENT '最后更新日期',
  `accountStatus` varchar(5) NOT NULL DEFAULT '' COMMENT '账户状态:正常、未激活、销户、冻结',
  `creditLine` varchar(16) NOT NULL DEFAULT '' COMMENT '信用额度',
  `balance` varchar(16) NOT NULL DEFAULT '' COMMENT '余额',
  `usedLine` varchar(16) NOT NULL DEFAULT '' COMMENT '已用额度',
  `cancelDate` varchar(10) NOT NULL DEFAULT '' COMMENT '注销日期',
  `closingDate` varchar(10) NOT NULL DEFAULT '' COMMENT '结清日期',
  `currentOverdue` varchar(2) NOT NULL DEFAULT '' COMMENT '当前是否逾期/透支超过60天:1|是、0|否',
  `overdueMonth` int(4) NOT NULL DEFAULT '0' COMMENT '最近5年内发生过逾期/透支的月份数',
  `overdue90Month` int(4) NOT NULL DEFAULT '0' COMMENT '最近5年内发生过90天以上逾期/透支的月份数',
  `declarationTime` varchar(10) NOT NULL DEFAULT '' COMMENT '声明时间',
  `declarationContent` varchar(200) NOT NULL DEFAULT '' COMMENT '声明内容',
  `originalText` varchar(500) NOT NULL DEFAULT '' COMMENT '原文',
  PRIMARY KEY (`id`),
  KEY `idx_report_id` (`report_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1454 DEFAULT CHARSET=utf8mb4 COMMENT='征信报告-信贷信息-贷款信息-信用卡';

CREATE TABLE `zx_report_loan_record_loan_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `report_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '对应基本信息表的id',
  `accountSign` varchar(2) NOT NULL DEFAULT '' COMMENT '账户标识 贷款时：1|发生过逾期、2|从未逾期\r\n其它业务：1|发生过逾期、2|从未逾期\r\n',
  `issueDate` varchar(10) NOT NULL DEFAULT '' COMMENT '发行日期',
  `managementOrganization` varchar(150) NOT NULL DEFAULT '' COMMENT '管理机构',
  `loanAmount` varchar(16) NOT NULL DEFAULT '' COMMENT '贷款金额',
  `currency` varchar(2) NOT NULL DEFAULT '' COMMENT '货币 1-人民币 2-美元',
  `businessType` varchar(100) NOT NULL DEFAULT '' COMMENT '业务类型:住房、汽车、个人经营',
  `dueDate` varchar(10) NOT NULL DEFAULT '' COMMENT '到期日期',
  `creditExpirationDate` varchar(10) NOT NULL DEFAULT '' COMMENT '额度有效截止日期',
  `recycled` varchar(1) NOT NULL DEFAULT '' COMMENT '是否可循环使用 Y|是、N|否',
  `lastPaymentDate` varchar(10) NOT NULL DEFAULT '' COMMENT '最后一次还款日期',
  `lastDate` varchar(10) NOT NULL DEFAULT '' COMMENT '最后更新日期',
  `status` varchar(2) NOT NULL DEFAULT '' COMMENT '账户状态 0|已经清、1|未结清',
  `balance` varchar(16) NOT NULL DEFAULT '' COMMENT '余额',
  `accountLine` varchar(16) NOT NULL DEFAULT '' COMMENT '账户额度',
  `closingDate` varchar(10) NOT NULL DEFAULT '' COMMENT '结清日期',
  `currentOverdue` varchar(2) NOT NULL DEFAULT '' COMMENT '当前是否逾期/透支超过60天:1|是、0|否',
  `overdueMonth` int(4) NOT NULL DEFAULT '0' COMMENT '最近5年内发生过逾期/透支的月份数',
  `overdue90Month` int(4) NOT NULL DEFAULT '0' COMMENT '最近5年内发生过90天以上逾期/透支的月份数',
  `originalText` varchar(500) NOT NULL DEFAULT '' COMMENT '原文',
  `type` tinyint(5) NOT NULL DEFAULT '0' COMMENT '数据类型 1-贷款 2-其它',
  PRIMARY KEY (`id`),
  KEY `idx_report_id` (`report_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2372 DEFAULT CHARSET=utf8mb4 COMMENT='征信报告-信贷信息-贷款信息/其它业务';

CREATE TABLE `zx_report_loan_record_overdue` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `report_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '对应基本信息表的id',
  `creditCardAccountsTotal` int(10) NOT NULL DEFAULT '0' COMMENT '信用卡#账户数',
  `creditCardAccountsUnclosed` int(10) NOT NULL DEFAULT '0' COMMENT '信用卡#未结清/未销户账户数',
  `creditCardAccountsOverdue` int(10) NOT NULL DEFAULT '0' COMMENT '信用卡#发生过逾期的账户数',
  `creditCardAccountsOverdue90` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '信用卡#发生过90天以上逾期的账户数',
  `mortgageAccountsTotal` int(10) NOT NULL DEFAULT '0' COMMENT '贷款#购房#账户数',
  `mortgageAccountsUnclosed` int(10) NOT NULL DEFAULT '0' COMMENT '贷款#购房#未结清/未销户账户数',
  `mortgageAccountsOverdue` int(10) NOT NULL DEFAULT '0' COMMENT '贷款#购房#发生过逾期的账户数',
  `mortgageAccountsOverdue90` int(10) NOT NULL DEFAULT '0' COMMENT '贷款#购房#发生过90天以上逾期的账户数',
  `otherLoanAccountsTotal` int(10) NOT NULL DEFAULT '0' COMMENT '贷款#其他#账户数',
  `otherLoanAccountsUnclosed` int(10) NOT NULL DEFAULT '0' COMMENT '贷款#其他#未结清/未销户账户数',
  `otherLoanAccountsOverdue` int(10) NOT NULL DEFAULT '0' COMMENT '贷款#其他#发生过逾期的账户数',
  `otherLoanAccountsOverdue90` int(10) NOT NULL DEFAULT '0' COMMENT '贷款#其他#发生过90天以上逾期的账户数',
  `creditCardAccountsUnclosedAgents` int(10) NOT NULL DEFAULT '0' COMMENT '信用卡未结清账户所属机构数',
  `otherLoanAccountsUnclosedAgents` int(10) NOT NULL DEFAULT '0' COMMENT '其他贷款未结清账户所属机构数',
  `mortgageAccountsUnclosedAgents` int(10) NOT NULL DEFAULT '0' COMMENT '房贷未结清账户所属机构数',
  `otherAccountsUnclosedAgents` int(10) NOT NULL DEFAULT '0' COMMENT '其他账户未结清账户所属机构数',
  `creditTotalLimit` int(10) NOT NULL DEFAULT '0' COMMENT '信用卡总额度',
  `creditTotalLimitUsed` int(10) NOT NULL DEFAULT '0' COMMENT '信用卡总已使用额度',
  `otherAccountsTotal` int(10) NOT NULL DEFAULT '0' COMMENT '其他业务#账户数',
  `otherAccountsUnclosed` int(10) NOT NULL DEFAULT '0' COMMENT '其他业务#未结清其他账户数',
  `otherAccountsOverdue` int(10) NOT NULL DEFAULT '0' COMMENT '其他业务#发生过逾期的账户数',
  `otherAccountsOverdue90` int(10) NOT NULL DEFAULT '0' COMMENT '其他业务#发生过90天以上逾期的账户数',
  PRIMARY KEY (`id`),
  KEY `idx_report_id` (`report_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=92 DEFAULT CHARSET=utf8mb4 COMMENT='征信报告-信用卡贷款情况';

CREATE TABLE `zx_report_loan_record_repayment_info` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `report_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '对应基本信息表的id',
  `accountSign` varchar(2) NOT NULL DEFAULT '' COMMENT '账户标识 贷款时：1|发生过逾期、2|从未逾期\r\n其它业务：1|发生过逾期、2|从未逾期\r\n',
  `issueDate` varchar(10) NOT NULL DEFAULT '' COMMENT '发行日期',
  `managementOrganization` varchar(150) NOT NULL DEFAULT '' COMMENT '管理机构',
  `currency` varchar(2) NOT NULL DEFAULT '' COMMENT '货币 1-人民币 2-美元',
  `businessType` varchar(50) NOT NULL DEFAULT '' COMMENT '个人住房商业贷款、贷记卡、约定购回式证券交易业务、固定资产贷款',
  `lastDate` varchar(10) NOT NULL DEFAULT '' COMMENT '最后更新日期',
  `originalText` varchar(500) NOT NULL DEFAULT '' COMMENT '原文',
  `principalBorrower` varchar(100) NOT NULL DEFAULT '' COMMENT '主业务借款人',
  `documentType` varchar(20) NOT NULL DEFAULT '' COMMENT '主业务借款人证件类型',
  `documentNumber` varchar(30) NOT NULL DEFAULT '' COMMENT '主业务借款人证件号码',
  `responsibleType` varchar(30) NOT NULL DEFAULT '' COMMENT '担保人、保证人、共同借款人、应收账款债务人',
  `repaymentLiability` varchar(16) NOT NULL DEFAULT '' COMMENT '还款责任金额',
  `contractNumber` varchar(50) NOT NULL DEFAULT '' COMMENT '保证合同编号',
  PRIMARY KEY (`id`),
  KEY `idx_report_id` (`report_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=205 DEFAULT CHARSET=utf8mb4 COMMENT='征信报告-信贷信息-相关还款责任';

CREATE TABLE `zx_report_no_loan` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `report_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '对应基本信息表的id',
  `agentName` varchar(255) NOT NULL DEFAULT '' COMMENT '机构名称',
  `type` varchar(255) NOT NULL DEFAULT '' COMMENT '类型:固定电话后付费、移动电话后付费、自来水费',
  `recordDate` varchar(10) NOT NULL DEFAULT '' COMMENT '记录日期',
  `businessStartDate` varchar(10) NOT NULL DEFAULT '' COMMENT '业务开通日期',
  `status` varchar(2) NOT NULL DEFAULT '' COMMENT '状态 正常、欠费',
  `debt` varchar(20) NOT NULL DEFAULT '' COMMENT '债务',
  PRIMARY KEY (`id`),
  KEY `idx_report_id` (`report_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COMMENT='征信报告-非信贷交易记录';

CREATE TABLE `zx_report_public_civil` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `report_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '报告id',
  `court` varchar(255) NOT NULL DEFAULT '' COMMENT '立案法院',
  `caseNumber` varchar(30) NOT NULL DEFAULT '' COMMENT '案号',
  `caseReason` varchar(200) NOT NULL DEFAULT '' COMMENT '案由',
  `settlementMethod` varchar(20) NOT NULL DEFAULT '' COMMENT '结案方式',
  `filingDate` varchar(10) NOT NULL DEFAULT '' COMMENT '立案日期',
  `judgmentResult` varchar(500) NOT NULL DEFAULT '' COMMENT '判决/调解结果',
  `litigationObject` varchar(255) NOT NULL DEFAULT '' COMMENT '诉讼标的',
  `judgmentEffectiveDate` varchar(10) NOT NULL DEFAULT '' COMMENT '判决/调解生效日期',
  `litigationObjectAmount` varchar(255) NOT NULL DEFAULT '' COMMENT '诉讼标的金额',
  PRIMARY KEY (`id`),
  KEY `idx_report_id` (`report_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COMMENT='征信报告-公共记录-民事判决记录';

CREATE TABLE `zx_report_public_enforcement` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `report_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '报告id',
  `executionCourt` varchar(200) NOT NULL DEFAULT '' COMMENT '执行法院',
  `caseNumber` varchar(30) NOT NULL DEFAULT '' COMMENT '案号',
  `executionReason` varchar(300) NOT NULL DEFAULT '' COMMENT '执行案由',
  `settlementMethod` varchar(20) NOT NULL DEFAULT '' COMMENT '结案方式',
  `filingDate` varchar(10) NOT NULL DEFAULT '' COMMENT '立案日期',
  `caseStatus` varchar(20) NOT NULL DEFAULT '' COMMENT '案件状态',
  `executionObject` varchar(30) NOT NULL DEFAULT '' COMMENT '申请执行标的',
  `executedObject` varchar(30) NOT NULL DEFAULT '' COMMENT '已执行标的',
  `executionObjectAmount` varchar(16) NOT NULL DEFAULT '' COMMENT '申请执行标的金额',
  `executedObjectAmount` varchar(16) NOT NULL DEFAULT '' COMMENT '已执行标的金额',
  `settlementDate` varchar(10) NOT NULL DEFAULT '' COMMENT '结案日期',
  PRIMARY KEY (`id`),
  KEY `idx_report_id` (`report_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COMMENT='征信报告-公共记录-强制执行';

CREATE TABLE `zx_report_public_penalty` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `report_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '报告id',
  `punishmentAgency` varchar(200) NOT NULL DEFAULT '' COMMENT '处罚机构',
  `documentNumber` varchar(30) NOT NULL DEFAULT '' COMMENT '文书编号',
  `punishmentContent` varchar(100) NOT NULL DEFAULT '' COMMENT '处罚内容',
  `administrativeReviewResult` varchar(30) NOT NULL DEFAULT '' COMMENT '行政复议结果',
  `punishmentAmount` varchar(16) NOT NULL DEFAULT '' COMMENT '处罚金额',
  `effectiveDate` varchar(10) NOT NULL DEFAULT '' COMMENT '生效日期',
  `expirationDate` varchar(10) NOT NULL DEFAULT '' COMMENT '截止日期',
  PRIMARY KEY (`id`),
  KEY `idx_report_id` (`report_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COMMENT='征信报告-公共记录-行政处罚记录';

CREATE TABLE `zx_report_public_tax` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `report_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '报告id',
  `taxAuthority` varchar(255) NOT NULL DEFAULT '' COMMENT '主管税务机关',
  `taxStatDate` varchar(10) NOT NULL DEFAULT '' COMMENT '欠税统计日期',
  `taxAmount` varchar(20) NOT NULL DEFAULT '' COMMENT '税款金额',
  `taxpayerId` varchar(50) NOT NULL DEFAULT '' COMMENT '纳税人识别号',
  PRIMARY KEY (`id`),
  KEY `idx_report_id` (`report_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COMMENT='征信报告-公共记录-欠税信息';

CREATE TABLE `zx_report_query_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `report_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '报告id',
  `queryType` varchar(10) NOT NULL DEFAULT '' COMMENT '查询类型',
  `queryTime` varchar(10) NOT NULL DEFAULT '' COMMENT '查询日期',
  `queryAgency` varchar(255) NOT NULL DEFAULT '' COMMENT '查询机构',
  `queryReason` varchar(255) NOT NULL DEFAULT '' COMMENT '查询原因',
  PRIMARY KEY (`id`),
  KEY `idx_report_id` (`report_id`) USING BTREE,
  KEY `idx_reason` (`queryReason`,`queryTime`) USING BTREE,
  KEY `idx_type` (`queryType`,`queryTime`) USING BTREE,
  KEY `idx_agency_type` (`queryAgency`,`queryType`,`queryTime`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7291 DEFAULT CHARSET=utf8mb4 COMMENT='征信报告-查询记录';
SET FOREIGN_KEY_CHECKS = 1;

