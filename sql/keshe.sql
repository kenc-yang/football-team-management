/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80043 (8.0.43)
 Source Host           : localhost:3306
 Source Schema         : keshe

 Target Server Type    : MySQL
 Target Server Version : 80043 (8.0.43)
 File Encoding         : 65001

 Date: 08/07/2026 02:48:50
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for competition_type
-- ----------------------------
DROP TABLE IF EXISTS `competition_type`;
CREATE TABLE `competition_type`  (
  `type_id` bigint NOT NULL AUTO_INCREMENT COMMENT '类型ID',
  `type_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '赛事名称',
  `type_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '赛事代码',
  `season` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '所属赛季',
  `start_date` date NULL DEFAULT NULL COMMENT '开始日期',
  `end_date` date NULL DEFAULT NULL COMMENT '结束日期',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0进行中 1已结束）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`type_id`) USING BTREE,
  UNIQUE INDEX `idx_type_code`(`type_code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '赛事类型表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of competition_type
-- ----------------------------
INSERT INTO `competition_type` VALUES (1, '英超联赛', 'PL', '2025~2026', '2025-12-01', '2026-12-01', '0', 'admin', '2025-12-07 16:10:59', '', '2025-12-08 00:36:59', NULL);
INSERT INTO `competition_type` VALUES (2, '足总杯', 'FA', '2025~2026', '2025-12-01', '2026-12-01', '0', 'admin', '2025-12-07 16:10:59', '', '2025-12-08 00:37:17', NULL);
INSERT INTO `competition_type` VALUES (3, '联赛杯', 'LC', '2023-2024', '2023-08-09', '2024-02-25', '0', 'admin', '2025-12-07 16:10:59', '', '2025-12-07 16:10:59', NULL);
INSERT INTO `competition_type` VALUES (4, '欧冠联赛', 'UCL', '2023-2024', '2023-09-19', '2024-06-01', '0', 'admin', '2025-12-07 16:10:59', '', '2025-12-07 16:10:59', NULL);
INSERT INTO `competition_type` VALUES (6, '闽南超级联赛', '123', NULL, NULL, NULL, '0', '', '2025-12-09 01:32:58', '', '2025-12-09 01:32:57', NULL);
INSERT INTO `competition_type` VALUES (7, '艺彬杯', 'yb', NULL, NULL, NULL, '0', '', '2025-12-10 15:57:09', '', '2025-12-10 15:57:09', NULL);
INSERT INTO `competition_type` VALUES (9, '宗豪杯', '1', '25~26', '2025-12-11', '2025-12-11', '0', '', '2025-12-11 21:58:24', '', '2025-12-11 21:58:24', NULL);

-- ----------------------------
-- Table structure for fan_detail
-- ----------------------------
DROP TABLE IF EXISTS `fan_detail`;
CREATE TABLE `fan_detail`  (
  `fan_id` bigint NOT NULL AUTO_INCREMENT COMMENT '球迷ID',
  `user_id` bigint NOT NULL COMMENT '关联用户ID（sys_user.user_id）',
  `favorite_team_id` bigint NULL DEFAULT NULL COMMENT '喜爱球队ID',
  `favorite_player_id` bigint NULL DEFAULT NULL COMMENT '喜爱球员ID',
  `join_date` date NULL DEFAULT NULL COMMENT '加入日期',
  `membership_level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '普通' COMMENT '会员等级',
  `total_messages` int NULL DEFAULT 0 COMMENT '总留言数',
  `total_likes` int NULL DEFAULT 0 COMMENT '总点赞数',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`fan_id`) USING BTREE,
  UNIQUE INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_favorite_team`(`favorite_team_id` ASC) USING BTREE,
  INDEX `idx_favorite_player`(`favorite_player_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '球迷信息扩展表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of fan_detail
-- ----------------------------
INSERT INTO `fan_detail` VALUES (1, 222, NULL, NULL, NULL, '普通', 0, 0, '', '2025-12-08 02:29:53', '', '2025-12-08 02:29:53', NULL);
INSERT INTO `fan_detail` VALUES (2, 5, 1, 2, '2018-03-15', 'VIP', 42, 156, 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);
INSERT INTO `fan_detail` VALUES (3, 6, 3, 4, '2017-09-22', '高级', 78, 320, 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);
INSERT INTO `fan_detail` VALUES (4, 11, 2, 3, '2020-01-10', '普通', 23, 89, 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);
INSERT INTO `fan_detail` VALUES (5, 12, 5, 10, '2022-08-05', 'VIP', 56, 210, 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);
INSERT INTO `fan_detail` VALUES (6, 1, NULL, NULL, NULL, '普通', 0, 0, '', '2026-07-07 02:21:48', '', '2026-07-07 02:21:48', NULL);

