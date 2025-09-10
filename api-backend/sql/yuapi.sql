/*
 Navicat Premium Data Transfer

 Source Server         : 主镜像
 Source Server Type    : MySQL
 Source Server Version : 80027
 Source Host           : 192.168.140.128:3306
 Source Schema         : yuapi

 Target Server Type    : MySQL
 Target Server Version : 80027
 File Encoding         : 65001

 Date: 09/09/2025 15:11:04
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for interface_info
-- ----------------------------
DROP TABLE IF EXISTS `interface_info`;
CREATE TABLE `interface_info`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '名称',
  `description` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '描述',
  `host` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `url` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '接口地址',
  `requestHeader` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '请求头',
  `responseHeader` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '响应头',
  `requestParams` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `result` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `resultType` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `imageUrl` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `status` int NOT NULL DEFAULT 0 COMMENT '接口状态（0-关闭，1-开启）',
  `method` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '请求类型',
  `userId` bigint NOT NULL COMMENT '创建人',
  `createTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `isDelete` tinyint NOT NULL DEFAULT 0 COMMENT '是否删除(0-未删, 1-已删)',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 68 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '接口信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of interface_info
-- ----------------------------
INSERT INTO `interface_info` VALUES (1, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);
INSERT INTO `interface_info` VALUES (26, 'http://localhost:8100/api/name/user', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8100', '/api/name/user', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"1\": \"1\" }', NULL, NULL, 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 0, 'POST', 1, '2024-10-12 03:01:06', '2024-10-24 10:39:04', 0);
INSERT INTO `interface_info` VALUES (27, 'post获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8100', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"1\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 0, 'POST', 1, '2024-10-12 03:01:06', '2024-10-24 10:39:06', 0);
INSERT INTO `interface_info` VALUES (28, ' post获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8100', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 1, '2024-10-12 03:04:32', '2024-10-24 03:12:03', 0);
INSERT INTO `interface_info` VALUES (29, 'getUsernameByPost8091', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8091', '/api/name/user', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"username\": \"\" }', NULL, NULL, 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-10-13 00:12:47', '2024-10-25 04:26:32', 0);
INSERT INTO `interface_info` VALUES (30, 'getUsernameByPost1', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8091', '/api/name/user', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"username\": \"\" }', NULL, NULL, 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-10-13 00:12:47', '2024-10-25 04:26:33', 0);
INSERT INTO `interface_info` VALUES (53, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);
INSERT INTO `interface_info` VALUES (54, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);
INSERT INTO `interface_info` VALUES (55, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);
INSERT INTO `interface_info` VALUES (56, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);
INSERT INTO `interface_info` VALUES (57, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);
INSERT INTO `interface_info` VALUES (58, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);
INSERT INTO `interface_info` VALUES (59, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);
INSERT INTO `interface_info` VALUES (60, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);
INSERT INTO `interface_info` VALUES (61, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);
INSERT INTO `interface_info` VALUES (62, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);
INSERT INTO `interface_info` VALUES (63, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);
INSERT INTO `interface_info` VALUES (64, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);
INSERT INTO `interface_info` VALUES (65, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);
INSERT INTO `interface_info` VALUES (66, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);
INSERT INTO `interface_info` VALUES (67, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2024-10-24 02:59:54', 0);

-- ----------------------------
-- Table structure for interface_info_log
-- ----------------------------
DROP TABLE IF EXISTS `interface_info_log`;
CREATE TABLE `interface_info_log`  (
  `id` bigint NOT NULL COMMENT '主键',
  `code` int NOT NULL COMMENT '状态码',
  `message` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '错误信息',
  `interface_info_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `createTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `isDelete` tinyint NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of interface_info_log
-- ----------------------------
INSERT INTO `interface_info_log` VALUES (1, 200, '', 1, 1, '2024-10-16 08:27:48', '2025-09-09 06:27:50', 0);
INSERT INTO `interface_info_log` VALUES (2, 500, '', 1, 1, '2024-10-16 08:27:58', '2025-09-09 06:27:50', 0);
INSERT INTO `interface_info_log` VALUES (3, 500, '', 1, 1, '2024-10-16 08:28:04', '2025-09-09 06:27:50', 0);
INSERT INTO `interface_info_log` VALUES (34, 200, NULL, 1, 1, '2024-10-21 03:49:12', '2024-10-21 03:49:12', 0);
INSERT INTO `interface_info_log` VALUES (1846714745334964225, 200, NULL, 1, 1, '2024-10-17 00:48:03', '2024-10-17 00:48:03', 0);
INSERT INTO `interface_info_log` VALUES (1846714745976692738, 200, NULL, 1, 1, '2024-10-17 00:48:04', '2024-10-17 00:48:04', 0);
INSERT INTO `interface_info_log` VALUES (1846720926795341825, 200, NULL, 1, 1, '2024-10-17 01:12:37', '2024-10-17 01:12:37', 0);
INSERT INTO `interface_info_log` VALUES (1846720926921170946, 200, NULL, 1, 1, '2024-10-17 01:12:37', '2024-10-17 01:12:37', 0);
INSERT INTO `interface_info_log` VALUES (1846723082562740226, 200, NULL, 1, 1, '2024-10-17 01:21:11', '2024-10-17 01:21:11', 0);
INSERT INTO `interface_info_log` VALUES (1846723089831469058, 200, NULL, 1, 1, '2024-10-17 01:21:13', '2024-10-17 01:21:13', 0);
INSERT INTO `interface_info_log` VALUES (1846723091601465345, 200, NULL, 1, 1, '2024-10-17 01:21:13', '2024-10-17 01:21:13', 0);
INSERT INTO `interface_info_log` VALUES (1846723093233049602, 200, NULL, 1, 1, '2024-10-17 01:21:14', '2024-10-17 01:21:14', 0);
INSERT INTO `interface_info_log` VALUES (1846723094407454721, 200, NULL, 1, 1, '2024-10-17 01:21:14', '2024-10-17 01:21:14', 0);
INSERT INTO `interface_info_log` VALUES (1846723095195983874, 200, NULL, 1, 1, '2024-10-17 01:21:14', '2024-10-17 01:21:14', 0);
INSERT INTO `interface_info_log` VALUES (1846723096248754177, 200, NULL, 1, 1, '2024-10-17 01:21:14', '2024-10-17 01:21:14', 0);
INSERT INTO `interface_info_log` VALUES (1846723096773042178, 200, NULL, 1, 1, '2024-10-17 01:21:15', '2024-10-17 01:21:15', 0);
INSERT INTO `interface_info_log` VALUES (1846723097557377025, 200, NULL, 1, 1, '2024-10-17 01:21:15', '2024-10-17 01:21:15', 0);
INSERT INTO `interface_info_log` VALUES (1846723098337517569, 200, NULL, 1, 1, '2024-10-17 01:21:15', '2024-10-17 01:21:15', 0);
INSERT INTO `interface_info_log` VALUES (1846723099973296130, 200, NULL, 1, 1, '2024-10-17 01:21:15', '2024-10-17 01:21:15', 0);
INSERT INTO `interface_info_log` VALUES (1846723100761825281, 200, NULL, 1, 1, '2024-10-17 01:21:15', '2024-10-17 01:21:15', 0);
INSERT INTO `interface_info_log` VALUES (1846723101286113281, 200, NULL, 1, 1, '2024-10-17 01:21:16', '2024-10-17 01:21:16', 0);
INSERT INTO `interface_info_log` VALUES (1846723102653456385, 200, NULL, 1, 1, '2024-10-17 01:21:16', '2024-10-17 01:21:16', 0);
INSERT INTO `interface_info_log` VALUES (1846723103311962113, 200, NULL, 1, 1, '2024-10-17 01:21:16', '2024-10-17 01:21:16', 0);
INSERT INTO `interface_info_log` VALUES (1846723103957884930, 200, NULL, 1, 1, '2024-10-17 01:21:16', '2024-10-17 01:21:16', 0);
INSERT INTO `interface_info_log` VALUES (1846723104943546370, 200, NULL, 1, 1, '2024-10-17 01:21:16', '2024-10-17 01:21:16', 0);
INSERT INTO `interface_info_log` VALUES (1846723121490075650, 200, NULL, 1, 1, '2024-10-17 01:21:20', '2024-10-17 01:21:20', 0);
INSERT INTO `interface_info_log` VALUES (1846723125072011265, 200, NULL, 1, 1, '2024-10-17 01:21:21', '2024-10-17 01:21:21', 0);
INSERT INTO `interface_info_log` VALUES (1846723128771387393, 200, NULL, 1, 1, '2024-10-17 01:21:22', '2024-10-17 01:21:22', 0);
INSERT INTO `interface_info_log` VALUES (1846723131728371714, 200, NULL, 1, 1, '2024-10-17 01:21:23', '2024-10-17 01:21:23', 0);
INSERT INTO `interface_info_log` VALUES (1846723186585673730, 200, NULL, 1, 1, '2024-10-17 01:21:36', '2024-10-17 01:21:36', 0);
INSERT INTO `interface_info_log` VALUES (1846723187684581378, 200, NULL, 1, 1, '2024-10-17 01:21:36', '2024-10-17 01:21:36', 0);
INSERT INTO `interface_info_log` VALUES (1846723189077090306, 200, NULL, 1, 1, '2024-10-17 01:21:37', '2024-10-17 01:21:37', 0);
INSERT INTO `interface_info_log` VALUES (1846723190142443521, 200, NULL, 1, 1, '2024-10-17 01:21:37', '2024-10-17 01:21:37', 0);
INSERT INTO `interface_info_log` VALUES (1846723192264761345, 200, NULL, 1, 1, '2024-10-17 01:21:37', '2024-10-17 01:21:37', 0);
INSERT INTO `interface_info_log` VALUES (1846723194139615234, 200, NULL, 1, 1, '2024-10-17 01:21:38', '2024-10-17 01:21:38', 0);
INSERT INTO `interface_info_log` VALUES (1846723195691507713, 200, NULL, 1, 1, '2024-10-17 01:21:38', '2024-10-17 01:21:38', 0);
INSERT INTO `interface_info_log` VALUES (1846723197247594497, 200, NULL, 1, 1, '2024-10-17 01:21:38', '2024-10-17 01:21:38', 0);
INSERT INTO `interface_info_log` VALUES (1846723198602354689, 200, NULL, 1, 1, '2024-10-17 01:21:39', '2024-10-17 01:21:39', 0);
INSERT INTO `interface_info_log` VALUES (1846723208173756418, 200, NULL, 1, 1, '2024-10-17 01:21:41', '2024-10-17 01:21:41', 0);
INSERT INTO `interface_info_log` VALUES (1846724367617794049, 200, NULL, 1, 1, '2024-10-17 01:26:18', '2024-10-17 01:26:18', 0);
INSERT INTO `interface_info_log` VALUES (1846724367684902914, 200, NULL, 1, 1, '2024-10-17 01:26:18', '2024-10-17 01:26:18', 0);
INSERT INTO `interface_info_log` VALUES (1846724375154958337, 200, NULL, 1, 1, '2024-10-17 01:26:19', '2024-10-17 01:26:19', 0);
INSERT INTO `interface_info_log` VALUES (1846724380523667457, 200, NULL, 1, 1, '2024-10-17 01:26:21', '2024-10-17 01:26:21', 0);
INSERT INTO `interface_info_log` VALUES (1846724381442220034, 200, NULL, 1, 1, '2024-10-17 01:26:21', '2024-10-17 01:26:21', 0);
INSERT INTO `interface_info_log` VALUES (1846724381966508033, 200, NULL, 1, 1, '2024-10-17 01:26:21', '2024-10-17 01:26:21', 0);
INSERT INTO `interface_info_log` VALUES (1846724383124135938, 200, NULL, 1, 1, '2024-10-17 01:26:21', '2024-10-17 01:26:21', 0);
INSERT INTO `interface_info_log` VALUES (1846724383711338498, 200, NULL, 1, 1, '2024-10-17 01:26:21', '2024-10-17 01:26:21', 0);
INSERT INTO `interface_info_log` VALUES (1846724384227237890, 200, NULL, 1, 1, '2024-10-17 01:26:21', '2024-10-17 01:26:21', 0);
INSERT INTO `interface_info_log` VALUES (1846724384801857537, 200, NULL, 1, 1, '2024-10-17 01:26:22', '2024-10-17 01:26:22', 0);
INSERT INTO `interface_info_log` VALUES (1846724385636524034, 200, NULL, 1, 1, '2024-10-17 01:26:22', '2024-10-17 01:26:22', 0);
INSERT INTO `interface_info_log` VALUES (1846724391953145858, 200, NULL, 1, 1, '2024-10-17 01:26:23', '2024-10-17 01:26:23', 0);
INSERT INTO `interface_info_log` VALUES (1846724400056541185, 200, NULL, 1, 1, '2024-10-17 01:26:25', '2024-10-17 01:26:25', 0);
INSERT INTO `interface_info_log` VALUES (1846724401541324802, 200, NULL, 1, 1, '2024-10-17 01:26:26', '2024-10-17 01:26:26', 0);
INSERT INTO `interface_info_log` VALUES (1846724404376674305, 200, NULL, 1, 1, '2024-10-17 01:26:26', '2024-10-17 01:26:26', 0);
INSERT INTO `interface_info_log` VALUES (1846724405475581953, 200, NULL, 1, 1, '2024-10-17 01:26:27', '2024-10-17 01:26:27', 0);
INSERT INTO `interface_info_log` VALUES (1846724406117310466, 200, NULL, 1, 1, '2024-10-17 01:26:27', '2024-10-17 01:26:27', 0);
INSERT INTO `interface_info_log` VALUES (1846724406763233281, 200, NULL, 1, 1, '2024-10-17 01:26:27', '2024-10-17 01:26:27', 0);
INSERT INTO `interface_info_log` VALUES (1846724412442320897, 200, NULL, 1, 1, '2024-10-17 01:26:28', '2024-10-17 01:26:28', 0);
INSERT INTO `interface_info_log` VALUES (1846724421011283969, 200, NULL, 1, 1, '2024-10-17 01:26:30', '2024-10-17 01:26:30', 0);
INSERT INTO `interface_info_log` VALUES (1846724430003871745, 200, NULL, 1, 1, '2024-10-17 01:26:32', '2024-10-17 01:26:32', 0);
INSERT INTO `interface_info_log` VALUES (1846724430259724289, 200, NULL, 1, 1, '2024-10-17 01:26:32', '2024-10-17 01:26:32', 0);
INSERT INTO `interface_info_log` VALUES (1846724434705686529, 200, NULL, 1, 1, '2024-10-17 01:26:34', '2024-10-17 01:26:34', 0);
INSERT INTO `interface_info_log` VALUES (1846724446466514946, 200, NULL, 1, 1, '2024-10-17 01:26:36', '2024-10-17 01:26:36', 0);
INSERT INTO `interface_info_log` VALUES (1846724526359617537, 200, NULL, 1, 1, '2024-10-17 01:26:55', '2024-10-17 01:26:55', 0);
INSERT INTO `interface_info_log` VALUES (1846724526619664386, 200, NULL, 1, 1, '2024-10-17 01:26:55', '2024-10-17 01:26:55', 0);
INSERT INTO `interface_info_log` VALUES (1846724583288905729, 200, NULL, 1, 1, '2024-10-17 01:27:09', '2024-10-17 01:27:09', 0);
INSERT INTO `interface_info_log` VALUES (1846724583414734849, 200, NULL, 1, 1, '2024-10-17 01:27:09', '2024-10-17 01:27:09', 0);
INSERT INTO `interface_info_log` VALUES (1846724587017641986, 200, NULL, 1, 1, '2024-10-17 01:27:10', '2024-10-17 01:27:10', 0);
INSERT INTO `interface_info_log` VALUES (1846724617900302338, 200, NULL, 1, 1, '2024-10-17 01:27:17', '2024-10-17 01:27:17', 0);
INSERT INTO `interface_info_log` VALUES (1846724618160349185, 200, NULL, 1, 1, '2024-10-17 01:27:17', '2024-10-17 01:27:17', 0);
INSERT INTO `interface_info_log` VALUES (1846724909165355010, 200, NULL, 1, 1, '2024-10-17 01:28:27', '2024-10-17 01:28:27', 0);
INSERT INTO `interface_info_log` VALUES (1846724909358292993, 200, NULL, 1, 1, '2024-10-17 01:28:27', '2024-10-17 01:28:27', 0);
INSERT INTO `interface_info_log` VALUES (1846724916576690178, 200, NULL, 1, 1, '2024-10-17 01:28:28', '2024-10-17 01:28:28', 0);
INSERT INTO `interface_info_log` VALUES (1846724917612683266, 200, NULL, 1, 1, '2024-10-17 01:28:29', '2024-10-17 01:28:29', 0);
INSERT INTO `interface_info_log` VALUES (1846724918191497218, 200, NULL, 1, 1, '2024-10-17 01:28:29', '2024-10-17 01:28:29', 0);
INSERT INTO `interface_info_log` VALUES (1846724923660869634, 200, NULL, 1, 1, '2024-10-17 01:28:30', '2024-10-17 01:28:30', 0);
INSERT INTO `interface_info_log` VALUES (1846724925527334914, 200, NULL, 1, 1, '2024-10-17 01:28:31', '2024-10-17 01:28:31', 0);
INSERT INTO `interface_info_log` VALUES (1846724953645948930, 200, NULL, 1, 1, '2024-10-17 01:28:37', '2024-10-17 01:28:37', 0);
INSERT INTO `interface_info_log` VALUES (1846725014979256321, 200, NULL, 1, 1, '2024-10-17 01:28:52', '2024-10-17 01:28:52', 0);
INSERT INTO `interface_info_log` VALUES (1846725015050559490, 200, NULL, 1, 1, '2024-10-17 01:28:52', '2024-10-17 01:28:52', 0);
INSERT INTO `interface_info_log` VALUES (1846725074680979457, 200, NULL, 1, 1, '2024-10-17 01:29:06', '2024-10-17 01:29:06', 0);
INSERT INTO `interface_info_log` VALUES (1846725091340754945, 200, NULL, 1, 1, '2024-10-17 01:29:10', '2024-10-17 01:29:10', 0);
INSERT INTO `interface_info_log` VALUES (1846725109229461506, 200, NULL, 1, 1, '2024-10-17 01:29:14', '2024-10-17 01:29:14', 0);
INSERT INTO `interface_info_log` VALUES (1846725197754441730, 200, NULL, 1, 1, '2024-10-17 01:29:35', '2024-10-17 01:29:35', 0);
INSERT INTO `interface_info_log` VALUES (1846725214602960897, 200, NULL, 1, 1, '2024-10-17 01:29:39', '2024-10-17 01:29:39', 0);
INSERT INTO `interface_info_log` VALUES (1846726068718444545, 200, NULL, 1, 1, '2024-10-17 01:33:03', '2024-10-17 01:33:03', 0);
INSERT INTO `interface_info_log` VALUES (1846726085629878274, 200, NULL, 1, 1, '2024-10-17 01:33:07', '2024-10-17 01:33:07', 0);
INSERT INTO `interface_info_log` VALUES (1846726102327402498, 200, NULL, 1, 1, '2024-10-17 01:33:11', '2024-10-17 01:33:11', 0);
INSERT INTO `interface_info_log` VALUES (1846726119339499521, 200, NULL, 1, 1, '2024-10-17 01:33:15', '2024-10-17 01:33:15', 0);
INSERT INTO `interface_info_log` VALUES (1846726187782152194, 200, NULL, 1, 1, '2024-10-17 01:33:32', '2024-10-17 01:33:32', 0);
INSERT INTO `interface_info_log` VALUES (1846726193771618306, 200, NULL, 1, 1, '2024-10-17 01:33:33', '2024-10-17 01:33:33', 0);
INSERT INTO `interface_info_log` VALUES (1846726200335704065, 200, NULL, 1, 1, '2024-10-17 01:33:34', '2024-10-17 01:33:34', 0);
INSERT INTO `interface_info_log` VALUES (1846726997349933057, 200, NULL, 1, 1, '2024-10-17 01:36:45', '2024-10-17 01:36:45', 0);
INSERT INTO `interface_info_log` VALUES (1846727020041117697, 200, NULL, 1, 1, '2024-10-17 01:36:50', '2024-10-17 01:36:50', 0);
INSERT INTO `interface_info_log` VALUES (1846727026030583810, 200, NULL, 1, 1, '2024-10-17 01:36:51', '2024-10-17 01:36:51', 0);
INSERT INTO `interface_info_log` VALUES (1846727032854716418, 200, NULL, 1, 1, '2024-10-17 01:36:53', '2024-10-17 01:36:53', 0);
INSERT INTO `interface_info_log` VALUES (1846727039485911042, 200, NULL, 1, 1, '2024-10-17 01:36:55', '2024-10-17 01:36:55', 0);
INSERT INTO `interface_info_log` VALUES (1846728682671611906, 200, NULL, 1, 1, '2024-10-17 01:43:26', '2024-10-17 01:43:26', 0);
INSERT INTO `interface_info_log` VALUES (1846728688350699521, 200, NULL, 1, 1, '2024-10-17 01:43:28', '2024-10-17 01:43:28', 0);
INSERT INTO `interface_info_log` VALUES (1846728694986088450, 200, NULL, 1, 1, '2024-10-17 01:43:29', '2024-10-17 01:43:29', 0);
INSERT INTO `interface_info_log` VALUES (1847856114692026370, 200, NULL, 1, 1, '2024-10-20 04:23:23', '2024-10-20 04:23:23', 0);
INSERT INTO `interface_info_log` VALUES (1847859815926231042, 200, NULL, 1, 1, '2024-10-20 04:38:06', '2024-10-20 04:38:06', 0);
INSERT INTO `interface_info_log` VALUES (1847860445411569665, 200, NULL, 1, 1, '2024-10-20 04:40:36', '2024-10-20 04:40:36', 0);
INSERT INTO `interface_info_log` VALUES (1847862653007982594, 200, NULL, 1, 1, '2024-10-20 04:49:22', '2024-10-20 04:49:22', 0);
INSERT INTO `interface_info_log` VALUES (1847862756091392001, 200, NULL, 1, 1, '2024-10-20 04:49:47', '2024-10-20 04:49:47', 0);
INSERT INTO `interface_info_log` VALUES (1847863273332961281, 200, NULL, 1, 1, '2024-10-20 04:51:50', '2024-10-20 04:51:50', 0);
INSERT INTO `interface_info_log` VALUES (1847863320468549634, 200, NULL, 1, 1, '2024-10-20 04:52:01', '2024-10-20 04:52:01', 0);
INSERT INTO `interface_info_log` VALUES (1847863396381257729, 200, NULL, 1, 1, '2024-10-20 04:52:19', '2024-10-20 04:52:19', 0);
INSERT INTO `interface_info_log` VALUES (1847863535648927745, 200, NULL, 1, 1, '2024-10-20 04:52:53', '2024-10-20 04:52:53', 0);
INSERT INTO `interface_info_log` VALUES (1847863813169246210, 200, NULL, 1, 1, '2024-10-20 04:53:59', '2024-10-20 04:53:59', 0);
INSERT INTO `interface_info_log` VALUES (1847863825135595522, 200, NULL, 1, 1, '2024-10-20 04:54:02', '2024-10-20 04:54:02', 0);
INSERT INTO `interface_info_log` VALUES (1847864188534288386, 200, NULL, 1, 1, '2024-10-20 04:55:28', '2024-10-20 04:55:28', 0);
INSERT INTO `interface_info_log` VALUES (1847864224118763521, 200, NULL, 1, 1, '2024-10-20 04:55:37', '2024-10-20 04:55:37', 0);
INSERT INTO `interface_info_log` VALUES (1847874809115996162, 200, NULL, 34, 1, '2024-10-20 05:37:40', '2024-10-20 05:37:40', 0);
INSERT INTO `interface_info_log` VALUES (1847875038271795202, 200, NULL, 34, 1, '2024-10-20 05:38:35', '2024-10-20 05:38:35', 0);
INSERT INTO `interface_info_log` VALUES (1847902220314517505, 200, NULL, 28, 1, '2024-10-20 07:26:36', '2024-10-20 07:26:36', 0);
INSERT INTO `interface_info_log` VALUES (1847902487353270274, 200, NULL, 28, 1, '2024-10-20 07:27:40', '2024-10-20 07:27:40', 0);
INSERT INTO `interface_info_log` VALUES (1847902515379609601, 200, NULL, 28, 1, '2024-10-20 07:27:46', '2024-10-20 07:27:46', 0);
INSERT INTO `interface_info_log` VALUES (1847907401412419585, 200, NULL, 1, 1, '2024-10-20 07:47:11', '2024-10-20 07:47:11', 0);
INSERT INTO `interface_info_log` VALUES (1847907427693928449, 200, NULL, 1, 1, '2024-10-20 07:47:17', '2024-10-20 07:47:17', 0);
INSERT INTO `interface_info_log` VALUES (1847911840395337729, 200, NULL, 1, 1, '2024-10-20 08:04:50', '2024-10-20 08:04:50', 0);
INSERT INTO `interface_info_log` VALUES (1847912038970466305, 200, NULL, 1, 1, '2024-10-20 08:05:37', '2024-10-20 08:05:37', 0);
INSERT INTO `interface_info_log` VALUES (1847912068469006338, 200, NULL, 1, 1, '2024-10-20 08:05:44', '2024-10-20 08:05:44', 0);
INSERT INTO `interface_info_log` VALUES (1847912084961009665, 200, NULL, 1, 1, '2024-10-20 08:05:48', '2024-10-20 08:05:48', 0);
INSERT INTO `interface_info_log` VALUES (1847913421312401409, 200, NULL, 1, 1, '2024-10-20 08:11:07', '2024-10-20 08:11:07', 0);
INSERT INTO `interface_info_log` VALUES (1847913457643462657, 200, NULL, 1, 1, '2024-10-20 08:11:15', '2024-10-20 08:11:15', 0);
INSERT INTO `interface_info_log` VALUES (1847941344337633281, 200, NULL, 1, 1, '2024-10-20 10:02:04', '2024-10-20 10:02:04', 0);
INSERT INTO `interface_info_log` VALUES (1847941366433226754, 200, NULL, 1, 1, '2024-10-20 10:02:09', '2024-10-20 10:02:09', 0);
INSERT INTO `interface_info_log` VALUES (1847941380559642625, 200, NULL, 1, 1, '2024-10-20 10:02:13', '2024-10-20 10:02:13', 0);
INSERT INTO `interface_info_log` VALUES (1847947547105075201, 200, NULL, 1, 1, '2024-10-20 10:26:43', '2024-10-20 10:26:43', 0);
INSERT INTO `interface_info_log` VALUES (1847947553358782466, 200, NULL, 1, 1, '2024-10-20 10:26:44', '2024-10-20 10:26:44', 0);
INSERT INTO `interface_info_log` VALUES (1847947554667405314, 200, NULL, 1, 1, '2024-10-20 10:26:45', '2024-10-20 10:26:45', 0);
INSERT INTO `interface_info_log` VALUES (1847947556030554113, 200, NULL, 1, 1, '2024-10-20 10:26:45', '2024-10-20 10:26:45', 0);
INSERT INTO `interface_info_log` VALUES (1847947557406285825, 200, NULL, 1, 1, '2024-10-20 10:26:45', '2024-10-20 10:26:45', 0);
INSERT INTO `interface_info_log` VALUES (1847947560367464449, 200, NULL, 1, 1, '2024-10-20 10:26:46', '2024-10-20 10:26:46', 0);
INSERT INTO `interface_info_log` VALUES (1847947584354689026, 200, NULL, 1, 1, '2024-10-20 10:26:52', '2024-10-20 10:26:52', 0);
INSERT INTO `interface_info_log` VALUES (1847947587680772098, 200, NULL, 1, 1, '2024-10-20 10:26:53', '2024-10-20 10:26:53', 0);
INSERT INTO `interface_info_log` VALUES (1847947589220081665, 200, NULL, 1, 1, '2024-10-20 10:26:53', '2024-10-20 10:26:53', 0);
INSERT INTO `interface_info_log` VALUES (1847947633704869890, 200, NULL, 1, 1, '2024-10-20 10:27:04', '2024-10-20 10:27:04', 0);
INSERT INTO `interface_info_log` VALUES (1847947635122544641, 200, NULL, 1, 1, '2024-10-20 10:27:04', '2024-10-20 10:27:04', 0);
INSERT INTO `interface_info_log` VALUES (1847947636406001665, 200, NULL, 1, 1, '2024-10-20 10:27:04', '2024-10-20 10:27:04', 0);
INSERT INTO `interface_info_log` VALUES (1847947637756567554, 200, NULL, 1, 1, '2024-10-20 10:27:05', '2024-10-20 10:27:05', 0);
INSERT INTO `interface_info_log` VALUES (1847947718643720193, 200, NULL, 1, 1, '2024-10-20 10:27:24', '2024-10-20 10:27:24', 0);
INSERT INTO `interface_info_log` VALUES (1847947720053006338, 200, NULL, 1, 1, '2024-10-20 10:27:24', '2024-10-20 10:27:24', 0);
INSERT INTO `interface_info_log` VALUES (1847947727732776962, 200, NULL, 1, 1, '2024-10-20 10:27:26', '2024-10-20 10:27:26', 0);
INSERT INTO `interface_info_log` VALUES (1847947729079148545, 200, NULL, 1, 1, '2024-10-20 10:27:26', '2024-10-20 10:27:26', 0);
INSERT INTO `interface_info_log` VALUES (1847947739132895234, 200, NULL, 1, 1, '2024-10-20 10:27:29', '2024-10-20 10:27:29', 0);
INSERT INTO `interface_info_log` VALUES (1847947740714147842, 200, NULL, 1, 1, '2024-10-20 10:27:29', '2024-10-20 10:27:29', 0);
INSERT INTO `interface_info_log` VALUES (1847947744912646146, 200, NULL, 1, 1, '2024-10-20 10:27:30', '2024-10-20 10:27:30', 0);
INSERT INTO `interface_info_log` VALUES (1847947745806032897, 200, NULL, 1, 1, '2024-10-20 10:27:30', '2024-10-20 10:27:30', 0);
INSERT INTO `interface_info_log` VALUES (1847947747097878529, 200, NULL, 1, 1, '2024-10-20 10:27:31', '2024-10-20 10:27:31', 0);
INSERT INTO `interface_info_log` VALUES (1847947750319104002, 200, NULL, 1, 1, '2024-10-20 10:27:31', '2024-10-20 10:27:31', 0);
INSERT INTO `interface_info_log` VALUES (1847947751032135682, 200, NULL, 1, 1, '2024-10-20 10:27:32', '2024-10-20 10:27:32', 0);
INSERT INTO `interface_info_log` VALUES (1847947751803887618, 200, NULL, 1, 1, '2024-10-20 10:27:32', '2024-10-20 10:27:32', 0);
INSERT INTO `interface_info_log` VALUES (1847947752764383233, 200, NULL, 1, 1, '2024-10-20 10:27:32', '2024-10-20 10:27:32', 0);
INSERT INTO `interface_info_log` VALUES (1847947754563739650, 200, NULL, 1, 1, '2024-10-20 10:27:32', '2024-10-20 10:27:32', 0);
INSERT INTO `interface_info_log` VALUES (1847947757910794241, 200, NULL, 1, 1, '2024-10-20 10:27:33', '2024-10-20 10:27:33', 0);
INSERT INTO `interface_info_log` VALUES (1847947758686740481, 200, NULL, 1, 1, '2024-10-20 10:27:33', '2024-10-20 10:27:33', 0);
INSERT INTO `interface_info_log` VALUES (1847947759580127233, 200, NULL, 1, 1, '2024-10-20 10:27:34', '2024-10-20 10:27:34', 0);
INSERT INTO `interface_info_log` VALUES (1847947760934887425, 200, NULL, 1, 1, '2024-10-20 10:27:34', '2024-10-20 10:27:34', 0);
INSERT INTO `interface_info_log` VALUES (1847947762482585602, 200, NULL, 1, 1, '2024-10-20 10:27:34', '2024-10-20 10:27:34', 0);
INSERT INTO `interface_info_log` VALUES (1847947763837345793, 200, NULL, 1, 1, '2024-10-20 10:27:35', '2024-10-20 10:27:35', 0);
INSERT INTO `interface_info_log` VALUES (1847947765255020545, 200, NULL, 1, 1, '2024-10-20 10:27:35', '2024-10-20 10:27:35', 0);
INSERT INTO `interface_info_log` VALUES (1847948263374757889, 200, NULL, 1, 1, '2024-10-20 10:29:34', '2024-10-20 10:29:34', 0);
INSERT INTO `interface_info_log` VALUES (1847948276167385090, 200, NULL, 1, 1, '2024-10-20 10:29:37', '2024-10-20 10:29:37', 0);
INSERT INTO `interface_info_log` VALUES (1847948431776063489, 200, NULL, 1, 1, '2024-10-20 10:30:14', '2024-10-20 10:30:14', 0);
INSERT INTO `interface_info_log` VALUES (1847948546968428545, 200, NULL, 1, 1, '2024-10-20 10:30:41', '2024-10-20 10:30:41', 0);
INSERT INTO `interface_info_log` VALUES (1847952276057006081, 200, NULL, 34, 1, '2024-10-20 10:45:30', '2024-10-20 10:45:30', 0);
INSERT INTO `interface_info_log` VALUES (1847954733994647553, 200, NULL, 34, 1, '2024-10-20 10:55:16', '2024-10-20 10:55:16', 0);
INSERT INTO `interface_info_log` VALUES (1847954757428224001, 200, NULL, 34, 1, '2024-10-20 10:55:22', '2024-10-20 10:55:22', 0);
INSERT INTO `interface_info_log` VALUES (1847954872754806786, 200, NULL, 34, 1, '2024-10-20 10:55:50', '2024-10-20 10:55:50', 0);
INSERT INTO `interface_info_log` VALUES (1847954879591522305, 200, NULL, 34, 1, '2024-10-20 10:55:51', '2024-10-20 10:55:51', 0);
INSERT INTO `interface_info_log` VALUES (1847954884603715585, 200, NULL, 34, 1, '2024-10-20 10:55:52', '2024-10-20 10:55:52', 0);
INSERT INTO `interface_info_log` VALUES (1847956386714001409, 200, NULL, 1, 1, '2024-10-20 11:01:51', '2024-10-20 11:01:51', 0);
INSERT INTO `interface_info_log` VALUES (1847957246873477121, 200, NULL, 1, 1, '2024-10-20 11:05:16', '2024-10-20 11:05:16', 0);
INSERT INTO `interface_info_log` VALUES (1847957275088560130, 200, NULL, 1, 1, '2024-10-20 11:05:22', '2024-10-20 11:05:22', 0);
INSERT INTO `interface_info_log` VALUES (1847957398149439490, 200, NULL, 1, 1, '2024-10-20 11:05:52', '2024-10-20 11:05:52', 0);
INSERT INTO `interface_info_log` VALUES (1847957698163810305, 200, NULL, 1, 1, '2024-10-20 11:07:03', '2024-10-20 11:07:03', 0);
INSERT INTO `interface_info_log` VALUES (1847957779311009794, 200, NULL, 1, 1, '2024-10-20 11:07:23', '2024-10-20 11:07:23', 0);
INSERT INTO `interface_info_log` VALUES (1847957822994685953, 200, NULL, 1, 1, '2024-10-20 11:07:33', '2024-10-20 11:07:33', 0);
INSERT INTO `interface_info_log` VALUES (1847958049768120321, 200, NULL, 1, 1, '2024-10-20 11:08:27', '2024-10-20 11:08:27', 0);
INSERT INTO `interface_info_log` VALUES (1847958259118415874, 200, NULL, 1, 1, '2024-10-20 11:09:17', '2024-10-20 11:09:17', 0);
INSERT INTO `interface_info_log` VALUES (1847958744722350081, 200, NULL, 1, 1, '2024-10-20 11:11:13', '2024-10-20 11:11:13', 0);
INSERT INTO `interface_info_log` VALUES (1847958765639344130, 200, NULL, 1, 1, '2024-10-20 11:11:18', '2024-10-20 11:11:18', 0);
INSERT INTO `interface_info_log` VALUES (1847958785658757122, 200, NULL, 1, 1, '2024-10-20 11:11:22', '2024-10-20 11:11:22', 0);
INSERT INTO `interface_info_log` VALUES (1847958827144617985, 200, NULL, 1, 1, '2024-10-20 11:11:32', '2024-10-20 11:11:32', 0);
INSERT INTO `interface_info_log` VALUES (1847958933432475650, 200, NULL, 1, 1, '2024-10-20 11:11:58', '2024-10-20 11:11:58', 0);
INSERT INTO `interface_info_log` VALUES (1847958950608150529, 200, NULL, 1, 1, '2024-10-20 11:12:02', '2024-10-20 11:12:02', 0);
INSERT INTO `interface_info_log` VALUES (1847959057424490497, 200, NULL, 1, 1, '2024-10-20 11:12:27', '2024-10-20 11:12:27', 0);
INSERT INTO `interface_info_log` VALUES (1847959080707072002, 200, NULL, 1, 1, '2024-10-20 11:12:33', '2024-10-20 11:12:33', 0);
INSERT INTO `interface_info_log` VALUES (1847959399692279810, 200, NULL, 1, 1, '2024-10-20 11:13:49', '2024-10-20 11:13:49', 0);
INSERT INTO `interface_info_log` VALUES (1847959403475542017, 200, NULL, 1, 1, '2024-10-20 11:13:50', '2024-10-20 11:13:50', 0);
INSERT INTO `interface_info_log` VALUES (1847959443178823681, 200, NULL, 1, 1, '2024-10-20 11:13:59', '2024-10-20 11:13:59', 0);
INSERT INTO `interface_info_log` VALUES (1847959502385618945, 200, NULL, 1, 1, '2024-10-20 11:14:13', '2024-10-20 11:14:13', 0);
INSERT INTO `interface_info_log` VALUES (1847959512313536514, 200, NULL, 1, 1, '2024-10-20 11:14:16', '2024-10-20 11:14:16', 0);
INSERT INTO `interface_info_log` VALUES (1847959535487066114, 200, NULL, 1, 1, '2024-10-20 11:14:21', '2024-10-20 11:14:21', 0);
INSERT INTO `interface_info_log` VALUES (1847959546815881217, 200, NULL, 1, 1, '2024-10-20 11:14:24', '2024-10-20 11:14:24', 0);
INSERT INTO `interface_info_log` VALUES (1847959590432448514, 200, NULL, 1, 1, '2024-10-20 11:14:34', '2024-10-20 11:14:34', 0);
INSERT INTO `interface_info_log` VALUES (1847959741632913409, 200, NULL, 1, 1, '2024-10-20 11:15:10', '2024-10-20 11:15:10', 0);
INSERT INTO `interface_info_log` VALUES (1847959756577218561, 200, NULL, 1, 1, '2024-10-20 11:15:14', '2024-10-20 11:15:14', 0);
INSERT INTO `interface_info_log` VALUES (1847959828652138498, 200, NULL, 1, 1, '2024-10-20 11:15:31', '2024-10-20 11:15:31', 0);
INSERT INTO `interface_info_log` VALUES (1847959924336795650, 200, NULL, 1, 1, '2024-10-20 11:15:54', '2024-10-20 11:15:54', 0);
INSERT INTO `interface_info_log` VALUES (1847960011184054273, 200, NULL, 1, 1, '2024-10-20 11:16:15', '2024-10-20 11:16:15', 0);
INSERT INTO `interface_info_log` VALUES (1847960016150110210, 200, NULL, 1, 1, '2024-10-20 11:16:16', '2024-10-20 11:16:16', 0);
INSERT INTO `interface_info_log` VALUES (1847960021841780737, 200, NULL, 1, 1, '2024-10-20 11:16:17', '2024-10-20 11:16:17', 0);
INSERT INTO `interface_info_log` VALUES (1847960105589448706, 200, NULL, 1, 1, '2024-10-20 11:16:37', '2024-10-20 11:16:37', 0);
INSERT INTO `interface_info_log` VALUES (1847960132642709505, 200, NULL, 1, 1, '2024-10-20 11:16:44', '2024-10-20 11:16:44', 0);
INSERT INTO `interface_info_log` VALUES (1847960156223086594, 200, NULL, 1, 1, '2024-10-20 11:16:50', '2024-10-20 11:16:50', 0);
INSERT INTO `interface_info_log` VALUES (1847960264935251969, 200, NULL, 1, 1, '2024-10-20 11:17:15', '2024-10-20 11:17:15', 0);
INSERT INTO `interface_info_log` VALUES (1847960653201973250, 200, NULL, 1, 1, '2024-10-20 11:18:48', '2024-10-20 11:18:48', 0);
INSERT INTO `interface_info_log` VALUES (1847960682167836674, 200, NULL, 1, 1, '2024-10-20 11:18:55', '2024-10-20 11:18:55', 0);
INSERT INTO `interface_info_log` VALUES (1847960708432568321, 200, NULL, 1, 1, '2024-10-20 11:19:01', '2024-10-20 11:19:01', 0);
INSERT INTO `interface_info_log` VALUES (1847960751642288129, 200, NULL, 1, 1, '2024-10-20 11:19:11', '2024-10-20 11:19:11', 0);
INSERT INTO `interface_info_log` VALUES (1847960775675650049, 200, NULL, 1, 1, '2024-10-20 11:19:17', '2024-10-20 11:19:17', 0);
INSERT INTO `interface_info_log` VALUES (1847960808915509250, 200, NULL, 1, 1, '2024-10-20 11:19:25', '2024-10-20 11:19:25', 0);
INSERT INTO `interface_info_log` VALUES (1847960853823922177, 200, NULL, 1, 1, '2024-10-20 11:19:36', '2024-10-20 11:19:36', 0);
INSERT INTO `interface_info_log` VALUES (1847960907477458946, 200, NULL, 1, 1, '2024-10-20 11:19:48', '2024-10-20 11:19:48', 0);
INSERT INTO `interface_info_log` VALUES (1847961033205915650, 200, NULL, 1, 1, '2024-10-20 11:20:18', '2024-10-20 11:20:18', 0);
INSERT INTO `interface_info_log` VALUES (1847961033570820097, 200, NULL, 1, 1, '2024-10-20 11:20:18', '2024-10-20 11:20:18', 0);
INSERT INTO `interface_info_log` VALUES (1847961045289705474, 200, NULL, 1, 1, '2024-10-20 11:20:21', '2024-10-20 11:20:21', 0);
INSERT INTO `interface_info_log` VALUES (1847961074054242306, 200, NULL, 1, 1, '2024-10-20 11:20:28', '2024-10-20 11:20:28', 0);
INSERT INTO `interface_info_log` VALUES (1847961094434365442, 200, NULL, 28, 1, '2024-10-20 11:20:33', '2024-10-20 11:20:33', 0);
INSERT INTO `interface_info_log` VALUES (1847961094694412289, 200, NULL, 28, 1, '2024-10-20 11:20:33', '2024-10-20 11:20:33', 0);
INSERT INTO `interface_info_log` VALUES (1847961094883155970, 200, NULL, 28, 1, '2024-10-20 11:20:33', '2024-10-20 11:20:33', 0);
INSERT INTO `interface_info_log` VALUES (1847961111496794113, 200, NULL, 1, 1, '2024-10-20 11:20:37', '2024-10-20 11:20:37', 0);
INSERT INTO `interface_info_log` VALUES (1847961130962558977, 200, NULL, 1, 1, '2024-10-20 11:20:42', '2024-10-20 11:20:42', 0);
INSERT INTO `interface_info_log` VALUES (1847961160557568001, 200, NULL, 1, 1, '2024-10-20 11:20:49', '2024-10-20 11:20:49', 0);
INSERT INTO `interface_info_log` VALUES (1847961186532892673, 200, NULL, 1, 1, '2024-10-20 11:20:55', '2024-10-20 11:20:55', 0);
INSERT INTO `interface_info_log` VALUES (1847961199937888257, 200, NULL, 1, 1, '2024-10-20 11:20:58', '2024-10-20 11:20:58', 0);
INSERT INTO `interface_info_log` VALUES (1847961235677552642, 200, NULL, 1, 1, '2024-10-20 11:21:07', '2024-10-20 11:21:07', 0);
INSERT INTO `interface_info_log` VALUES (1847961723835817986, 200, NULL, 1, 1, '2024-10-20 11:23:03', '2024-10-20 11:23:03', 0);
INSERT INTO `interface_info_log` VALUES (1847961724087476225, 200, NULL, 1, 1, '2024-10-20 11:23:03', '2024-10-20 11:23:03', 0);
INSERT INTO `interface_info_log` VALUES (1847961837937664001, 200, NULL, 1, 1, '2024-10-20 11:23:30', '2024-10-20 11:23:30', 0);
INSERT INTO `interface_info_log` VALUES (1847961838554226690, 200, NULL, 1, 1, '2024-10-20 11:23:30', '2024-10-20 11:23:30', 0);
INSERT INTO `interface_info_log` VALUES (1847961849228730370, 200, NULL, 1, 1, '2024-10-20 11:23:33', '2024-10-20 11:23:33', 0);
INSERT INTO `interface_info_log` VALUES (1847961857684447233, 200, NULL, 1, 1, '2024-10-20 11:23:35', '2024-10-20 11:23:35', 0);
INSERT INTO `interface_info_log` VALUES (1847961909303746561, 200, NULL, 1, 1, '2024-10-20 11:23:47', '2024-10-20 11:23:47', 0);
INSERT INTO `interface_info_log` VALUES (1847961948658900994, 200, NULL, 1, 1, '2024-10-20 11:23:57', '2024-10-20 11:23:57', 0);
INSERT INTO `interface_info_log` VALUES (1847961948864421890, 200, NULL, 1, 1, '2024-10-20 11:23:57', '2024-10-20 11:23:57', 0);
INSERT INTO `interface_info_log` VALUES (1847961986449580033, 200, NULL, 1, 1, '2024-10-20 11:24:06', '2024-10-20 11:24:06', 0);
INSERT INTO `interface_info_log` VALUES (1847962039838875649, 200, NULL, 1, 1, '2024-10-20 11:24:18', '2024-10-20 11:24:18', 0);
INSERT INTO `interface_info_log` VALUES (1847962204075237377, 200, NULL, 1, 1, '2024-10-20 11:24:58', '2024-10-20 11:24:58', 0);
INSERT INTO `interface_info_log` VALUES (1847962285922885633, 200, NULL, 1, 1, '2024-10-20 11:25:17', '2024-10-20 11:25:17', 0);
INSERT INTO `interface_info_log` VALUES (1847962290867970050, 200, NULL, 1, 1, '2024-10-20 11:25:18', '2024-10-20 11:25:18', 0);
INSERT INTO `interface_info_log` VALUES (1847962322916646913, 200, NULL, 1, 1, '2024-10-20 11:25:26', '2024-10-20 11:25:26', 0);
INSERT INTO `interface_info_log` VALUES (1847962766942445570, 200, NULL, 1, 1, '2024-10-20 11:27:12', '2024-10-20 11:27:12', 0);
INSERT INTO `interface_info_log` VALUES (1847962796554231809, 200, NULL, 1, 1, '2024-10-20 11:27:19', '2024-10-20 11:27:19', 0);
INSERT INTO `interface_info_log` VALUES (1847962827290091522, 200, NULL, 1, 1, '2024-10-20 11:27:26', '2024-10-20 11:27:26', 0);
INSERT INTO `interface_info_log` VALUES (1847962836278484993, 200, NULL, 1, 1, '2024-10-20 11:27:28', '2024-10-20 11:27:28', 0);
INSERT INTO `interface_info_log` VALUES (1847962845262684162, 200, NULL, 1, 1, '2024-10-20 11:27:30', '2024-10-20 11:27:30', 0);
INSERT INTO `interface_info_log` VALUES (1847962862413193218, 200, NULL, 1, 1, '2024-10-20 11:27:34', '2024-10-20 11:27:34', 0);
INSERT INTO `interface_info_log` VALUES (1847962887352524802, 200, NULL, 1, 1, '2024-10-20 11:27:40', '2024-10-20 11:27:40', 0);
INSERT INTO `interface_info_log` VALUES (1847962887625154561, 200, NULL, 1, 1, '2024-10-20 11:27:41', '2024-10-20 11:27:41', 0);
INSERT INTO `interface_info_log` VALUES (1847962932403544066, 200, NULL, 1, 1, '2024-10-20 11:27:51', '2024-10-20 11:27:51', 0);
INSERT INTO `interface_info_log` VALUES (1847962932734894082, 200, NULL, 1, 1, '2024-10-20 11:27:51', '2024-10-20 11:27:51', 0);
INSERT INTO `interface_info_log` VALUES (1847963352291123202, 200, NULL, 1, 1, '2024-10-20 11:29:31', '2024-10-20 11:29:31', 0);
INSERT INTO `interface_info_log` VALUES (1847963361602478082, 200, NULL, 1, 1, '2024-10-20 11:29:33', '2024-10-20 11:29:33', 0);
INSERT INTO `interface_info_log` VALUES (1847963837001670657, 200, NULL, 1, 1, '2024-10-20 11:31:27', '2024-10-20 11:31:27', 0);
INSERT INTO `interface_info_log` VALUES (1847963887765331969, 200, NULL, 28, 1, '2024-10-20 11:31:39', '2024-10-20 11:31:39', 0);
INSERT INTO `interface_info_log` VALUES (1847963887832440833, 200, NULL, 28, 1, '2024-10-20 11:31:39', '2024-10-20 11:31:39', 0);
INSERT INTO `interface_info_log` VALUES (1847963888021184513, 200, NULL, 28, 1, '2024-10-20 11:31:39', '2024-10-20 11:31:39', 0);
INSERT INTO `interface_info_log` VALUES (1847963908237729793, 200, NULL, 1, 1, '2024-10-20 11:31:44', '2024-10-20 11:31:44', 0);
INSERT INTO `interface_info_log` VALUES (1847964205077012482, 200, NULL, 1, 1, '2024-10-20 11:32:55', '2024-10-20 11:32:55', 0);
INSERT INTO `interface_info_log` VALUES (1847964461814554626, 200, NULL, 1, 1, '2024-10-20 11:33:56', '2024-10-20 11:33:56', 0);
INSERT INTO `interface_info_log` VALUES (1847964486653222914, 200, NULL, 1, 1, '2024-10-20 11:34:02', '2024-10-20 11:34:02', 0);
INSERT INTO `interface_info_log` VALUES (1847964527811928065, 200, NULL, 1, 1, '2024-10-20 11:34:12', '2024-10-20 11:34:12', 0);
INSERT INTO `interface_info_log` VALUES (1847964551685906433, 200, NULL, 1, 1, '2024-10-20 11:34:17', '2024-10-20 11:34:17', 0);
INSERT INTO `interface_info_log` VALUES (1847964587400404993, 200, NULL, 28, 1, '2024-10-20 11:34:26', '2024-10-20 11:34:26', 0);
INSERT INTO `interface_info_log` VALUES (1847964587530428418, 200, NULL, 28, 1, '2024-10-20 11:34:26', '2024-10-20 11:34:26', 0);
INSERT INTO `interface_info_log` VALUES (1847964587660451841, 200, NULL, 28, 1, '2024-10-20 11:34:26', '2024-10-20 11:34:26', 0);
INSERT INTO `interface_info_log` VALUES (1847964600054620161, 200, NULL, 28, 1, '2024-10-20 11:34:29', '2024-10-20 11:34:29', 0);
INSERT INTO `interface_info_log` VALUES (1847964600239169538, 200, NULL, 28, 1, '2024-10-20 11:34:29', '2024-10-20 11:34:29', 0);
INSERT INTO `interface_info_log` VALUES (1847964600432107522, 200, NULL, 28, 1, '2024-10-20 11:34:29', '2024-10-20 11:34:29', 0);
INSERT INTO `interface_info_log` VALUES (1847964629976784897, 200, NULL, 1, 1, '2024-10-20 11:34:36', '2024-10-20 11:34:36', 0);
INSERT INTO `interface_info_log` VALUES (1847964643188842498, 200, NULL, 1, 1, '2024-10-20 11:34:39', '2024-10-20 11:34:39', 0);
INSERT INTO `interface_info_log` VALUES (1847964653221617665, 200, NULL, 1, 1, '2024-10-20 11:34:41', '2024-10-20 11:34:41', 0);
INSERT INTO `interface_info_log` VALUES (1847964661476007938, 200, NULL, 1, 1, '2024-10-20 11:34:43', '2024-10-20 11:34:43', 0);
INSERT INTO `interface_info_log` VALUES (1847964705516199937, 200, NULL, 1, 1, '2024-10-20 11:34:54', '2024-10-20 11:34:54', 0);
INSERT INTO `interface_info_log` VALUES (1847964826115022849, 200, NULL, 1, 1, '2024-10-20 11:35:23', '2024-10-20 11:35:23', 0);
INSERT INTO `interface_info_log` VALUES (1847964848609075202, 200, NULL, 28, 1, '2024-10-20 11:35:28', '2024-10-20 11:35:28', 0);
INSERT INTO `interface_info_log` VALUES (1847964848743292929, 200, NULL, 28, 1, '2024-10-20 11:35:28', '2024-10-20 11:35:28', 0);
INSERT INTO `interface_info_log` VALUES (1847964848927842305, 200, NULL, 28, 1, '2024-10-20 11:35:28', '2024-10-20 11:35:28', 0);
INSERT INTO `interface_info_log` VALUES (1847965448046419970, 200, NULL, 28, 1, '2024-10-20 11:37:51', '2024-10-20 11:37:51', 0);
INSERT INTO `interface_info_log` VALUES (1847965448172249090, 200, NULL, 28, 1, '2024-10-20 11:37:51', '2024-10-20 11:37:51', 0);
INSERT INTO `interface_info_log` VALUES (1847965448293883906, 200, NULL, 28, 1, '2024-10-20 11:37:51', '2024-10-20 11:37:51', 0);
INSERT INTO `interface_info_log` VALUES (1847965470620164097, 200, NULL, 1, 1, '2024-10-20 11:37:56', '2024-10-20 11:37:56', 0);
INSERT INTO `interface_info_log` VALUES (1847965553646411778, 200, NULL, 1, 1, '2024-10-20 11:38:16', '2024-10-20 11:38:16', 0);
INSERT INTO `interface_info_log` VALUES (1847965678745722881, 200, NULL, 1, 1, '2024-10-20 11:38:46', '2024-10-20 11:38:46', 0);
INSERT INTO `interface_info_log` VALUES (1847966592470654977, 200, NULL, 1, 1, '2024-10-20 11:42:24', '2024-10-20 11:42:24', 0);
INSERT INTO `interface_info_log` VALUES (1847966619347755009, 200, NULL, 1, 1, '2024-10-20 11:42:30', '2024-10-20 11:42:30', 0);
INSERT INTO `interface_info_log` VALUES (1847966687974957058, 200, NULL, 1, 1, '2024-10-20 11:42:47', '2024-10-20 11:42:47', 0);
INSERT INTO `interface_info_log` VALUES (1847967445944410114, 200, NULL, 1, 1, '2024-10-20 11:45:47', '2024-10-20 11:45:47', 0);
INSERT INTO `interface_info_log` VALUES (1847968071847813121, 200, NULL, 1, 1, '2024-10-20 11:48:17', '2024-10-20 11:48:17', 0);
INSERT INTO `interface_info_log` VALUES (1847968309518049281, 200, NULL, 1, 1, '2024-10-20 11:49:13', '2024-10-20 11:49:13', 0);
INSERT INTO `interface_info_log` VALUES (1847968460051619842, 200, NULL, 1, 1, '2024-10-20 11:49:49', '2024-10-20 11:49:49', 0);
INSERT INTO `interface_info_log` VALUES (1847968582755983361, 200, NULL, 1, 1, '2024-10-20 11:50:18', '2024-10-20 11:50:18', 0);
INSERT INTO `interface_info_log` VALUES (1847968624413810689, 200, NULL, 1, 1, '2024-10-20 11:50:28', '2024-10-20 11:50:28', 0);
INSERT INTO `interface_info_log` VALUES (1847968635381915649, 200, NULL, 28, 1, '2024-10-20 11:50:31', '2024-10-20 11:50:31', 0);
INSERT INTO `interface_info_log` VALUES (1847968635566465025, 200, NULL, 28, 1, '2024-10-20 11:50:31', '2024-10-20 11:50:31', 0);
INSERT INTO `interface_info_log` VALUES (1847968635700682753, 200, NULL, 28, 1, '2024-10-20 11:50:31', '2024-10-20 11:50:31', 0);
INSERT INTO `interface_info_log` VALUES (1847968667304763393, 200, NULL, 1, 1, '2024-10-20 11:50:39', '2024-10-20 11:50:39', 0);
INSERT INTO `interface_info_log` VALUES (1847970475364360194, 200, NULL, 1, 1, '2024-10-20 11:57:50', '2024-10-20 11:57:50', 0);
INSERT INTO `interface_info_log` VALUES (1847971867642601474, 200, NULL, 1, 1, '2024-10-20 12:03:22', '2024-10-20 12:03:22', 0);
INSERT INTO `interface_info_log` VALUES (1847971965575405570, 200, NULL, 1, 1, '2024-10-20 12:03:45', '2024-10-20 12:03:45', 0);
INSERT INTO `interface_info_log` VALUES (1847972003311558657, 200, NULL, 1, 1, '2024-10-20 12:03:54', '2024-10-20 12:03:54', 0);
INSERT INTO `interface_info_log` VALUES (1847972224418488321, 200, NULL, 1, 1, '2024-10-20 12:04:47', '2024-10-20 12:04:47', 0);
INSERT INTO `interface_info_log` VALUES (1847972383990784001, 200, NULL, 1, 1, '2024-10-20 12:05:25', '2024-10-20 12:05:25', 0);
INSERT INTO `interface_info_log` VALUES (1847972409471180801, 200, NULL, 1, 1, '2024-10-20 12:05:31', '2024-10-20 12:05:31', 0);
INSERT INTO `interface_info_log` VALUES (1847972525561126913, 200, NULL, 1, 1, '2024-10-20 12:05:58', '2024-10-20 12:05:58', 0);
INSERT INTO `interface_info_log` VALUES (1847973032761532418, 200, NULL, 1, 1, '2024-10-20 12:07:59', '2024-10-20 12:07:59', 0);
INSERT INTO `interface_info_log` VALUES (1847979547467718658, 200, NULL, 1, 1, '2024-10-20 12:33:53', '2024-10-20 12:33:53', 0);
INSERT INTO `interface_info_log` VALUES (1847979728296747010, 200, NULL, 1, 1, '2024-10-20 12:34:36', '2024-10-20 12:34:36', 0);
INSERT INTO `interface_info_log` VALUES (1847979747691208706, 200, NULL, 1, 1, '2024-10-20 12:34:40', '2024-10-20 12:34:40', 0);
INSERT INTO `interface_info_log` VALUES (1847979756759293953, 200, NULL, 28, 1, '2024-10-20 12:34:42', '2024-10-20 12:34:42', 0);
INSERT INTO `interface_info_log` VALUES (1847979757073866753, 200, NULL, 28, 1, '2024-10-20 12:34:43', '2024-10-20 12:34:43', 0);
INSERT INTO `interface_info_log` VALUES (1847979757455548418, 200, NULL, 28, 1, '2024-10-20 12:34:43', '2024-10-20 12:34:43', 0);
INSERT INTO `interface_info_log` VALUES (1847979781195309058, 200, NULL, 1, 1, '2024-10-20 12:34:48', '2024-10-20 12:34:48', 0);
INSERT INTO `interface_info_log` VALUES (1847984514228297729, 200, NULL, 1, 1, '2024-10-20 12:53:37', '2024-10-20 12:53:37', 0);
INSERT INTO `interface_info_log` VALUES (1847987409174667266, 200, NULL, 1, 1, '2024-10-20 13:05:07', '2024-10-20 13:05:07', 0);
INSERT INTO `interface_info_log` VALUES (1847989565692846082, 200, NULL, 1, 1, '2024-10-20 13:13:41', '2024-10-20 13:13:41', 0);
INSERT INTO `interface_info_log` VALUES (1847989579328528386, 200, NULL, 1, 1, '2024-10-20 13:13:44', '2024-10-20 13:13:44', 0);
INSERT INTO `interface_info_log` VALUES (1847989739836153857, 200, NULL, 1, 1, '2024-10-20 13:14:23', '2024-10-20 13:14:23', 0);
INSERT INTO `interface_info_log` VALUES (1847989757116686338, 200, NULL, 1, 1, '2024-10-20 13:14:27', '2024-10-20 13:14:27', 0);
INSERT INTO `interface_info_log` VALUES (1847989770207109122, 200, NULL, 1, 1, '2024-10-20 13:14:30', '2024-10-20 13:14:30', 0);
INSERT INTO `interface_info_log` VALUES (1847989781124882433, 200, NULL, 1, 1, '2024-10-20 13:14:33', '2024-10-20 13:14:33', 0);
INSERT INTO `interface_info_log` VALUES (1847989796639612929, 200, NULL, 1, 1, '2024-10-20 13:14:36', '2024-10-20 13:14:36', 0);
INSERT INTO `interface_info_log` VALUES (1847989821172097026, 200, NULL, 1, 1, '2024-10-20 13:14:42', '2024-10-20 13:14:42', 0);
INSERT INTO `interface_info_log` VALUES (1847990170071080961, 200, NULL, 1, 1, '2024-10-20 13:16:05', '2024-10-20 13:16:05', 0);
INSERT INTO `interface_info_log` VALUES (1847990202430136322, 200, NULL, 1, 1, '2024-10-20 13:16:13', '2024-10-20 13:16:13', 0);
INSERT INTO `interface_info_log` VALUES (1847990357472583681, 200, NULL, 1, 1, '2024-10-20 13:16:50', '2024-10-20 13:16:50', 0);
INSERT INTO `interface_info_log` VALUES (1847990369694785537, 200, NULL, 1, 1, '2024-10-20 13:16:53', '2024-10-20 13:16:53', 0);
INSERT INTO `interface_info_log` VALUES (1847990381384310786, 200, NULL, 1, 1, '2024-10-20 13:16:56', '2024-10-20 13:16:56', 0);
INSERT INTO `interface_info_log` VALUES (1847990397989560322, 200, NULL, 1, 1, '2024-10-20 13:17:00', '2024-10-20 13:17:00', 0);
INSERT INTO `interface_info_log` VALUES (1847990454335840258, 200, NULL, 1, 1, '2024-10-20 13:17:13', '2024-10-20 13:17:13', 0);
INSERT INTO `interface_info_log` VALUES (1847990455547994114, 200, NULL, 1, 1, '2024-10-20 13:17:13', '2024-10-20 13:17:13', 0);
INSERT INTO `interface_info_log` VALUES (1847990482785804290, 200, NULL, 1, 1, '2024-10-20 13:17:20', '2024-10-20 13:17:20', 0);
INSERT INTO `interface_info_log` VALUES (1847990500896808961, 200, NULL, 1, 1, '2024-10-20 13:17:24', '2024-10-20 13:17:24', 0);
INSERT INTO `interface_info_log` VALUES (1847990511416123394, 200, NULL, 1, 1, '2024-10-20 13:17:27', '2024-10-20 13:17:27', 0);
INSERT INTO `interface_info_log` VALUES (1847990524250693633, 200, NULL, 1, 1, '2024-10-20 13:17:30', '2024-10-20 13:17:30', 0);
INSERT INTO `interface_info_log` VALUES (1847990533998256129, 200, NULL, 1, 1, '2024-10-20 13:17:32', '2024-10-20 13:17:32', 0);
INSERT INTO `interface_info_log` VALUES (1847990542445584385, 200, NULL, 1, 1, '2024-10-20 13:17:34', '2024-10-20 13:17:34', 0);
INSERT INTO `interface_info_log` VALUES (1847991072999874561, 200, NULL, 1, 1, '2024-10-20 13:19:41', '2024-10-20 13:19:41', 0);
INSERT INTO `interface_info_log` VALUES (1847991186308997122, 200, NULL, 1, 1, '2024-10-20 13:20:08', '2024-10-20 13:20:08', 0);
INSERT INTO `interface_info_log` VALUES (1847991281314177025, 200, NULL, 1, 1, '2024-10-20 13:20:30', '2024-10-20 13:20:30', 0);
INSERT INTO `interface_info_log` VALUES (1847991296484974594, 200, NULL, 1, 1, '2024-10-20 13:20:34', '2024-10-20 13:20:34', 0);
INSERT INTO `interface_info_log` VALUES (1847991339409481729, 200, NULL, 1, 1, '2024-10-20 13:20:44', '2024-10-20 13:20:44', 0);
INSERT INTO `interface_info_log` VALUES (1847991406585454593, 200, NULL, 1, 1, '2024-10-20 13:21:00', '2024-10-20 13:21:00', 0);
INSERT INTO `interface_info_log` VALUES (1847991443314974721, 200, NULL, 1, 1, '2024-10-20 13:21:09', '2024-10-20 13:21:09', 0);
INSERT INTO `interface_info_log` VALUES (1848205924543176705, 200, NULL, 1, 1, '2024-10-21 03:33:27', '2024-10-21 03:33:27', 0);
INSERT INTO `interface_info_log` VALUES (1848205936555663361, 200, NULL, 34, 1, '2024-10-21 03:33:29', '2024-10-21 03:33:29', 0);
INSERT INTO `interface_info_log` VALUES (1848205972991582210, 200, NULL, 1, 1, '2024-10-21 03:33:38', '2024-10-21 03:33:38', 0);
INSERT INTO `interface_info_log` VALUES (1848206010023092225, 200, NULL, 1, 1, '2024-10-21 03:33:47', '2024-10-21 03:33:47', 0);
INSERT INTO `interface_info_log` VALUES (1848207928204140546, 200, NULL, 1, 1, '2024-10-21 03:41:24', '2024-10-21 03:41:24', 0);
INSERT INTO `interface_info_log` VALUES (1848208511862513666, 200, NULL, 1, 1, '2024-10-21 03:43:44', '2024-10-21 03:43:44', 0);
INSERT INTO `interface_info_log` VALUES (1848208552236883970, 200, NULL, 1, 1, '2024-10-21 03:43:53', '2024-10-21 03:43:53', 0);
INSERT INTO `interface_info_log` VALUES (1848208891803541506, 200, NULL, 1, 1, '2024-10-21 03:45:14', '2024-10-21 03:45:14', 0);
INSERT INTO `interface_info_log` VALUES (1848208925081149442, 200, NULL, 1, 1, '2024-10-21 03:45:22', '2024-10-21 03:45:22', 0);
INSERT INTO `interface_info_log` VALUES (1848209038901977090, 200, NULL, 1, 1, '2024-10-21 03:45:49', '2024-10-21 03:45:49', 0);
INSERT INTO `interface_info_log` VALUES (1848209257303580674, 200, NULL, 1, 1, '2024-10-21 03:46:41', '2024-10-21 03:46:41', 0);
INSERT INTO `interface_info_log` VALUES (1848209294351867905, 200, NULL, 1, 1, '2024-10-21 03:46:50', '2024-10-21 03:46:50', 0);
INSERT INTO `interface_info_log` VALUES (1848209330284470273, 200, NULL, 1, 1, '2024-10-21 03:46:59', '2024-10-21 03:46:59', 0);
INSERT INTO `interface_info_log` VALUES (1848209489512833025, 200, NULL, 1, 1, '2024-10-21 03:47:37', '2024-10-21 03:47:37', 0);
INSERT INTO `interface_info_log` VALUES (1848209601060347905, 200, NULL, 1, 1, '2024-10-21 03:48:03', '2024-10-21 03:48:03', 0);
INSERT INTO `interface_info_log` VALUES (1848209624154185729, 200, NULL, 1, 1, '2024-10-21 03:48:09', '2024-10-21 03:48:09', 0);
INSERT INTO `interface_info_log` VALUES (1848209887875244033, 200, NULL, 1, 1, '2024-10-21 03:49:12', '2024-10-21 03:49:12', 0);

-- ----------------------------
-- Table structure for post
-- ----------------------------
DROP TABLE IF EXISTS `post`;
CREATE TABLE `post`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `age` int NULL DEFAULT NULL COMMENT '年龄',
  `gender` tinyint NOT NULL DEFAULT 0 COMMENT '性别（0-男, 1-女）',
  `education` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '学历',
  `place` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '地点',
  `job` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '职业',
  `contact` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系方式',
  `loveExp` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '感情经历',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '内容（个人介绍）',
  `photo` varchar(1024) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '照片地址',
  `reviewStatus` int NOT NULL DEFAULT 0 COMMENT '状态（0-待审核, 1-通过, 2-拒绝）',
  `reviewMessage` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '审核信息',
  `viewNum` int NOT NULL DEFAULT 0 COMMENT '浏览数',
  `thumbNum` int NOT NULL DEFAULT 0 COMMENT '点赞数',
  `userId` bigint NOT NULL COMMENT '创建用户 id',
  `createTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `isDelete` tinyint NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '帖子' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of post
-- ----------------------------

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `userName` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户昵称',
  `userAccount` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '账号',
  `userAvatar` varchar(1024) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户头像',
  `gender` tinyint NULL DEFAULT 0 COMMENT '性别',
  `userRole` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT 'user' COMMENT '用户角色：user / admin',
  `userPassword` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `createTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `isDelete` tinyint NOT NULL DEFAULT 0 COMMENT '是否删除',
  `accessKey` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `secretKey` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uni_userAccount`(`userAccount` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, '崔老爷', '12345678', 'https://himg.bdimg.com/sys/portraitn/item/public.1.e137c1ac.yS1WqOXfSWEasOYJ2-0pvQ', 1, 'admin', 'b0dd3697a192885d7c055db46155b26a', '2024-09-26 10:59:18', '2024-10-13 06:03:40', 0, '2445ca436fc45aba1060cae1ff7b6059', '123456');

-- ----------------------------
-- Table structure for user_interface_favorite
-- ----------------------------
DROP TABLE IF EXISTS `user_interface_favorite`;
CREATE TABLE `user_interface_favorite`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `interface_id` bigint NOT NULL,
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1=有效, 0=取消/失效',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_iface`(`user_id` ASC, `interface_id` ASC) USING BTREE,
  INDEX `idx_user`(`user_id` ASC) USING BTREE,
  INDEX `idx_iface`(`interface_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_interface_favorite
-- ----------------------------

-- ----------------------------
-- Table structure for user_interface_info
-- ----------------------------
DROP TABLE IF EXISTS `user_interface_info`;
CREATE TABLE `user_interface_info`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userId` bigint NOT NULL COMMENT '调用用户 id',
  `interfaceInfoId` bigint NOT NULL COMMENT '接口 id',
  `totalNum` int NOT NULL DEFAULT 0 COMMENT '总调用次数',
  `leftNum` int NOT NULL DEFAULT 0 COMMENT '剩余调用次数',
  `status` int NOT NULL DEFAULT 0 COMMENT '0-正常，1-禁用',
  `createTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `isDelete` tinyint NOT NULL DEFAULT 0 COMMENT '是否删除(0-未删, 1-已删)',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户调用接口关系' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_interface_info
-- ----------------------------
INSERT INTO `user_interface_info` VALUES (1, 1, 1, 108, 92, 0, '2024-09-29 04:08:23', '2024-10-26 07:36:46', 0);
INSERT INTO `user_interface_info` VALUES (2, 1, 34, 334, 290, 0, '2024-09-29 04:08:23', '2024-10-21 11:04:24', 0);
INSERT INTO `user_interface_info` VALUES (3, 1, 28, 121, 79, 0, '2024-10-20 07:25:44', '2024-10-21 06:29:29', 0);

SET FOREIGN_KEY_CHECKS = 1;
