/*
 Yudao Database Transfer Tool

 Source Server Type    : MySQL

 Target Server Type    : PostgreSQL

 Date: 2026-08-30 15:00:39
*/


-- ----------------------------
-- Table structure for dual
-- ----------------------------
DROP TABLE IF EXISTS dual;
CREATE TABLE dual
(
    id int2
);

COMMENT ON TABLE dual IS '数据库连接的表';

-- ----------------------------
-- Records of dual
-- ----------------------------
-- @formatter:off
INSERT INTO dual VALUES (1);
-- @formatter:on

-- ----------------------------
-- Table structure for member_address
-- ----------------------------
DROP TABLE IF EXISTS member_address;
CREATE TABLE member_address (
    id int8 NOT NULL,
  user_id int8 NOT NULL,
  name varchar(10) NOT NULL,
  mobile varchar(20) NOT NULL,
  area_id int8 NOT NULL,
  detail_address varchar(250) NOT NULL,
  default_status bool NOT NULL,
  creator varchar(64) NULL DEFAULT '',
  create_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updater varchar(64) NULL DEFAULT '',
  update_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  deleted boolean NOT NULL DEFAULT FALSE,
  tenant_id int8 NOT NULL DEFAULT 0
);

ALTER TABLE member_address ADD CONSTRAINT pk_member_address PRIMARY KEY (id);

CREATE INDEX idx_member_address_01 ON member_address (user_id);

COMMENT ON COLUMN member_address.id IS '收件地址编号';
COMMENT ON COLUMN member_address.user_id IS '用户编号';
COMMENT ON COLUMN member_address.name IS '收件人名称';
COMMENT ON COLUMN member_address.mobile IS '手机号';
COMMENT ON COLUMN member_address.area_id IS '地区编码';
COMMENT ON COLUMN member_address.detail_address IS '收件详细地址';
COMMENT ON COLUMN member_address.default_status IS '是否默认';
COMMENT ON COLUMN member_address.creator IS '创建者';
COMMENT ON COLUMN member_address.create_time IS '创建时间';
COMMENT ON COLUMN member_address.updater IS '更新者';
COMMENT ON COLUMN member_address.update_time IS '更新时间';
COMMENT ON COLUMN member_address.deleted IS '是否删除';
COMMENT ON COLUMN member_address.tenant_id IS '租户编号';
COMMENT ON TABLE member_address IS '用户收件地址';