-- ----------------------------
-- Table structure for fan_messages
-- ----------------------------
DROP TABLE IF EXISTS `fan_messages`;
CREATE TABLE `fan_messages`  (
  `message_id` bigint NOT NULL AUTO_INCREMENT COMMENT '留言ID',
  `fan_id` bigint NOT NULL COMMENT '球迷用户ID（fan_detail.fan_id）',
  `player_id` bigint NOT NULL COMMENT '球员ID',
  `message_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '留言内容',
  `message_time` datetime NOT NULL COMMENT '留言时间',
  `reply_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '回复内容',
  `reply_time` datetime NULL DEFAULT NULL COMMENT '回复时间',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0未回复 1已回复 2已删除）',
  `is_public` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '是否公开（0私密 1公开）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`message_id`) USING BTREE,
  INDEX `idx_fan_id`(`fan_id` ASC) USING BTREE,
  INDEX `idx_player_id`(`player_id` ASC) USING BTREE,
  INDEX `idx_message_time`(`message_time` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '球迷留言表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of fan_messages
-- ----------------------------
INSERT INTO `fan_messages` VALUES (1, 123, 123, '666', '2025-12-08 00:00:00', NULL, NULL, '0', '1', '', '2025-12-08 14:19:21', '', '2025-12-08 14:19:20');
INSERT INTO `fan_messages` VALUES (2, 1, 1, '马奎尔队长，希望你本赛季能带领曼联取得更好成绩！', '2023-09-01 14:23:15', '感谢支持，我们会努力的！', '2023-09-02 10:15:30', '1', '1', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54');
INSERT INTO `fan_messages` VALUES (3, 2, 4, '萨拉赫太厉害了！永远支持你和利物浦！', '2023-10-15 20:45:22', '', NULL, '0', '1', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54');
INSERT INTO `fan_messages` VALUES (4, 3, 3, '德布劳内的传球太精准了，是曼城的核心！', '2023-11-03 16:18:40', '谢谢认可，继续为球队贡献！', '2023-11-04 09:30:12', '1', '1', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54');
INSERT INTO `fan_messages` VALUES (5, 4, 10, '哈兰德的进球效率太高了，未来可期！', '2023-12-01 19:52:36', '', NULL, '0', '1', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54');

-- ----------------------------
-- Table structure for football_news
-- ----------------------------
DROP TABLE IF EXISTS `football_news`;
CREATE TABLE `football_news`  (
  `news_id` bigint NOT NULL AUTO_INCREMENT COMMENT '新闻ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '内容',
  `news_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '类型（0新闻 1公告 2战报）',
  `cover_image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '封面图片',
  `view_count` int NULL DEFAULT 0 COMMENT '查看次数',
  `is_top` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '是否置顶（0否 1是）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0草稿 1发布 2删除）',
  `publish_time` datetime NULL DEFAULT NULL COMMENT '发布时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`news_id`) USING BTREE,
  INDEX `idx_publish_time`(`publish_time` ASC) USING BTREE,
  INDEX `idx_news_type`(`news_type` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '足球新闻公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of football_news
-- ----------------------------
INSERT INTO `football_news` VALUES (1, '王方朝鏐5000w空降皇马！姆巴佩哭了！', NULL, '0', '/profile/upload/2025/12/08/R-C_20251208141836A001.jpg', 0, '0', '0', NULL, '', '2025-12-08 02:21:08', '', '2025-12-08 14:18:41', NULL);
INSERT INTO `football_news` VALUES (2, '英超第1轮：曼城3-2逆转曼联', '北京时间8月12日晚，英超首轮焦点战，曼联主场2-3不敌曼城。德布劳内1球2助攻，马奎尔头球破门，哈兰德替补登场贡献绝杀。', '2', 'https://example.com/news/cover1.jpg', 12580, '1', '1', '2023-08-13 08:30:00', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);
INSERT INTO `football_news` VALUES (3, '利物浦官宣：萨拉赫与球队续约至2025年', '利物浦足球俱乐部官方宣布，与埃及球星萨拉赫完成续约，新合同将持续至2025年6月。萨拉赫自2017年加盟以来，已为红军攻入189球，成为队史传奇。', '0', 'https://example.com/news/cover2.jpg', 8920, '1', '1', '2023-09-05 15:00:00', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);
INSERT INTO `football_news` VALUES (4, '2023-2024赛季欧冠小组赛赛程公布', '欧足联官方公布2023-2024赛季欧冠小组赛完整赛程，曼城、利物浦、阿森纳将分别出战小组赛场次，具体对阵如下...', '1', 'https://example.com/news/cover3.jpg', 6750, '0', '1', '2023-08-20 10:00:00', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);
INSERT INTO `football_news` VALUES (5, '英超第2轮：利物浦4-1大胜切尔西', '北京时间8月19日，英超第2轮，利物浦主场4-1击败切尔西，萨拉赫梅开二度并贡献一次助攻，成为全场最佳球员。', '2', 'https://example.com/news/cover4.jpg', 9870, '0', '1', '2023-08-20 09:15:00', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);

-- ----------------------------
-- Table structure for football_team
-- ----------------------------
DROP TABLE IF EXISTS `football_team`;
CREATE TABLE `football_team`  (
  `team_id` bigint NOT NULL AUTO_INCREMENT COMMENT '球队ID',
  `team_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '球队名称',
  `team_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '球队代码',
  `logo` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '球队Logo',
  `founded_date` date NULL DEFAULT NULL COMMENT '成立日期',
  `home_stadium` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '主场',
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '所在城市',
  `coach` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '主教练',
  `manager_id` bigint NULL DEFAULT NULL COMMENT '球队管理员ID（关联sys_user.user_id）',
  `total_matches` int NULL DEFAULT 0 COMMENT '总比赛场次',
  `wins` int NULL DEFAULT 0 COMMENT '胜场',
  `draws` int NULL DEFAULT 0 COMMENT '平场',
  `losses` int NULL DEFAULT 0 COMMENT '负场',
  `goals_for` int NULL DEFAULT 0 COMMENT '进球数',
  `goals_against` int NULL DEFAULT 0 COMMENT '失球数',
  `current_points` int NULL DEFAULT 0 COMMENT '当前积分',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`team_id`) USING BTREE,
  UNIQUE INDEX `idx_team_code`(`team_code` ASC) USING BTREE,
  INDEX `idx_team_name`(`team_name` ASC) USING BTREE,
  INDEX `idx_manager_id`(`manager_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '球队信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of football_team
-- ----------------------------
INSERT INTO `football_team` VALUES (1, '曼联', 'MUFC', NULL, '1878-01-01', '老特拉福德球场', '曼彻斯特', '埃里克·滕哈格', 7, 2, 0, 1, 1, 3, 4, 1, '0', 'admin', '2025-12-07 16:10:59', '', '2025-12-08 21:51:53', NULL);
INSERT INTO `football_team` VALUES (2, '曼城', 'MCFC', NULL, '1880-01-01', '伊蒂哈德球场', '曼彻斯特', '佩普·瓜迪奥拉', NULL, 2, 2, 0, 0, 6, 3, 6, '0', 'admin', '2025-12-07 16:10:59', '', '2025-12-07 16:10:59', NULL);
INSERT INTO `football_team` VALUES (3, '利物浦', 'LFC', NULL, '1892-01-01', '安菲尔德球场', '利物浦', '尤尔根·克洛普', 8, 1, 1, 0, 0, 4, 1, 3, '0', 'admin', '2025-12-07 16:10:59', '', '2025-12-08 21:51:53', NULL);
INSERT INTO `football_team` VALUES (4, '切尔西', 'CFC', NULL, '1905-01-01', '斯坦福桥球场', '伦敦', '托马斯·图赫尔', NULL, 2, 0, 1, 1, 2, 5, 1, '0', 'admin', '2025-12-07 16:10:59', '', '2025-12-07 16:10:59', NULL);
INSERT INTO `football_team` VALUES (5, '阿森纳', 'AFC', NULL, '1886-01-01', '酋长球场', '伦敦', '米克尔·阿尔特塔', NULL, 1, 0, 0, 1, 1, 3, 0, '0', 'admin', '2025-12-07 16:10:59', '', '2025-12-07 16:10:59', NULL);
INSERT INTO `football_team` VALUES (6, '热刺', 'THFC', NULL, '1882-01-01', '托特纳姆热刺球场', '伦敦', '安东尼奥·孔蒂', NULL, 0, 0, 0, 0, 0, 0, 0, '0', 'admin', '2025-12-07 16:10:59', '', '2025-12-07 16:10:59', NULL);

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 32 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成业务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES (1, 'competition_type', '赛事类型表', NULL, NULL, 'CompetitionType', 'crud', 'element-ui', 'com.ruoyi.system', 'system', 'typeck', '赛事类型', 'ck', '0', '/', '{\"parentMenuId\":1}', 'admin', '2025-12-07 16:12:00', '', '2025-12-07 16:15:57', NULL);
INSERT INTO `gen_table` VALUES (2, 'fan_detail', '球迷信息扩展表', NULL, NULL, 'FanDetail', 'crud', 'element-ui', 'com.ruoyi.system', 'system', 'detailck', '球迷信息扩展', 'ck', '0', '/', '{\"parentMenuId\":1}', 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:29:16', NULL);
INSERT INTO `gen_table` VALUES (3, 'fan_messages', '球迷留言表', NULL, NULL, 'FanMessages', 'crud', 'element-ui', 'com.ruoyi.system', 'system', 'messagesck', '球迷留言', 'ck', '0', '/', '{\"parentMenuId\":1}', 'admin', '2025-12-07 16:12:00', '', '2025-12-08 00:37:58', NULL);
INSERT INTO `gen_table` VALUES (4, 'football_news', '足球新闻公告表', NULL, NULL, 'FootballNews', 'crud', 'element-ui', 'com.ruoyi.system', 'system', 'newsck', '足球新闻公告', 'ck', '0', '/', '{\"parentMenuId\":1}', 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:39', NULL);
INSERT INTO `gen_table` VALUES (5, 'football_team', '球队信息表', NULL, NULL, 'FootballTeam', 'crud', 'element-ui', 'com.ruoyi.system', 'system', 'teamck', '球队信息', 'ck', '0', '/', '{\"parentMenuId\":1}', 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51', NULL);
INSERT INTO `gen_table` VALUES (6, 'transfer_record', '转会记录表', NULL, NULL, 'TransferRecord', 'crud', 'element-ui', 'com.ruoyi.system', 'system', 'recordck', '转会记录', 'ck', '0', '/', '{\"parentMenuId\":1}', 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:42:01', NULL);
INSERT INTO `gen_table` VALUES (7, 'v_fan_messages_detail', 'VIEW', NULL, NULL, 'VFanMessagesDetail', 'crud', 'element-ui', 'com.ruoyi.system', 'system', 'detailck', 'VIEW', 'ck', '0', '/', '{\"parentMenuId\":1}', 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:18', NULL);
INSERT INTO `gen_table` VALUES (8, 'v_match_detail', 'VIEW', NULL, NULL, 'VMatchDetail', 'crud', 'element-ui', 'com.ruoyi.system', 'system', 'detailck', 'VIEW', 'ck', '0', '/', '{\"parentMenuId\":1}', 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35', NULL);
INSERT INTO `gen_table` VALUES (9, 'v_player_stats', 'VIEW', NULL, NULL, 'VPlayerStats', 'crud', 'element-ui', 'com.ruoyi.system', 'system', 'statsck', 'VIEW', 'ck', '0', '/', '{\"parentMenuId\":1}', 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01', NULL);
INSERT INTO `gen_table` VALUES (10, 'v_team_ranking', 'VIEW', NULL, NULL, 'VTeamRanking', 'crud', 'element-ui', 'com.ruoyi.system', 'system', 'rankingck', 'VIEW', 'ck', '0', '/', '{\"parentMenuId\":1}', 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:26', NULL);
INSERT INTO `gen_table` VALUES (11, 'match_info', '比赛信息表', NULL, NULL, 'MatchInfo', 'crud', 'element-ui', 'com.ruoyi.system', 'system', 'infock', '比赛信息', 'ck', '0', '/', '{\"parentMenuId\":1}', 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10', NULL);
INSERT INTO `gen_table` VALUES (12, 'player_detail', '球员详细信息表', NULL, NULL, 'PlayerDetail', 'crud', 'element-ui', 'com.ruoyi.system', 'system', 'detailck', '球员详细信息', 'ck', '0', '/', '{\"parentMenuId\":1}', 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12', NULL);
INSERT INTO `gen_table` VALUES (13, 'player_match_stats', '球员比赛数据表', NULL, NULL, 'PlayerMatchStats', 'crud', 'element-ui', 'com.ruoyi.system', 'system', 'statsck', '球员比赛数据', 'ck', '0', '/', '{\"parentMenuId\":1}', 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42', NULL);
INSERT INTO `gen_table` VALUES (14, 'team_ranking', '球队积分排名表', NULL, NULL, 'TeamRanking', 'crud', 'element-ui', 'com.ruoyi.system', 'system', 'rankingck', '球队积分排名', 'ck', '0', '/', '{\"parentMenuId\":1}', 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05', NULL);
INSERT INTO `gen_table` VALUES (15, 'sys_job_log', '定时任务调度日志表', NULL, NULL, 'SysJobLog', 'crud', '', 'com.ruoyi.system', 'system', 'log', '定时任务调度日志', 'ruoyi', '0', '/', NULL, 'admin', '2025-12-07 16:14:29', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (16, 'sys_config', '参数配置表', NULL, NULL, 'SysConfig', 'crud', '', 'com.ruoyi.system', 'system', 'config', '参数配置', 'ruoyi', '0', '/', NULL, 'admin', '2025-12-07 16:14:36', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (17, 'sys_dict_data', '字典数据表', NULL, NULL, 'SysDictData', 'crud', '', 'com.ruoyi.system', 'system', 'data', '字典数据', 'ruoyi', '0', '/', NULL, 'admin', '2025-12-07 16:14:36', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (19, 'sys_job', '定时任务调度表', NULL, NULL, 'SysJob', 'crud', '', 'com.ruoyi.system', 'system', 'job', '定时任务调度', 'ruoyi', '0', '/', NULL, 'admin', '2025-12-07 16:14:36', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (21, 'sys_menu', '菜单权限表', NULL, NULL, 'SysMenu', 'crud', '', 'com.ruoyi.system', 'system', 'menu', '菜单权限', 'ruoyi', '0', '/', NULL, 'admin', '2025-12-07 16:14:36', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (22, 'sys_notice', '通知公告表', NULL, NULL, 'SysNotice', 'crud', '', 'com.ruoyi.system', 'system', 'notice', '通知公告', 'ruoyi', '0', '/', NULL, 'admin', '2025-12-07 16:14:36', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (23, 'sys_oper_log', '操作日志记录', NULL, NULL, 'SysOperLog', 'crud', '', 'com.ruoyi.system', 'system', 'log', '操作日志记录', 'ruoyi', '0', '/', NULL, 'admin', '2025-12-07 16:14:36', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (24, 'sys_role', '角色信息表', NULL, NULL, 'SysRole', 'crud', '', 'com.ruoyi.system', 'system', 'role', '角色信息', 'ruoyi', '0', '/', NULL, 'admin', '2025-12-07 16:14:36', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (25, 'sys_role_dept', '角色和部门关联表', NULL, NULL, 'SysRoleDept', 'crud', '', 'com.ruoyi.system', 'system', 'dept', '角色和部门关联', 'ruoyi', '0', '/', NULL, 'admin', '2025-12-07 16:14:36', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (28, 'sys_role_menu', '角色和菜单关联表', NULL, NULL, 'SysRoleMenu', 'crud', '', 'com.ruoyi.system', 'system', 'menu', '角色和菜单关联', 'ruoyi', '0', '/', NULL, 'admin', '2025-12-07 16:14:41', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (29, 'sys_user', '用户信息表', NULL, NULL, 'SysUser', 'crud', '', 'com.ruoyi.system', 'system', 'user', '用户信息', 'ruoyi', '0', '/', NULL, 'admin', '2025-12-07 16:14:41', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (30, 'sys_user_post', '用户与岗位关联表', NULL, NULL, 'SysUserPost', 'crud', '', 'com.ruoyi.system', 'system', 'post', '用户与岗位关联', 'ruoyi', '0', '/', NULL, 'admin', '2025-12-07 16:14:41', '', NULL, NULL);
INSERT INTO `gen_table` VALUES (31, 'sys_user_role', '用户和角色关联表', NULL, NULL, 'SysUserRole', 'crud', '', 'com.ruoyi.system', 'system', 'role', '用户和角色关联', 'ruoyi', '0', '/', NULL, 'admin', '2025-12-07 16:14:41', '', NULL, NULL);

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 419 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
INSERT INTO `gen_table_column` VALUES (1, 1, 'type_id', '类型ID', 'bigint', 'Long', 'typeId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 16:15:57');
INSERT INTO `gen_table_column` VALUES (2, 1, 'type_name', '赛事名称', 'varchar(100)', 'String', 'typeName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 16:15:57');
INSERT INTO `gen_table_column` VALUES (3, 1, 'type_code', '赛事代码', 'varchar(50)', 'String', 'typeCode', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 16:15:57');
INSERT INTO `gen_table_column` VALUES (4, 1, 'season', '所属赛季', 'varchar(20)', 'String', 'season', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 16:15:57');
INSERT INTO `gen_table_column` VALUES (5, 1, 'start_date', '开始日期', 'date', 'Date', 'startDate', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 5, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 16:15:57');
INSERT INTO `gen_table_column` VALUES (6, 1, 'end_date', '结束日期', 'date', 'Date', 'endDate', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 6, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 16:15:57');
INSERT INTO `gen_table_column` VALUES (7, 1, 'status', '状态（0进行中 1已结束）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 7, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 16:15:57');
INSERT INTO `gen_table_column` VALUES (8, 1, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 8, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 16:15:57');
INSERT INTO `gen_table_column` VALUES (9, 1, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 9, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 16:15:57');
INSERT INTO `gen_table_column` VALUES (10, 1, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 16:15:57');
INSERT INTO `gen_table_column` VALUES (11, 1, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 16:15:57');
INSERT INTO `gen_table_column` VALUES (12, 1, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 12, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 16:15:57');
INSERT INTO `gen_table_column` VALUES (13, 2, 'fan_id', '球迷ID', 'bigint', 'Long', 'fanId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:29:16');
INSERT INTO `gen_table_column` VALUES (14, 2, 'user_id', '关联用户ID（sys_user.user_id）', 'bigint', 'Long', 'userId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:29:16');
INSERT INTO `gen_table_column` VALUES (15, 2, 'favorite_team_id', '喜爱球队ID', 'bigint', 'Long', 'favoriteTeamId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:29:16');
INSERT INTO `gen_table_column` VALUES (16, 2, 'favorite_player_id', '喜爱球员ID', 'bigint', 'Long', 'favoritePlayerId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:29:16');
INSERT INTO `gen_table_column` VALUES (17, 2, 'join_date', '加入日期', 'date', 'Date', 'joinDate', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 5, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:29:16');
INSERT INTO `gen_table_column` VALUES (18, 2, 'membership_level', '会员等级', 'varchar(20)', 'String', 'membershipLevel', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:29:16');
INSERT INTO `gen_table_column` VALUES (19, 2, 'total_messages', '总留言数', 'int', 'Long', 'totalMessages', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:29:16');
INSERT INTO `gen_table_column` VALUES (20, 2, 'total_likes', '总点赞数', 'int', 'Long', 'totalLikes', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:29:16');
INSERT INTO `gen_table_column` VALUES (21, 2, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:29:16');
INSERT INTO `gen_table_column` VALUES (22, 2, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:29:16');
INSERT INTO `gen_table_column` VALUES (23, 2, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 11, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:29:16');
INSERT INTO `gen_table_column` VALUES (24, 2, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 12, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:29:16');
INSERT INTO `gen_table_column` VALUES (25, 2, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 13, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:29:16');
INSERT INTO `gen_table_column` VALUES (26, 3, 'message_id', '留言ID', 'bigint', 'Long', 'messageId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:12:00', '', '2025-12-08 00:37:58');
INSERT INTO `gen_table_column` VALUES (27, 3, 'fan_id', '球迷用户ID（fan_detail.fan_id）', 'bigint', 'Long', 'fanId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:12:00', '', '2025-12-08 00:37:58');
INSERT INTO `gen_table_column` VALUES (28, 3, 'player_id', '球员ID', 'bigint', 'Long', 'playerId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-07 16:12:00', '', '2025-12-08 00:37:58');
INSERT INTO `gen_table_column` VALUES (29, 3, 'message_content', '留言内容', 'text', 'String', 'messageContent', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'editor', '', 4, 'admin', '2025-12-07 16:12:00', '', '2025-12-08 00:37:58');
INSERT INTO `gen_table_column` VALUES (30, 3, 'message_time', '留言时间', 'datetime', 'Date', 'messageTime', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 5, 'admin', '2025-12-07 16:12:00', '', '2025-12-08 00:37:58');
INSERT INTO `gen_table_column` VALUES (31, 3, 'reply_content', '回复内容', 'text', 'String', 'replyContent', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'editor', '', 6, 'admin', '2025-12-07 16:12:00', '', '2025-12-08 00:37:58');
INSERT INTO `gen_table_column` VALUES (32, 3, 'reply_time', '回复时间', 'datetime', 'Date', 'replyTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 7, 'admin', '2025-12-07 16:12:00', '', '2025-12-08 00:37:58');
INSERT INTO `gen_table_column` VALUES (33, 3, 'status', '状态（0未回复 1已回复 2已删除）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 8, 'admin', '2025-12-07 16:12:00', '', '2025-12-08 00:37:58');
INSERT INTO `gen_table_column` VALUES (34, 3, 'is_public', '是否公开（0私密 1公开）', 'char(1)', 'String', 'isPublic', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-12-07 16:12:00', '', '2025-12-08 00:37:58');
INSERT INTO `gen_table_column` VALUES (35, 3, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:12:00', '', '2025-12-08 00:37:58');
INSERT INTO `gen_table_column` VALUES (36, 3, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2025-12-07 16:12:00', '', '2025-12-08 00:37:58');
INSERT INTO `gen_table_column` VALUES (37, 3, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:12:00', '', '2025-12-08 00:37:58');
INSERT INTO `gen_table_column` VALUES (38, 3, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 13, 'admin', '2025-12-07 16:12:00', '', '2025-12-08 00:37:58');
INSERT INTO `gen_table_column` VALUES (39, 4, 'news_id', '新闻ID', 'bigint', 'Long', 'newsId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:39');
INSERT INTO `gen_table_column` VALUES (40, 4, 'title', '标题', 'varchar(200)', 'String', 'title', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:39');
INSERT INTO `gen_table_column` VALUES (41, 4, 'content', '内容', 'text', 'String', 'content', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'editor', '', 3, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:39');
INSERT INTO `gen_table_column` VALUES (42, 4, 'news_type', '类型（0新闻 1公告 2战报）', 'char(1)', 'String', 'newsType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 4, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:39');
INSERT INTO `gen_table_column` VALUES (43, 4, 'cover_image', '封面图片', 'varchar(500)', 'String', 'coverImage', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'imageUpload', '', 5, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:39');
INSERT INTO `gen_table_column` VALUES (44, 4, 'view_count', '查看次数', 'int', 'Long', 'viewCount', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:39');
INSERT INTO `gen_table_column` VALUES (45, 4, 'is_top', '是否置顶（0否 1是）', 'char(1)', 'String', 'isTop', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:39');
INSERT INTO `gen_table_column` VALUES (46, 4, 'status', '状态（0草稿 1发布 2删除）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 8, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:39');
INSERT INTO `gen_table_column` VALUES (47, 4, 'publish_time', '发布时间', 'datetime', 'Date', 'publishTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 9, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:39');
INSERT INTO `gen_table_column` VALUES (48, 4, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:39');
INSERT INTO `gen_table_column` VALUES (49, 4, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:39');
INSERT INTO `gen_table_column` VALUES (50, 4, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:39');
INSERT INTO `gen_table_column` VALUES (51, 4, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 13, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:39');
INSERT INTO `gen_table_column` VALUES (52, 4, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 14, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:39');
INSERT INTO `gen_table_column` VALUES (53, 5, 'team_id', '球队ID', 'bigint', 'Long', 'teamId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (54, 5, 'team_name', '球队名称', 'varchar(100)', 'String', 'teamName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (55, 5, 'team_code', '球队代码', 'varchar(50)', 'String', 'teamCode', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (56, 5, 'logo', '球队Logo', 'varchar(500)', 'String', 'logo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 4, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (57, 5, 'founded_date', '成立日期', 'date', 'Date', 'foundedDate', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 5, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (58, 5, 'home_stadium', '主场', 'varchar(200)', 'String', 'homeStadium', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (59, 5, 'city', '所在城市', 'varchar(100)', 'String', 'city', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (60, 5, 'coach', '主教练', 'varchar(100)', 'String', 'coach', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (61, 5, 'manager_id', '球队管理员ID（关联sys_user.user_id）', 'bigint', 'Long', 'managerId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (62, 5, 'total_matches', '总比赛场次', 'int', 'Long', 'totalMatches', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (63, 5, 'wins', '胜场', 'int', 'Long', 'wins', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (64, 5, 'draws', '平场', 'int', 'Long', 'draws', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (65, 5, 'losses', '负场', 'int', 'Long', 'losses', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (66, 5, 'goals_for', '进球数', 'int', 'Long', 'goalsFor', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 14, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (67, 5, 'goals_against', '失球数', 'int', 'Long', 'goalsAgainst', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 15, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (68, 5, 'current_points', '当前积分', 'int', 'Long', 'currentPoints', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 16, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (69, 5, 'status', '状态（0正常 1停用）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 17, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (70, 5, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 18, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (71, 5, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 19, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (72, 5, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 20, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (73, 5, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 21, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (74, 5, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 22, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:41:51');
INSERT INTO `gen_table_column` VALUES (75, 6, 'transfer_id', '转会ID', 'bigint', 'Long', 'transferId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:42:01');
INSERT INTO `gen_table_column` VALUES (76, 6, 'player_id', '球员ID', 'bigint', 'Long', 'playerId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:42:01');
INSERT INTO `gen_table_column` VALUES (77, 6, 'from_team_id', '原球队ID', 'bigint', 'Long', 'fromTeamId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:42:01');
INSERT INTO `gen_table_column` VALUES (78, 6, 'to_team_id', '新球队ID', 'bigint', 'Long', 'toTeamId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:42:01');
INSERT INTO `gen_table_column` VALUES (79, 6, 'transfer_date', '转会日期', 'date', 'Date', 'transferDate', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 5, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:42:01');
INSERT INTO `gen_table_column` VALUES (80, 6, 'transfer_fee', '转会费', 'decimal(12,2)', 'BigDecimal', 'transferFee', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:42:01');
INSERT INTO `gen_table_column` VALUES (81, 6, 'contract_years', '合同年限', 'int', 'Long', 'contractYears', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:42:01');
INSERT INTO `gen_table_column` VALUES (82, 6, 'transfer_type', '转会类型（永久、租借）', 'varchar(20)', 'String', 'transferType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 8, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:42:01');
INSERT INTO `gen_table_column` VALUES (83, 6, 'status', '状态（0进行中 1完成 2取消）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 9, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:42:01');
INSERT INTO `gen_table_column` VALUES (84, 6, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:42:01');
INSERT INTO `gen_table_column` VALUES (85, 6, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:42:01');
INSERT INTO `gen_table_column` VALUES (86, 6, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:42:01');
INSERT INTO `gen_table_column` VALUES (87, 6, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 13, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:42:01');
INSERT INTO `gen_table_column` VALUES (88, 6, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 14, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:42:01');
INSERT INTO `gen_table_column` VALUES (89, 7, 'message_id', '留言ID', 'bigint', 'Long', 'messageId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:18');
INSERT INTO `gen_table_column` VALUES (90, 7, 'fan_id', '球迷用户ID（fan_detail.fan_id）', 'bigint', 'Long', 'fanId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:18');
INSERT INTO `gen_table_column` VALUES (91, 7, 'fan_name', '用户昵称', 'varchar(30)', 'String', 'fanName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:18');
INSERT INTO `gen_table_column` VALUES (92, 7, 'player_id', '球员ID', 'bigint', 'Long', 'playerId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:18');
INSERT INTO `gen_table_column` VALUES (93, 7, 'player_name', '用户昵称', 'varchar(30)', 'String', 'playerName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 5, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:18');
INSERT INTO `gen_table_column` VALUES (94, 7, 'team_name', '球队名称', 'varchar(100)', 'String', 'teamName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 6, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:18');
INSERT INTO `gen_table_column` VALUES (95, 7, 'message_content', '留言内容', 'text', 'String', 'messageContent', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'editor', '', 7, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:18');
INSERT INTO `gen_table_column` VALUES (96, 7, 'message_time', '留言时间', 'datetime', 'Date', 'messageTime', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 8, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:18');
INSERT INTO `gen_table_column` VALUES (97, 7, 'reply_content', '回复内容', 'text', 'String', 'replyContent', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'editor', '', 9, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:18');
INSERT INTO `gen_table_column` VALUES (98, 7, 'reply_time', '回复时间', 'datetime', 'Date', 'replyTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 10, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:18');
INSERT INTO `gen_table_column` VALUES (99, 7, 'status', '状态（0未回复 1已回复 2已删除）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 11, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:18');
INSERT INTO `gen_table_column` VALUES (100, 7, 'is_public', '是否公开（0私密 1公开）', 'char(1)', 'String', 'isPublic', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:18');
INSERT INTO `gen_table_column` VALUES (101, 7, 'reply_status', NULL, 'varchar(3)', 'String', 'replyStatus', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'radio', '', 13, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:18');
INSERT INTO `gen_table_column` VALUES (102, 8, 'match_id', '比赛ID', 'bigint', 'Long', 'matchId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (103, 8, 'match_date', '比赛日期', 'date', 'Date', 'matchDate', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 2, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (104, 8, 'match_time', '比赛时间', 'time', 'Date', 'matchTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 3, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (105, 8, 'home_team_id', '球队ID', 'bigint', 'Long', 'homeTeamId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (106, 8, 'home_team', '球队名称', 'varchar(100)', 'String', 'homeTeam', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (107, 8, 'home_team_logo', '球队Logo', 'varchar(500)', 'String', 'homeTeamLogo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 6, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (108, 8, 'away_team_id', '球队ID', 'bigint', 'Long', 'awayTeamId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (109, 8, 'away_team', '球队名称', 'varchar(100)', 'String', 'awayTeam', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (110, 8, 'away_team_logo', '球队Logo', 'varchar(500)', 'String', 'awayTeamLogo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 9, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (111, 8, 'home_score', '主队得分', 'int', 'Long', 'homeScore', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (112, 8, 'away_score', '客队得分', 'int', 'Long', 'awayScore', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (113, 8, 'result', '比赛结果（H主胜 D平局 A客胜）', 'char(1)', 'String', 'result', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (114, 8, 'stadium', '比赛场馆', 'varchar(200)', 'String', 'stadium', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (115, 8, 'competition_type', '赛事类型（联赛、杯赛等）', 'varchar(100)', 'String', 'competitionType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 14, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (116, 8, 'round_number', '轮次', 'int', 'Long', 'roundNumber', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 15, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (117, 8, 'attendance', '观众人数', 'int', 'Long', 'attendance', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 16, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (118, 8, 'weather', '天气', 'varchar(50)', 'String', 'weather', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 17, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (119, 8, 'referee', '裁判', 'varchar(100)', 'String', 'referee', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 18, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (120, 8, 'match_status', '状态（0未开始 1进行中 2已结束 3取消）', 'char(1)', 'String', 'matchStatus', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 19, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:50:35');
INSERT INTO `gen_table_column` VALUES (121, 9, 'player_id', '球员ID', 'bigint', 'Long', 'playerId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (122, 9, 'user_id', '用户ID', 'bigint', 'Long', 'userId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (123, 9, 'user_name', '用户账号', 'varchar(30)', 'String', 'userName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (124, 9, 'nick_name', '用户昵称', 'varchar(30)', 'String', 'nickName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 4, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (125, 9, 'phonenumber', '手机号码', 'varchar(11)', 'String', 'phonenumber', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (126, 9, 'email', '用户邮箱', 'varchar(50)', 'String', 'email', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (127, 9, 'sex', '用户性别（0男 1女 2未知）', 'char(1)', 'String', 'sex', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 7, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (128, 9, 'team_name', '球队名称', 'varchar(100)', 'String', 'teamName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 8, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (129, 9, 'height', '身高(cm)', 'decimal(4,1)', 'BigDecimal', 'height', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (130, 9, 'weight', '体重(kg)', 'decimal(4,1)', 'BigDecimal', 'weight', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (131, 9, 'nationality', '国籍', 'varchar(100)', 'String', 'nationality', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (132, 9, 'preferred_foot', '惯用脚（L左脚 R右脚 B双脚）', 'char(1)', 'String', 'preferredFoot', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (133, 9, 'total_goals', '总进球数', 'int', 'Long', 'totalGoals', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (134, 9, 'total_assists', '总助攻数', 'int', 'Long', 'totalAssists', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 14, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (135, 9, 'total_yellow_cards', '总黄牌数', 'int', 'Long', 'totalYellowCards', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 15, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (136, 9, 'total_red_cards', '总红牌数', 'int', 'Long', 'totalRedCards', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 16, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (137, 9, 'total_playing_time', '总出场时间(分钟)', 'int', 'Long', 'totalPlayingTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 17, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (138, 9, 'avg_rating', '平均评分', 'decimal(3,1)', 'BigDecimal', 'avgRating', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 18, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (139, 9, 'photo_url', '照片URL', 'varchar(500)', 'String', 'photoUrl', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 19, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (140, 9, 'playing_status', '状态（0正常 1受伤 2停赛）', 'char(1)', 'String', 'playingStatus', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 20, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (141, 9, 'total_matches', NULL, 'bigint', 'Long', 'totalMatches', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 21, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (142, 9, 'starting_matches', NULL, 'decimal(23,0)', 'Long', 'startingMatches', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 22, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (143, 9, 'avg_match_rating', NULL, 'decimal(7,5)', 'BigDecimal', 'avgMatchRating', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 23, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:01');
INSERT INTO `gen_table_column` VALUES (144, 10, 'team_id', '球队ID', 'bigint', 'Long', 'teamId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:26');
INSERT INTO `gen_table_column` VALUES (145, 10, 'team_name', '球队名称', 'varchar(100)', 'String', 'teamName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:26');
INSERT INTO `gen_table_column` VALUES (146, 10, 'logo', '球队Logo', 'varchar(500)', 'String', 'logo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 3, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:26');
INSERT INTO `gen_table_column` VALUES (147, 10, 'current_points', '当前积分', 'int', 'Long', 'currentPoints', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:26');
INSERT INTO `gen_table_column` VALUES (148, 10, 'total_matches', '总比赛场次', 'int', 'Long', 'totalMatches', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:26');
INSERT INTO `gen_table_column` VALUES (149, 10, 'wins', '胜场', 'int', 'Long', 'wins', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:26');
INSERT INTO `gen_table_column` VALUES (150, 10, 'draws', '平场', 'int', 'Long', 'draws', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:26');
INSERT INTO `gen_table_column` VALUES (151, 10, 'losses', '负场', 'int', 'Long', 'losses', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:26');
INSERT INTO `gen_table_column` VALUES (152, 10, 'goals_for', '进球数', 'int', 'Long', 'goalsFor', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:26');
INSERT INTO `gen_table_column` VALUES (153, 10, 'goals_against', '失球数', 'int', 'Long', 'goalsAgainst', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:26');
INSERT INTO `gen_table_column` VALUES (154, 10, 'goal_difference', NULL, 'bigint', 'Long', 'goalDifference', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:26');
INSERT INTO `gen_table_column` VALUES (155, 10, 'win_percentage', NULL, 'decimal(16,2)', 'BigDecimal', 'winPercentage', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:26');
INSERT INTO `gen_table_column` VALUES (156, 10, 'rank_position', NULL, 'bigint unsigned', 'String', 'rankPosition', '0', '0', '1', '1', '1', '1', '1', 'EQ', NULL, '', 13, 'admin', '2025-12-07 16:12:00', '', '2025-12-07 22:51:26');
INSERT INTO `gen_table_column` VALUES (157, 11, 'match_id', '比赛ID', 'bigint', 'Long', 'matchId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (158, 11, 'match_code', '比赛编号', 'varchar(50)', 'String', 'matchCode', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (159, 11, 'home_team_id', '主队ID', 'bigint', 'Long', 'homeTeamId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (160, 11, 'away_team_id', '客队ID', 'bigint', 'Long', 'awayTeamId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (161, 11, 'match_date', '比赛日期', 'date', 'Date', 'matchDate', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 5, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (162, 11, 'match_time', '比赛时间', 'time', 'Date', 'matchTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 6, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (163, 11, 'stadium', '比赛场馆', 'varchar(200)', 'String', 'stadium', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (164, 11, 'competition_type', '赛事类型（联赛、杯赛等）', 'varchar(100)', 'String', 'competitionType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 8, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (165, 11, 'round_number', '轮次', 'int', 'Long', 'roundNumber', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (166, 11, 'home_score', '主队得分', 'int', 'Long', 'homeScore', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (167, 11, 'away_score', '客队得分', 'int', 'Long', 'awayScore', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (168, 11, 'home_points', '主队获得积分', 'int', 'Long', 'homePoints', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (169, 11, 'away_points', '客队获得积分', 'int', 'Long', 'awayPoints', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (170, 11, 'result', '比赛结果（H主胜 D平局 A客胜）', 'char(1)', 'String', 'result', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 14, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (171, 11, 'match_status', '状态（0未开始 1进行中 2已结束 3取消）', 'char(1)', 'String', 'matchStatus', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 15, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (172, 11, 'attendance', '观众人数', 'int', 'Long', 'attendance', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 16, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (173, 11, 'referee', '裁判', 'varchar(100)', 'String', 'referee', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 17, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (174, 11, 'weather', '天气', 'varchar(50)', 'String', 'weather', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 18, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (175, 11, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 19, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (176, 11, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 20, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (177, 11, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 21, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (178, 11, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 22, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (179, 11, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 23, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:17:10');
INSERT INTO `gen_table_column` VALUES (180, 12, 'player_id', '球员ID', 'bigint', 'Long', 'playerId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (181, 12, 'user_id', '关联用户ID（sys_user.user_id）', 'bigint', 'Long', 'userId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (182, 12, 'team_id', '所属球队ID', 'bigint', 'Long', 'teamId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (183, 12, 'height', '身高(cm)', 'decimal(4,1)', 'BigDecimal', 'height', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (184, 12, 'weight', '体重(kg)', 'decimal(4,1)', 'BigDecimal', 'weight', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (185, 12, 'nationality', '国籍', 'varchar(100)', 'String', 'nationality', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (186, 12, 'preferred_foot', '惯用脚（L左脚 R右脚 B双脚）', 'char(1)', 'String', 'preferredFoot', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (187, 12, 'total_goals', '总进球数', 'int', 'Long', 'totalGoals', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (188, 12, 'total_assists', '总助攻数', 'int', 'Long', 'totalAssists', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (189, 12, 'total_yellow_cards', '总黄牌数', 'int', 'Long', 'totalYellowCards', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (190, 12, 'total_red_cards', '总红牌数', 'int', 'Long', 'totalRedCards', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (191, 12, 'total_playing_time', '总出场时间(分钟)', 'int', 'Long', 'totalPlayingTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (192, 12, 'avg_rating', '平均评分', 'decimal(3,1)', 'BigDecimal', 'avgRating', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (193, 12, 'photo_url', '照片URL', 'varchar(500)', 'String', 'photoUrl', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 14, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (194, 12, 'is_captain', '是否队长（0否 1是）', 'char(1)', 'String', 'isCaptain', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 15, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (195, 12, 'playing_status', '状态（0正常 1受伤 2停赛）', 'char(1)', 'String', 'playingStatus', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 16, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (196, 12, 'contract_start', '合同开始日期', 'date', 'Date', 'contractStart', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 17, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (197, 12, 'contract_end', '合同结束日期', 'date', 'Date', 'contractEnd', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 18, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (198, 12, 'market_value', '市场价值', 'decimal(12,2)', 'BigDecimal', 'marketValue', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 19, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (199, 12, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 20, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (200, 12, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 21, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (201, 12, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 22, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (202, 12, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 23, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (203, 12, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 24, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:12');
INSERT INTO `gen_table_column` VALUES (204, 13, 'stat_id', '统计ID', 'bigint', 'Long', 'statId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (205, 13, 'match_id', '比赛ID', 'bigint', 'Long', 'matchId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (206, 13, 'player_id', '球员ID', 'bigint', 'Long', 'playerId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (207, 13, 'team_id', '球队ID', 'bigint', 'Long', 'teamId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (208, 13, 'is_starting', '是否首发（0否 1是）', 'char(1)', 'String', 'isStarting', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (209, 13, 'playing_time', '出场时间(分钟)', 'int', 'Long', 'playingTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (210, 13, 'goals', '进球数', 'int', 'Long', 'goals', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (211, 13, 'assists', '助攻数', 'int', 'Long', 'assists', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (212, 13, 'shots', '射门次数', 'int', 'Long', 'shots', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (213, 13, 'shots_on_target', '射正次数', 'int', 'Long', 'shotsOnTarget', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (214, 13, 'passes', '传球次数', 'int', 'Long', 'passes', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (215, 13, 'successful_passes', '成功传球次数', 'int', 'Long', 'successfulPasses', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (216, 13, 'possession_time', '控球时间(秒)', 'int', 'Long', 'possessionTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (217, 13, 'tackles', '抢断次数', 'int', 'Long', 'tackles', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 14, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (218, 13, 'interceptions', '拦截次数', 'int', 'Long', 'interceptions', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 15, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (219, 13, 'fouls', '犯规次数', 'int', 'Long', 'fouls', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 16, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (220, 13, 'yellow_cards', '黄牌数', 'int', 'Long', 'yellowCards', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 17, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (221, 13, 'red_cards', '红牌数', 'int', 'Long', 'redCards', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 18, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (222, 13, 'saves', '扑救次数（守门员）', 'int', 'Long', 'saves', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 19, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (223, 13, 'rating', '本场评分', 'decimal(3,1)', 'BigDecimal', 'rating', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 20, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (224, 13, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 21, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (225, 13, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 22, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:23:42');
INSERT INTO `gen_table_column` VALUES (226, 14, 'ranking_id', '排名ID', 'bigint', 'Long', 'rankingId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (227, 14, 'team_id', '球队ID', 'bigint', 'Long', 'teamId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (228, 14, 'season', '赛季', 'varchar(20)', 'String', 'season', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (229, 14, 'matches_played', '比赛场次', 'int', 'Long', 'matchesPlayed', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (230, 14, 'wins', '胜场', 'int', 'Long', 'wins', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (231, 14, 'draws', '平场', 'int', 'Long', 'draws', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (232, 14, 'losses', '负场', 'int', 'Long', 'losses', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (233, 14, 'goals_for', '进球数', 'int', 'Long', 'goalsFor', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (234, 14, 'goals_against', '失球数', 'int', 'Long', 'goalsAgainst', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (235, 14, 'goal_difference', '净胜球', 'int', 'Long', 'goalDifference', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (236, 14, 'points', '积分', 'int', 'Long', 'points', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (237, 14, 'ranking_position', '排名位置', 'int', 'Long', 'rankingPosition', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (238, 14, 'home_record', '主场战绩', 'varchar(20)', 'String', 'homeRecord', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (239, 14, 'away_record', '客场战绩', 'varchar(20)', 'String', 'awayRecord', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 14, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (240, 14, 'last_5_games', '最近5场战绩', 'varchar(20)', 'String', 'last5Games', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 15, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (241, 14, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 16, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (242, 14, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 17, 'admin', '2025-12-07 16:12:37', '', '2025-12-08 01:24:05');
INSERT INTO `gen_table_column` VALUES (243, 15, 'job_log_id', '任务日志ID', 'bigint', 'Long', 'jobLogId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:14:29', '', NULL);
INSERT INTO `gen_table_column` VALUES (244, 15, 'job_name', '任务名称', 'varchar(64)', 'String', 'jobName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2025-12-07 16:14:29', '', NULL);
INSERT INTO `gen_table_column` VALUES (245, 15, 'job_group', '任务组名', 'varchar(64)', 'String', 'jobGroup', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-07 16:14:29', '', NULL);
INSERT INTO `gen_table_column` VALUES (246, 15, 'invoke_target', '调用目标字符串', 'varchar(500)', 'String', 'invokeTarget', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'textarea', '', 4, 'admin', '2025-12-07 16:14:29', '', NULL);
INSERT INTO `gen_table_column` VALUES (247, 15, 'job_message', '日志信息', 'varchar(500)', 'String', 'jobMessage', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 5, 'admin', '2025-12-07 16:14:29', '', NULL);
INSERT INTO `gen_table_column` VALUES (248, 15, 'status', '执行状态（0正常 1失败）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 6, 'admin', '2025-12-07 16:14:29', '', NULL);
INSERT INTO `gen_table_column` VALUES (249, 15, 'exception_info', '异常信息', 'varchar(2000)', 'String', 'exceptionInfo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 7, 'admin', '2025-12-07 16:14:29', '', NULL);
INSERT INTO `gen_table_column` VALUES (250, 15, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2025-12-07 16:14:29', '', NULL);
INSERT INTO `gen_table_column` VALUES (251, 16, 'config_id', '参数主键', 'int', 'Long', 'configId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (252, 16, 'config_name', '参数名称', 'varchar(100)', 'String', 'configName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (253, 16, 'config_key', '参数键名', 'varchar(100)', 'String', 'configKey', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (254, 16, 'config_value', '参数键值', 'varchar(500)', 'String', 'configValue', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 4, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (255, 16, 'config_type', '系统内置（Y是 N否）', 'char(1)', 'String', 'configType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 5, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (256, 16, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (257, 16, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 7, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (258, 16, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 8, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (259, 16, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 9, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (260, 16, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 10, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (261, 17, 'dict_code', '字典编码', 'bigint', 'Long', 'dictCode', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (262, 17, 'dict_sort', '字典排序', 'int', 'Long', 'dictSort', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (263, 17, 'dict_label', '字典标签', 'varchar(100)', 'String', 'dictLabel', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (264, 17, 'dict_value', '字典键值', 'varchar(100)', 'String', 'dictValue', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (265, 17, 'dict_type', '字典类型', 'varchar(100)', 'String', 'dictType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 5, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (266, 17, 'css_class', '样式属性（其他样式扩展）', 'varchar(100)', 'String', 'cssClass', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (267, 17, 'list_class', '表格回显样式', 'varchar(100)', 'String', 'listClass', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (268, 17, 'is_default', '是否默认（Y是 N否）', 'char(1)', 'String', 'isDefault', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (269, 17, 'status', '状态（0正常 1停用）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 9, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (270, 17, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (271, 17, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (272, 17, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (273, 17, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 13, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (274, 17, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 14, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (284, 19, 'job_id', '任务ID', 'bigint', 'Long', 'jobId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (285, 19, 'job_name', '任务名称', 'varchar(64)', 'String', 'jobName', '1', '0', '0', '1', NULL, NULL, NULL, 'LIKE', 'input', '', 2, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (286, 19, 'job_group', '任务组名', 'varchar(64)', 'String', 'jobGroup', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 3, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (287, 19, 'invoke_target', '调用目标字符串', 'varchar(500)', 'String', 'invokeTarget', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'textarea', '', 4, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (288, 19, 'cron_expression', 'cron执行表达式', 'varchar(255)', 'String', 'cronExpression', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (289, 19, 'misfire_policy', '计划执行错误策略（1立即执行 2执行一次 3放弃执行）', 'varchar(20)', 'String', 'misfirePolicy', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (290, 19, 'concurrent', '是否并发执行（0允许 1禁止）', 'char(1)', 'String', 'concurrent', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (291, 19, 'status', '状态（0正常 1暂停）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 8, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (292, 19, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (293, 19, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (294, 19, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 11, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (295, 19, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 12, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (296, 19, 'remark', '备注信息', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 13, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (306, 21, 'menu_id', '菜单ID', 'bigint', 'Long', 'menuId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (307, 21, 'menu_name', '菜单名称', 'varchar(50)', 'String', 'menuName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (308, 21, 'parent_id', '父菜单ID', 'bigint', 'Long', 'parentId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (309, 21, 'order_num', '显示顺序', 'int', 'Long', 'orderNum', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (310, 21, 'path', '路由地址', 'varchar(200)', 'String', 'path', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (311, 21, 'component', '组件路径', 'varchar(255)', 'String', 'component', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (312, 21, 'query', '路由参数', 'varchar(255)', 'String', 'query', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (313, 21, 'route_name', '路由名称', 'varchar(50)', 'String', 'routeName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 8, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (314, 21, 'is_frame', '是否为外链（0是 1否）', 'int', 'Long', 'isFrame', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (315, 21, 'is_cache', '是否缓存（0缓存 1不缓存）', 'int', 'Long', 'isCache', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (316, 21, 'menu_type', '菜单类型（M目录 C菜单 F按钮）', 'char(1)', 'String', 'menuType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 11, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (317, 21, 'visible', '菜单状态（0显示 1隐藏）', 'char(1)', 'String', 'visible', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (318, 21, 'status', '菜单状态（0正常 1停用）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 13, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (319, 21, 'perms', '权限标识', 'varchar(100)', 'String', 'perms', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 14, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (320, 21, 'icon', '菜单图标', 'varchar(100)', 'String', 'icon', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 15, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (321, 21, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 16, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (322, 21, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 17, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (323, 21, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 18, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (324, 21, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 19, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (325, 21, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 20, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (326, 22, 'notice_id', '公告ID', 'int', 'Long', 'noticeId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (327, 22, 'notice_title', '公告标题', 'varchar(50)', 'String', 'noticeTitle', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (328, 22, 'notice_type', '公告类型（1通知 2公告）', 'char(1)', 'String', 'noticeType', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'select', '', 3, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (329, 22, 'notice_content', '公告内容', 'longblob', 'String', 'noticeContent', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'editor', '', 4, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (330, 22, 'status', '公告状态（0正常 1关闭）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 5, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (331, 22, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (332, 22, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 7, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (333, 22, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 8, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (334, 22, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 9, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (335, 22, 'remark', '备注', 'varchar(255)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (336, 23, 'oper_id', '日志主键', 'bigint', 'Long', 'operId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (337, 23, 'title', '模块标题', 'varchar(50)', 'String', 'title', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (338, 23, 'business_type', '业务类型（0其它 1新增 2修改 3删除）', 'int', 'Long', 'businessType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 3, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (339, 23, 'method', '方法名称', 'varchar(200)', 'String', 'method', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (340, 23, 'request_method', '请求方式', 'varchar(10)', 'String', 'requestMethod', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (341, 23, 'operator_type', '操作类别（0其它 1后台用户 2手机端用户）', 'int', 'Long', 'operatorType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 6, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (342, 23, 'oper_name', '操作人员', 'varchar(50)', 'String', 'operName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 7, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (343, 23, 'dept_name', '部门名称', 'varchar(50)', 'String', 'deptName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 8, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (344, 23, 'oper_url', '请求URL', 'varchar(255)', 'String', 'operUrl', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (345, 23, 'oper_ip', '主机地址', 'varchar(128)', 'String', 'operIp', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (346, 23, 'oper_location', '操作地点', 'varchar(255)', 'String', 'operLocation', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (347, 23, 'oper_param', '请求参数', 'varchar(2000)', 'String', 'operParam', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 12, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (348, 23, 'json_result', '返回参数', 'varchar(2000)', 'String', 'jsonResult', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 13, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (349, 23, 'status', '操作状态（0正常 1异常）', 'int', 'Long', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 14, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (350, 23, 'error_msg', '错误消息', 'varchar(2000)', 'String', 'errorMsg', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 15, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (351, 23, 'oper_time', '操作时间', 'datetime', 'Date', 'operTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 16, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (352, 23, 'cost_time', '消耗时间', 'bigint', 'Long', 'costTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 17, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (353, 24, 'role_id', '角色ID', 'bigint', 'Long', 'roleId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (354, 24, 'role_name', '角色名称', 'varchar(30)', 'String', 'roleName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (355, 24, 'role_key', '角色权限字符串', 'varchar(100)', 'String', 'roleKey', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (356, 24, 'role_sort', '显示顺序', 'int', 'Long', 'roleSort', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (357, 24, 'data_scope', '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）', 'char(1)', 'String', 'dataScope', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (358, 24, 'menu_check_strictly', '菜单树选择项是否关联显示', 'tinyint(1)', 'Integer', 'menuCheckStrictly', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (359, 24, 'dept_check_strictly', '部门树选择项是否关联显示', 'tinyint(1)', 'Integer', 'deptCheckStrictly', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (360, 24, 'status', '角色状态（0正常 1停用）', 'char(1)', 'String', 'status', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'radio', '', 8, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (361, 24, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (362, 24, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (363, 24, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (364, 24, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (365, 24, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 13, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (366, 24, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 14, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (367, 25, 'role_id', '角色ID', 'bigint', 'Long', 'roleId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (368, 25, 'dept_id', '部门ID', 'bigint', 'Long', 'deptId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:14:36', '', NULL);
INSERT INTO `gen_table_column` VALUES (393, 28, 'role_id', '角色ID', 'bigint', 'Long', 'roleId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (394, 28, 'menu_id', '菜单ID', 'bigint', 'Long', 'menuId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (395, 29, 'user_id', '用户ID', 'bigint', 'Long', 'userId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (396, 29, 'dept_id', '部门ID', 'bigint', 'Long', 'deptId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (397, 29, 'user_name', '用户账号', 'varchar(30)', 'String', 'userName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (398, 29, 'nick_name', '用户昵称', 'varchar(30)', 'String', 'nickName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 4, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (399, 29, 'user_type', '用户类型（00系统用户）', 'varchar(2)', 'String', 'userType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 5, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (400, 29, 'email', '用户邮箱', 'varchar(50)', 'String', 'email', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (401, 29, 'phonenumber', '手机号码', 'varchar(11)', 'String', 'phonenumber', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (402, 29, 'sex', '用户性别（0男 1女 2未知）', 'char(1)', 'String', 'sex', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 8, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (403, 29, 'avatar', '头像地址', 'varchar(100)', 'String', 'avatar', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (404, 29, 'password', '密码', 'varchar(100)', 'String', 'password', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (405, 29, 'status', '账号状态（0正常 1停用）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 11, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (406, 29, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (407, 29, 'login_ip', '最后登录IP', 'varchar(128)', 'String', 'loginIp', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (408, 29, 'login_date', '最后登录时间', 'datetime', 'Date', 'loginDate', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 14, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (409, 29, 'pwd_update_date', '密码最后更新时间', 'datetime', 'Date', 'pwdUpdateDate', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 15, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (410, 29, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 16, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (411, 29, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 17, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (412, 29, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 18, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (413, 29, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 19, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (414, 29, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 20, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (415, 30, 'user_id', '用户ID', 'bigint', 'Long', 'userId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (416, 30, 'post_id', '岗位ID', 'bigint', 'Long', 'postId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (417, 31, 'user_id', '用户ID', 'bigint', 'Long', 'userId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-12-07 16:14:41', '', NULL);
INSERT INTO `gen_table_column` VALUES (418, 31, 'role_id', '角色ID', 'bigint', 'Long', 'roleId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 2, 'admin', '2025-12-07 16:14:41', '', NULL);

-- ----------------------------
-- Table structure for match_info
-- ----------------------------
DROP TABLE IF EXISTS `match_info`;
CREATE TABLE `match_info`  (
  `match_id` bigint NOT NULL AUTO_INCREMENT COMMENT '比赛ID',
  `match_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '比赛编号',
  `home_team_id` bigint NOT NULL COMMENT '主队ID',
  `away_team_id` bigint NOT NULL COMMENT '客队ID',
  `match_date` date NOT NULL COMMENT '比赛日期',
  `match_time` time NULL DEFAULT NULL COMMENT '比赛时间',
  `stadium` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '比赛场馆',
  `competition_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '赛事类型（联赛、杯赛等）',
  `round_number` int NULL DEFAULT NULL COMMENT '轮次',
  `home_score` int NULL DEFAULT 0 COMMENT '主队得分',
  `away_score` int NULL DEFAULT 0 COMMENT '客队得分',
  `home_points` int NULL DEFAULT 0 COMMENT '主队获得积分',
  `away_points` int NULL DEFAULT 0 COMMENT '客队获得积分',
  `result` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '比赛结果（H主胜 D平局 A客胜）',
  `match_status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0未开始 1进行中 2已结束 3取消）',
  `attendance` int NULL DEFAULT NULL COMMENT '观众人数',
  `referee` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '裁判',
  `weather` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '天气',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`match_id`) USING BTREE,
  UNIQUE INDEX `idx_match_code`(`match_code` ASC) USING BTREE,
  INDEX `idx_match_date`(`match_date` ASC) USING BTREE,
  INDEX `idx_home_team`(`home_team_id` ASC) USING BTREE,
  INDEX `idx_away_team`(`away_team_id` ASC) USING BTREE,
  INDEX `idx_match_status`(`match_status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '比赛信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of match_info
-- ----------------------------
INSERT INTO `match_info` VALUES (1, 'PL2023081201', 1, 2, '2023-08-12', '20:30:00', '老特拉福德球场', '英超联赛', 1, 2, 3, 0, 3, 'A', '2', 74312, '迈克尔·奥利弗', '晴', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);
INSERT INTO `match_info` VALUES (2, 'PL2023081902', 3, 4, '2023-08-19', '19:45:00', '安菲尔德球场', '英超联赛', 2, 4, 1, 3, 0, 'H', '2', 53394, '保罗·蒂尔尼', '多云', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);
INSERT INTO `match_info` VALUES (3, 'UCL2023092001', 2, 5, '2023-09-20', '21:00:00', '伊蒂哈德球场', '欧冠联赛', 1, 3, 1, 3, 0, 'H', '2', 51208, '达尼埃莱·奥萨托', '小雨', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);
INSERT INTO `match_info` VALUES (4, 'FA2023110501', 4, 1, '2023-11-05', '15:00:00', '斯坦福桥球场', '足总杯', 3, 1, 1, 1, 1, 'D', '2', 42876, '安东尼·泰勒', '晴', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);
INSERT INTO `match_info` VALUES (5, 'PL2024012003', 3, 2, '2024-01-20', '20:30:00', '安菲尔德球场', '英超联赛', 20, 0, 0, 0, 0, '', '0', 54078, '马丁·阿特金森', '阴', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);

-- ----------------------------
-- Table structure for player_detail
-- ----------------------------
DROP TABLE IF EXISTS `player_detail`;
CREATE TABLE `player_detail`  (
  `player_id` bigint NOT NULL AUTO_INCREMENT COMMENT '球员ID',
  `user_id` bigint NOT NULL COMMENT '关联用户ID（sys_user.user_id）',
  `team_id` bigint NULL DEFAULT NULL COMMENT '所属球队ID',
  `position` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '场上位置',
  `height` decimal(4, 1) NULL DEFAULT NULL COMMENT '身高(cm)',
  `weight` decimal(4, 1) NULL DEFAULT NULL COMMENT '体重(kg)',
  `nationality` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '国籍',
  `preferred_foot` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '惯用脚（L左脚 R右脚 B双脚）',
  `total_goals` int NULL DEFAULT 0 COMMENT '总进球数',
  `total_assists` int NULL DEFAULT 0 COMMENT '总助攻数',
  `total_yellow_cards` int NULL DEFAULT 0 COMMENT '总黄牌数',
  `total_red_cards` int NULL DEFAULT 0 COMMENT '总红牌数',
  `total_playing_time` int NULL DEFAULT 0 COMMENT '总出场时间(分钟)',
  `avg_rating` decimal(3, 1) NULL DEFAULT 0.0 COMMENT '平均评分',
  `photo_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '照片URL',
  `is_captain` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '是否队长（0否 1是）',
  `playing_status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1受伤 2停赛）',
  `contract_start` date NULL DEFAULT NULL COMMENT '合同开始日期',
  `contract_end` date NULL DEFAULT NULL COMMENT '合同结束日期',
  `market_value` decimal(12, 2) NULL DEFAULT NULL COMMENT '市场价值',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`player_id`) USING BTREE,
  UNIQUE INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_team_id`(`team_id` ASC) USING BTREE,
  INDEX `idx_playing_status`(`playing_status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '球员详细信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of player_detail
-- ----------------------------
INSERT INTO `player_detail` VALUES (1, 2, 1, '中后卫', 194.0, 95.0, '英格兰', 'R', 13, 8, 27, 3, 8680, 6.4, 'https://api.dicebear.com/7.x/avataaars/svg?seed=maguire&backgroundColor=b6e3f4', '1', '0', '2019-08-01', '2026-06-30', 3500.00, 'admin', '2025-12-08 21:51:53', '', '2026-07-07 02:55:21', NULL);
INSERT INTO `player_detail` VALUES (2, 3, 2, '中场', 171.0, 68.0, '比利时', 'R', 65, 102, 42, 2, 12000, 8.7, 'https://api.dicebear.com/7.x/avataaars/svg?seed=debruyne&backgroundColor=ffd5dc', '0', '0', '2015-08-30', '2027-06-30', 12000.00, 'admin', '2025-12-08 21:51:53', '', '2026-07-07 02:55:21', NULL);
INSERT INTO `player_detail` VALUES (3, 4, 3, '右边锋', 175.0, 71.0, '埃及', 'L', 190, 62, 31, 1, 11680, 8.9, 'https://api.dicebear.com/7.x/avataaars/svg?seed=salah&backgroundColor=ffdfbf', '0', '0', '2017-06-23', '2025-06-30', 15000.00, 'admin', '2025-12-08 21:51:53', '', '2026-07-07 02:55:21', NULL);
INSERT INTO `player_detail` VALUES (4, 9, 4, '后腰', 181.0, 77.0, '德国', 'R', 48, 33, 18, 0, 7380, 8.3, 'https://api.dicebear.com/7.x/avataaars/svg?seed=kante&backgroundColor=c0aede', '0', '0', '2016-07-16', '2025-06-30', 8000.00, 'admin', '2025-12-08 21:51:53', '', '2026-07-07 02:55:21', NULL);
INSERT INTO `player_detail` VALUES (5, 10, 5, '前锋', 185.0, 74.0, '挪威', 'R', 86, 42, 12, 1, 5800, 8.9, 'https://api.dicebear.com/7.x/avataaars/svg?seed=haaland&backgroundColor=d1d4f9', '0', '0', '2022-07-01', '2027-06-30', 18000.00, 'admin', '2025-12-08 21:51:53', '', '2026-07-07 02:55:21', NULL);

-- ----------------------------
-- Table structure for player_match_stats
-- ----------------------------
DROP TABLE IF EXISTS `player_match_stats`;
CREATE TABLE `player_match_stats`  (
  `stat_id` bigint NOT NULL AUTO_INCREMENT COMMENT '统计ID',
  `match_id` bigint NOT NULL COMMENT '比赛ID',
  `player_id` bigint NOT NULL COMMENT '球员ID',
  `team_id` bigint NOT NULL COMMENT '球队ID',
  `is_starting` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '是否首发（0否 1是）',
  `playing_time` int NULL DEFAULT 0 COMMENT '出场时间(分钟)',
  `goals` int NULL DEFAULT 0 COMMENT '进球数',
  `assists` int NULL DEFAULT 0 COMMENT '助攻数',
  `shots` int NULL DEFAULT 0 COMMENT '射门次数',
  `shots_on_target` int NULL DEFAULT 0 COMMENT '射正次数',
  `passes` int NULL DEFAULT 0 COMMENT '传球次数',
  `successful_passes` int NULL DEFAULT 0 COMMENT '成功传球次数',
  `possession_time` int NULL DEFAULT 0 COMMENT '控球时间(秒)',
  `tackles` int NULL DEFAULT 0 COMMENT '抢断次数',
  `interceptions` int NULL DEFAULT 0 COMMENT '拦截次数',
  `fouls` int NULL DEFAULT 0 COMMENT '犯规次数',
  `yellow_cards` int NULL DEFAULT 0 COMMENT '黄牌数',
  `red_cards` int NULL DEFAULT 0 COMMENT '红牌数',
  `saves` int NULL DEFAULT 0 COMMENT '扑救次数（守门员）',
  `rating` decimal(3, 1) NULL DEFAULT 0.0 COMMENT '本场评分',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`stat_id`) USING BTREE,
  UNIQUE INDEX `idx_match_player`(`match_id` ASC, `player_id` ASC) USING BTREE,
  INDEX `idx_player_match`(`player_id` ASC, `match_id` ASC) USING BTREE,
  INDEX `idx_team_match`(`team_id` ASC, `match_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '球员比赛数据表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of player_match_stats
-- ----------------------------
INSERT INTO `player_match_stats` VALUES (1, 1, 1, 1, '1', 90, 1, 0, 3, 1, 45, 32, 320, 4, 2, 3, 1, 0, 0, 6.5, 'admin', '2025-12-08 21:51:54');
INSERT INTO `player_match_stats` VALUES (2, 1, 3, 2, '1', 90, 1, 2, 6, 4, 78, 69, 510, 2, 1, 1, 0, 0, 0, 9.2, 'admin', '2025-12-08 21:51:54');
INSERT INTO `player_match_stats` VALUES (3, 2, 4, 3, '1', 90, 2, 1, 8, 5, 52, 47, 420, 1, 0, 0, 0, 0, 0, 8.8, 'admin', '2025-12-08 21:51:54');
INSERT INTO `player_match_stats` VALUES (4, 3, 3, 2, '1', 90, 0, 2, 5, 3, 82, 75, 550, 3, 1, 0, 0, 0, 0, 8.6, 'admin', '2025-12-08 21:51:54');
INSERT INTO `player_match_stats` VALUES (5, 4, 1, 1, '1', 90, 0, 0, 2, 0, 51, 43, 380, 5, 3, 2, 1, 0, 0, 6.2, 'admin', '2025-12-08 21:51:54');
INSERT INTO `player_match_stats` VALUES (6, 4, 4, 4, '1', 90, 1, 0, 4, 2, 36, 29, 280, 8, 4, 1, 0, 0, 0, 7.7, 'admin', '2025-12-08 21:51:54');

-- ----------------------------
-- Table structure for qrtz_blob_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_blob_triggers`;
CREATE TABLE `qrtz_blob_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `blob_data` blob NULL COMMENT '存放持久化Trigger对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'Blob类型的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_blob_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_calendars
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_calendars`;
CREATE TABLE `qrtz_calendars`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '日历信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_calendars
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_cron_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_cron_triggers`;
CREATE TABLE `qrtz_cron_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `cron_expression` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'cron表达式',
  `time_zone_id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '时区',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'Cron类型的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_cron_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_fired_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_fired_triggers`;
CREATE TABLE `qrtz_fired_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint NOT NULL COMMENT '触发的时间',
  `sched_time` bigint NOT NULL COMMENT '定时器制定的时间',
  `priority` int NOT NULL COMMENT '优先级',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '已触发的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_fired_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_job_details
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_job_details`;
CREATE TABLE `qrtz_job_details`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '任务详细信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_job_details
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_locks
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_locks`;
CREATE TABLE `qrtz_locks`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '存储的悲观锁信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_locks
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_paused_trigger_grps
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
CREATE TABLE `qrtz_paused_trigger_grps`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '暂停的触发器表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_paused_trigger_grps
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_scheduler_state
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_scheduler_state`;
CREATE TABLE `qrtz_scheduler_state`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '调度器状态表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_scheduler_state
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simple_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simple_triggers`;
CREATE TABLE `qrtz_simple_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `repeat_count` bigint NOT NULL COMMENT '重复的次数统计',
  `repeat_interval` bigint NOT NULL COMMENT '重复的间隔时间',
  `times_triggered` bigint NOT NULL COMMENT '已经触发的次数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '简单触发器的信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_simple_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simprop_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
CREATE TABLE `qrtz_simprop_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `str_prop_1` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
  `str_prop_2` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
  `str_prop_3` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
  `int_prop_1` int NULL DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
  `int_prop_2` int NULL DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
  `long_prop_1` bigint NULL DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
  `long_prop_2` bigint NULL DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
  `dec_prop_1` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
  `dec_prop_2` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
  `bool_prop_1` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
  `bool_prop_2` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '同步机制的行锁表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_simprop_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_triggers`;
CREATE TABLE `qrtz_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的名字',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器所属组的名字',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `next_fire_time` bigint NULL DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
  `prev_fire_time` bigint NULL DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
  `priority` int NULL DEFAULT NULL COMMENT '优先级',
  `trigger_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器状态',
  `trigger_type` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的类型',
  `start_time` bigint NOT NULL COMMENT '开始时间',
  `end_time` bigint NULL DEFAULT NULL COMMENT '结束时间',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '日程表名称',
  `misfire_instr` smallint NULL DEFAULT NULL COMMENT '补偿执行的策略',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  INDEX `sched_name`(`sched_name` ASC, `job_name` ASC, `job_group` ASC) USING BTREE,
  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '触发器详细信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '参数配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2025-12-07 16:02:14', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2025-12-07 16:02:14', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2025-12-07 16:02:14', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'true', 'Y', 'admin', '2025-12-07 16:02:14', '', NULL, '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'false', 'Y', 'admin', '2025-12-07 16:02:14', '', NULL, '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2025-12-07 16:02:14', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
INSERT INTO `sys_config` VALUES (7, '用户管理-初始密码修改策略', 'sys.account.initPasswordModify', '1', 'Y', 'admin', '2025-12-07 16:02:14', '', NULL, '0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框');
INSERT INTO `sys_config` VALUES (8, '用户管理-账号密码更新周期', 'sys.account.passwordValidateDays', '0', 'Y', 'admin', '2025-12-07 16:02:14', '', NULL, '密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 200 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '部门表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '若依科技', 0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-07 16:02:13', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-07 16:02:13', '', NULL);
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-07 16:02:13', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '研发部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-07 16:02:13', '', NULL);
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-07 16:02:13', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '测试部门', 3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-07 16:02:13', '', NULL);
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-07 16:02:13', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-07 16:02:13', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-07 16:02:13', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2025-12-07 16:02:13', '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 123 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典数据表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (100, 1, '正常', '0', 'football_team_status', '', 'primary', 'Y', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (101, 2, '停用', '1', 'football_team_status', '', 'danger', 'N', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (102, 1, '正常', '0', 'player_playing_status', '', 'primary', 'Y', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (103, 2, '受伤', '1', 'player_playing_status', '', 'warning', 'N', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '受伤状态');
INSERT INTO `sys_dict_data` VALUES (104, 3, '停赛', '2', 'player_playing_status', '', 'danger', 'N', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '停赛状态');
INSERT INTO `sys_dict_data` VALUES (105, 1, '未开始', '0', 'match_status', '', 'info', 'Y', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '未开始');
INSERT INTO `sys_dict_data` VALUES (106, 2, '进行中', '1', 'match_status', '', 'success', 'N', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '进行中');
INSERT INTO `sys_dict_data` VALUES (107, 3, '已结束', '2', 'match_status', '', 'primary', 'N', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '已结束');
INSERT INTO `sys_dict_data` VALUES (108, 4, '取消', '3', 'match_status', '', 'danger', 'N', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '取消');
INSERT INTO `sys_dict_data` VALUES (109, 1, '左脚', 'L', 'preferred_foot', '', '', 'Y', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '左脚');
INSERT INTO `sys_dict_data` VALUES (110, 2, '右脚', 'R', 'preferred_foot', '', '', 'N', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '右脚');
INSERT INTO `sys_dict_data` VALUES (111, 3, '双脚', 'B', 'preferred_foot', '', '', 'N', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '双脚');
INSERT INTO `sys_dict_data` VALUES (112, 1, '主胜', 'H', 'match_result', '', 'success', 'Y', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '主队胜');
INSERT INTO `sys_dict_data` VALUES (113, 2, '平局', 'D', 'match_result', '', 'warning', 'N', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '平局');
INSERT INTO `sys_dict_data` VALUES (114, 3, '客胜', 'A', 'match_result', '', 'info', 'N', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '客队胜');
INSERT INTO `sys_dict_data` VALUES (115, 1, '未回复', '0', 'message_status', '', 'info', 'Y', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '未回复');
INSERT INTO `sys_dict_data` VALUES (116, 2, '已回复', '1', 'message_status', '', 'success', 'N', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '已回复');
INSERT INTO `sys_dict_data` VALUES (117, 3, '已删除', '2', 'message_status', '', 'danger', 'N', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '已删除');
INSERT INTO `sys_dict_data` VALUES (118, 1, '新闻', '0', 'news_type', '', '', 'Y', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '新闻');
INSERT INTO `sys_dict_data` VALUES (119, 2, '公告', '1', 'news_type', '', '', 'N', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (120, 3, '战报', '2', 'news_type', '', '', 'N', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '战报');
INSERT INTO `sys_dict_data` VALUES (121, 1, '进行中', '0', 'competition_status', '', 'success', 'Y', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '进行中');
INSERT INTO `sys_dict_data` VALUES (122, 2, '已结束', '1', 'competition_status', '', 'primary', 'N', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '已结束');

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典类型表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '登录状态列表');
INSERT INTO `sys_dict_type` VALUES (11, '球队状态', 'football_team_status', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '球队状态列表');
INSERT INTO `sys_dict_type` VALUES (12, '球员状态', 'player_playing_status', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '球员比赛状态列表');
INSERT INTO `sys_dict_type` VALUES (13, '比赛状态', 'match_status', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '比赛状态列表');
INSERT INTO `sys_dict_type` VALUES (14, '惯用脚', 'preferred_foot', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '球员惯用脚');
INSERT INTO `sys_dict_type` VALUES (15, '比赛结果', 'match_result', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '比赛结果');
INSERT INTO `sys_dict_type` VALUES (16, '留言状态', 'message_status', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '留言状态');
INSERT INTO `sys_dict_type` VALUES (17, '新闻类型', 'news_type', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '新闻类型');
INSERT INTO `sys_dict_type` VALUES (18, '赛事状态', 'competition_status', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '赛事状态');

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '定时任务调度表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2025-12-07 16:02:14', '', NULL, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '异常信息',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  INDEX `idx_sys_logininfor_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_logininfor_lt`(`login_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 139 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统访问记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-12-07 16:06:19');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-07 16:06:24');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-07 22:20:47');
INSERT INTO `sys_logininfor` VALUES (103, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 00:07:33');
INSERT INTO `sys_logininfor` VALUES (104, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 00:45:14');
INSERT INTO `sys_logininfor` VALUES (105, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 01:56:18');
INSERT INTO `sys_logininfor` VALUES (106, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-12-08 02:28:05');
INSERT INTO `sys_logininfor` VALUES (107, 'ry', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 02:28:14');
INSERT INTO `sys_logininfor` VALUES (108, 'ry', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-12-08 02:28:29');
INSERT INTO `sys_logininfor` VALUES (109, 'ry', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 02:28:33');
INSERT INTO `sys_logininfor` VALUES (110, 'ry', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-12-08 02:28:38');
INSERT INTO `sys_logininfor` VALUES (111, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 02:28:45');
INSERT INTO `sys_logininfor` VALUES (112, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 14:17:23');
INSERT INTO `sys_logininfor` VALUES (113, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 21:54:37');
INSERT INTO `sys_logininfor` VALUES (114, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-08 22:29:47');
INSERT INTO `sys_logininfor` VALUES (115, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-09 01:12:46');
INSERT INTO `sys_logininfor` VALUES (116, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-12-09 01:14:01');
INSERT INTO `sys_logininfor` VALUES (117, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '验证码错误', '2025-12-09 01:14:52');
INSERT INTO `sys_logininfor` VALUES (118, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-09 01:14:56');
INSERT INTO `sys_logininfor` VALUES (119, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-12-09 01:25:59');
INSERT INTO `sys_logininfor` VALUES (120, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '验证码错误', '2025-12-09 01:27:52');
INSERT INTO `sys_logininfor` VALUES (121, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-09 01:27:55');
INSERT INTO `sys_logininfor` VALUES (122, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-12-09 01:28:40');
INSERT INTO `sys_logininfor` VALUES (123, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-09 01:28:53');
INSERT INTO `sys_logininfor` VALUES (124, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-12-09 01:32:15');
INSERT INTO `sys_logininfor` VALUES (125, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-09 01:32:20');
INSERT INTO `sys_logininfor` VALUES (126, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2025-12-09 01:32:27');
INSERT INTO `sys_logininfor` VALUES (127, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-09 01:32:33');
INSERT INTO `sys_logininfor` VALUES (128, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-10 15:43:01');
INSERT INTO `sys_logininfor` VALUES (129, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '验证码已失效', '2025-12-11 18:32:35');
INSERT INTO `sys_logininfor` VALUES (130, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-11 18:32:40');
INSERT INTO `sys_logininfor` VALUES (131, 'admin', '192.168.1.184', '内网IP', 'Chrome 14', 'Windows 10', '1', '验证码已失效', '2025-12-11 19:03:41');
INSERT INTO `sys_logininfor` VALUES (132, 'admin', '192.168.1.184', '内网IP', 'Chrome 14', 'Windows 10', '1', '验证码错误', '2025-12-11 19:03:47');
INSERT INTO `sys_logininfor` VALUES (133, 'admin', '192.168.1.184', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-11 19:03:51');
INSERT INTO `sys_logininfor` VALUES (134, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-11 19:09:43');
INSERT INTO `sys_logininfor` VALUES (135, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2025-12-11 21:57:32');
INSERT INTO `sys_logininfor` VALUES (136, 'admin', '127.0.0.1', '内网IP', 'Chrome 15', 'Windows 10', '0', '登录成功', '2026-07-06 16:09:43');
INSERT INTO `sys_logininfor` VALUES (137, 'admin', '127.0.0.1', '内网IP', 'Chrome 15', 'Windows 10', '0', '登录成功', '2026-07-06 23:13:02');
INSERT INTO `sys_logininfor` VALUES (138, 'admin', '127.0.0.1', '内网IP', 'Chrome 15', 'Windows 10', '0', '登录成功', '2026-07-07 01:09:17');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '路由名称',
  `is_frame` int NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2150 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '菜单权限表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 7, 'system', NULL, '', '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2025-12-07 16:02:14', 'admin', '2025-12-08 02:23:48', '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 13, 'monitor', NULL, '', '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin', '2025-12-07 16:02:14', 'admin', '2025-12-08 02:26:49', '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 10, 'tool', NULL, '', '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2025-12-07 16:02:14', 'admin', '2025-12-08 02:26:57', '系统工具目录');
INSERT INTO `sys_menu` VALUES (4, '若依官网', 0, 4, '1', NULL, '', '', 1, 0, 'M', '1', '1', '', 'guide', 'admin', '2025-12-07 16:02:14', 'admin', '2025-12-08 00:35:41', '若依官网地址');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2025-12-07 16:02:14', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2025-12-07 16:02:14', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2025-12-07 16:02:14', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2025-12-07 16:02:14', '', NULL, '部门管理菜单');
INSERT INTO `sys_menu` VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'admin', '2025-12-07 16:02:14', '', NULL, '岗位管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2025-12-07 16:02:14', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2025-12-07 16:02:14', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2025-12-07 16:02:14', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2025-12-07 16:02:14', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2025-12-07 16:02:14', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', '', 1, 0, 'C', '1', '1', 'monitor:job:list', 'job', 'admin', '2025-12-07 16:02:14', 'admin', '2025-12-08 01:58:45', '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', '', 1, 0, 'C', '1', '1', 'monitor:druid:list', 'druid', 'admin', '2025-12-07 16:02:14', 'admin', '2025-12-08 01:58:41', '数据监控菜单');
INSERT INTO `sys_menu` VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', '', 1, 0, 'C', '1', '1', 'monitor:server:list', 'server', 'admin', '2025-12-07 16:02:14', 'admin', '2025-12-08 01:58:35', '服务监控菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', '', 1, 0, 'C', '1', '1', 'monitor:cache:list', 'redis', 'admin', '2025-12-07 16:02:14', 'admin', '2025-12-08 01:58:30', '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', '', 1, 0, 'C', '1', '1', 'monitor:cache:list', 'redis-list', 'admin', '2025-12-07 16:02:14', 'admin', '2025-12-08 01:58:25', '缓存列表菜单');
INSERT INTO `sys_menu` VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2025-12-07 16:02:14', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2025-12-07 16:02:14', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2025-12-07 16:02:14', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2025-12-07 16:02:14', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2025-12-07 16:02:14', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '部门查询', 103, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门新增', 103, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门修改', 103, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门删除', 103, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '岗位查询', 104, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1021, '岗位新增', 104, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1022, '岗位修改', 104, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1023, '岗位删除', 104, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1024, '岗位导出', 104, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '参数查询', 106, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数新增', 106, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数修改', 106, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数删除', 106, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数导出', 106, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '公告查询', 107, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告新增', 107, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告修改', 107, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告删除', 107, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '操作查询', 500, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作删除', 500, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '日志导出', 500, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '登录查询', 501, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录删除', 501, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '日志导出', 501, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '账户解锁', 501, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2025-12-07 16:02:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2000, '赛事类型', 0, 0, 'typeck', 'system/typeck/index', NULL, '', 1, 0, 'C', '0', '0', 'system:typeck:list', 'build', 'admin', '2025-12-07 16:16:47', 'admin', '2025-12-07 22:35:54', '赛事类型菜单');
INSERT INTO `sys_menu` VALUES (2001, '赛事类型查询', 2000, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:typeck:query', '#', 'admin', '2025-12-07 16:16:47', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2002, '赛事类型新增', 2000, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:typeck:add', '#', 'admin', '2025-12-07 16:16:47', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2003, '赛事类型修改', 2000, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:typeck:edit', '#', 'admin', '2025-12-07 16:16:47', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2004, '赛事类型删除', 2000, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:typeck:remove', '#', 'admin', '2025-12-07 16:16:47', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2005, '赛事类型导出', 2000, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:typeck:export', '#', 'admin', '2025-12-07 16:16:47', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2090, '球迷留言', 0, 5, 'messagesck', 'system/messagesck/index', NULL, '', 1, 0, 'C', '0', '0', 'system:messagesck:list', 'email', 'admin', '2025-12-08 00:38:21', 'admin', '2025-12-08 02:27:20', '球迷留言菜单');
INSERT INTO `sys_menu` VALUES (2091, '球迷留言查询', 2090, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:messagesck:query', '#', 'admin', '2025-12-08 00:38:21', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2092, '球迷留言新增', 2090, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:messagesck:add', '#', 'admin', '2025-12-08 00:38:21', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2093, '球迷留言修改', 2090, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:messagesck:edit', '#', 'admin', '2025-12-08 00:38:21', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2094, '球迷留言删除', 2090, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:messagesck:remove', '#', 'admin', '2025-12-08 00:38:21', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2095, '球迷留言导出', 2090, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:messagesck:export', '#', 'admin', '2025-12-08 00:38:21', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2096, '足球新闻公告', 0, 1, 'newsck', 'system/newsck/index', NULL, '', 1, 0, 'C', '0', '0', 'system:newsck:list', 'documentation', 'admin', '2025-12-08 00:57:08', 'admin', '2025-12-08 01:02:59', '足球新闻公告菜单');
INSERT INTO `sys_menu` VALUES (2097, '足球新闻公告查询', 2096, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:newsck:query', '#', 'admin', '2025-12-08 00:57:08', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2098, '足球新闻公告新增', 2096, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:newsck:add', '#', 'admin', '2025-12-08 00:57:08', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2099, '足球新闻公告修改', 2096, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:newsck:edit', '#', 'admin', '2025-12-08 00:57:08', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2100, '足球新闻公告删除', 2096, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:newsck:remove', '#', 'admin', '2025-12-08 00:57:08', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2101, '足球新闻公告导出', 2096, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:newsck:export', '#', 'admin', '2025-12-08 00:57:08', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2108, '转会记录', 0, 3, 'recordck', 'system/recordck/index', NULL, '', 1, 0, 'C', '0', '0', 'system:recordck:list', 'button', 'admin', '2025-12-08 00:59:40', 'admin', '2025-12-08 02:25:59', '转会记录菜单');
INSERT INTO `sys_menu` VALUES (2109, '转会记录查询', 2108, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:recordck:query', '#', 'admin', '2025-12-08 00:59:40', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2110, '转会记录新增', 2108, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:recordck:add', '#', 'admin', '2025-12-08 00:59:40', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2111, '转会记录修改', 2108, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:recordck:edit', '#', 'admin', '2025-12-08 00:59:40', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2112, '转会记录删除', 2108, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:recordck:remove', '#', 'admin', '2025-12-08 00:59:40', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2113, '转会记录导出', 2108, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:recordck:export', '#', 'admin', '2025-12-08 00:59:40', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2114, '球队信息', 0, 1, 'teamck', 'system/teamck/index', NULL, '', 1, 0, 'C', '0', '0', 'system:teamck:list', 'date', 'admin', '2025-12-08 00:59:46', 'admin', '2025-12-08 02:26:14', '球队信息菜单');
INSERT INTO `sys_menu` VALUES (2115, '球队信息查询', 2114, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:teamck:query', '#', 'admin', '2025-12-08 00:59:46', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2116, '球队信息新增', 2114, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:teamck:add', '#', 'admin', '2025-12-08 00:59:46', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2117, '球队信息修改', 2114, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:teamck:edit', '#', 'admin', '2025-12-08 00:59:46', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2118, '球队信息删除', 2114, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:teamck:remove', '#', 'admin', '2025-12-08 00:59:46', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2119, '球队信息导出', 2114, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:teamck:export', '#', 'admin', '2025-12-08 00:59:46', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2126, '比赛信息', 0, 0, 'infock', 'system/infock/index', NULL, '', 1, 0, 'C', '0', '0', 'system:infock:list', 'chart', 'admin', '2025-12-08 01:17:42', 'admin', '2025-12-08 01:21:34', '比赛信息菜单');
INSERT INTO `sys_menu` VALUES (2127, '比赛信息查询', 2126, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:infock:query', '#', 'admin', '2025-12-08 01:17:42', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2128, '比赛信息新增', 2126, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:infock:add', '#', 'admin', '2025-12-08 01:17:42', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2129, '比赛信息修改', 2126, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:infock:edit', '#', 'admin', '2025-12-08 01:17:42', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2130, '比赛信息删除', 2126, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:infock:remove', '#', 'admin', '2025-12-08 01:17:42', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2131, '比赛信息导出', 2126, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:infock:export', '#', 'admin', '2025-12-08 01:17:42', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2132, '球员详细信息', 0, 5, 'detailck', 'system/detailck/index', NULL, '', 1, 0, 'C', '0', '0', 'system:detailck:list', '404', 'admin', '2025-12-08 01:28:43', 'admin', '2025-12-08 22:37:31', '球员详细信息菜单');
INSERT INTO `sys_menu` VALUES (2133, '球员详细信息查询', 2132, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:detailck:query', '#', 'admin', '2025-12-08 01:28:43', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2134, '球员详细信息新增', 2132, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:detailck:add', '#', 'admin', '2025-12-08 01:28:43', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2135, '球员详细信息修改', 2132, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:detailck:edit', '#', 'admin', '2025-12-08 01:28:43', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2136, '球员详细信息删除', 2132, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:detailck:remove', '#', 'admin', '2025-12-08 01:28:43', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2137, '球员详细信息导出', 2132, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:detailck:export', '#', 'admin', '2025-12-08 01:28:43', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2138, '球队积分排名', 0, 1, 'rankingck', 'system/rankingck/index', NULL, '', 1, 0, 'C', '0', '0', 'system:rankingck:list', 'date-range', 'admin', '2025-12-08 01:28:49', 'admin', '2025-12-08 02:25:53', '球队积分排名菜单');
INSERT INTO `sys_menu` VALUES (2139, '球队积分排名查询', 2138, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:rankingck:query', '#', 'admin', '2025-12-08 01:28:49', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2140, '球队积分排名新增', 2138, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:rankingck:add', '#', 'admin', '2025-12-08 01:28:49', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2141, '球队积分排名修改', 2138, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:rankingck:edit', '#', 'admin', '2025-12-08 01:28:49', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2142, '球队积分排名删除', 2138, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:rankingck:remove', '#', 'admin', '2025-12-08 01:28:49', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2143, '球队积分排名导出', 2138, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:rankingck:export', '#', 'admin', '2025-12-08 01:28:49', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2144, '球员比赛数据', 2138, 1, 'statsck', 'system/statsck/index', NULL, '', 1, 0, 'C', '0', '0', 'system:statsck:list', '#', 'admin', '2025-12-08 01:28:56', 'admin', '2025-12-08 02:01:46', '球员比赛数据菜单');
INSERT INTO `sys_menu` VALUES (2145, '球员比赛数据查询', 2144, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:statsck:query', '#', 'admin', '2025-12-08 01:28:56', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2146, '球员比赛数据新增', 2144, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:statsck:add', '#', 'admin', '2025-12-08 01:28:56', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2147, '球员比赛数据修改', 2144, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:statsck:edit', '#', 'admin', '2025-12-08 01:28:56', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2148, '球员比赛数据删除', 2144, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:statsck:remove', '#', 'admin', '2025-12-08 01:28:56', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2149, '球员比赛数据导出', 2144, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'system:statsck:export', '#', 'admin', '2025-12-08 01:28:56', '', NULL, '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '通知公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  INDEX `idx_sys_oper_log_bt`(`business_type` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_ot`(`oper_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 65 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '操作日志记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (1, '操作日志', 9, 'com.ruoyi.web.controller.monitor.SysOperlogController.clean()', 'DELETE', 1, 'admin', '研发部门', '/monitor/operlog/clean', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:22:37', 98);
INSERT INTO `sys_oper_log` VALUES (2, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"detailck\",\"className\":\"PlayerDetail\",\"columns\":[{\"capJavaField\":\"PlayerId\",\"columnComment\":\"球员ID\",\"columnId\":180,\"columnName\":\"player_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 16:12:37\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"playerId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"关联用户ID（sys_user.user_id）\",\"columnId\":181,\"columnName\":\"user_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 16:12:37\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"TeamId\",\"columnComment\":\"所属球队ID\",\"columnId\":182,\"columnName\":\"team_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 16:12:37\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"teamId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Height\",\"columnComment\":\"身高(cm)\",\"columnId\":183,\"columnName\":\"height\",\"columnType\":\"decimal(4,1)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 16:12:37\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:23:12', 70);
INSERT INTO `sys_oper_log` VALUES (3, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"statsck\",\"className\":\"PlayerMatchStats\",\"columns\":[{\"capJavaField\":\"StatId\",\"columnComment\":\"统计ID\",\"columnId\":204,\"columnName\":\"stat_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 16:12:37\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"statId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"MatchId\",\"columnComment\":\"比赛ID\",\"columnId\":205,\"columnName\":\"match_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 16:12:37\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"matchId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"PlayerId\",\"columnComment\":\"球员ID\",\"columnId\":206,\"columnName\":\"player_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 16:12:37\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"playerId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"TeamId\",\"columnComment\":\"球队ID\",\"columnId\":207,\"columnName\":\"team_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 16:12:37\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaFi', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:23:42', 41);
INSERT INTO `sys_oper_log` VALUES (4, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"rankingck\",\"className\":\"TeamRanking\",\"columns\":[{\"capJavaField\":\"RankingId\",\"columnComment\":\"排名ID\",\"columnId\":226,\"columnName\":\"ranking_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 16:12:37\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"rankingId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"TeamId\",\"columnComment\":\"球队ID\",\"columnId\":227,\"columnName\":\"team_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 16:12:37\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"teamId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Season\",\"columnComment\":\"赛季\",\"columnId\":228,\"columnName\":\"season\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 16:12:37\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"season\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"MatchesPlayed\",\"columnComment\":\"比赛场次\",\"columnId\":229,\"columnName\":\"matches_played\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 16:12:37\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:24:05', 35);
INSERT INTO `sys_oper_log` VALUES (5, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"player_detail\"}', NULL, 0, NULL, '2025-12-08 01:24:14', 151);
INSERT INTO `sys_oper_log` VALUES (6, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"player_match_stats\"}', NULL, 0, NULL, '2025-12-08 01:24:16', 45);
INSERT INTO `sys_oper_log` VALUES (7, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"team_ranking\"}', NULL, 0, NULL, '2025-12-08 01:24:18', 27);
INSERT INTO `sys_oper_log` VALUES (8, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/112', '127.0.0.1', '内网IP', '112 ', '{\"msg\":\"菜单已分配,不允许删除\",\"code\":601}', 0, NULL, '2025-12-08 01:58:10', 10);
INSERT INTO `sys_oper_log` VALUES (9, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/111', '127.0.0.1', '内网IP', '111 ', '{\"msg\":\"菜单已分配,不允许删除\",\"code\":601}', 0, NULL, '2025-12-08 01:58:12', 4);
INSERT INTO `sys_oper_log` VALUES (10, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"monitor/cache/list\",\"createTime\":\"2025-12-07 16:02:14\",\"icon\":\"redis-list\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":114,\"menuName\":\"缓存列表\",\"menuType\":\"C\",\"orderNum\":6,\"params\":{},\"parentId\":2,\"path\":\"cacheList\",\"perms\":\"monitor:cache:list\",\"query\":\"\",\"routeName\":\"\",\"status\":\"1\",\"updateBy\":\"admin\",\"visible\":\"1\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:58:25', 127);
INSERT INTO `sys_oper_log` VALUES (11, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"monitor/cache/index\",\"createTime\":\"2025-12-07 16:02:14\",\"icon\":\"redis\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":113,\"menuName\":\"缓存监控\",\"menuType\":\"C\",\"orderNum\":5,\"params\":{},\"parentId\":2,\"path\":\"cache\",\"perms\":\"monitor:cache:list\",\"query\":\"\",\"routeName\":\"\",\"status\":\"1\",\"updateBy\":\"admin\",\"visible\":\"1\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:58:30', 15);
INSERT INTO `sys_oper_log` VALUES (12, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"monitor/server/index\",\"createTime\":\"2025-12-07 16:02:14\",\"icon\":\"server\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":112,\"menuName\":\"服务监控\",\"menuType\":\"C\",\"orderNum\":4,\"params\":{},\"parentId\":2,\"path\":\"server\",\"perms\":\"monitor:server:list\",\"query\":\"\",\"routeName\":\"\",\"status\":\"1\",\"updateBy\":\"admin\",\"visible\":\"1\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:58:35', 14);
INSERT INTO `sys_oper_log` VALUES (13, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"monitor/druid/index\",\"createTime\":\"2025-12-07 16:02:14\",\"icon\":\"druid\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":111,\"menuName\":\"数据监控\",\"menuType\":\"C\",\"orderNum\":3,\"params\":{},\"parentId\":2,\"path\":\"druid\",\"perms\":\"monitor:druid:list\",\"query\":\"\",\"routeName\":\"\",\"status\":\"1\",\"updateBy\":\"admin\",\"visible\":\"1\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:58:41', 14);
INSERT INTO `sys_oper_log` VALUES (14, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"monitor/job/index\",\"createTime\":\"2025-12-07 16:02:14\",\"icon\":\"job\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":110,\"menuName\":\"定时任务\",\"menuType\":\"C\",\"orderNum\":2,\"params\":{},\"parentId\":2,\"path\":\"job\",\"perms\":\"monitor:job:list\",\"query\":\"\",\"routeName\":\"\",\"status\":\"1\",\"updateBy\":\"admin\",\"visible\":\"1\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 01:58:45', 11);
INSERT INTO `sys_oper_log` VALUES (15, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/detailck/index\",\"createTime\":\"2025-12-08 01:28:43\",\"icon\":\"404\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2132,\"menuName\":\"球员详细信息\",\"menuType\":\"C\",\"orderNum\":0,\"params\":{},\"parentId\":0,\"path\":\"detailck\",\"perms\":\"system:detailck:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:01:05', 13);
INSERT INTO `sys_oper_log` VALUES (16, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/rankingck/index\",\"createTime\":\"2025-12-08 01:28:49\",\"icon\":\"date-range\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2138,\"menuName\":\"球队积分排名\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":1,\"path\":\"rankingck\",\"perms\":\"system:rankingck:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:01:14', 13);
INSERT INTO `sys_oper_log` VALUES (17, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/rankingck/index\",\"createTime\":\"2025-12-08 01:28:49\",\"icon\":\"date-range\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2138,\"menuName\":\"球队积分排名\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"rankingck\",\"perms\":\"system:rankingck:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:01:25', 12);
INSERT INTO `sys_oper_log` VALUES (18, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/statsck/index\",\"createTime\":\"2025-12-08 01:28:56\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2144,\"menuName\":\"球员比赛数据\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2138,\"path\":\"statsck\",\"perms\":\"system:statsck:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:01:46', 12);
INSERT INTO `sys_oper_log` VALUES (19, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"fan_detail\"}', NULL, 0, NULL, '2025-12-08 02:15:02', 142);
INSERT INTO `sys_oper_log` VALUES (20, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"fan_messages\"}', NULL, 0, NULL, '2025-12-08 02:16:16', 156);
INSERT INTO `sys_oper_log` VALUES (21, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"football_team\"}', NULL, 0, NULL, '2025-12-08 02:17:37', 168);
INSERT INTO `sys_oper_log` VALUES (22, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"football_news\"}', NULL, 0, NULL, '2025-12-08 02:19:10', 277);
INSERT INTO `sys_oper_log` VALUES (23, '足球新闻公告', 1, 'com.ruoyi.system.controller.FootballNewsController.add()', 'POST', 1, 'admin', '研发部门', '/system/newsck', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 02:21:07\",\"newsId\":1,\"params\":{},\"title\":\"王方朝鏐5000w空降皇马！姆巴佩哭了！\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:21:07', 104);
INSERT INTO `sys_oper_log` VALUES (24, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"match_info\"}', NULL, 0, NULL, '2025-12-08 02:22:00', 156);
INSERT INTO `sys_oper_log` VALUES (25, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-12-07 16:02:14\",\"icon\":\"system\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1,\"menuName\":\"系统管理\",\"menuType\":\"M\",\"orderNum\":7,\"params\":{},\"parentId\":0,\"path\":\"system\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:23:48', 25);
INSERT INTO `sys_oper_log` VALUES (26, '用户管理', 2, 'com.ruoyi.web.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2025-12-07 16:02:13\",\"delFlag\":\"0\",\"dept\":{\"ancestors\":\"0,100,101\",\"children\":[],\"deptId\":105,\"deptName\":\"测试部门\",\"leader\":\"若依\",\"orderNum\":3,\"params\":{},\"parentId\":101,\"status\":\"0\"},\"email\":\"ry@qq.com\",\"loginDate\":\"2025-12-07 16:02:13\",\"loginIp\":\"127.0.0.1\",\"nickName\":\"王方朝鏐\",\"params\":{},\"phonenumber\":\"15666666666\",\"postIds\":[],\"pwdUpdateDate\":\"2025-12-07 16:02:13\",\"remark\":\"\",\"roleIds\":[101,2],\"roles\":[{\"admin\":false,\"dataScope\":\"2\",\"deptCheckStrictly\":false,\"flag\":false,\"menuCheckStrictly\":false,\"params\":{},\"roleId\":2,\"roleKey\":\"common\",\"roleName\":\"普通角色\",\"roleSort\":2,\"status\":\"0\"}],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":2,\"userName\":\"ry\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:24:44', 42);
INSERT INTO `sys_oper_log` VALUES (27, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/detailck/index\",\"createTime\":\"2025-12-07 22:29:51\",\"icon\":\"build\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2036,\"menuName\":\"球迷信息扩展\",\"menuType\":\"C\",\"orderNum\":4,\"params\":{},\"parentId\":0,\"path\":\"detailck\",\"perms\":\"system:detailck:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:25:19', 15);
INSERT INTO `sys_oper_log` VALUES (28, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/teamck/index\",\"createTime\":\"2025-12-08 00:59:46\",\"icon\":\"date\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2114,\"menuName\":\"球队信息\",\"menuType\":\"C\",\"orderNum\":0,\"params\":{},\"parentId\":0,\"path\":\"teamck\",\"perms\":\"system:teamck:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:25:29', 13);
INSERT INTO `sys_oper_log` VALUES (29, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/rankingck/index\",\"createTime\":\"2025-12-08 01:28:49\",\"icon\":\"date-range\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2138,\"menuName\":\"球队积分排名\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"rankingck\",\"perms\":\"system:rankingck:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:25:53', 14);
INSERT INTO `sys_oper_log` VALUES (30, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/recordck/index\",\"createTime\":\"2025-12-08 00:59:40\",\"icon\":\"button\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2108,\"menuName\":\"转会记录\",\"menuType\":\"C\",\"orderNum\":3,\"params\":{},\"parentId\":0,\"path\":\"recordck\",\"perms\":\"system:recordck:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:25:59', 13);
INSERT INTO `sys_oper_log` VALUES (31, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/teamck/index\",\"createTime\":\"2025-12-08 00:59:46\",\"icon\":\"date\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2114,\"menuName\":\"球队信息\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"teamck\",\"perms\":\"system:teamck:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:26:14', 8);
INSERT INTO `sys_oper_log` VALUES (32, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/messagesck/index\",\"createTime\":\"2025-12-08 00:38:21\",\"icon\":\"email\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2090,\"menuName\":\"球迷留言\",\"menuType\":\"C\",\"orderNum\":9,\"params\":{},\"parentId\":0,\"path\":\"messagesck\",\"perms\":\"system:messagesck:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:26:22', 12);
INSERT INTO `sys_oper_log` VALUES (33, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-12-07 16:02:14\",\"icon\":\"monitor\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2,\"menuName\":\"系统监控\",\"menuType\":\"M\",\"orderNum\":13,\"params\":{},\"parentId\":0,\"path\":\"monitor\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:26:49', 13);
INSERT INTO `sys_oper_log` VALUES (34, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2025-12-07 16:02:14\",\"icon\":\"tool\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":3,\"menuName\":\"系统工具\",\"menuType\":\"M\",\"orderNum\":10,\"params\":{},\"parentId\":0,\"path\":\"tool\",\"perms\":\"\",\"query\":\"\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:26:57', 13);
INSERT INTO `sys_oper_log` VALUES (35, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/4', '127.0.0.1', '内网IP', '4 ', '{\"msg\":\"菜单已分配,不允许删除\",\"code\":601}', 0, NULL, '2025-12-08 02:27:03', 5);
INSERT INTO `sys_oper_log` VALUES (36, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/messagesck/index\",\"createTime\":\"2025-12-08 00:38:21\",\"icon\":\"email\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2090,\"menuName\":\"球迷留言\",\"menuType\":\"C\",\"orderNum\":5,\"params\":{},\"parentId\":0,\"path\":\"messagesck\",\"perms\":\"system:messagesck:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:27:20', 13);
INSERT INTO `sys_oper_log` VALUES (37, '球迷信息扩展', 1, 'com.ruoyi.system.controller.FanDetailController.add()', 'POST', 1, 'admin', '研发部门', '/system/detailck', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 02:29:53\",\"fanId\":1,\"params\":{},\"userId\":222} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 02:29:53', 17);
INSERT INTO `sys_oper_log` VALUES (38, '足球新闻公告', 2, 'com.ruoyi.system.controller.FootballNewsController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/newsck', '127.0.0.1', '内网IP', '{\"coverImage\":\"/profile/upload/2025/12/08/R-C_20251208141836A001.jpg\",\"createBy\":\"\",\"createTime\":\"2025-12-08 02:21:08\",\"isTop\":\"0\",\"newsId\":1,\"newsType\":\"0\",\"params\":{},\"status\":\"0\",\"title\":\"王方朝鏐5000w空降皇马！姆巴佩哭了！\",\"updateBy\":\"\",\"updateTime\":\"2025-12-08 14:18:40\",\"viewCount\":0} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 14:18:40', 18);
INSERT INTO `sys_oper_log` VALUES (39, '球迷留言', 1, 'com.ruoyi.system.controller.FanMessagesController.add()', 'POST', 1, 'admin', '研发部门', '/system/messagesck', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-08 14:19:20\",\"fanId\":123,\"messageContent\":\"666\",\"messageId\":1,\"messageTime\":\"2025-12-08\",\"params\":{},\"playerId\":123} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 14:19:20', 20);
INSERT INTO `sys_oper_log` VALUES (40, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"player_detail\"}', NULL, 0, NULL, '2025-12-08 22:30:37', 183);
INSERT INTO `sys_oper_log` VALUES (41, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"system/detailck/index\",\"createTime\":\"2025-12-08 01:28:43\",\"icon\":\"404\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2132,\"menuName\":\"球员详细信息\",\"menuType\":\"C\",\"orderNum\":5,\"params\":{},\"parentId\":0,\"path\":\"detailck\",\"perms\":\"system:detailck:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 22:37:32', 132);
INSERT INTO `sys_oper_log` VALUES (42, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2037', '127.0.0.1', '内网IP', '2037 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 22:53:31', 27);
INSERT INTO `sys_oper_log` VALUES (43, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2038', '127.0.0.1', '内网IP', '2038 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 22:53:32', 14);
INSERT INTO `sys_oper_log` VALUES (44, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2039', '127.0.0.1', '内网IP', '2039 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 22:53:34', 17);
INSERT INTO `sys_oper_log` VALUES (45, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2040', '127.0.0.1', '内网IP', '2040 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 22:53:36', 14);
INSERT INTO `sys_oper_log` VALUES (46, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2041', '127.0.0.1', '内网IP', '2041 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 22:53:38', 14);
INSERT INTO `sys_oper_log` VALUES (47, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/2036', '127.0.0.1', '内网IP', '2036 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-08 22:53:40', 12);
INSERT INTO `sys_oper_log` VALUES (48, '通知公告', 3, 'com.ruoyi.web.controller.system.SysNoticeController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/notice/1', '127.0.0.1', '内网IP', '[1] ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 01:18:05', 15);
INSERT INTO `sys_oper_log` VALUES (49, '通知公告', 3, 'com.ruoyi.web.controller.system.SysNoticeController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/notice/2', '127.0.0.1', '内网IP', '[2] ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 01:18:08', 13);
INSERT INTO `sys_oper_log` VALUES (50, '岗位管理', 3, 'com.ruoyi.web.controller.system.SysPostController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/post/1', '127.0.0.1', '内网IP', '[1] ', NULL, 1, '董事长已分配,不能删除', '2025-12-09 01:18:18', 16);
INSERT INTO `sys_oper_log` VALUES (51, '岗位管理', 3, 'com.ruoyi.web.controller.system.SysPostController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/post/2', '127.0.0.1', '内网IP', '[2] ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 01:18:21', 12);
INSERT INTO `sys_oper_log` VALUES (52, '岗位管理', 3, 'com.ruoyi.web.controller.system.SysPostController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/post/3', '127.0.0.1', '内网IP', '[3] ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 01:18:23', 16);
INSERT INTO `sys_oper_log` VALUES (53, '赛事类型', 1, 'com.ruoyi.system.controller.CompetitionTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/typeck', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-09 01:32:57\",\"params\":{},\"typeCode\":\"123\",\"typeId\":6,\"typeName\":\"闽南超级联赛\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-09 01:32:57', 19);
INSERT INTO `sys_oper_log` VALUES (54, '赛事类型', 5, 'com.ruoyi.system.controller.CompetitionTypeController.export()', 'POST', 1, 'admin', '研发部门', '/system/typeck/export', '127.0.0.1', '内网IP', '{\"pageSize\":\"10\",\"pageNum\":\"1\"}', NULL, 0, NULL, '2025-12-09 01:33:03', 638);
INSERT INTO `sys_oper_log` VALUES (55, '赛事类型', 1, 'com.ruoyi.system.controller.CompetitionTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/typeck', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-10 15:57:08\",\"params\":{},\"typeCode\":\"yb\",\"typeId\":7,\"typeName\":\"艺彬杯\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-10 15:57:09', 193);
INSERT INTO `sys_oper_log` VALUES (56, '赛事类型', 1, 'com.ruoyi.system.controller.CompetitionTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/typeck', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-11 21:58:08\",\"endDate\":\"2025-12-11\",\"params\":{},\"season\":\"25~26\",\"startDate\":\"2025-12-11\",\"typeCode\":\"123\",\"typeName\":\"宗豪杯\"} ', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'123\' for key \'competition_type.idx_type_code\'\r\n### The error may exist in file [C:\\Users\\Administrator\\Desktop\\RuoYi-Vue-master\\ruoyi-system\\target\\classes\\mapper\\system\\CompetitionTypeMapper.xml]\r\n### The error may involve com.ruoyi.system.mapper.CompetitionTypeMapper.insertCompetitionType-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into competition_type          ( type_name,             type_code,             season,             start_date,             end_date,                                       create_time )           values ( ?,             ?,             ?,             ?,             ?,                                       ? )\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'123\' for key \'competition_type.idx_type_code\'\n; Duplicate entry \'123\' for key \'competition_type.idx_type_code\'; nested exception is java.sql.SQLIntegrityConstraintViolationException: Duplicate entry \'123\' for key \'competition_type.idx_type_code\'', '2025-12-11 21:58:08', 54);
INSERT INTO `sys_oper_log` VALUES (57, '赛事类型', 1, 'com.ruoyi.system.controller.CompetitionTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/typeck', '127.0.0.1', '内网IP', '{\"createTime\":\"2025-12-11 21:58:24\",\"endDate\":\"2025-12-11\",\"params\":{},\"season\":\"25~26\",\"startDate\":\"2025-12-11\",\"typeCode\":\"1\",\"typeId\":9,\"typeName\":\"宗豪杯\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2025-12-11 21:58:24', 14);
INSERT INTO `sys_oper_log` VALUES (58, '赛事类型', 5, 'com.ruoyi.system.controller.CompetitionTypeController.export()', 'POST', 1, 'admin', '研发部门', '/system/typeck/export', '127.0.0.1', '内网IP', '{\"pageSize\":\"10\",\"pageNum\":\"1\"}', NULL, 0, NULL, '2025-12-11 21:58:53', 584);
INSERT INTO `sys_oper_log` VALUES (59, '转会记录', 2, 'com.ruoyi.web.controller.TransferRecordController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/recordck', '127.0.0.1', '内网IP', '{\"contractYears\":5,\"createBy\":\"admin\",\"createTime\":\"2025-12-08 21:51:54\",\"fromTeamId\":6,\"params\":{},\"playerId\":10,\"status\":\"1\",\"toTeamId\":2,\"transferDate\":\"2022-07-01\",\"transferFee\":6000,\"transferId\":1,\"transferType\":\"永久\",\"updateBy\":\"\",\"updateTime\":\"2026-07-06 16:10:07\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-07-06 16:10:07', 25);
INSERT INTO `sys_oper_log` VALUES (60, '球迷留言', 1, 'com.ruoyi.web.controller.FanMessagesController.add()', 'POST', 1, 'admin', '研发部门', '/system/messagesck', '127.0.0.1', '内网IP', '{\"createTime\":\"2026-07-06 16:10:24\",\"fanId\":312,\"messageContent\":\"123\",\"messageId\":6,\"messageTime\":\"2026-07-06\",\"params\":{},\"playerId\":213123} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-07-06 16:10:24', 23);
INSERT INTO `sys_oper_log` VALUES (61, '参数管理', 9, 'com.ruoyi.web.controller.system.SysConfigController.refreshCache()', 'DELETE', 1, 'admin', '研发部门', '/system/config/refreshCache', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-07-07 01:10:41', 8);
INSERT INTO `sys_oper_log` VALUES (62, '球队积分排名', 2, 'com.ruoyi.web.controller.TeamRankingController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/rankingck', '127.0.0.1', '内网IP', '{\"awayRecord\":\"2胜1平2负\",\"createTime\":\"2025-12-08 21:51:54\",\"draws\":2,\"goalDifference\":8,\"goalsAgainst\":10,\"goalsFor\":18,\"homeRecord\":\"4胜1平0负\",\"last5Games\":\"W-W-D-W-L\",\"losses\":2,\"matchesPlayed\":10,\"params\":{},\"points\":2000,\"rankingId\":1,\"rankingPosition\":3,\"season\":\"2023-2024\",\"teamId\":1,\"updateTime\":\"2026-07-07 01:35:10\",\"wins\":6} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-07-07 01:35:10', 24);
INSERT INTO `sys_oper_log` VALUES (63, '球迷信息扩展', 5, 'com.ruoyi.web.controller.FanDetailController.export()', 'POST', 1, 'admin', '研发部门', '/system/detailck/export', '127.0.0.1', '内网IP', '{\"pageSize\":\"10\",\"pageNum\":\"1\"}', NULL, 0, NULL, '2026-07-07 01:36:00', 641);
INSERT INTO `sys_oper_log` VALUES (64, '球迷信息扩展', 1, 'com.ruoyi.web.controller.FanDetailController.add()', 'POST', 1, 'admin', '研发部门', '/system/detailck', '127.0.0.1', '内网IP', '{\"createTime\":\"2026-07-07 02:21:48\",\"fanId\":6,\"params\":{},\"userId\":1} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-07-07 02:21:48', 107);

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '岗位信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2025-12-07 16:02:13', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2025-12-07 16:02:13', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 103 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2025-12-07 16:02:14', '', NULL, '普通角色');
INSERT INTO `sys_role` VALUES (100, '球队管理员', 'team_admin', 3, '2', 1, 1, '0', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '球队管理员');
INSERT INTO `sys_role` VALUES (101, '球员', 'player', 4, '5', 1, 1, '0', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '球员角色');
INSERT INTO `sys_role` VALUES (102, '球迷', 'fan', 5, '5', 1, 1, '0', '0', 'admin', '2025-12-07 16:10:59', '', NULL, '球迷角色');

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色和部门关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 4);
INSERT INTO `sys_role_menu` VALUES (2, 100);
INSERT INTO `sys_role_menu` VALUES (2, 101);
INSERT INTO `sys_role_menu` VALUES (2, 102);
INSERT INTO `sys_role_menu` VALUES (2, 103);
INSERT INTO `sys_role_menu` VALUES (2, 104);
INSERT INTO `sys_role_menu` VALUES (2, 105);
INSERT INTO `sys_role_menu` VALUES (2, 106);
INSERT INTO `sys_role_menu` VALUES (2, 107);
INSERT INTO `sys_role_menu` VALUES (2, 108);
INSERT INTO `sys_role_menu` VALUES (2, 109);
INSERT INTO `sys_role_menu` VALUES (2, 110);
INSERT INTO `sys_role_menu` VALUES (2, 111);
INSERT INTO `sys_role_menu` VALUES (2, 112);
INSERT INTO `sys_role_menu` VALUES (2, 113);
INSERT INTO `sys_role_menu` VALUES (2, 114);
INSERT INTO `sys_role_menu` VALUES (2, 115);
INSERT INTO `sys_role_menu` VALUES (2, 116);
INSERT INTO `sys_role_menu` VALUES (2, 117);
INSERT INTO `sys_role_menu` VALUES (2, 500);
INSERT INTO `sys_role_menu` VALUES (2, 501);
INSERT INTO `sys_role_menu` VALUES (2, 1000);
INSERT INTO `sys_role_menu` VALUES (2, 1001);
INSERT INTO `sys_role_menu` VALUES (2, 1002);
INSERT INTO `sys_role_menu` VALUES (2, 1003);
INSERT INTO `sys_role_menu` VALUES (2, 1004);
INSERT INTO `sys_role_menu` VALUES (2, 1005);
INSERT INTO `sys_role_menu` VALUES (2, 1006);
INSERT INTO `sys_role_menu` VALUES (2, 1007);
INSERT INTO `sys_role_menu` VALUES (2, 1008);
INSERT INTO `sys_role_menu` VALUES (2, 1009);
INSERT INTO `sys_role_menu` VALUES (2, 1010);
INSERT INTO `sys_role_menu` VALUES (2, 1011);
INSERT INTO `sys_role_menu` VALUES (2, 1012);
INSERT INTO `sys_role_menu` VALUES (2, 1013);
INSERT INTO `sys_role_menu` VALUES (2, 1014);
INSERT INTO `sys_role_menu` VALUES (2, 1015);
INSERT INTO `sys_role_menu` VALUES (2, 1016);
INSERT INTO `sys_role_menu` VALUES (2, 1017);
INSERT INTO `sys_role_menu` VALUES (2, 1018);
INSERT INTO `sys_role_menu` VALUES (2, 1019);
INSERT INTO `sys_role_menu` VALUES (2, 1020);
INSERT INTO `sys_role_menu` VALUES (2, 1021);
INSERT INTO `sys_role_menu` VALUES (2, 1022);
INSERT INTO `sys_role_menu` VALUES (2, 1023);
INSERT INTO `sys_role_menu` VALUES (2, 1024);
INSERT INTO `sys_role_menu` VALUES (2, 1025);
INSERT INTO `sys_role_menu` VALUES (2, 1026);
INSERT INTO `sys_role_menu` VALUES (2, 1027);
INSERT INTO `sys_role_menu` VALUES (2, 1028);
INSERT INTO `sys_role_menu` VALUES (2, 1029);
INSERT INTO `sys_role_menu` VALUES (2, 1030);
INSERT INTO `sys_role_menu` VALUES (2, 1031);
INSERT INTO `sys_role_menu` VALUES (2, 1032);
INSERT INTO `sys_role_menu` VALUES (2, 1033);
INSERT INTO `sys_role_menu` VALUES (2, 1034);
INSERT INTO `sys_role_menu` VALUES (2, 1035);
INSERT INTO `sys_role_menu` VALUES (2, 1036);
INSERT INTO `sys_role_menu` VALUES (2, 1037);
INSERT INTO `sys_role_menu` VALUES (2, 1038);
INSERT INTO `sys_role_menu` VALUES (2, 1039);
INSERT INTO `sys_role_menu` VALUES (2, 1040);
INSERT INTO `sys_role_menu` VALUES (2, 1041);
INSERT INTO `sys_role_menu` VALUES (2, 1042);
INSERT INTO `sys_role_menu` VALUES (2, 1043);
INSERT INTO `sys_role_menu` VALUES (2, 1044);
INSERT INTO `sys_role_menu` VALUES (2, 1045);
INSERT INTO `sys_role_menu` VALUES (2, 1046);
INSERT INTO `sys_role_menu` VALUES (2, 1047);
INSERT INTO `sys_role_menu` VALUES (2, 1048);
INSERT INTO `sys_role_menu` VALUES (2, 1049);
INSERT INTO `sys_role_menu` VALUES (2, 1050);
INSERT INTO `sys_role_menu` VALUES (2, 1051);
INSERT INTO `sys_role_menu` VALUES (2, 1052);
INSERT INTO `sys_role_menu` VALUES (2, 1053);
INSERT INTO `sys_role_menu` VALUES (2, 1054);
INSERT INTO `sys_role_menu` VALUES (2, 1055);
INSERT INTO `sys_role_menu` VALUES (2, 1056);
INSERT INTO `sys_role_menu` VALUES (2, 1057);
INSERT INTO `sys_role_menu` VALUES (2, 1058);
INSERT INTO `sys_role_menu` VALUES (2, 1059);
INSERT INTO `sys_role_menu` VALUES (2, 1060);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `pwd_update_date` datetime NULL DEFAULT NULL COMMENT '密码最后更新时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', '还会看电视', '00', '123@qq.com', '15888888888', '0', '/profile/avatar/2025/12/08/77c6f57cf24d4a7a92ef72a2a30cda5d.jpg', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2026-07-07 02:28:25', '2025-12-07 16:02:13', 'admin', '2025-12-07 16:02:13', '', '2025-12-08 01:09:38', '管理员');
INSERT INTO `sys_user` VALUES (2, NULL, 'ry', '王方朝鏐', '00', 'ssm@qqcom', '15666666666', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2025-12-08 02:28:34', '2025-12-07 16:02:13', 'admin', '2025-12-07 16:02:13', 'admin', '2025-12-08 02:24:44', '');
INSERT INTO `sys_user` VALUES (3, 1, 'debruyne', '德布劳内', '00', '', '', '0', '', '/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, '', NULL, '', NULL, NULL);
INSERT INTO `sys_user` VALUES (4, 1, 'salah', '萨拉赫', '00', '', '', '0', '', '/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, '', NULL, '', NULL, NULL);
INSERT INTO `sys_user` VALUES (9, 1, 'kante', '坎特', '00', '', '', '0', '', '/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, '', NULL, '', NULL, NULL);
INSERT INTO `sys_user` VALUES (10, 1, 'haaland', '哈兰德', '00', '', '', '0', '', '/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '', NULL, NULL, '', NULL, '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户和角色关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);
INSERT INTO `sys_user_role` VALUES (2, 101);

-- ----------------------------
-- Table structure for team_ranking
-- ----------------------------
DROP TABLE IF EXISTS `team_ranking`;
CREATE TABLE `team_ranking`  (
  `ranking_id` bigint NOT NULL AUTO_INCREMENT COMMENT '排名ID',
  `team_id` bigint NOT NULL COMMENT '球队ID',
  `season` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '赛季',
  `matches_played` int NULL DEFAULT 0 COMMENT '比赛场次',
  `wins` int NULL DEFAULT 0 COMMENT '胜场',
  `draws` int NULL DEFAULT 0 COMMENT '平场',
  `losses` int NULL DEFAULT 0 COMMENT '负场',
  `goals_for` int NULL DEFAULT 0 COMMENT '进球数',
  `goals_against` int NULL DEFAULT 0 COMMENT '失球数',
  `goal_difference` int NULL DEFAULT 0 COMMENT '净胜球',
  `points` int NULL DEFAULT 0 COMMENT '积分',
  `ranking_position` int NULL DEFAULT 0 COMMENT '排名位置',
  `home_record` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '主场战绩',
  `away_record` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '客场战绩',
  `last_5_games` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '最近5场战绩',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`ranking_id`) USING BTREE,
  UNIQUE INDEX `idx_team_season`(`team_id` ASC, `season` ASC) USING BTREE,
  INDEX `idx_season_ranking`(`season` ASC, `ranking_position` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '球队积分排名表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of team_ranking
-- ----------------------------
INSERT INTO `team_ranking` VALUES (1, 1, '2023-2024', 10, 6, 2, 2, 18, 10, 8, 2000, 3, '4胜1平0负', '2胜1平2负', 'W-W-D-W-L', '2025-12-08 21:51:54', '2026-07-07 01:35:11');
INSERT INTO `team_ranking` VALUES (2, 2, '2023-2024', 10, 8, 1, 1, 26, 7, 19, 25, 1, '5胜0平0负', '3胜1平1负', 'W-W-W-W-D', '2025-12-08 21:51:54', '2025-12-08 21:51:54');
INSERT INTO `team_ranking` VALUES (3, 3, '2023-2024', 10, 7, 2, 1, 23, 9, 14, 23, 2, '4胜1平0负', '3胜1平1负', 'W-D-W-W-W', '2025-12-08 21:51:54', '2025-12-08 21:51:54');
INSERT INTO `team_ranking` VALUES (4, 4, '2023-2024', 10, 4, 3, 3, 15, 12, 3, 15, 4, '3胜1平1负', '1胜2平2负', 'D-W-L-D-W', '2025-12-08 21:51:54', '2025-12-08 21:51:54');
INSERT INTO `team_ranking` VALUES (5, 5, '2023-2024', 10, 3, 4, 3, 14, 15, -1, 13, 5, '2胜2平1负', '1胜2平2负', 'D-L-W-D-D', '2025-12-08 21:51:54', '2025-12-08 21:51:54');
INSERT INTO `team_ranking` VALUES (6, 6, '2023-2024', 10, 2, 3, 5, 11, 18, -7, 9, 6, '1胜2平2负', '1胜1平3负', 'L-D-L-W-D', '2025-12-08 21:51:54', '2025-12-08 21:51:54');

-- ----------------------------
-- Table structure for transfer_record
-- ----------------------------
DROP TABLE IF EXISTS `transfer_record`;
CREATE TABLE `transfer_record`  (
  `transfer_id` bigint NOT NULL AUTO_INCREMENT COMMENT '转会ID',
  `player_id` bigint NOT NULL COMMENT '球员ID',
  `from_team_id` bigint NULL DEFAULT NULL COMMENT '原球队ID',
  `to_team_id` bigint NOT NULL COMMENT '新球队ID',
  `transfer_date` date NOT NULL COMMENT '转会日期',
  `transfer_fee` decimal(12, 2) NULL DEFAULT NULL COMMENT '转会费',
  `contract_years` int NULL DEFAULT NULL COMMENT '合同年限',
  `transfer_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '转会类型（永久、租借）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0进行中 1完成 2取消）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`transfer_id`) USING BTREE,
  INDEX `idx_player_id`(`player_id` ASC) USING BTREE,
  INDEX `idx_transfer_date`(`transfer_date` ASC) USING BTREE,
  INDEX `idx_to_team`(`to_team_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '转会记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of transfer_record
-- ----------------------------
INSERT INTO `transfer_record` VALUES (1, 10, 6, 2, '2022-07-01', 6000.00, 5, '永久', '1', 'admin', '2025-12-08 21:51:54', '', '2026-07-06 16:10:08', NULL);
INSERT INTO `transfer_record` VALUES (2, 5, 5, 3, '2023-01-31', 4500.00, 4, '永久', '1', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);
INSERT INTO `transfer_record` VALUES (3, 6, 3, 4, '2023-06-15', 3800.00, 3, '永久', '1', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);
INSERT INTO `transfer_record` VALUES (4, 7, 2, 1, '2023-08-05', 0.00, 2, '租借', '1', 'admin', '2025-12-08 21:51:54', '', '2025-12-08 21:51:54', NULL);

-- ----------------------------
-- View structure for v_fan_messages_detail
-- ----------------------------
DROP VIEW IF EXISTS `v_fan_messages_detail`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_fan_messages_detail` AS select `fm`.`message_id` AS `message_id`,`fm`.`fan_id` AS `fan_id`,`fu`.`nick_name` AS `fan_name`,`fm`.`player_id` AS `player_id`,`pu`.`nick_name` AS `player_name`,`t`.`team_name` AS `team_name`,`fm`.`message_content` AS `message_content`,`fm`.`message_time` AS `message_time`,`fm`.`reply_content` AS `reply_content`,`fm`.`reply_time` AS `reply_time`,`fm`.`status` AS `status`,`fm`.`is_public` AS `is_public`,(case when (`fm`.`reply_content` is not null) then '已回复' else '未回复' end) AS `reply_status` from (((((`fan_messages` `fm` join `fan_detail` `fd` on((`fm`.`fan_id` = `fd`.`fan_id`))) join `sys_user` `fu` on((`fd`.`user_id` = `fu`.`user_id`))) join `player_detail` `pd` on((`fm`.`player_id` = `pd`.`player_id`))) join `sys_user` `pu` on((`pd`.`user_id` = `pu`.`user_id`))) left join `football_team` `t` on((`pd`.`team_id` = `t`.`team_id`))) where (`fm`.`status` <> '2');

-- ----------------------------
-- View structure for v_match_detail
-- ----------------------------
DROP VIEW IF EXISTS `v_match_detail`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_match_detail` AS select `m`.`match_id` AS `match_id`,`m`.`match_date` AS `match_date`,`m`.`match_time` AS `match_time`,`ht`.`team_id` AS `home_team_id`,`ht`.`team_name` AS `home_team`,`ht`.`logo` AS `home_team_logo`,`at`.`team_id` AS `away_team_id`,`at`.`team_name` AS `away_team`,`at`.`logo` AS `away_team_logo`,`m`.`home_score` AS `home_score`,`m`.`away_score` AS `away_score`,`m`.`result` AS `result`,`m`.`stadium` AS `stadium`,`m`.`competition_type` AS `competition_type`,`m`.`round_number` AS `round_number`,`m`.`attendance` AS `attendance`,`m`.`weather` AS `weather`,`m`.`referee` AS `referee`,`m`.`match_status` AS `match_status` from ((`match_info` `m` join `football_team` `ht` on((`m`.`home_team_id` = `ht`.`team_id`))) join `football_team` `at` on((`m`.`away_team_id` = `at`.`team_id`))) where (`m`.`match_status` in ('0','1','2'));

-- ----------------------------
-- View structure for v_player_stats
-- ----------------------------
DROP VIEW IF EXISTS `v_player_stats`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_player_stats` AS select `p`.`player_id` AS `player_id`,`u`.`user_id` AS `user_id`,`u`.`user_name` AS `user_name`,`u`.`nick_name` AS `nick_name`,`u`.`phonenumber` AS `phonenumber`,`u`.`email` AS `email`,`u`.`sex` AS `sex`,`t`.`team_name` AS `team_name`,`p`.`height` AS `height`,`p`.`weight` AS `weight`,`p`.`nationality` AS `nationality`,`p`.`preferred_foot` AS `preferred_foot`,`p`.`total_goals` AS `total_goals`,`p`.`total_assists` AS `total_assists`,`p`.`total_yellow_cards` AS `total_yellow_cards`,`p`.`total_red_cards` AS `total_red_cards`,`p`.`total_playing_time` AS `total_playing_time`,`p`.`avg_rating` AS `avg_rating`,`p`.`photo_url` AS `photo_url`,`p`.`playing_status` AS `playing_status`,count(distinct `pms`.`match_id`) AS `total_matches`,sum((case when (`pms`.`is_starting` = '1') then 1 else 0 end)) AS `starting_matches`,ifnull(avg(`pms`.`rating`),0) AS `avg_match_rating` from ((((`player_detail` `p` join `sys_user` `u` on((`p`.`user_id` = `u`.`user_id`))) left join `football_team` `t` on((`p`.`team_id` = `t`.`team_id`))) left join `player_match_stats` `pms` on((`p`.`player_id` = `pms`.`player_id`))) left join `match_info` `m` on(((`pms`.`match_id` = `m`.`match_id`) and (`m`.`match_status` = '2')))) group by `p`.`player_id`,`u`.`user_id`,`u`.`user_name`,`t`.`team_name`;

-- ----------------------------
-- View structure for v_team_ranking
-- ----------------------------
DROP VIEW IF EXISTS `v_team_ranking`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_team_ranking` AS select `t`.`team_id` AS `team_id`,`t`.`team_name` AS `team_name`,`t`.`logo` AS `logo`,`t`.`current_points` AS `current_points`,`t`.`total_matches` AS `total_matches`,`t`.`wins` AS `wins`,`t`.`draws` AS `draws`,`t`.`losses` AS `losses`,`t`.`goals_for` AS `goals_for`,`t`.`goals_against` AS `goals_against`,(`t`.`goals_for` - `t`.`goals_against`) AS `goal_difference`,(case when (`t`.`total_matches` > 0) then round(((`t`.`wins` * 100.0) / `t`.`total_matches`),2) else 0 end) AS `win_percentage`,row_number() OVER (ORDER BY `t`.`current_points` desc,(`t`.`goals_for` - `t`.`goals_against`) desc,`t`.`goals_for` desc )  AS `rank_position` from `football_team` `t` where (`t`.`status` = '0') order by `t`.`current_points` desc,`goal_difference` desc,`t`.`goals_for` desc;

-- ----------------------------
-- Procedure structure for sp_update_team_stats
-- ----------------------------
DROP PROCEDURE IF EXISTS `sp_update_team_stats`;
delimiter ;;
CREATE PROCEDURE `sp_update_team_stats`(IN p_team_id BIGINT)
BEGIN
    DECLARE v_match_count INT DEFAULT 0;
    DECLARE v_win_count INT DEFAULT 0;
    DECLARE v_draw_count INT DEFAULT 0;
    DECLARE v_lose_count INT DEFAULT 0;
    DECLARE v_goals_for INT DEFAULT 0;
    DECLARE v_goals_against INT DEFAULT 0;
    DECLARE v_points INT DEFAULT 0;
    
    -- 统计主场数据
    SELECT 
        COUNT(*),
        SUM(CASE WHEN result = 'H' THEN 1 ELSE 0 END),
        SUM(CASE WHEN result = 'D' THEN 1 ELSE 0 END),
        SUM(CASE WHEN result = 'A' THEN 1 ELSE 0 END),
        SUM(home_score),
        SUM(away_score),
        SUM(home_points)
    INTO v_match_count, v_win_count, v_draw_count, v_lose_count, v_goals_for, v_goals_against, v_points
    FROM match_info 
    WHERE home_team_id = p_team_id AND match_status = '2';
    
    -- 统计客场数据
    SELECT 
        v_match_count + COUNT(*),
        v_win_count + SUM(CASE WHEN result = 'A' THEN 1 ELSE 0 END),
        v_draw_count + SUM(CASE WHEN result = 'D' THEN 1 ELSE 0 END),
        v_lose_count + SUM(CASE WHEN result = 'H' THEN 1 ELSE 0 END),
        v_goals_for + SUM(away_score),
        v_goals_against + SUM(home_score),
        v_points + SUM(away_points)
    INTO v_match_count, v_win_count, v_draw_count, v_lose_count, v_goals_for, v_goals_against, v_points
    FROM match_info 
    WHERE away_team_id = p_team_id AND match_status = '2';
    
    -- 更新球队表
    UPDATE football_team 
    SET total_matches = v_match_count,
        wins = v_win_count,
        draws = v_draw_count,
        losses = v_lose_count,
        goals_for = v_goals_for,
        goals_against = v_goals_against,
        current_points = v_points,
        update_time = NOW()
    WHERE team_id = p_team_id;
    
    -- 更新积分排名表
    INSERT INTO team_ranking (team_id, season, matches_played, wins, draws, losses, goals_for, goals_against, goal_difference, points, ranking_position, create_time)
    SELECT 
        p_team_id,
        '2023-2024',
        v_match_count,
        v_win_count,
        v_draw_count,
        v_lose_count,
        v_goals_for,
        v_goals_against,
        (v_goals_for - v_goals_against),
        v_points,
        (SELECT COUNT(*) + 1 FROM football_team WHERE current_points > v_points OR (current_points = v_points AND (goals_for - goals_against) > (v_goals_for - v_goals_against))),
        NOW()
    ON DUPLICATE KEY UPDATE
        matches_played = v_match_count,
        wins = v_win_count,
        draws = v_draw_count,
        losses = v_lose_count,
        goals_for = v_goals_for,
        goals_against = v_goals_against,
        goal_difference = (v_goals_for - v_goals_against),
        points = v_points,
        update_time = NOW();
    
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table player_match_stats
-- ----------------------------
DROP TRIGGER IF EXISTS `trg_update_player_stats_after_insert`;
delimiter ;;
CREATE TRIGGER `trg_update_player_stats_after_insert` AFTER INSERT ON `player_match_stats` FOR EACH ROW BEGIN
    UPDATE player_detail 
    SET total_goals = total_goals + NEW.goals,
        total_assists = total_assists + NEW.assists,
        total_yellow_cards = total_yellow_cards + NEW.yellow_cards,
        total_red_cards = total_red_cards + NEW.red_cards,
        total_playing_time = total_playing_time + NEW.playing_time,
        avg_rating = (SELECT AVG(rating) FROM player_match_stats WHERE player_id = NEW.player_id),
        update_time = NOW()
    WHERE player_id = NEW.player_id;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table player_match_stats
-- ----------------------------
DROP TRIGGER IF EXISTS `trg_update_player_stats_after_update`;
delimiter ;;
CREATE TRIGGER `trg_update_player_stats_after_update` AFTER UPDATE ON `player_match_stats` FOR EACH ROW BEGIN
    UPDATE player_detail 
    SET total_goals = total_goals - OLD.goals + NEW.goals,
        total_assists = total_assists - OLD.assists + NEW.assists,
        total_yellow_cards = total_yellow_cards - OLD.yellow_cards + NEW.yellow_cards,
        total_red_cards = total_red_cards - OLD.red_cards + NEW.red_cards,
        total_playing_time = total_playing_time - OLD.playing_time + NEW.playing_time,
        avg_rating = (SELECT AVG(rating) FROM player_match_stats WHERE player_id = NEW.player_id),
        update_time = NOW()
    WHERE player_id = NEW.player_id;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table player_match_stats
-- ----------------------------
DROP TRIGGER IF EXISTS `trg_update_player_stats_after_delete`;
delimiter ;;
CREATE TRIGGER `trg_update_player_stats_after_delete` AFTER DELETE ON `player_match_stats` FOR EACH ROW BEGIN
    UPDATE player_detail 
    SET total_goals = total_goals - OLD.goals,
        total_assists = total_assists - OLD.assists,
        total_yellow_cards = total_yellow_cards - OLD.yellow_cards,
        total_red_cards = total_red_cards - OLD.red_cards,
        total_playing_time = total_playing_time - OLD.playing_time,
        avg_rating = (SELECT AVG(rating) FROM player_match_stats WHERE player_id = OLD.player_id),
        update_time = NOW()
    WHERE player_id = OLD.player_id;
END
;;
delimiter ;

SET FOREIGN_KEY_CHECKS = 1;