-- ----------------------------
-- Records of member_address
-- ----------------------------
-- @formatter:off
BEGIN;
INSERT INTO member_address (id, user_id, name, mobile, area_id, detail_address, default_status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (21, 247, 'yunai', '15601691300', 140302, '疾电源码 233 号 666 室', '0', '1', '2022-08-01 22:46:35', '247', '2023-12-16 19:39:30', '0', 1), (23, 247, 'sagaris', '15601691300', 120103, '13232312444', '0', '247', '2023-06-26 19:47:40', '247', '2023-12-16 20:27:18', '0', 1), (24, 248, '芋头', '15601691234', 110101, '灌灌灌灌灌', '1', '248', '2023-10-06 10:08:24', '248', '2023-10-06 10:08:24', '0', 1), (25, 247, '测试1', '15601691300', 120101, '3213213444', '1', '247', '2023-12-16 19:39:30', '247', '2023-12-16 20:33:05', '0', 1), (28, 247, 'hhh', '15601691203', 230102, '32132132312', '0', '247', '2023-12-16 20:33:20', '247', '2024-01-20 17:23:52', '0', 1), (29, 283, '阿斗', '15601691388', 110101, '9999', '0', '283', '2024-01-17 14:41:55', '283', '2024-01-17 14:41:55', '0', 1), (30, 284, '阿巴', '15601691300', 110101, 'abc', '0', '284', '2024-01-17 15:22:42', '284', '2024-01-17 15:22:42', '0', 1), (31, 285, '阿巴阿巴', '15601692332', 130102, '3333', '1', '285', '2024-01-17 15:45:00', '285', '2024-01-17 15:45:00', '0', 1), (32, 293, '张三', '15601691388', 440105, '新港中路397号', '0', '293', '2024-07-30 23:10:00', '293', '2024-07-30 23:10:00', '0', 1), (33, 292, '阿猫', '15601691300', 110101, '222', '0', '292', '2024-08-10 11:37:22', '292', '2024-08-10 11:37:22', '0', 1), (34, 294, 'xxx', '15601691399', 110101, '321', '0', '294', '2024-08-15 00:23:14', '294', '2024-08-15 00:23:14', '0', 1), (35, 296, '1', '15601693123', 110101, '21', '0', '296', '2025-04-26 18:43:12', '296', '2025-04-26 18:43:12', '0', 1), (36, 286, '1', '15601691300', 110101, '312321', '0', '286', '2025-04-26 19:04:12', '286', '2025-04-26 19:04:12', '0', 1);
COMMIT;
-- @formatter:on

DROP SEQUENCE IF EXISTS member_address_seq;
CREATE SEQUENCE member_address_seq
    START 37;

-- ----------------------------
-- Table structure for member_config
-- ----------------------------
DROP TABLE IF EXISTS member_config;
CREATE TABLE member_config (
    id int8 NOT NULL,
  point_trade_deduct_enable bool NOT NULL,
  point_trade_deduct_unit_price int4 NOT NULL,
  point_trade_deduct_max_price int4 NULL DEFAULT NULL,
  point_trade_give_point int8 NULL DEFAULT NULL,
  creator varchar(64) NULL DEFAULT '',
  create_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updater varchar(64) NULL DEFAULT '',
  update_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  deleted boolean NOT NULL DEFAULT FALSE,
  tenant_id int8 NOT NULL DEFAULT 0
);

ALTER TABLE member_config ADD CONSTRAINT pk_member_config PRIMARY KEY (id);

COMMENT ON COLUMN member_config.id IS '自增主键';
COMMENT ON COLUMN member_config.point_trade_deduct_enable IS '是否开启积分抵扣';
COMMENT ON COLUMN member_config.point_trade_deduct_unit_price IS '积分抵扣(单位：分)';
COMMENT ON COLUMN member_config.point_trade_deduct_max_price IS '积分抵扣最大值';
COMMENT ON COLUMN member_config.point_trade_give_point IS '1 元赠送多少分';
COMMENT ON COLUMN member_config.creator IS '创建者';
COMMENT ON COLUMN member_config.create_time IS '创建时间';
COMMENT ON COLUMN member_config.updater IS '更新者';
COMMENT ON COLUMN member_config.update_time IS '更新时间';
COMMENT ON COLUMN member_config.deleted IS '是否删除';
COMMENT ON COLUMN member_config.tenant_id IS '租户编号';
COMMENT ON TABLE member_config IS '会员配置表';

-- ----------------------------
-- Records of member_config
-- ----------------------------
-- @formatter:off
BEGIN;
INSERT INTO member_config (id, point_trade_deduct_enable, point_trade_deduct_unit_price, point_trade_deduct_max_price, point_trade_give_point, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5, '1', 3200, 1, 3, '1', '2023-08-20 09:54:42', '1', '2025-10-07 09:33:33', '0', 1);
COMMIT;
-- @formatter:on

DROP SEQUENCE IF EXISTS member_config_seq;
CREATE SEQUENCE member_config_seq
    START 6;

-- ----------------------------
-- Table structure for member_experience_record
-- ----------------------------
DROP TABLE IF EXISTS member_experience_record;
CREATE TABLE member_experience_record (
    id int8 NOT NULL,
  user_id int8 NOT NULL DEFAULT 0,
  biz_id varchar(64) NOT NULL DEFAULT '',
  biz_type int2 NOT NULL DEFAULT 0,
  title varchar(30) NOT NULL DEFAULT '',
  description varchar(512) NOT NULL DEFAULT '',
  experience int4 NOT NULL DEFAULT 0,
  total_experience int4 NOT NULL DEFAULT 0,
  creator varchar(64) NULL DEFAULT '',
  create_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updater varchar(64) NULL DEFAULT '',
  update_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  deleted boolean NOT NULL DEFAULT FALSE,
  tenant_id int8 NOT NULL DEFAULT 0
);

ALTER TABLE member_experience_record ADD CONSTRAINT pk_member_experience_record PRIMARY KEY (id);

CREATE INDEX idx_member_experience_record_01 ON member_experience_record (user_id);
CREATE INDEX idx_member_experience_record_02 ON member_experience_record (user_id, biz_type);

COMMENT ON COLUMN member_experience_record.id IS '编号';
COMMENT ON COLUMN member_experience_record.user_id IS '用户编号';
COMMENT ON COLUMN member_experience_record.biz_id IS '业务编号';
COMMENT ON COLUMN member_experience_record.biz_type IS '业务类型';
COMMENT ON COLUMN member_experience_record.title IS '标题';
COMMENT ON COLUMN member_experience_record.description IS '描述';
COMMENT ON COLUMN member_experience_record.experience IS '经验';
COMMENT ON COLUMN member_experience_record.total_experience IS '变更后的经验';
COMMENT ON COLUMN member_experience_record.creator IS '创建者';
COMMENT ON COLUMN member_experience_record.create_time IS '创建时间';
COMMENT ON COLUMN member_experience_record.updater IS '更新者';
COMMENT ON COLUMN member_experience_record.update_time IS '更新时间';
COMMENT ON COLUMN member_experience_record.deleted IS '是否删除';
COMMENT ON COLUMN member_experience_record.tenant_id IS '租户编号';
COMMENT ON TABLE member_experience_record IS '会员经验记录';

-- ----------------------------
-- Records of member_experience_record
-- ----------------------------
-- @formatter:off
BEGIN;
INSERT INTO member_experience_record (id, user_id, biz_id, biz_type, title, description, experience, total_experience, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, 277, '0', 0, '管理员调整', '管理员调整获得100经验', 100, 100, '1', '2023-08-22 21:52:44', '1', '2023-12-29 00:46:11', '0', 1), (2, 247, '0', 0, '管理员调整', '管理员调整获得100经验', -50, 100, '1', '2023-08-22 21:52:44', '1', '2023-08-22 21:52:44', '0', 1), (3, 277, '78', 2, '下单奖励', '下单获得 27 经验', 27, 127, NULL, '2023-08-30 18:46:52', NULL, '2023-12-29 00:46:13', '0', 1), (4, 247, 'null', 3, '退单扣除', '退单获得 -6 经验', -6, 121, NULL, '2023-08-31 19:56:21', NULL, '2023-08-31 19:56:21', '0', 1), (5, 247, '80', 2, '下单奖励', '下单获得 699906 经验', 699906, 700027, NULL, '2023-08-31 23:43:29', NULL, '2023-08-31 23:43:29', '0', 1), (6, 247, '81', 2, '下单奖励', '下单获得 2799606 经验', 2799606, 3499633, NULL, '2023-08-31 23:46:17', NULL, '2023-08-31 23:46:17', '0', 1), (7, 247, '94', 2, '下单奖励', '下单获得 559920 经验', 559920, 4059553, NULL, '2023-09-30 22:07:42', NULL, '2023-09-30 22:07:42', '0', 1), (8, 247, '95', 2, '下单奖励', '下单获得 384945 经验', 384945, 4444498, NULL, '2023-10-01 21:36:13', NULL, '2023-10-01 21:36:13', '0', 1), (9, 247, '96', 2, '下单奖励', '下单获得 699900 经验', 699900, 5144398, NULL, '2023-10-02 09:40:21', NULL, '2023-10-02 09:40:21', '0', 1), (10, 247, '97', 2, '下单奖励', '下单获得 384945 经验', 384945, 5529343, NULL, '2023-10-02 10:21:12', NULL, '2023-10-02 10:21:12', '0', 1), (11, 277, '11', 3, '退单扣除', '退单获得 -699900 经验', -699900, 4829443, NULL, '2023-10-02 15:19:37', NULL, '2023-12-29 00:46:15', '0', 1), (12, 247, '98', 2, '下单奖励', '下单获得 384945 经验', 384945, 5214388, NULL, '2023-10-02 15:38:39', NULL, '2023-10-02 15:38:39', '0', 1), (13, 247, '102', 2, '下单奖励', '下单获得 201 经验', 201, 5214589, NULL, '2023-10-05 23:05:29', NULL, '2023-10-05 23:05:29', '0', 1), (14, 247, '107', 2, '下单奖励', '下单获得 201 经验', 201, 5214790, NULL, '2023-10-05 23:23:00', NULL, '2023-10-05 23:23:00', '0', 1), (15, 248, '108', 2, '下单奖励', '下单获得 275 经验', 275, 275, NULL, '2023-10-06 10:13:44', NULL, '2023-10-06 10:13:44', '0', 1), (16, 248, '118', 2, '下单奖励', '下单获得 203 经验', 203, 478, NULL, '2023-10-07 06:58:52', NULL, '2023-10-07 06:58:52', '0', 1), (17, 248, '119', 2, '下单奖励', '下单获得 700100 经验', 700100, 700578, NULL, '2023-10-10 23:02:36', NULL, '2023-10-10 23:02:36', '0', 1), (21, 248, '15', 3, '退单扣除', '退单获得 -700100 经验', -700100, 478, '1', '2023-10-10 23:11:19', '1', '2023-10-10 23:11:19', '0', 1), (22, 248, '119', 3, '退单扣除', '退单获得 -700100 经验', -700100, 0, '1', '2023-10-10 23:11:23', '1', '2023-10-10 23:11:23', '0', 1), (23, 248, '120', 2, '下单奖励', '下单获得 700100 经验', 700100, 700100, NULL, '2023-10-10 23:16:09', NULL, '2023-10-10 23:16:09', '0', 1), (24, 248, '16', 3, '退单扣除', '退单获得 -700100 经验', -700100, 0, '1', '2023-10-10 23:20:10', '1', '2023-10-10 23:20:10', '0', 1), (25, 248, '120', 3, '退单扣除', '退单获得 -700100 经验', -700100, 0, '1', '2023-10-10 23:20:16', '1', '2023-10-10 23:20:16', '0', 1), (26, 248, '121', 2, '下单奖励', '下单获得 700100 经验', 700100, 700100, NULL, '2023-10-10 23:23:30', NULL, '2023-10-10 23:23:30', '0', 1), (27, 248, '17', 3, '退单扣除', '退单获得 -700100 经验', -700100, 0, '1', '2023-10-10 23:23:50', '1', '2023-10-10 23:23:50', '0', 1), (28, 248, '121', 3, '退单扣除', '退单获得 -700100 经验', -700100, 0, '1', '2023-10-10 23:23:55', '1', '2023-10-10 23:23:55', '0', 1), (29, 248, '122', 2, '下单奖励', '下单获得 700100 经验', 700100, 700100, NULL, '2023-10-10 23:28:07', NULL, '2023-10-10 23:28:07', '0', 1), (30, 248, '18', 3, '退单扣除', '退单获得 -700100 经验', -700100, 0, '1', '2023-10-10 23:29:55', '1', '2023-10-10 23:29:55', '0', 1), (31, 248, '123', 2, '下单奖励', '下单获得 300 经验', 300, 300, NULL, '2023-10-10 23:44:45', NULL, '2023-10-10 23:44:45', '0', 1), (32, 248, '124', 2, '下单奖励', '下单获得 560120 经验', 560120, 560420, NULL, '2023-10-11 07:03:46', NULL, '2023-10-11 07:03:46', '0', 1), (33, 248, '19', 3, '退单扣除', '退单获得 -300 经验', -300, 560120, '1', '2023-10-11 07:04:28', '1', '2023-10-11 07:04:28', '0', 1), (34, 248, '125', 11, '下单奖励', '下单获得 700100 经验', 700100, 700100, NULL, '2023-10-11 07:33:29', NULL, '2023-10-11 07:33:29', '0', 1), (37, 248, '127', 11, '下单奖励', '下单获得 385145 经验', 385145, 385145, NULL, '2023-10-11 07:36:44', NULL, '2023-10-11 07:36:44', '0', 1), (40, 248, '120', 13, '下单奖励（单个取消）', '退款订单获得 -385145 经验', -385145, 0, '1', '2023-10-11 07:39:26', '1', '2023-10-11 07:39:26', '0', 1), (41, 248, '131', 11, '下单奖励', '下单获得 700100 经验', 700100, 700100, NULL, '2023-10-24 12:33:22', NULL, '2023-10-24 12:33:22', '0', 1), (42, 247, '136', 11, '下单奖励', '下单获得 255 经验', 255, 5215045, NULL, '2023-12-12 20:49:44', NULL, '2023-12-12 20:49:44', '0', 1), (43, 247, '137', 11, '下单奖励', '下单获得 385145 经验', 385145, 5600190, NULL, '2023-12-12 20:51:12', NULL, '2023-12-12 20:51:12', '0', 1), (44, 247, '139', 11, '下单奖励', '下单获得 206 经验', 206, 5600396, NULL, '2023-12-16 00:01:26', NULL, '2023-12-16 00:01:26', '0', 1), (45, 247, '142', 11, '下单奖励', '下单获得 100 经验', 100, 5600496, NULL, '2023-12-24 11:32:18', NULL, '2023-12-24 11:32:18', '0', 1), (46, 247, '143', 11, '下单奖励', '下单获得 101 经验', 101, 5600597, NULL, '2023-12-24 13:08:57', NULL, '2023-12-24 13:08:57', '0', 1), (47, 247, '151', 11, '下单奖励', '下单获得 385047 经验', 385047, 5985644, NULL, '2024-01-04 23:40:52', NULL, '2024-01-04 23:40:52', '0', 1), (48, 247, '152', 11, '下单奖励', '下单获得 700000 经验', 700000, 6685644, NULL, '2024-01-13 16:47:16', NULL, '2024-01-13 16:47:16', '0', 1), (49, 247, '153', 11, '下单奖励', '下单获得 103 经验', 103, 6685747, NULL, '2024-01-13 16:47:44', NULL, '2024-01-13 16:47:44', '0', 1), (50, 247, '154', 11, '下单奖励', '下单获得 103 经验', 103, 6685850, NULL, '2024-01-13 17:07:58', NULL, '2024-01-13 17:07:58', '0', 1), (51, 247, '155', 11, '下单奖励', '下单获得 300 经验', 300, 6686150, NULL, '2024-01-13 17:10:33', NULL, '2024-01-13 17:10:33', '0', 1), (52, 247, '156', 11, '下单奖励', '下单获得 300 经验', 300, 6686450, NULL, '2024-01-13 17:12:13', NULL, '2024-01-13 17:12:13', '0', 1), (53, 247, '157', 11, '下单奖励', '下单获得 300 经验', 300, 6686750, NULL, '2024-01-13 17:13:45', NULL, '2024-01-13 17:13:45', '0', 1), (54, 247, '158', 11, '下单奖励', '下单获得 300 经验', 300, 6687050, NULL, '2024-01-13 17:16:49', NULL, '2024-01-13 17:16:49', '0', 1), (55, 247, '159', 11, '下单奖励', '下单获得 300 经验', 300, 6687350, NULL, '2024-01-13 19:16:38', NULL, '2024-01-13 19:16:38', '0', 1), (56, 247, '160', 11, '下单奖励', '下单获得 200 经验', 200, 6687550, NULL, '2024-01-13 20:23:10', NULL, '2024-01-13 20:23:10', '0', 1), (57, 247, '161', 11, '下单奖励', '下单获得 386013 经验', 386013, 7073563, NULL, '2024-01-16 08:14:07', NULL, '2024-01-16 08:14:07', '0', 1), (58, 247, '155', 13, '下单奖励（单个退款）', '退款订单获得 -384945 经验', -384945, 6688618, '1', '2024-01-16 20:27:23', '1', '2024-01-16 20:27:23', '0', 1), (59, 283, '162', 11, '下单奖励', '下单获得 300 经验', 300, 300, NULL, '2024-01-17 14:42:00', NULL, '2024-01-17 14:42:00', '0', 1), (60, 284, '163', 11, '下单奖励', '下单获得 300 经验', 300, 300, NULL, '2024-01-17 15:24:09', NULL, '2024-01-17 15:24:09', '0', 1), (61, 285, '164', 11, '下单奖励', '下单获得 300 经验', 300, 300, NULL, '2024-01-17 15:45:36', NULL, '2024-01-17 15:45:36', '0', 1), (62, 247, '165', 11, '下单奖励', '下单获得 300 经验', 300, 6688918, NULL, '2024-01-17 19:35:34', NULL, '2024-01-17 19:35:34', '0', 1), (63, 247, '166', 11, '下单奖励', '下单获得 32300 经验', 32300, 6721218, NULL, '2024-01-19 22:15:45', NULL, '2024-01-19 22:15:45', '0', 1), (64, 247, '167', 11, '下单奖励', '下单获得 21440 经验', 21440, 6742658, NULL, '2024-01-19 23:34:59', NULL, '2024-01-19 23:34:59', '0', 1), (65, 247, '168', 11, '下单奖励', '下单获得 385045 经验', 385045, 7127703, NULL, '2024-03-01 17:48:19', NULL, '2024-03-01 17:48:19', '0', 1), (66, 293, '184', 11, '下单奖励', '下单获得 38900 经验', 38900, 38900, NULL, '2024-07-30 23:13:27', NULL, '2024-07-30 23:13:27', '0', 1), (67, 293, '186', 11, '下单奖励', '下单获得 29200 经验', 29200, 68100, NULL, '2024-07-30 23:20:38', NULL, '2024-07-30 23:20:38', '0', 1), (68, 293, '187', 11, '下单奖励', '下单获得 21440 经验', 21440, 89540, NULL, '2024-07-31 22:31:53', NULL, '2024-07-31 22:31:53', '0', 1), (69, 293, '188', 11, '下单奖励', '下单获得 21440 经验', 21440, 110980, NULL, '2024-07-31 22:34:11', NULL, '2024-07-31 22:34:11', '0', 1), (70, 293, '189', 11, '下单奖励', '下单获得 21440 经验', 21440, 132420, NULL, '2024-07-31 22:35:24', NULL, '2024-07-31 22:35:24', '0', 1), (71, 293, '190', 11, '下单奖励', '下单获得 21440 经验', 21440, 153860, NULL, '2024-07-31 23:09:41', NULL, '2024-07-31 23:09:41', '0', 1), (72, 293, '191', 11, '下单奖励', '下单获得 21440 经验', 21440, 175300, NULL, '2024-07-31 23:12:05', NULL, '2024-07-31 23:12:05', '0', 1), (73, 293, '192', 11, '下单奖励', '下单获得 21440 经验', 21440, 196740, NULL, '2024-07-31 23:14:03', NULL, '2024-07-31 23:14:03', '0', 1), (74, 293, '193', 11, '下单奖励', '下单获得 21440 经验', 21440, 218180, NULL, '2024-07-31 23:38:41', NULL, '2024-07-31 23:38:41', '0', 1), (75, 293, '194', 11, '下单奖励', '下单获得 21440 经验', 21440, 239620, NULL, '2024-07-31 23:45:44', NULL, '2024-07-31 23:45:44', '0', 1), (76, 293, '195', 11, '下单奖励', '下单获得 21440 经验', 21440, 261060, NULL, '2024-08-01 13:00:16', NULL, '2024-08-01 13:00:16', '0', 1), (77, 293, '196', 11, '下单奖励', '下单获得 21440 经验', 21440, 282500, NULL, '2024-08-01 22:55:26', NULL, '2024-08-01 22:55:26', '0', 1), (78, 247, '197', 11, '下单奖励', '下单获得 21340 经验', 21340, 7149043, NULL, '2024-08-07 21:43:22', NULL, '2024-08-07 21:43:22', '0', 1), (79, 247, '198', 11, '下单奖励', '下单获得 384945 经验', 384945, 7533988, NULL, '2024-08-07 22:59:51', NULL, '2024-08-07 22:59:51', '0', 1), (80, 292, '200', 11, '下单奖励', '下单获得 103 经验', 103, 103, NULL, '2024-08-10 11:37:28', NULL, '2024-08-10 11:37:28', '0', 1), (81, 294, '201', 11, '下单奖励', '下单获得 103 经验', 103, 103, NULL, '2024-08-15 00:23:21', NULL, '2024-08-15 00:23:21', '0', 1), (82, 247, '202', 11, '下单奖励', '下单获得 384445 经验', 384445, 7918433, NULL, '2024-09-07 08:52:24', NULL, '2024-09-07 08:52:24', '0', 1), (83, 247, '203', 11, '下单奖励', '下单获得 103 经验', 103, 7918536, NULL, '2024-09-07 13:24:33', NULL, '2024-09-07 13:24:33', '0', 1), (84, 247, '209', 11, '下单奖励', '下单获得 7300 经验', 7300, 7925836, NULL, '2024-09-23 13:44:18', NULL, '2024-09-23 13:44:18', '0', 1), (85, 247, '210', 11, '下单奖励', '下单获得 383445 经验', 383445, 8309281, NULL, '2024-09-24 08:48:29', NULL, '2024-09-24 08:48:29', '0', 1), (86, 247, '206', 11, '下单奖励', '下单获得 7300 经验', 7300, 8316581, NULL, '2024-09-24 09:01:27', NULL, '2024-09-24 09:01:27', '0', 1), (87, 247, '211', 11, '下单奖励', '下单获得 7300 经验', 7300, 8323881, NULL, '2024-09-24 09:45:28', NULL, '2024-09-24 09:45:28', '0', 1), (88, 247, '212', 11, '下单奖励', '下单获得 7300 经验', 7300, 8331181, '247', '2024-09-24 12:43:09', '247', '2024-09-24 12:43:09', '0', 1), (89, 247, '213', 11, '下单奖励', '下单获得 16210 经验', 16210, 8347391, NULL, '2024-09-24 12:44:04', NULL, '2024-09-24 12:44:04', '0', 1), (90, 247, '214', 11, '下单奖励', '下单获得 19840 经验', 19840, 8367231, NULL, '2024-09-30 09:08:44', NULL, '2024-09-30 09:08:44', '0', 1), (91, 247, '209', 13, '下单奖励（单个退款）', '退款订单获得 -19840 经验', -19840, 8347391, '1', '2024-09-30 09:09:39', '1', '2024-09-30 09:09:39', '0', 1), (92, 247, '221', 11, '下单奖励', '下单获得 200 经验', 200, 8347591, NULL, '2024-10-04 19:16:33', NULL, '2024-10-04 19:16:33', '0', 1), (93, 286, '223', 11, '下单奖励', '下单获得 500 经验', 500, 500, NULL, '2025-04-26 19:04:34', NULL, '2025-04-26 19:04:34', '0', 1), (94, 247, '225', 11, '下单奖励', '下单获得 3500 经验', 3500, 8351091, NULL, '2025-04-26 19:24:18', NULL, '2025-04-26 19:24:18', '0', 1), (95, 247, '220', 13, '下单奖励（单个退款）', '退款订单获得 -3500 经验', -3500, 8347591, '1', '2025-04-26 19:28:02', '1', '2025-04-26 19:28:02', '0', 1), (96, 247, '227', 11, '下单奖励', '下单获得 3500 经验', 3500, 8351091, NULL, '2025-04-28 00:00:34', NULL, '2025-04-28 00:00:34', '0', 1), (97, 247, '228', 11, '下单奖励', '下单获得 3500 经验', 3500, 8354591, NULL, '2025-04-28 00:00:49', NULL, '2025-04-28 00:00:49', '0', 1), (98, 247, '229', 11, '下单奖励', '下单获得 17300 经验', 17300, 8371891, NULL, '2025-04-28 12:52:53', NULL, '2025-04-28 12:52:53', '0', 1), (99, 247, '231', 11, '下单奖励', '下单获得 3500 经验', 3500, 8375391, NULL, '2025-04-28 22:45:58', NULL, '2025-04-28 22:45:58', '0', 1), (100, 247, '241', 11, '下单奖励', '下单获得 1 经验', 1, 8375392, NULL, '2025-05-05 21:03:55', NULL, '2025-05-05 21:03:55', '0', 1), (101, 247, '255', 11, '下单奖励', '下单获得 3500 经验', 3500, 8378892, NULL, '2025-05-05 23:33:48', NULL, '2025-05-05 23:33:48', '0', 1), (102, 247, '254', 11, '下单奖励', '下单获得 3500 经验', 3500, 8382392, NULL, '2025-05-06 12:58:42', NULL, '2025-05-06 12:58:42', '0', 1), (103, 247, '262', 11, '下单奖励', '下单获得 3500 经验', 3500, 8385892, NULL, '2025-05-08 23:29:06', NULL, '2025-05-08 23:29:06', '0', 1), (104, 247, '263', 11, '下单奖励', '下单获得 3500 经验', 3500, 8389392, NULL, '2025-05-10 13:52:07', NULL, '2025-05-10 13:52:07', '0', 1), (105, 247, '264', 11, '下单奖励', '下单获得 3500 经验', 3500, 8392892, NULL, '2025-05-10 13:53:45', NULL, '2025-05-10 13:53:45', '0', 1), (106, 247, '265', 11, '下单奖励', '下单获得 3500 经验', 3500, 8396392, NULL, '2025-05-10 16:09:43', NULL, '2025-05-10 16:09:43', '0', 1), (107, 247, '266', 11, '下单奖励', '下单获得 3500 经验', 3500, 8399892, NULL, '2025-05-10 16:16:47', NULL, '2025-05-10 16:16:47', '0', 1), (108, 247, '261', 13, '下单奖励（单个退款）', '退款订单获得 -3500 经验', -3500, 8396392, NULL, '2025-05-10 16:17:05', NULL, '2025-05-10 16:17:05', '0', 1), (109, 247, '268', 11, '下单奖励', '下单获得 3500 经验', 3500, 8399892, NULL, '2025-05-10 16:39:37', NULL, '2025-05-10 16:39:37', '0', 1), (110, 247, '263', 13, '下单奖励（单个退款）', '退款订单获得 -3500 经验', -3500, 8396392, NULL, '2025-05-10 16:40:28', NULL, '2025-05-10 16:40:28', '0', 1), (111, 247, '271', 11, '下单奖励', '下单获得 1 经验', 1, 8396393, NULL, '2025-05-11 08:51:15', NULL, '2025-05-11 08:51:15', '0', 1), (112, 247, '270', 11, '下单奖励', '下单获得 1 经验', 1, 8396394, NULL, '2025-05-11 09:16:44', NULL, '2025-05-11 09:16:44', '0', 1), (113, 247, '273', 11, '下单奖励', '下单获得 1 经验', 1, 8396395, NULL, '2025-05-11 16:27:27', NULL, '2025-05-11 16:27:27', '0', 1), (114, 247, '274', 11, '下单奖励', '下单获得 1 经验', 1, 8396396, NULL, '2025-05-11 16:35:33', NULL, '2025-05-11 16:35:33', '0', 1), (115, 247, '275', 11, '下单奖励', '下单获得 1 经验', 1, 8396397, NULL, '2025-05-11 17:04:02', NULL, '2025-05-11 17:04:02', '0', 1), (116, 247, '276', 11, '下单奖励', '下单获得 1 经验', 1, 8396398, NULL, '2025-05-11 17:37:57', NULL, '2025-05-11 17:37:57', '0', 1), (117, 247, '277', 11, '下单奖励', '下单获得 3500 经验', 3500, 8399898, NULL, '2025-07-27 19:10:20', NULL, '2025-07-27 19:10:20', '0', 1), (118, 247, '278', 11, '下单奖励', '下单获得 3500 经验', 3500, 8403398, '247', '2025-07-27 19:15:06', '247', '2025-07-27 19:15:06', '0', 1), (119, 297, '0', 0, '管理员调整', '管理员调整获得 100 经验', 100, 100, '1', '2025-10-07 14:24:02', '1', '2025-10-07 14:24:02', '0', 1), (120, 297, '0', 0, '管理员调整', '管理员调整获得 -100 经验', -100, 0, '1', '2025-10-07 14:24:10', '1', '2025-10-07 14:24:10', '0', 1), (121, 297, '0', 0, '管理员调整', '管理员调整获得 100 经验', 100, 100, '1', '2025-10-07 14:24:29', '1', '2025-10-07 14:24:29', '0', 1), (122, 297, '0', 0, '管理员调整', '管理员调整获得 -100 经验', -100, 0, '1', '2025-10-07 14:24:34', '1', '2025-10-07 14:24:34', '0', 1), (123, 297, '0', 0, '管理员调整', '管理员调整获得 100 经验', 100, 100, '1', '2025-10-07 20:09:31', '1', '2025-10-07 20:09:31', '0', 1), (124, 297, '0', 0, '管理员调整', '管理员调整获得 400 经验', 400, 500, '1', '2025-10-07 20:09:36', '1', '2025-10-07 20:09:36', '0', 1);
COMMIT;
-- @formatter:on

DROP SEQUENCE IF EXISTS member_experience_record_seq;
CREATE SEQUENCE member_experience_record_seq
    START 125;

-- ----------------------------
-- Table structure for member_group
-- ----------------------------
DROP TABLE IF EXISTS member_group;
CREATE TABLE member_group (
    id int8 NOT NULL,
  name varchar(30) NOT NULL DEFAULT '',
  status int2 NOT NULL DEFAULT 0,
  remark varchar(255) NOT NULL DEFAULT '',
  creator varchar(64) NULL DEFAULT '',
  create_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updater varchar(64) NULL DEFAULT '',
  update_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  deleted boolean NOT NULL DEFAULT FALSE,
  tenant_id int8 NOT NULL DEFAULT 0
);

ALTER TABLE member_group ADD CONSTRAINT pk_member_group PRIMARY KEY (id);

COMMENT ON COLUMN member_group.id IS '编号';
COMMENT ON COLUMN member_group.name IS '名称';
COMMENT ON COLUMN member_group.status IS '状态';
COMMENT ON COLUMN member_group.remark IS '备注';
COMMENT ON COLUMN member_group.creator IS '创建者';
COMMENT ON COLUMN member_group.create_time IS '创建时间';
COMMENT ON COLUMN member_group.updater IS '更新者';
COMMENT ON COLUMN member_group.update_time IS '更新时间';
COMMENT ON COLUMN member_group.deleted IS '是否删除';
COMMENT ON COLUMN member_group.tenant_id IS '租户编号';
COMMENT ON TABLE member_group IS '用户分组';

-- ----------------------------
-- Records of member_group
-- ----------------------------
-- @formatter:off
BEGIN;
INSERT INTO member_group (id, name, status, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, '哈哈哈', 0, '你猜2', '1', '2023-08-22 21:58:13', '1', '2025-10-07 09:38:24', '0', 1);
COMMIT;
-- @formatter:on

DROP SEQUENCE IF EXISTS member_group_seq;
CREATE SEQUENCE member_group_seq
    START 2;

-- ----------------------------
-- Table structure for member_level
-- ----------------------------
DROP TABLE IF EXISTS member_level;
CREATE TABLE member_level (
    id int8 NOT NULL,
  name varchar(30) NOT NULL DEFAULT '',
  level int4 NOT NULL DEFAULT 0,
  experience int4 NOT NULL DEFAULT 0,
  discount_percent int2 NOT NULL DEFAULT 100,
  icon varchar(255) NOT NULL DEFAULT '',
  background_url varchar(255) NOT NULL DEFAULT '',
  status int2 NOT NULL DEFAULT 0,
  creator varchar(64) NULL DEFAULT '',
  create_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updater varchar(64) NULL DEFAULT '',
  update_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  deleted boolean NOT NULL DEFAULT FALSE,
  tenant_id int8 NOT NULL DEFAULT 0
);

ALTER TABLE member_level ADD CONSTRAINT pk_member_level PRIMARY KEY (id);

COMMENT ON COLUMN member_level.id IS '编号';
COMMENT ON COLUMN member_level.name IS '等级名称';
COMMENT ON COLUMN member_level.level IS '等级';
COMMENT ON COLUMN member_level.experience IS '升级经验';
COMMENT ON COLUMN member_level.discount_percent IS '享受折扣';
COMMENT ON COLUMN member_level.icon IS '等级图标';
COMMENT ON COLUMN member_level.background_url IS '等级背景图';
COMMENT ON COLUMN member_level.status IS '状态';
COMMENT ON COLUMN member_level.creator IS '创建者';
COMMENT ON COLUMN member_level.create_time IS '创建时间';
COMMENT ON COLUMN member_level.updater IS '更新者';
COMMENT ON COLUMN member_level.update_time IS '更新时间';
COMMENT ON COLUMN member_level.deleted IS '是否删除';
COMMENT ON COLUMN member_level.tenant_id IS '租户编号';
COMMENT ON TABLE member_level IS '会员等级';

-- ----------------------------
-- Records of member_level
-- ----------------------------
-- @formatter:off
BEGIN;
INSERT INTO member_level (id, name, level, experience, discount_percent, icon, background_url, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, '青铜', 1, 100, 80, 'http://127.0.0.1:48080/admin-api/infra/file/4/get/59a1d52ebd38cc843fb5fafc30bce85f15d6ac22c8227dc3fe775d064f71ca6e.png', 'http://127.0.0.1:48080/admin-api/infra/file/4/get/179e45b487daad722fa8bccf382fa35a80caa0a6e6633ca4da961bfbefd9d68a.jpg', 0, '1', '2023-08-22 21:45:03', '1', '2023-08-22 21:45:12', '0', 1), (2, '白银', 2, 500, 75, 'http://127.0.0.1:48080/admin-api/infra/file/4/get/439a9e188bc2342d79803b2ff1a4872a98a9545a108013f9c0550b7fc604f3d2.png', 'http://test.yudao.iocoder.cn/20251007/blob_1752042302026_1759803216636.jpg', 0, '1', '2023-08-28 20:36:55', '1', '2025-10-07 10:13:38', '0', 1), (3, '黄金', 3, 50000, 55, 'http://test.yudao.iocoder.cn/20251007/blob_1752042302026_1759803764405.jpg', 'http://test.yudao.iocoder.cn/20251007/640 (1)_1759803768442.jpeg', 0, '1', '2023-08-28 20:37:05', '1', '2025-10-07 10:22:50', '0', 1);
COMMIT;
-- @formatter:on

DROP SEQUENCE IF EXISTS member_level_seq;
CREATE SEQUENCE member_level_seq
    START 4;

-- ----------------------------
-- Table structure for member_level_record
-- ----------------------------
DROP TABLE IF EXISTS member_level_record;
CREATE TABLE member_level_record (
    id int8 NOT NULL,
  user_id int8 NOT NULL DEFAULT 0,
  level_id int8 NOT NULL DEFAULT 0,
  level int4 NOT NULL DEFAULT 0,
  discount_percent int2 NOT NULL DEFAULT 100,
  experience int4 NOT NULL DEFAULT 0,
  user_experience int4 NOT NULL DEFAULT 0,
  remark varchar(255) NOT NULL DEFAULT '',
  description varchar(255) NOT NULL DEFAULT '',
  creator varchar(64) NULL DEFAULT '',
  create_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updater varchar(64) NULL DEFAULT '',
  update_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  deleted boolean NOT NULL DEFAULT FALSE,
  tenant_id int8 NOT NULL DEFAULT 0
);

ALTER TABLE member_level_record ADD CONSTRAINT pk_member_level_record PRIMARY KEY (id);

CREATE INDEX idx_member_level_record_01 ON member_level_record (user_id);

COMMENT ON COLUMN member_level_record.id IS '编号';
COMMENT ON COLUMN member_level_record.user_id IS '用户编号';
COMMENT ON COLUMN member_level_record.level_id IS '等级编号';
COMMENT ON COLUMN member_level_record.level IS '会员等级';
COMMENT ON COLUMN member_level_record.discount_percent IS '享受折扣';
COMMENT ON COLUMN member_level_record.experience IS '升级经验';
COMMENT ON COLUMN member_level_record.user_experience IS '会员此时的经验';
COMMENT ON COLUMN member_level_record.remark IS '备注';
COMMENT ON COLUMN member_level_record.description IS '描述';
COMMENT ON COLUMN member_level_record.creator IS '创建者';
COMMENT ON COLUMN member_level_record.create_time IS '创建时间';
COMMENT ON COLUMN member_level_record.updater IS '更新者';
COMMENT ON COLUMN member_level_record.update_time IS '更新时间';
COMMENT ON COLUMN member_level_record.deleted IS '是否删除';
COMMENT ON COLUMN member_level_record.tenant_id IS '租户编号';
COMMENT ON TABLE member_level_record IS '会员等级记录';

-- ----------------------------
-- Records of member_level_record
-- ----------------------------
-- @formatter:off
BEGIN;
INSERT INTO member_level_record (id, user_id, level_id, level, discount_percent, experience, user_experience, remark, description, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, 247, 1, 1, 80, 100, 100, '321321312', '管理员调整为：青铜', '1', '2023-08-22 21:52:44', '1', '2023-08-22 21:52:44', '0', 1), (2, 247, 1, 1, 80, 100, 121, '', '', NULL, '2023-08-31 19:56:21', NULL, '2023-08-31 19:56:21', '0', 1), (3, 247, 3, 3, 55, 50000, 700027, '', '', NULL, '2023-08-31 23:43:29', NULL, '2023-08-31 23:43:29', '0', 1), (4, 247, 3, 3, 55, 50000, 4059553, '', '', NULL, '2023-09-30 22:07:42', NULL, '2023-09-30 22:07:42', '0', 1), (5, 247, 3, 3, 55, 50000, 5144398, '', '', NULL, '2023-10-02 09:40:21', NULL, '2023-10-02 09:40:21', '0', 1), (6, 247, 3, 3, 55, 50000, 4829443, '', '', NULL, '2023-10-02 15:19:37', NULL, '2023-10-02 15:19:37', '0', 1), (7, 247, 3, 3, 55, 50000, 5214589, '', '', NULL, '2023-10-05 23:05:29', NULL, '2023-10-05 23:05:29', '0', 1), (8, 248, 1, 1, 80, 100, 275, '', '', NULL, '2023-10-06 10:13:44', NULL, '2023-10-06 10:13:44', '0', 1), (9, 248, 3, 3, 55, 50000, 700578, '', '', NULL, '2023-10-10 23:02:36', NULL, '2023-10-10 23:02:36', '0', 1), (13, 248, 1, 1, 80, 100, 478, '', '', '1', '2023-10-10 23:11:19', '1', '2023-10-10 23:11:19', '0', 1), (14, 248, 3, 3, 55, 50000, 700100, '', '', NULL, '2023-10-10 23:16:09', NULL, '2023-10-10 23:16:09', '0', 1), (15, 248, 3, 3, 55, 50000, 700100, '', '', NULL, '2023-10-10 23:23:30', NULL, '2023-10-10 23:23:30', '0', 1), (16, 248, 3, 3, 55, 50000, 700100, '', '', NULL, '2023-10-10 23:28:07', NULL, '2023-10-10 23:28:07', '0', 1), (17, 248, 1, 1, 80, 100, 300, '', '', NULL, '2023-10-10 23:44:45', NULL, '2023-10-10 23:44:45', '0', 1), (18, 248, 3, 3, 55, 50000, 560420, '', '', NULL, '2023-10-11 07:03:46', NULL, '2023-10-11 07:03:46', '0', 1), (19, 248, 3, 3, 55, 50000, 700100, '', '', NULL, '2023-10-11 07:33:29', NULL, '2023-10-11 07:33:29', '0', 1), (20, 248, 3, 3, 55, 50000, 700100, '', '', NULL, '2023-10-24 12:33:22', NULL, '2023-10-24 12:33:22', '0', 1), (21, 247, 3, 3, 55, 50000, 5215045, '', '', NULL, '2023-12-12 20:49:44', NULL, '2023-12-12 20:49:44', '0', 1), (22, 247, 3, 3, 55, 50000, 5600396, '', '', NULL, '2023-12-16 00:01:26', NULL, '2023-12-16 00:01:26', '0', 1), (23, 247, 3, 3, 55, 50000, 5600597, '', '', NULL, '2023-12-24 13:08:57', NULL, '2023-12-24 13:08:57', '0', 1), (24, 247, 3, 3, 55, 50000, 6685644, '', '', NULL, '2024-01-13 16:47:16', NULL, '2024-01-13 16:47:16', '0', 1), (25, 247, 3, 3, 55, 50000, 6685850, '', '', NULL, '2024-01-13 17:07:58', NULL, '2024-01-13 17:07:58', '0', 1), (26, 247, 3, 3, 55, 50000, 6686450, '', '', NULL, '2024-01-13 17:12:13', NULL, '2024-01-13 17:12:13', '0', 1), (27, 247, 3, 3, 55, 50000, 6687050, '', '', NULL, '2024-01-13 17:16:49', NULL, '2024-01-13 17:16:49', '0', 1), (28, 247, 3, 3, 55, 50000, 6687550, '', '', NULL, '2024-01-13 20:23:10', NULL, '2024-01-13 20:23:10', '0', 1), (29, 247, 3, 3, 55, 50000, 6688618, '', '', '1', '2024-01-16 20:27:23', '1', '2024-01-16 20:27:23', '0', 1), (30, 283, 1, 1, 80, 100, 300, '', '', NULL, '2024-01-17 14:42:00', NULL, '2024-01-17 14:42:00', '0', 1), (31, 284, 1, 1, 80, 100, 300, '', '', NULL, '2024-01-17 15:24:09', NULL, '2024-01-17 15:24:09', '0', 1), (32, 285, 1, 1, 80, 100, 300, '', '', NULL, '2024-01-17 15:45:36', NULL, '2024-01-17 15:45:36', '0', 1), (33, 247, 3, 3, 55, 50000, 6721218, '', '', NULL, '2024-01-19 22:15:45', NULL, '2024-01-19 22:15:45', '0', 1), (34, 293, 2, 2, 75, 500, 38900, '', '', NULL, '2024-07-30 23:13:27', NULL, '2024-07-30 23:13:27', '0', 1), (35, 293, 3, 3, 55, 50000, 68100, '', '', NULL, '2024-07-30 23:20:38', NULL, '2024-07-30 23:20:38', '0', 1), (36, 292, 1, 1, 80, 100, 103, '', '', NULL, '2024-08-10 11:37:28', NULL, '2024-08-10 11:37:28', '0', 1), (37, 294, 1, 1, 80, 100, 103, '', '', NULL, '2024-08-15 00:23:21', NULL, '2024-08-15 00:23:21', '0', 1), (38, 286, 2, 2, 75, 500, 500, '', '', NULL, '2025-04-26 19:04:34', NULL, '2025-04-26 19:04:34', '0', 1), (39, 297, 1, 1, 80, 100, 100, 'xxx', '管理员调整为：青铜', '1', '2025-10-07 14:24:02', '1', '2025-10-07 14:24:02', '0', 1), (40, 297, 0, 0, 100, -100, 0, 'null', '管理员取消了等级', '1', '2025-10-07 14:24:10', '1', '2025-10-07 14:24:10', '0', 1), (41, 297, 1, 1, 80, 100, 100, 'xxxx', '管理员调整为：青铜', '1', '2025-10-07 14:24:29', '1', '2025-10-07 14:24:29', '0', 1), (42, 297, 0, 0, 100, -100, 0, '111', '管理员取消了等级', '1', '2025-10-07 14:24:34', '1', '2025-10-07 14:24:34', '0', 1), (43, 297, 1, 1, 80, 100, 100, 'xxx', '管理员调整为：青铜', '1', '2025-10-07 20:09:31', '1', '2025-10-07 20:09:31', '0', 1), (44, 297, 2, 2, 75, 400, 500, '穷亲戚', '管理员调整为：白银', '1', '2025-10-07 20:09:36', '1', '2025-10-07 20:09:36', '0', 1);
COMMIT;
-- @formatter:on

DROP SEQUENCE IF EXISTS member_level_record_seq;
CREATE SEQUENCE member_level_record_seq
    START 45;

-- ----------------------------
-- Table structure for member_point_record
-- ----------------------------
DROP TABLE IF EXISTS member_point_record;
CREATE TABLE member_point_record (
    id int8 NOT NULL,
  user_id int8 NOT NULL,
  biz_id varchar(255) NOT NULL,
  biz_type int2 NOT NULL,
  title varchar(255) NOT NULL,
  description varchar(5000) NULL DEFAULT NULL,
  point int4 NOT NULL,
  total_point int4 NOT NULL,
  creator varchar(64) NULL DEFAULT '',
  create_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updater varchar(64) NULL DEFAULT '',
  update_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  deleted boolean NOT NULL DEFAULT FALSE,
  tenant_id int8 NOT NULL DEFAULT 0
);

ALTER TABLE member_point_record ADD CONSTRAINT pk_member_point_record PRIMARY KEY (id);

CREATE INDEX idx_member_point_record_01 ON member_point_record (user_id);

COMMENT ON COLUMN member_point_record.id IS '自增主键';
COMMENT ON COLUMN member_point_record.user_id IS '用户编号';
COMMENT ON COLUMN member_point_record.biz_id IS '业务编码';
COMMENT ON COLUMN member_point_record.biz_type IS '业务类型';
COMMENT ON COLUMN member_point_record.title IS '积分标题';
COMMENT ON COLUMN member_point_record.description IS '积分描述';
COMMENT ON COLUMN member_point_record.point IS '积分';
COMMENT ON COLUMN member_point_record.total_point IS '变动后的积分';
COMMENT ON COLUMN member_point_record.creator IS '创建者';
COMMENT ON COLUMN member_point_record.create_time IS '创建时间';
COMMENT ON COLUMN member_point_record.updater IS '更新者';
COMMENT ON COLUMN member_point_record.update_time IS '更新时间';
COMMENT ON COLUMN member_point_record.deleted IS '是否删除';
COMMENT ON COLUMN member_point_record.tenant_id IS '租户编号';
COMMENT ON TABLE member_point_record IS '用户积分记录';

-- ----------------------------
-- Records of member_point_record
-- ----------------------------
-- @formatter:off
BEGIN;
INSERT INTO member_point_record (id, user_id, biz_id, biz_type, title, description, point, total_point, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, 247, '1', 1, '12', NULL, 33, 12, '', '2023-07-02 14:50:23', '', '2023-08-20 11:03:01', '0', 1), (2, 247, '12', 1, '123', NULL, 22, 130, '', '2023-07-02 14:50:23', '', '2023-08-20 11:03:00', '0', 1), (3, 247, '12', 1, '12', NULL, -12, 12, '', '2023-07-02 14:50:55', '', '2023-08-21 14:19:29', '0', 1), (4, 247, '78', 10, '订单消费', '下单获得 81 积分', 81, 91, NULL, '2023-08-30 18:46:52', NULL, '2023-08-30 18:46:52', '0', 1), (5, 247, 'null', 11, '订单取消', '退单获得 -18 积分', -18, 73, NULL, '2023-08-31 19:56:21', NULL, '2023-08-31 19:56:21', '0', 1), (6, 247, '80', 10, '订单消费', '下单获得 2099718 积分', 2099718, 2099791, NULL, '2023-08-31 23:43:29', NULL, '2023-08-31 23:43:29', '0', 1), (7, 247, '81', 10, '订单消费', '下单获得 8398818 积分', 8398818, 10498609, NULL, '2023-08-31 23:46:17', NULL, '2023-08-31 23:46:17', '0', 1), (8, 247, '85', 12, '订单使用', '下单使用 -30 积分', -30, 10498579, '247', '2023-09-20 17:11:36', '247', '2023-09-20 17:11:36', '0', 1), (9, 247, '86', 12, '订单使用', '下单使用 -30 积分', -30, 10498549, '247', '2023-09-20 19:32:59', '247', '2023-09-20 19:32:59', '0', 1), (10, 247, '87', 12, '订单使用', '下单使用 -30 积分', -30, 10498519, '247', '2023-09-20 23:11:21', '247', '2023-09-20 23:11:21', '0', 1), (11, 247, '88', 12, '订单使用', '下单使用 -30 积分', -30, 10498489, '247', '2023-09-20 23:20:21', '247', '2023-09-20 23:20:21', '0', 1), (12, 247, '89', 12, '订单使用', '下单使用 -30 积分', -30, 10498459, '247', '2023-09-23 23:51:40', '247', '2023-09-23 23:51:40', '0', 1), (13, 247, '90', 12, '订单使用', '下单使用 -30 积分', -30, 10498429, '247', '2023-09-23 23:52:34', '247', '2023-09-23 23:52:34', '0', 1), (14, 247, '91', 12, '订单使用', '下单使用 -30 积分', -30, 10498399, '247', '2023-09-23 23:54:18', '247', '2023-09-23 23:54:18', '0', 1), (15, 247, '92', 12, '订单使用', '下单使用 -30 积分', -30, 10498369, '247', '2023-09-23 23:55:33', '247', '2023-09-23 23:55:33', '0', 1), (16, 247, '93', 12, '订单使用', '下单使用 -30 积分', -30, 10498339, '247', '2023-09-23 23:56:53', '247', '2023-09-23 23:56:53', '0', 1), (17, 247, '85', 11, '订单取消', '订单取消，退还 10 积分', 10, 10498349, NULL, '2023-09-25 23:54:47', NULL, '2023-09-25 23:54:47', '0', 1), (18, 247, '86', 11, '订单取消', '订单取消，退还 10 积分', 10, 10498359, NULL, '2023-09-25 23:54:48', NULL, '2023-09-25 23:54:48', '0', 1), (19, 247, '87', 11, '订单取消', '订单取消，退还 10 积分', 10, 10498369, NULL, '2023-09-25 23:54:48', NULL, '2023-09-25 23:54:48', '0', 1), (20, 247, '88', 11, '订单取消', '订单取消，退还 10 积分', 10, 10498379, NULL, '2023-09-25 23:54:48', NULL, '2023-09-25 23:54:48', '0', 1), (21, 247, '89', 11, '订单取消', '订单取消，退还 10 积分', 10, 10498389, NULL, '2023-09-25 23:54:48', NULL, '2023-09-25 23:54:48', '0', 1), (22, 247, '90', 11, '订单取消', '订单取消，退还 10 积分', 10, 10498399, NULL, '2023-09-25 23:54:48', NULL, '2023-09-25 23:54:48', '0', 1), (23, 247, '91', 11, '订单取消', '订单取消，退还 10 积分', 10, 10498409, NULL, '2023-09-25 23:54:48', NULL, '2023-09-25 23:54:48', '0', 1), (24, 247, '92', 11, '订单取消', '订单取消，退还 10 积分', 10, 10498419, NULL, '2023-09-25 23:54:48', NULL, '2023-09-25 23:54:48', '0', 1), (25, 247, '93', 11, '订单取消', '订单取消，退还 10 积分', 10, 10498429, NULL, '2023-09-25 23:54:48', NULL, '2023-09-25 23:54:48', '0', 1), (26, 247, '94', 10, '订单奖励', '下单获得 16797 积分', 16797, 10515226, NULL, '2023-09-30 22:07:42', NULL, '2023-09-30 22:07:42', '0', 1), (27, 247, '95', 10, '订单奖励', '下单获得 11548 积分', 11548, 10526774, NULL, '2023-10-01 21:36:13', NULL, '2023-10-01 21:36:13', '0', 1), (28, 247, '1', 2, '管理员修改', '管理员修改 112 积分', 112, 10526886, '1', '2023-10-01 22:44:05', '1', '2023-10-01 22:44:05', '0', 1), (29, 247, '96', 10, '订单奖励', '下单获得 20997 积分', 20997, 10547883, NULL, '2023-10-02 09:40:20', NULL, '2023-10-02 09:40:20', '0', 1), (30, 247, '97', 10, '订单奖励', '下单获得 11548 积分', 11548, 10559431, NULL, '2023-10-02 10:21:12', NULL, '2023-10-02 10:21:12', '0', 1), (31, 247, '98', 10, '订单奖励', '下单获得 11548 积分', 11548, 10570979, NULL, '2023-10-02 15:38:39', NULL, '2023-10-02 15:38:39', '0', 1), (32, 247, '102', 10, '订单奖励', '下单获得 6 积分', 6, 10570985, NULL, '2023-10-05 23:05:29', NULL, '2023-10-05 23:05:29', '0', 1), (33, 247, '107', 10, '订单奖励', '下单获得 6 积分', 6, 10570991, NULL, '2023-10-05 23:23:00', NULL, '2023-10-05 23:23:00', '0', 1), (34, 248, '108', 10, '订单奖励', '下单获得 8 积分', 8, 8, NULL, '2023-10-06 10:13:44', NULL, '2023-10-06 10:13:44', '0', 1), (35, 248, '118', 10, '订单奖励', '下单获得 6 积分', 6, 14, NULL, '2023-10-07 06:58:51', NULL, '2023-10-07 06:58:51', '0', 1), (36, 248, '119', 10, '订单奖励', '下单获得 21003 积分', 21003, 21017, NULL, '2023-10-10 23:02:35', NULL, '2023-10-10 23:02:35', '0', 1), (40, 248, '15', 14, '订单退款', '订单退款，扣除赠送的 -21003 积分', -21003, 2080697, '1', '2023-10-10 23:11:19', '1', '2023-10-10 23:11:19', '0', 1), (41, 248, '119', 11, '订单取消', '订单取消，退还 -21003 积分', -21003, 2059694, '1', '2023-10-10 23:11:23', '1', '2023-10-10 23:11:23', '0', 1), (42, 248, '120', 10, '订单奖励', '下单获得 21003 积分', 21003, 2080697, NULL, '2023-10-10 23:16:09', NULL, '2023-10-10 23:16:09', '0', 1), (43, 248, '16', 14, '订单退款', '订单退款，扣除赠送的 -21003 积分', -21003, 2059694, '1', '2023-10-10 23:20:10', '1', '2023-10-10 23:20:10', '0', 1), (44, 248, '120', 11, '订单取消', '订单取消，退还 -21003 积分', -21003, 2038691, '1', '2023-10-10 23:20:16', '1', '2023-10-10 23:20:16', '0', 1), (45, 248, '121', 10, '订单奖励', '下单获得 21003 积分', 21003, 2059694, NULL, '2023-10-10 23:23:30', NULL, '2023-10-10 23:23:30', '0', 1), (46, 248, '17', 14, '订单退款', '订单退款，扣除赠送的 -21003 积分', -21003, 2038691, '1', '2023-10-10 23:23:50', '1', '2023-10-10 23:23:50', '0', 1), (47, 248, '121', 11, '订单取消', '订单取消，退还 -21003 积分', -21003, 2017688, '1', '2023-10-10 23:23:55', '1', '2023-10-10 23:23:55', '0', 1), (48, 248, '122', 10, '订单奖励', '下单获得 21003 积分', 21003, 2038691, NULL, '2023-10-10 23:28:07', NULL, '2023-10-10 23:28:07', '0', 1), (49, 248, '18', 14, '订单退款', '订单退款，扣除赠送的 -21003 积分', -21003, 2017688, '1', '2023-10-10 23:29:55', '1', '2023-10-10 23:29:55', '0', 1), (50, 248, '123', 10, '订单奖励', '下单获得 9 积分', 9, 2017697, NULL, '2023-10-10 23:44:45', NULL, '2023-10-10 23:44:45', '0', 1), (51, 248, '124', 10, '订单奖励', '下单获得 16803 积分', 16803, 2034500, NULL, '2023-10-11 07:03:46', NULL, '2023-10-11 07:03:46', '0', 1), (52, 248, '19', 14, '订单退款', '订单退款，扣除赠送的 -9 积分', -9, 2034491, '1', '2023-10-11 07:04:28', '1', '2023-10-11 07:04:28', '0', 1), (53, 248, '125', 21, '订单积分奖励', '下单获得 21003 积分', 21003, 21003, NULL, '2023-10-11 07:33:29', NULL, '2023-10-11 07:33:29', '0', 1), (56, 248, '127', 21, '订单积分奖励', '下单获得 11554 积分', 11554, 11554, NULL, '2023-10-11 07:36:44', NULL, '2023-10-11 07:36:44', '0', 1), (59, 248, '120', 23, '订单积分奖励（单个退款）', '订单退款，扣除赠送的 -11554 积分', -11554, 0, '1', '2023-10-11 07:39:26', '1', '2023-10-11 07:39:26', '0', 1), (60, 248, '131', 21, '订单积分奖励', '下单获得 21003 积分', 21003, 21003, NULL, '2023-10-24 12:33:22', NULL, '2023-10-24 12:33:22', '0', 1), (61, 247, '136', 21, '订单积分奖励', '下单获得 7 积分', 7, 10570998, NULL, '2023-12-12 20:49:44', NULL, '2023-12-12 20:49:44', '0', 1), (62, 247, '137', 21, '订单积分奖励', '下单获得 11554 积分', 11554, 10582552, NULL, '2023-12-12 20:51:12', NULL, '2023-12-12 20:51:12', '0', 1), (63, 247, '139', 21, '订单积分奖励', '下单获得 6 积分', 6, 10582558, NULL, '2023-12-16 00:01:26', NULL, '2023-12-16 00:01:26', '0', 1), (64, 247, '142', 21, '订单积分奖励', '下单获得 3 积分', 3, 10582561, NULL, '2023-12-24 11:32:18', NULL, '2023-12-24 11:32:18', '0', 1), (65, 247, '143', 21, '订单积分奖励', '下单获得 3 积分', 3, 10582564, NULL, '2023-12-24 13:08:57', NULL, '2023-12-24 13:08:57', '0', 1), (66, 247, '5', 1, '签到', '签到获得 10 积分', 10, 10582574, '247', '2023-12-27 23:56:31', '247', '2023-12-27 23:56:31', '0', 1), (67, 247, '6', 1, '签到', '签到获得 3 积分', 3, 10582577, '247', '2023-12-28 00:07:31', '247', '2023-12-28 00:07:31', '0', 1), (68, 247, '7', 1, '签到', '签到获得 10 积分', 10, 121, '247', '2024-01-04 13:02:21', '247', '2024-01-04 13:02:21', '0', 1), (69, 247, '8', 1, '签到', '签到获得 3 积分', 3, 124, '247', '2024-01-04 13:03:21', '247', '2024-01-04 13:03:21', '0', 1), (70, 247, '9', 1, '签到', '签到获得 3 积分', 3, 127, '247', '2024-01-04 13:03:32', '247', '2024-01-04 13:03:32', '0', 1), (71, 247, '10', 1, '签到', '签到获得 3 积分', 3, 130, '247', '2024-01-04 13:03:45', '247', '2024-01-04 13:03:45', '0', 1), (72, 247, '11', 1, '签到', '签到获得 5 积分', 5, 135, '247', '2024-01-04 13:04:11', '247', '2024-01-04 13:04:11', '0', 1), (73, 247, '151', 21, '订单积分奖励', '下单获得 11551 积分', 11551, 11686, NULL, '2024-01-04 23:40:52', NULL, '2024-01-04 23:40:52', '0', 1), (74, 247, '152', 21, '订单积分奖励', '下单获得 21000 积分', 21000, 32686, NULL, '2024-01-13 16:47:16', NULL, '2024-01-13 16:47:16', '0', 1), (75, 247, '153', 21, '订单积分奖励', '下单获得 3 积分', 3, 32689, NULL, '2024-01-13 16:47:44', NULL, '2024-01-13 16:47:44', '0', 1), (76, 247, '154', 21, '订单积分奖励', '下单获得 3 积分', 3, 32692, NULL, '2024-01-13 17:07:58', NULL, '2024-01-13 17:07:58', '0', 1), (77, 247, '155', 21, '订单积分奖励', '下单获得 9 积分', 9, 32701, NULL, '2024-01-13 17:10:33', NULL, '2024-01-13 17:10:33', '0', 1), (78, 247, '156', 21, '订单积分奖励', '下单获得 9 积分', 9, 32710, NULL, '2024-01-13 17:12:13', NULL, '2024-01-13 17:12:13', '0', 1), (79, 247, '157', 21, '订单积分奖励', '下单获得 9 积分', 9, 32719, NULL, '2024-01-13 17:13:45', NULL, '2024-01-13 17:13:45', '0', 1), (80, 247, '158', 21, '订单积分奖励', '下单获得 9 积分', 9, 32728, NULL, '2024-01-13 17:16:49', NULL, '2024-01-13 17:16:49', '0', 1), (81, 247, '159', 21, '订单积分奖励', '下单获得 9 积分', 9, 32737, NULL, '2024-01-13 19:16:38', NULL, '2024-01-13 19:16:38', '0', 1), (82, 247, '160', 21, '订单积分奖励', '下单获得 6 积分', 6, 32743, NULL, '2024-01-13 20:23:10', NULL, '2024-01-13 20:23:10', '0', 1), (83, 247, '161', 21, '订单积分奖励', '下单获得 11580 积分', 11580, 44323, NULL, '2024-01-16 08:14:07', NULL, '2024-01-16 08:14:07', '0', 1), (84, 247, '155', 23, '订单积分奖励（单个退款）', '订单退款，扣除赠送的 -11547 积分', -11547, 32776, '1', '2024-01-16 20:27:23', '1', '2024-01-16 20:27:23', '0', 1), (85, 283, '162', 21, '订单积分奖励', '下单获得 9 积分', 9, 9, NULL, '2024-01-17 14:42:00', NULL, '2024-01-17 14:42:00', '0', 1), (86, 284, '163', 21, '订单积分奖励', '下单获得 9 积分', 9, 9, NULL, '2024-01-17 15:24:09', NULL, '2024-01-17 15:24:09', '0', 1), (87, 285, '164', 21, '订单积分奖励', '下单获得 9 积分', 9, 9, NULL, '2024-01-17 15:45:36', NULL, '2024-01-17 15:45:36', '0', 1), (88, 247, '165', 21, '订单积分奖励', '下单获得 9 积分', 9, 32785, NULL, '2024-01-17 19:35:34', NULL, '2024-01-17 19:35:34', '0', 1), (89, 247, '12', 1, '签到', '签到获得 10 积分', 10, 32795, '247', '2024-01-18 22:52:27', '247', '2024-01-18 22:52:27', '0', 1), (90, 247, '166', 21, '订单积分奖励', '下单获得 969 积分', 969, 33764, NULL, '2024-01-19 22:15:45', NULL, '2024-01-19 22:15:45', '0', 1), (91, 247, '167', 21, '订单积分奖励', '下单获得 643 积分', 643, 34407, NULL, '2024-01-19 23:34:59', NULL, '2024-01-19 23:34:59', '0', 1), (92, 247, '13', 1, '签到', '签到获得 10 积分', 10, 34417, '247', '2024-01-20 17:03:35', '247', '2024-01-20 17:03:35', '0', 1), (93, 247, '168', 21, '订单积分奖励', '下单获得 11551 积分', 11551, 45968, NULL, '2024-03-01 17:48:19', NULL, '2024-03-01 17:48:19', '0', 1), (94, 293, '184', 21, '订单积分奖励', '下单获得 1167 积分', 1167, 1167, NULL, '2024-07-30 23:13:27', NULL, '2024-07-30 23:13:27', '0', 1), (95, 293, '186', 21, '订单积分奖励', '下单获得 876 积分', 876, 2043, NULL, '2024-07-30 23:20:38', NULL, '2024-07-30 23:20:38', '0', 1), (96, 293, '187', 21, '订单积分奖励', '下单获得 643 积分', 643, 2686, NULL, '2024-07-31 22:31:53', NULL, '2024-07-31 22:31:53', '0', 1), (97, 293, '188', 21, '订单积分奖励', '下单获得 643 积分', 643, 3329, NULL, '2024-07-31 22:34:11', NULL, '2024-07-31 22:34:11', '0', 1), (98, 293, '189', 21, '订单积分奖励', '下单获得 643 积分', 643, 3972, NULL, '2024-07-31 22:35:24', NULL, '2024-07-31 22:35:24', '0', 1), (99, 293, '190', 21, '订单积分奖励', '下单获得 643 积分', 643, 4615, NULL, '2024-07-31 23:09:41', NULL, '2024-07-31 23:09:41', '0', 1), (100, 293, '191', 21, '订单积分奖励', '下单获得 643 积分', 643, 5258, NULL, '2024-07-31 23:12:05', NULL, '2024-07-31 23:12:05', '0', 1), (101, 293, '192', 21, '订单积分奖励', '下单获得 643 积分', 643, 5901, NULL, '2024-07-31 23:14:03', NULL, '2024-07-31 23:14:03', '0', 1), (102, 293, '193', 21, '订单积分奖励', '下单获得 643 积分', 643, 6544, NULL, '2024-07-31 23:38:41', NULL, '2024-07-31 23:38:41', '0', 1), (103, 293, '194', 21, '订单积分奖励', '下单获得 643 积分', 643, 7187, NULL, '2024-07-31 23:45:44', NULL, '2024-07-31 23:45:44', '0', 1), (104, 293, '195', 21, '订单积分奖励', '下单获得 643 积分', 643, 7830, NULL, '2024-08-01 13:00:16', NULL, '2024-08-01 13:00:16', '0', 1), (105, 293, '196', 21, '订单积分奖励', '下单获得 643 积分', 643, 8473, NULL, '2024-08-01 22:55:26', NULL, '2024-08-01 22:55:26', '0', 1), (106, 247, '197', 21, '订单积分奖励', '下单获得 640 积分', 640, 46608, NULL, '2024-08-07 21:43:22', NULL, '2024-08-07 21:43:22', '0', 1), (107, 247, '198', 21, '订单积分奖励', '下单获得 11548 积分', 11548, 58156, NULL, '2024-08-07 22:59:51', NULL, '2024-08-07 22:59:51', '0', 1), (108, 292, '200', 21, '订单积分奖励', '下单获得 3 积分', 3, 3, NULL, '2024-08-10 11:37:28', NULL, '2024-08-10 11:37:28', '0', 1), (109, 294, '201', 21, '订单积分奖励', '下单获得 3 积分', 3, 3, NULL, '2024-08-15 00:23:21', NULL, '2024-08-15 00:23:21', '0', 1), (110, 247, '202', 21, '订单积分奖励', '下单获得 11535 积分', 11535, 69691, NULL, '2024-09-07 08:52:24', NULL, '2024-09-07 08:52:24', '0', 1), (111, 247, '203', 21, '订单积分奖励', '下单获得 3 积分', 3, 69694, NULL, '2024-09-07 13:24:33', NULL, '2024-09-07 13:24:33', '0', 1), (112, 247, '209', 21, '订单积分奖励', '下单获得 249 积分', 249, 69943, NULL, '2024-09-23 13:44:18', NULL, '2024-09-23 13:44:18', '0', 1), (113, 247, '210', 21, '订单积分奖励', '下单获得 11533 积分', 11533, 81476, NULL, '2024-09-24 08:48:29', NULL, '2024-09-24 08:48:29', '0', 1), (114, 247, '206', 21, '订单积分奖励', '下单获得 249 积分', 249, 81725, NULL, '2024-09-24 09:01:27', NULL, '2024-09-24 09:01:27', '0', 1), (115, 247, '211', 21, '订单积分奖励', '下单获得 249 积分', 249, 81974, NULL, '2024-09-24 09:45:28', NULL, '2024-09-24 09:45:28', '0', 1), (116, 247, '212', 21, '订单积分奖励', '下单获得 249 积分', 249, 82223, '247', '2024-09-24 12:43:09', '247', '2024-09-24 12:43:09', '0', 1), (117, 247, '213', 21, '订单积分奖励', '下单获得 516 积分', 516, 82739, NULL, '2024-09-24 12:44:04', NULL, '2024-09-24 12:44:04', '0', 1), (118, 247, '214', 21, '订单积分奖励', '下单获得 625 积分', 625, 83364, NULL, '2024-09-30 09:08:44', NULL, '2024-09-30 09:08:44', '0', 1), (119, 247, '209', 23, '订单积分奖励（单个退款）', '订单退款，扣除赠送的 -625 积分', -625, 82739, '1', '2024-09-30 09:09:39', '1', '2024-09-30 09:09:39', '0', 1), (121, 247, '216', 11, '订单积分抵扣', '下单使用 -3 积分', -3, 82736, '247', '2024-10-04 19:12:24', '247', '2024-10-04 19:12:24', '0', 1), (122, 247, '217', 11, '订单积分抵扣', '下单使用 -3 积分', -3, 82733, '247', '2024-10-04 19:14:19', '247', '2024-10-04 19:14:19', '0', 1), (123, 247, '218', 11, '订单积分抵扣', '下单使用 -3 积分', -3, 82730, '247', '2024-10-04 19:14:50', '247', '2024-10-04 19:14:50', '0', 1), (124, 247, '219', 11, '订单积分抵扣', '下单使用 -3 积分', -3, 82727, '247', '2024-10-04 19:15:28', '247', '2024-10-04 19:15:28', '0', 1), (125, 247, '220', 11, '订单积分抵扣', '下单使用 -3 积分', -3, 82724, '247', '2024-10-04 19:16:00', '247', '2024-10-04 19:16:00', '0', 1), (126, 247, '221', 11, '订单积分抵扣', '下单使用 -4 积分', -4, 82720, '247', '2024-10-04 19:16:31', '247', '2024-10-04 19:16:31', '0', 1), (127, 247, '221', 21, '订单积分奖励', '下单获得 6 积分', 6, 82726, NULL, '2024-10-04 19:16:33', NULL, '2024-10-04 19:16:33', '0', 1), (128, 247, '14', 1, '签到', '签到获得 10 积分', 10, 82736, '247', '2024-10-27 18:17:23', '247', '2024-10-27 18:17:23', '0', 1), (129, 286, '223', 21, '订单积分奖励', '下单获得 15 积分', 15, 15, NULL, '2025-04-26 19:04:34', NULL, '2025-04-26 19:04:34', '0', 1), (130, 247, '225', 21, '订单积分奖励', '下单获得 135 积分', 135, 82871, NULL, '2025-04-26 19:24:18', NULL, '2025-04-26 19:24:18', '0', 1), (131, 247, '220', 23, '订单积分奖励（单个退款）', '订单退款，扣除赠送的 -135 积分', -135, 82736, '1', '2025-04-26 19:28:02', '1', '2025-04-26 19:28:02', '0', 1), (132, 247, '227', 21, '订单积分奖励', '下单获得 135 积分', 135, 82871, NULL, '2025-04-28 00:00:34', NULL, '2025-04-28 00:00:34', '0', 1), (133, 247, '228', 21, '订单积分奖励', '下单获得 135 积分', 135, 83006, NULL, '2025-04-28 00:00:49', NULL, '2025-04-28 00:00:49', '0', 1), (134, 247, '229', 21, '订单积分奖励', '下单获得 549 积分', 549, 83555, NULL, '2025-04-28 12:52:53', NULL, '2025-04-28 12:52:53', '0', 1), (135, 247, '231', 21, '订单积分奖励', '下单获得 135 积分', 135, 83690, NULL, '2025-04-28 22:45:58', NULL, '2025-04-28 22:45:58', '0', 1), (136, 247, '255', 21, '订单积分奖励', '下单获得 135 积分', 135, 83825, NULL, '2025-05-05 23:33:48', NULL, '2025-05-05 23:33:48', '0', 1), (137, 247, '254', 21, '订单积分奖励', '下单获得 135 积分', 135, 83960, NULL, '2025-05-06 12:58:42', NULL, '2025-05-06 12:58:42', '0', 1), (138, 247, '262', 21, '订单积分奖励', '下单获得 135 积分', 135, 84095, NULL, '2025-05-08 23:29:06', NULL, '2025-05-08 23:29:06', '0', 1), (139, 247, '263', 21, '订单积分奖励', '下单获得 135 积分', 135, 84230, NULL, '2025-05-10 13:52:07', NULL, '2025-05-10 13:52:07', '0', 1), (140, 247, '264', 21, '订单积分奖励', '下单获得 135 积分', 135, 84365, NULL, '2025-05-10 13:53:45', NULL, '2025-05-10 13:53:45', '0', 1), (141, 247, '265', 21, '订单积分奖励', '下单获得 135 积分', 135, 84500, NULL, '2025-05-10 16:09:42', NULL, '2025-05-10 16:09:42', '0', 1), (142, 247, '266', 21, '订单积分奖励', '下单获得 135 积分', 135, 84635, NULL, '2025-05-10 16:16:47', NULL, '2025-05-10 16:16:47', '0', 1), (143, 247, '261', 23, '订单积分奖励（单个退款）', '订单退款，扣除赠送的 -135 积分', -135, 84500, NULL, '2025-05-10 16:17:05', NULL, '2025-05-10 16:17:05', '0', 1), (144, 247, '268', 21, '订单积分奖励', '下单获得 135 积分', 135, 84635, NULL, '2025-05-10 16:39:37', NULL, '2025-05-10 16:39:37', '0', 1), (145, 247, '263', 23, '订单积分奖励（单个退款）', '订单退款，扣除赠送的 -135 积分', -135, 84500, NULL, '2025-05-10 16:40:28', NULL, '2025-05-10 16:40:28', '0', 1), (146, 247, '277', 21, '订单积分奖励', '下单获得 135 积分', 135, 84635, NULL, '2025-07-27 19:10:20', NULL, '2025-07-27 19:10:20', '0', 1), (147, 247, '278', 21, '订单积分奖励', '下单获得 135 积分', 135, 84770, '247', '2025-07-27 19:15:06', '247', '2025-07-27 19:15:06', '0', 1), (148, 297, '1', 2, '管理员修改', '管理员修改 10 积分', 10, 10, '1', '2025-10-07 14:29:47', '1', '2025-10-07 14:29:47', '0', 1), (149, 297, '1', 2, '管理员修改', '管理员修改 10 积分', 10, 20, '1', '2025-10-07 14:33:28', '1', '2025-10-07 14:33:28', '0', 1), (150, 297, '1', 2, '管理员修改', '管理员修改 10 积分', 10, 30, '1', '2025-10-07 14:34:02', '1', '2025-10-07 14:34:02', '0', 1), (151, 297, '1', 2, '管理员修改', '管理员修改 30 积分', 30, 60, '1', '2025-10-07 14:34:28', '1', '2025-10-07 14:34:28', '0', 1), (152, 297, '1', 2, '管理员修改', '管理员修改 60 积分', 60, 120, '1', '2025-10-07 14:36:30', '1', '2025-10-07 14:36:30', '0', 1), (153, 297, '1', 2, '管理员修改', '管理员修改 120 积分', 120, 240, '1', '2025-10-07 14:36:38', '1', '2025-10-07 14:36:38', '0', 1), (154, 297, '1', 2, '管理员修改', '管理员修改 240 积分', 240, 480, '1', '2025-10-07 14:36:53', '1', '2025-10-07 14:36:53', '0', 1), (155, 297, '1', 2, '管理员修改', '管理员修改 480 积分', 480, 960, '1', '2025-10-07 14:37:16', '1', '2025-10-07 14:37:16', '0', 1), (156, 297, '1', 2, '管理员修改', '管理员修改 970 积分', 970, 1930, '1', '2025-10-07 14:38:41', '1', '2025-10-07 14:38:41', '0', 1), (157, 297, '1', 2, '管理员修改', '管理员修改 1940 积分', 1940, 3870, '1', '2025-10-07 14:38:50', '1', '2025-10-07 14:38:50', '0', 1), (158, 297, '1', 2, '管理员修改', '管理员修改 10 积分', 10, 3880, '1', '2025-10-07 14:39:27', '1', '2025-10-07 14:39:27', '0', 1), (159, 297, '1', 2, '管理员修改', '管理员修改 -20 积分', -20, 3860, '1', '2025-10-07 14:39:32', '1', '2025-10-07 14:39:32', '0', 1), (160, 297, '1', 2, '管理员修改', '管理员修改 -100 积分', -100, 3760, '1', '2025-10-07 14:39:39', '1', '2025-10-07 14:39:39', '0', 1), (161, 297, '1', 2, '管理员修改', '管理员修改 123 积分', 123, 3883, '1', '2025-10-07 20:03:05', '1', '2025-10-07 20:03:05', '0', 1), (162, 297, '1', 2, '管理员修改', '管理员修改 -2222 积分', -2222, 1661, '1', '2025-10-07 20:03:12', '1', '2025-10-07 20:03:12', '0', 1), (163, 297, '1', 2, '管理员修改', '管理员修改 -333 积分', -333, 1328, '1', '2025-10-07 20:03:19', '1', '2025-10-07 20:03:19', '0', 1), (164, 297, '1', 2, '管理员修改', '管理员修改 10 积分', 10, 1338, '1', '2025-10-07 20:07:10', '1', '2025-10-07 20:07:10', '0', 1), (165, 247, '280', 11, '订单积分抵扣', '下单使用 -3 积分', -3, 84767, '247', '2025-11-22 17:38:51', '247', '2025-11-22 17:38:51', '0', 1), (166, 247, '281', 11, '订单积分抵扣', '下单使用 -3 积分', -3, 84764, '247', '2025-11-22 17:40:00', '247', '2025-11-22 17:40:00', '0', 1);
COMMIT;
-- @formatter:on

DROP SEQUENCE IF EXISTS member_point_record_seq;
CREATE SEQUENCE member_point_record_seq
    START 167;

-- ----------------------------
-- Table structure for member_sign_in_config
-- ----------------------------
DROP TABLE IF EXISTS member_sign_in_config;
CREATE TABLE member_sign_in_config (
    id int4 NOT NULL,
  day int4 NOT NULL,
  point int4 NOT NULL,
  experience int4 NOT NULL DEFAULT 0,
  status int2 NOT NULL,
  creator varchar(64) NULL DEFAULT '',
  create_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updater varchar(64) NULL DEFAULT '',
  update_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  deleted boolean NOT NULL DEFAULT FALSE,
  tenant_id int8 NOT NULL DEFAULT 0
);

ALTER TABLE member_sign_in_config ADD CONSTRAINT pk_member_sign_in_config PRIMARY KEY (id);

COMMENT ON COLUMN member_sign_in_config.id IS '编号';
COMMENT ON COLUMN member_sign_in_config.day IS '第几天';
COMMENT ON COLUMN member_sign_in_config.point IS '奖励积分';
COMMENT ON COLUMN member_sign_in_config.experience IS '奖励经验';
COMMENT ON COLUMN member_sign_in_config.status IS '状态';
COMMENT ON COLUMN member_sign_in_config.creator IS '创建者';
COMMENT ON COLUMN member_sign_in_config.create_time IS '创建时间';
COMMENT ON COLUMN member_sign_in_config.updater IS '更新者';
COMMENT ON COLUMN member_sign_in_config.update_time IS '更新时间';
COMMENT ON COLUMN member_sign_in_config.deleted IS '是否删除';
COMMENT ON COLUMN member_sign_in_config.tenant_id IS '租户编号';
COMMENT ON TABLE member_sign_in_config IS '签到规则';

-- ----------------------------
-- Records of member_sign_in_config
-- ----------------------------
-- @formatter:off
BEGIN;
INSERT INTO member_sign_in_config (id, day, point, experience, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, 1, 10, 0, 0, '', '2023-08-20 01:38:56', '', '2023-08-20 01:38:56', '0', 0), (2, 2, 20, 0, 0, '', '2023-08-20 01:38:56', '', '2023-08-20 01:38:56', '0', 0), (3, 7, 1001, 0, 0, '', '2023-08-20 01:38:56', '', '2023-08-20 01:38:56', '0', 0), (4, 6, 12121, 0, 0, '', '2023-08-20 01:38:56', '', '2023-08-20 01:38:56', '0', 0), (5, 2, 12, 0, 0, '', '2023-08-20 01:38:56', '', '2023-08-20 01:38:56', '0', 0), (6, 1, 10, 0, 0, '1', '2023-08-20 19:20:42', '1', '2023-08-20 19:20:56', '0', 1), (7, 7, 22, 0, 0, '1', '2023-08-20 19:20:48', '1', '2023-08-20 19:20:48', '0', 1), (8, 2, 3, 0, 0, '1', '2023-08-21 20:22:44', '1', '2023-08-21 20:22:44', '0', 1), (9, 3, 4, 0, 0, '1', '2023-08-21 20:22:48', '1', '2023-08-21 20:22:48', '0', 1), (10, 4, 5, 0, 0, '1', '2023-08-21 20:22:51', '1', '2023-08-21 20:22:51', '0', 1), (11, 5, 6, 0, 0, '1', '2023-08-21 20:22:56', '1', '2023-08-21 20:22:56', '0', 1), (12, 6, 7, 0, 0, '1', '2023-08-21 20:22:59', '1', '2023-08-21 20:22:59', '0', 1);
COMMIT;
-- @formatter:on

DROP SEQUENCE IF EXISTS member_sign_in_config_seq;
CREATE SEQUENCE member_sign_in_config_seq
    START 13;

-- ----------------------------
-- Table structure for member_sign_in_record
-- ----------------------------
DROP TABLE IF EXISTS member_sign_in_record;
CREATE TABLE member_sign_in_record (
    id int8 NOT NULL,
  user_id int4 NULL DEFAULT NULL,
  day int4 NULL DEFAULT NULL,
  point int4 NOT NULL DEFAULT 0,
  experience int4 NOT NULL DEFAULT 0,
  creator varchar(64) NULL DEFAULT '',
  create_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updater varchar(64) NULL DEFAULT '',
  update_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  deleted boolean NOT NULL DEFAULT FALSE,
  tenant_id int8 NOT NULL DEFAULT 0
);

ALTER TABLE member_sign_in_record ADD CONSTRAINT pk_member_sign_in_record PRIMARY KEY (id);

CREATE INDEX idx_member_sign_in_record_01 ON member_sign_in_record (user_id, create_time);

COMMENT ON COLUMN member_sign_in_record.id IS '签到自增id';
COMMENT ON COLUMN member_sign_in_record.user_id IS '签到用户';
COMMENT ON COLUMN member_sign_in_record.day IS '第几天签到';
COMMENT ON COLUMN member_sign_in_record.point IS '签到的分数';
COMMENT ON COLUMN member_sign_in_record.experience IS '奖励经验';
COMMENT ON COLUMN member_sign_in_record.creator IS '创建者';
COMMENT ON COLUMN member_sign_in_record.create_time IS '创建时间';
COMMENT ON COLUMN member_sign_in_record.updater IS '更新者';
COMMENT ON COLUMN member_sign_in_record.update_time IS '更新时间';
COMMENT ON COLUMN member_sign_in_record.deleted IS '是否删除';
COMMENT ON COLUMN member_sign_in_record.tenant_id IS '租户编号';
COMMENT ON TABLE member_sign_in_record IS '签到记录';

-- ----------------------------
-- Records of member_sign_in_record
-- ----------------------------
-- @formatter:off
BEGIN;
INSERT INTO member_sign_in_record (id, user_id, day, point, experience, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, 247, 1, 123, 0, '', '2023-09-24 01:23:47', '', '2023-09-24 01:23:47', '0', 0), (2, 247, 12, 12, 0, '', '2023-09-24 01:23:47', '', '2023-09-24 01:23:47', '0', 0), (3, 247, 12, 1212, 0, '', '2023-09-24 01:23:47', '', '2023-09-24 01:23:47', '0', 0), (4, 247, 12, 1212, 0, '', '2023-09-24 01:23:47', '', '2023-09-24 01:23:47', '0', 0), (5, 247, 1, 10, 0, '247', '2023-12-27 23:56:31', '247', '2023-12-27 23:56:31', '0', 1), (6, 247, 2, 3, 0, '247', '2023-12-28 00:07:31', '247', '2023-12-28 00:07:31', '0', 1), (7, 247, 3, 10, 0, '247', '2024-01-03 13:02:21', '247', '2023-12-24 18:18:36', '0', 1), (8, 247, 2, 3, 0, '247', '2024-01-02 13:03:21', '247', '2023-12-24 18:18:02', '0', 1), (9, 247, 1, 3, 0, '247', '2024-01-01 13:03:32', '247', '2023-12-24 18:18:31', '0', 1), (11, 247, 4, 5, 0, '247', '2024-01-04 13:04:11', '247', '2024-01-04 13:04:11', '0', 1), (12, 247, 1, 10, 0, '247', '2024-01-18 22:52:27', '247', '2024-01-18 22:52:27', '0', 1), (13, 247, 1, 10, 0, '247', '2024-01-20 17:03:35', '247', '2024-01-20 17:03:35', '0', 1), (14, 247, 1, 10, 0, '247', '2024-10-27 18:17:23', '247', '2024-10-27 18:17:23', '0', 1);
COMMIT;
-- @formatter:on

DROP SEQUENCE IF EXISTS member_sign_in_record_seq;
CREATE SEQUENCE member_sign_in_record_seq
    START 15;

-- ----------------------------
-- Table structure for member_tag
-- ----------------------------
DROP TABLE IF EXISTS member_tag;
CREATE TABLE member_tag (
    id int8 NOT NULL,
  name varchar(30) NOT NULL DEFAULT '',
  creator varchar(64) NULL DEFAULT '',
  create_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updater varchar(64) NULL DEFAULT '',
  update_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  deleted boolean NOT NULL DEFAULT FALSE,
  tenant_id int8 NOT NULL DEFAULT 0
);

ALTER TABLE member_tag ADD CONSTRAINT pk_member_tag PRIMARY KEY (id);

COMMENT ON COLUMN member_tag.id IS '编号';
COMMENT ON COLUMN member_tag.name IS '标签名称';
COMMENT ON COLUMN member_tag.creator IS '创建者';
COMMENT ON COLUMN member_tag.create_time IS '创建时间';
COMMENT ON COLUMN member_tag.updater IS '更新者';
COMMENT ON COLUMN member_tag.update_time IS '更新时间';
COMMENT ON COLUMN member_tag.deleted IS '是否删除';
COMMENT ON COLUMN member_tag.tenant_id IS '租户编号';
COMMENT ON TABLE member_tag IS '会员标签';

-- ----------------------------
-- Records of member_tag
-- ----------------------------
-- @formatter:off
BEGIN;
INSERT INTO member_tag (id, name, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, '绿色', '1', '2023-08-20 09:21:12', '1', '2023-08-20 09:21:12', '0', 1), (2, '黄色', '1', '2023-08-20 09:21:27', '1', '2025-09-02 21:09:48', '0', 1);
COMMIT;
-- @formatter:on

DROP SEQUENCE IF EXISTS member_tag_seq;
CREATE SEQUENCE member_tag_seq
    START 3;

-- ----------------------------
-- Table structure for member_user
-- ----------------------------
DROP TABLE IF EXISTS member_user;
CREATE TABLE member_user (
    id int8 NOT NULL,
  mobile varchar(11) NULL DEFAULT NULL,
  email varchar(50) NULL DEFAULT NULL,
  password varchar(100) NOT NULL DEFAULT '',
  status int2 NOT NULL,
  register_ip varchar(32) NOT NULL,
  register_terminal int2 NULL DEFAULT NULL,
  login_ip varchar(50) NULL DEFAULT '',
  login_date timestamp NULL DEFAULT NULL,
  nickname varchar(30) NOT NULL DEFAULT '',
  avatar varchar(512) NOT NULL DEFAULT '',
  name varchar(30) NULL DEFAULT '',
  sex int2 NULL DEFAULT 0,
  area_id int8 NULL DEFAULT NULL,
  birthday timestamp NULL DEFAULT NULL,
  mark varchar(255) NULL DEFAULT NULL,
  point int4 NOT NULL DEFAULT 0,
  tag_ids varchar(255) NULL DEFAULT NULL,
  level_id int8 NULL DEFAULT NULL,
  experience int4 NOT NULL DEFAULT 0,
  group_id int8 NULL DEFAULT NULL,
  creator varchar(64) NULL DEFAULT '',
  create_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updater varchar(64) NULL DEFAULT '',
  update_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  deleted boolean NOT NULL DEFAULT FALSE,
  tenant_id int8 NOT NULL DEFAULT 0
);

ALTER TABLE member_user ADD CONSTRAINT pk_member_user PRIMARY KEY (id);

CREATE UNIQUE INDEX uk_member_user_01 ON member_user (mobile, tenant_id);

COMMENT ON COLUMN member_user.id IS '编号';
COMMENT ON COLUMN member_user.mobile IS '手机号';
COMMENT ON COLUMN member_user.email IS '邮箱';
COMMENT ON COLUMN member_user.password IS '密码';
COMMENT ON COLUMN member_user.status IS '状态';
COMMENT ON COLUMN member_user.register_ip IS '注册 IP';
COMMENT ON COLUMN member_user.register_terminal IS '注册终端';
COMMENT ON COLUMN member_user.login_ip IS '最后登录IP';
COMMENT ON COLUMN member_user.login_date IS '最后登录时间';
COMMENT ON COLUMN member_user.nickname IS '用户昵称';
COMMENT ON COLUMN member_user.avatar IS '头像';
COMMENT ON COLUMN member_user.name IS '真实名字';
COMMENT ON COLUMN member_user.sex IS '用户性别';
COMMENT ON COLUMN member_user.area_id IS '所在地';
COMMENT ON COLUMN member_user.birthday IS '出生日期';
COMMENT ON COLUMN member_user.mark IS '会员备注';
COMMENT ON COLUMN member_user.point IS '积分';
COMMENT ON COLUMN member_user.tag_ids IS '用户标签编号列表，以逗号分隔';
COMMENT ON COLUMN member_user.level_id IS '等级编号';
COMMENT ON COLUMN member_user.experience IS '经验';
COMMENT ON COLUMN member_user.group_id IS '用户分组编号';
COMMENT ON COLUMN member_user.creator IS '创建者';
COMMENT ON COLUMN member_user.create_time IS '创建时间';
COMMENT ON COLUMN member_user.updater IS '更新者';
COMMENT ON COLUMN member_user.update_time IS '更新时间';
COMMENT ON COLUMN member_user.deleted IS '是否删除';
COMMENT ON COLUMN member_user.tenant_id IS '租户编号';
COMMENT ON TABLE member_user IS '会员用户';

-- ----------------------------
-- Records of member_user
-- ----------------------------
-- @formatter:off
BEGIN;
INSERT INTO member_user (id, mobile, email, password, status, register_ip, register_terminal, login_ip, login_date, nickname, avatar, name, sex, area_id, birthday, mark, point, tag_ids, level_id, experience, group_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (247, '15601691399', NULL, '$2a$04$7BixfD4z0Xs/pOlILmlmSeEJ0Cy3aKVcpGIi3.xkYWwR5I8EIV/qy', 0, '127.0.0.1', NULL, '127.0.0.1', '2025-11-27 23:53:05', '啦啦啦', 'http://127.0.0.1:48080/admin-api/infra/file/4/get/f341ff4f7838c29a4978421d0de39ac5d9e18016af124e7ef94a29cb4e8e5a15.jpeg', '啦啦啦', 2, 130102, '2023-08-28 00:00:00', '备注3213123', 84764, '1,2', 3, 8403398, 1, NULL, '2023-10-15 11:23:08', NULL, '2025-11-27 23:53:05', '0', 1), (248, '15601691499', NULL, '$2a$04$uhOkX4y5VkktR0B2KXAQmuAOYbVB3UiJ4smmD6HoIqiu/71kG0pXy', 0, '127.0.0.1', NULL, '39.144.43.44', '2024-07-25 09:29:59', 'sagaris（一种食材）', 'http://test.yudao.iocoder.cn/13c63f722a23b0e77b33464e683bd2db07c2e61878c9a1777ccdb5dcd08b3bf0.jpeg', '', 0, NULL, NULL, NULL, 21003, NULL, 3, 700100, NULL, '247', '2023-10-14 18:21:04', '248', '2024-07-25 09:30:05', '0', 1), (249, '15601691388', NULL, '$2a$04$bGr1w7v1mz7PSpLYtrgFie/1KU8ytH/7k74naQJx574KXA2UzoB.6', 0, '127.0.0.1', 30, '127.0.0.1', '2025-03-15 22:28:03', '土豆233', '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, '2023-10-30 12:49:03', NULL, '2025-03-15 22:28:03', '0', 1), (250, '15601691301', NULL, '$2a$04$FAGPqc9ZByK3xf1Z4bWpW./kuUicI82FroqtKjuRP04uWgGXfioyC', 0, '127.0.0.1', 20, '127.0.0.1', '2023-12-28 22:58:49', '土豆233', '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-17 19:22:26', NULL, '2023-12-28 22:58:49', '0', 1), (251, '15601691302', NULL, '$2a$04$iFjWz8/d7CibBCdxJX/dD.Zz1fys9hc9SNH/Hpcajp5OUUNE0Vfoq', 0, '127.0.0.1', 20, '127.0.0.1', '2024-01-13 16:54:30', '土豆233', '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-17 19:22:57', '247', '2024-01-13 16:54:30', '0', 1), (252, NULL, NULL, '$2a$04$EcI3tqOw53N5yFRkVB2gkO6eblGjF7wBAZggM/AMZIxiKfT9A6.4C', 0, '127.0.0.1', 20, '', NULL, '土豆233', 'http://127.0.0.1:48080/admin-api/infra/file/4/get/49009b73d392657c85bed2e82e22b09720e7c68466b8565c8b2f6c00e03b705e.jpg', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-22 00:10:06', '247', '2023-12-22 00:10:06', '0', 1), (253, NULL, NULL, '$2a$04$S0/ctJznIyzvYWuUDd1zZusYFM8KZqvRK.q9KKXn9Z8DLY23UVMDG', 0, '127.0.0.1', 20, '', NULL, '土豆233', 'http://127.0.0.1:48080/admin-api/infra/file/4/get/49009b73d392657c85bed2e82e22b09720e7c68466b8565c8b2f6c00e03b705e.jpg', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-22 00:10:34', '247', '2023-12-22 00:10:34', '0', 1), (254, NULL, NULL, '$2a$04$ZWMBB2sVjG5V39xVisdZbeCSNIuLdgCJNLTRSH698QfZwF0s403nC', 0, '127.0.0.1', 20, '', NULL, '土豆233', 'http://127.0.0.1:48080/admin-api/infra/file/4/get/49009b73d392657c85bed2e82e22b09720e7c68466b8565c8b2f6c00e03b705e.jpg', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-22 00:11:10', '247', '2023-12-22 00:11:10', '0', 1), (255, NULL, NULL, '$2a$04$Rm/ssffAJ3od9b.IDiSgYeyyY6FHWMrDPFywrL5eWZcmWrtUgUkQG', 0, '127.0.0.1', 20, '', NULL, '土豆233', 'http://127.0.0.1:48080/admin-api/infra/file/4/get/49009b73d392657c85bed2e82e22b09720e7c68466b8565c8b2f6c00e03b705e.jpg', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-22 00:11:22', '247', '2023-12-22 00:11:22', '0', 1), (256, NULL, NULL, '$2a$04$UA8Y87jYk3m1roGHGZkXLOPqCHLpmYjd7xFVSVSZ5m5fuRMz5GIgW', 0, '127.0.0.1', 20, '127.0.0.1', '2023-12-22 00:14:02', '土豆233', 'http://127.0.0.1:48080/admin-api/infra/file/4/get/49009b73d392657c85bed2e82e22b09720e7c68466b8565c8b2f6c00e03b705e.jpg', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-22 00:14:02', '247', '2023-12-22 00:14:02', '0', 1), (257, NULL, NULL, '$2a$04$ZEJ4s8x68UzAlKdRfnByCOYozK5IchWJNBK56MvmHfR6T0rdk30sa', 0, '127.0.0.1', 20, '127.0.0.1', '2023-12-22 00:16:38', '土豆233', 'http://127.0.0.1:48080/admin-api/infra/file/4/get/49009b73d392657c85bed2e82e22b09720e7c68466b8565c8b2f6c00e03b705e.jpg', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-22 00:16:38', '247', '2023-12-22 00:16:38', '0', 1), (258, NULL, NULL, '$2a$04$6AKifvXpNxBBDnspkzRc.OKgZIlg4TxPvHcRvvnqmVpjSsQQ8mgtW', 0, '127.0.0.1', 20, '127.0.0.1', '2023-12-22 00:17:10', '土豆233', 'http://127.0.0.1:48080/admin-api/infra/file/4/get/49009b73d392657c85bed2e82e22b09720e7c68466b8565c8b2f6c00e03b705e.jpg', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-22 00:17:10', '247', '2023-12-22 00:17:10', '0', 1), (259, NULL, NULL, '$2a$04$TV0itDCiIU2HVHadk7sxyOumKYTG2tkkePlL.AYogA49ronHWDbGy', 0, '127.0.0.1', 20, '127.0.0.1', '2023-12-22 00:17:38', '土豆233', 'http://127.0.0.1:48080/admin-api/infra/file/4/get/49009b73d392657c85bed2e82e22b09720e7c68466b8565c8b2f6c00e03b705e.jpg', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-22 00:17:38', '247', '2023-12-22 00:17:38', '0', 1), (260, NULL, NULL, '$2a$04$anryZQ1C2EB73TqatKmfn.6Z3sdJkcdJ.QJECcnLc9c3L8qH3cJdi', 0, '127.0.0.1', 20, '127.0.0.1', '2023-12-22 00:18:39', '土豆233', 'http://127.0.0.1:48080/admin-api/infra/file/4/get/49009b73d392657c85bed2e82e22b09720e7c68466b8565c8b2f6c00e03b705e.jpg', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-22 00:18:39', '247', '2023-12-22 00:18:39', '0', 1), (261, NULL, NULL, '$2a$04$SNcGXnXveFnMLRw.CararucpycSGYYxAji.fNrnlesDouvEvvooCe', 0, '127.0.0.1', 20, '127.0.0.1', '2023-12-22 00:19:03', '土豆233', 'http://127.0.0.1:48080/admin-api/infra/file/4/get/49009b73d392657c85bed2e82e22b09720e7c68466b8565c8b2f6c00e03b705e.jpg', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-22 00:19:03', '247', '2023-12-22 00:19:03', '0', 1), (262, NULL, NULL, '$2a$04$24JHBKIQlB4NzW0pp5chGOPIIr2HVkp.1Fk9vWZ00y5qvMOZ2aeky', 0, '127.0.0.1', 20, '127.0.0.1', '2023-12-23 09:51:46', '土豆233', 'http://127.0.0.1:48080/admin-api/infra/file/4/get/49009b73d392657c85bed2e82e22b09720e7c68466b8565c8b2f6c00e03b705e.jpg', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-23 09:51:46', '247', '2023-12-23 09:51:46', '0', 1), (273, NULL, NULL, '$2a$04$eEAnFbJw5/t90hBI25MqGerMxEJp0sKT7lduLDk3o0AzOP0eK9jpi', 0, '127.0.0.1', 20, '127.0.0.1', '2023-12-23 19:29:40', '用户315213', '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-23 17:39:53', '247', '2023-12-23 19:29:40', '0', 1), (274, NULL, NULL, '$2a$04$oJqlMrtCGLxNlauBw98rG.YygC8CH2E1A6PNIA9F5.AbzAtBdMZym', 0, '127.0.0.1', 20, '127.0.0.1', '2023-12-23 21:23:19', 'sagaris（一种食材）', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTJsb6yF8nF3I1MtFk8KFcYyFHunpicwZLOxCLFy0WfibgH9Lt4LjKOfKGd5NV7BRwcByCHkj7n3xf7w/132', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-23 21:23:19', '247', '2023-12-23 21:23:19', '0', 1), (275, NULL, NULL, '$2a$04$iJ0Pnshm0/FlyT3w6Ggmeu/1FVpHzuPpC/rsi6pluNHyB2BYdQi3y', 0, '127.0.0.1', 20, '127.0.0.1', '2023-12-23 21:39:58', 'sagaris（一种食材）', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTJsb6yF8nF3I1MtFk8KFcYyFHunpicwZLOxCLFy0WfibgH9Lt4LjKOfKGd5NV7BRwcByCHkj7n3xf7w/132', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-23 21:39:58', '247', '2023-12-23 21:39:58', '0', 1), (276, NULL, NULL, '$2a$04$yZIxDQxy6Ivzg64D8rpW4.p.TtCAFjZpzlkH25EW7yoBqOj4/lk8e', 0, '127.0.0.1', 20, '127.0.0.1', '2023-12-23 22:27:10', 'sagaris（一种食材）', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTJsb6yF8nF3I1MtFk8KFcYyFHunpicwZLOxCLFy0WfibgH9Lt4LjKOfKGd5NV7BRwcByCHkj7n3xf7w/132', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-23 22:27:10', '247', '2023-12-23 22:27:10', '0', 1), (277, NULL, NULL, '$2a$04$N3SkOzxjWAmDXoDOrYqnXe/4Cs/7JwL3B3qR/yS2OMbJhIkeqIq46', 0, '127.0.0.1', 20, '114.84.176.64', '2023-12-24 10:50:12', 'sagaris（一种食材）', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTKMezSxtOImrC9lbhwHiazYwck3xwrEcO7VJfG6WQo260whaeVNoByE5RreiaGsGfOMlIiaDhSaA991w/132', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-24 10:15:38', '247', '2023-12-24 10:50:12', '0', 1), (278, NULL, NULL, '$2a$04$jQD8S2yqATWhhLfnytZJ6eRUU2OnnpTuk6mD2obv0GsKuttgApWTG', 0, '114.84.176.64', 20, '114.84.176.64', '2023-12-24 11:48:52', '用户531758', '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-24 11:48:52', '247', '2023-12-24 11:48:52', '0', 1), (279, NULL, NULL, '$2a$04$oPpxJc6hscS06.PN2HdnFuboaYikUh1iJ8.O5CeBHYmexINBMSKG6', 0, '114.84.176.64', 20, '114.84.176.64', '2023-12-24 13:08:03', '用户351537', '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-24 13:08:03', '247', '2023-12-24 13:08:03', '0', 1), (280, NULL, NULL, '$2a$04$i1/ib1XW08U78Z6Jt5H27e4i3lWJJVS2Z7eJFkBa/nrYNlTZRnky2', 0, '114.84.176.64', 20, '114.84.176.64', '2023-12-24 20:10:34', 'sagaris（一种食材）', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTKMezSxtOImrC9lbhwHiazYwck3xwrEcO7VJfG6WQo260whaeVNoByE5RreiaGsGfOMlIiaDhSaA991w/132', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, '247', '2023-12-24 20:10:34', '247', '2023-12-24 20:10:34', '0', 1), (281, '15601691305', NULL, '$2a$04$3pwBg7WrEUPL17i1yVZH4uKFxyt/5ptzZLnqvSrP/RC2/L7kE5MIe', 0, '127.0.0.1', 20, '127.0.0.1', '2025-07-16 21:29:45', '用户6822470', '', '', 1, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, '2023-12-28 22:51:07', NULL, '2025-07-16 21:29:45', '0', 1), (282, '15601691382', NULL, '$2a$04$fiRnifjyMsVVnXHatJiDwOdIUbjw5OoLcerWRg9p7J/VPty5c4TsC', 0, '127.0.0.1', 20, '39.144.244.12', '2024-07-25 08:47:45', 'sagaris（一种食材）', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTJsb6yF8nF3I1MtFk8KFcYyFHunpicwZLOxCLFy0WfibgH9Lt4LjKOfKGd5NV7BRwcByCHkj7n3xf7w/132', 'night', 1, 130102, '2025-10-07 14:18:04', 'xxx', 0, '1', NULL, 0, 1, NULL, '2023-12-28 23:19:09', '1', '2025-10-07 16:54:58', '0', 1), (283, '18818260278', NULL, '$2a$04$B8NUowhn9Cj6vAW8rVOR4e3YDMaLirhdH7s/rB0XabxB9E6i/yXb6', 0, '127.0.0.1', 20, '127.0.0.1', '2024-01-17 14:40:23', '用户991818', 'http://test.yudao.iocoder.cn/51b284275ebabaec210a1dc6f92cfc7a63ff8509db8298bc49d77cd0f299fe7b.jpg', '', 0, NULL, NULL, NULL, 9, NULL, 1, 300, NULL, NULL, '2024-01-17 14:40:23', NULL, '2024-01-17 14:42:00', '0', 1), (284, '15601691310', NULL, '$2a$04$wxq7x2Ae0Vqu5kXyHWlIVeNq6oqRiWGZ3RJrnzS3HCKHTFvhPmOg6', 0, '127.0.0.1', 20, '127.0.0.1', '2024-01-17 15:16:12', '我是一个团长', 'http://test.yudao.iocoder.cn/a00353eb8aec04053fde8887802f856625b8210b66e948dffd9da21bdda28ef2.png', '', 0, NULL, NULL, NULL, 9, NULL, 1, 300, NULL, NULL, '2024-01-17 15:16:12', NULL, '2024-01-17 15:24:09', '0', 1), (285, '15601691323', NULL, '$2a$04$xTYFGI/RQ2P0uvR0N9xFXuLwubffpAt6RMvyg0S2zsaoJtIuKVkBK', 0, '127.0.0.1', 20, '127.0.0.1', '2024-01-17 15:41:01', '我是噶团员', 'http://test.yudao.iocoder.cn/524fb8e6aa7060ff1b3a4cf32805b906fc68f748cfab389c0efd5b5336c6a401.jpg', '', 0, NULL, NULL, NULL, 9, NULL, 1, 300, NULL, NULL, '2024-01-17 15:41:01', NULL, '2024-01-17 15:45:36', '0', 1), (286, '15601691300', NULL, '$2a$04$hxy0CiIfXglBmmf0YAePju0erTgB/F5AAtJqoOAvKZ0adPSqfg5QO', 0, '127.0.0.1', 20, '127.0.0.1', '2025-04-26 19:03:47', '小度小度', 'http://test.yudao.iocoder.cn/29ff101ae14d8887984ad3adae55bfc79b4f2ef3262349ecee5bfd8550a887a3.jpg', '', 0, NULL, NULL, NULL, 15, NULL, 2, 500, NULL, NULL, '2024-01-18 20:56:02', NULL, '2025-04-26 19:04:34', '0', 1), (287, '15601691366', NULL, '$2a$04$I5lVq0zi92GKg8/ni0Ib7.TDVFY6aqbCn3pYQYlUIzJB2FH3KIzqi', 0, '127.0.0.1', 20, '127.0.0.1', '2024-01-20 11:33:21', '用户901294', '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, '2024-01-20 11:33:21', NULL, '2024-01-20 11:33:21', '0', 1), (288, '15601691367', NULL, '$2a$04$LZKK5IhEt1F9z58P9znpmOeLkw0adv3sFhrgsmejF9rjIMAD6fO.e', 0, '127.0.0.1', 20, '127.0.0.1', '2024-01-20 11:34:24', '用户071404', '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, '2024-01-20 11:34:24', NULL, '2024-01-20 11:34:24', '0', 1), (289, '15601691321', NULL, '$2a$04$VKJS7liR7uFJ7Nou94dAdef8G.79xhKBdowUfsEanFr8fiG9xQAQO', 0, '127.0.0.1', 20, '127.0.0.1', '2024-05-02 09:42:59', '用户490460', '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, '2024-05-02 09:42:59', NULL, '2024-05-02 09:42:59', '0', 1), (290, '18818260277', NULL, '$2a$04$iOGaVDkuq6kfuJhbCfvcgeBLmV0xMNDHisaSjTMH2IwN.I5BZm6i2', 0, '127.0.0.1', 20, '127.0.0.1', '2024-07-22 16:42:32', '用户355514', '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, '2024-07-22 16:42:32', NULL, '2024-07-22 16:42:32', '0', 1), (291, '15601692347', NULL, '$2a$04$1QQIt5CB2vVyLvdvYEKh6OzEU6gDpfak1ZULTKMZ9lQ4iX2yLTV1C', 0, '127.0.0.1', 20, '127.0.0.1', '2024-07-22 17:14:00', '用户045600', '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, '2024-07-22 17:14:00', NULL, '2024-07-22 17:14:00', '0', 1), (292, '15601691239', NULL, '$2a$04$zroW7TQ4ULY4tDKc3M7yU.DSIF4mK2ukkhMkO431WuVX1tyKzqRKe', 0, '127.0.0.1', 20, '127.0.0.1', '2024-07-28 19:53:53', '用户340550', '', '', 0, NULL, '2025-10-21 00:00:00', NULL, 3, NULL, 1, 103, NULL, NULL, '2024-07-28 19:53:53', '1', '2025-10-07 14:17:14', '0', 1), (293, NULL, NULL, '$2a$04$/TA2Nc68lINCTQKOwnVYseVRQBQ/OwJeDKwDtJYQG3y6ySnyQEgM.', 0, '127.0.0.1', 20, '127.0.0.1', '2025-04-29 00:00:27', 'sagaris（一种食材）', 'http://test.yudao.iocoder.cn/3f772f6ee14cec803c46ba66241fc52ed437aa8390eeb9535dfb508622a3ad22.jpeg', '', 0, NULL, NULL, NULL, 8473, NULL, 3, 282500, NULL, NULL, '2024-07-30 23:08:05', NULL, '2025-04-29 00:00:27', '0', 1), (294, '15601692345', NULL, '$2a$04$vtbfVD60N8o.LEFceR6mOezsuWruPUMVP9lshAesQ3l7bxZx3Hlf6', 0, '127.0.0.1', 20, '127.0.0.1', '2024-08-15 00:22:55', '用户344753', '', '', 0, NULL, NULL, NULL, 3, NULL, 1, 103, NULL, NULL, '2024-08-15 00:22:55', NULL, '2024-08-15 00:23:21', '0', 1), (295, '18818260289', NULL, '$2a$04$nQC9LRlLd1a6TrX9UCDpxejHwFZ33VRofgydb3pgdk/8HbiW0mTBy', 0, '127.0.0.1', 10, '127.0.0.1', '2024-09-29 09:18:29', '用户667283', '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, '2024-09-29 09:18:29', NULL, '2024-09-29 09:18:29', '0', 1), (296, '17321315466', NULL, '$2a$04$rW5PpFGiH2avjHxUhvugPeEHLfKXBE7t7NA9xz2oXf8ZxoC8HDT/q', 0, '127.0.0.1', 20, '127.0.0.1', '2025-04-26 17:40:58', '用户412379', '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, '2025-04-26 17:40:58', NULL, '2025-04-26 17:40:58', '0', 1), (297, '15601691340', NULL, '$2a$04$q.wxTDS0hctVlurs/6jj3.49CDFlwxcleImJLBt6JDH5hXBnFpVKy', 0, '127.0.0.1', 20, '127.0.0.1', '2025-07-16 22:16:57', '用户828012', '', 'xxx', 1, 110101, '2025-10-03 00:00:00', '发送发送', 1338, '1,2', 2, 500, 1, NULL, '2025-07-16 22:16:57', '1', '2025-10-07 20:09:36', '0', 1);
COMMIT;
-- @formatter:on

DROP SEQUENCE IF EXISTS member_user_seq;
CREATE SEQUENCE member_user_seq
    START 298;

