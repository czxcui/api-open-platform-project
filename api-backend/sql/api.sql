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

 Date: 02/11/2025 12:36:02
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for gateway_access_log
-- ----------------------------
DROP TABLE IF EXISTS `gateway_access_log`;
CREATE TABLE `gateway_access_log`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `request_id` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '请求唯一ID（网关生成的UUID/雪花ID）',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '请求到达网关时间',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户ID（已登录用户时可用）',
  `ak` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '访问密钥（Access Key），用于鉴权',
  `interface_info_id` bigint NOT NULL COMMENT '接口定义ID（关联interface_info表）',
  `path` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '请求路径（可存原始路径或模板化后的路径）',
  `method` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'HTTP方法（GET/POST/PUT/DELETE...）',
  `ip` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '请求来源IP地址',
  `ua` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'User-Agent（客户端标识）',
  `header_cnt` int NULL DEFAULT NULL COMMENT '请求头数量',
  `param_cnt` int NULL DEFAULT NULL COMMENT '请求参数数量（query + form）',
  `query_size` int NULL DEFAULT NULL COMMENT 'URL查询字符串长度',
  `body_size` int NULL DEFAULT NULL COMMENT '请求体大小（字节数）',
  `code` int NULL DEFAULT NULL COMMENT '下游接口返回的状态码（HTTP code 或业务code）',
  `latency_ms` int NULL DEFAULT NULL COMMENT '调用耗时（毫秒）',
  `success` tinyint NULL DEFAULT NULL COMMENT '是否成功：1成功，0失败',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_time`(`created_at` ASC) USING BTREE,
  INDEX `idx_user_if_time`(`user_id` ASC, `interface_info_id` ASC, `created_at` ASC) USING BTREE,
  INDEX `idx_ip_time`(`ip` ASC, `created_at` ASC) USING BTREE,
  INDEX `idx_path_time`(`path` ASC, `created_at` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 109 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '网关请求日志（含风控特征）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gateway_access_log
-- ----------------------------
INSERT INTO `gateway_access_log` VALUES (1, '717b4b79-db71-5e20-9232-8442c03d76b8', '2025-03-09 12:06:57', 40001, 'AK040001', 30001, '/api/interface/30001/invoke', 'GET', '10.65.49.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/118.0.5993.90 Safari/537.36', 17, 1, 91, 195, 200, 538, 1);
INSERT INTO `gateway_access_log` VALUES (2, '80b6c5f5-2566-502b-b60c-43b96d82ea1f', '2025-04-09 12:06:57', 40001, 'AK040001', 30002, '/api/interface/30002/invoke', 'GET', '10.65.50.2', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 13_5) AppleWebKit/605.1.15 Version/16.5 Safari/605.1.15', 15, 1, 174, 60, 200, 185, 1);
INSERT INTO `gateway_access_log` VALUES (3, 'ba3ae4f8-ac15-5ea3-8217-aaed75411eeb', '2025-05-09 12:06:57', 40001, 'AK040001', 30004, '/api/interface/30004/invoke', 'GET', '10.65.52.3', 'curl/7.88.1', 10, 4, 198, 154, 200, 268, 1);
INSERT INTO `gateway_access_log` VALUES (4, 'c1dfeee8-7f0f-5c0b-ae7d-9e188d7be7d1', '2025-06-09 12:06:57', 1, 'AK000001', 30007, '/api/interface/30007/invoke', 'GET', '10.1.55.4', 'okhttp/4.10.0', 8, 2, 193, 76, 500, 2156, 0);
INSERT INTO `gateway_access_log` VALUES (5, '7e436adc-c9f4-5e7c-bc27-e05272d79017', '2025-02-09 12:06:57', 40002, 'AK040002', 30008, '/api/interface/30008/invoke', 'GET', '10.66.56.5', 'okhttp/4.10.0', 9, 1, 52, 176, 200, 151, 1);
INSERT INTO `gateway_access_log` VALUES (6, 'defc25f3-fa0c-59fe-9b24-1393f593c986', '2025-03-09 12:06:57', 40002, 'AK040002', 30009, '/api/interface/30009/invoke', 'GET', '10.66.57.6', 'curl/7.88.1', 13, 1, 81, 167, 200, 245, 0);
INSERT INTO `gateway_access_log` VALUES (7, '9dce2f94-7fbc-57f5-bfaf-1c2ec1145fb2', '2025-04-09 12:06:57', 40002, 'AK040002', 30015, '/api/interface/30015/invoke', 'POST', '10.66.63.7', 'curl/7.88.1', 17, 8, 13, 3032, 200, 424, 0);
INSERT INTO `gateway_access_log` VALUES (8, 'dfa81880-344a-56b0-bc9e-74860b382e48', '2025-08-09 12:06:57', 40002, 'AK040002', 30012, '/api/interface/30012/invoke', 'GET', '10.66.60.8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/118.0.5993.90 Safari/537.36', 6, 5, 168, 29, 200, 145, 1);
INSERT INTO `gateway_access_log` VALUES (9, '17693dfd-5729-5d40-a78d-4abdafa4ab75', '2025-09-09 02:06:57', 1, 'AK000001', 30013, '/api/interface/30013/invoke', 'GET', '10.1.61.9', 'okhttp/4.10.0', 16, 1, 91, 195, 200, 492, 1);
INSERT INTO `gateway_access_log` VALUES (10, '6b5d2d3f-3bf0-5f6c-889a-ef7ce13ac636', '2025-07-09 12:06:57', 40003, 'AK040003', 30001, '/api/interface/30001/invoke', 'GET', '10.67.49.10', 'okhttp/4.10.0', 13, 1, 88, 82, 200, 107, 1);
INSERT INTO `gateway_access_log` VALUES (11, '8fedea0d-f1fb-50d2-800b-a6d7b46102e2', '2025-08-09 12:06:57', 1, 'AK000001', 30018, '/api/interface/30018/invoke', 'GET', '10.1.66.11', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 13_5) AppleWebKit/605.1.15 Version/16.5 Safari/605.1.15', 17, 3, 80, 10, 200, 464, 1);
INSERT INTO `gateway_access_log` VALUES (12, '419d6cb8-7af2-5472-a5f6-52c23ca1c1c5', '2025-03-09 12:06:57', 40004, 'AK040004', 30010, '/api/interface/30010/invoke', 'POST', '10.68.58.12', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/118.0.5993.90 Safari/537.36', 17, 7, 36, 2, 200, 259, 1);
INSERT INTO `gateway_access_log` VALUES (13, 'ce69d1a8-d78d-5b79-b34f-ad2afac6ac7b', '2025-06-09 12:06:57', 1, 'AK000001', 30023, '/api/interface/30023/invoke', 'GET', '10.1.71.13', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/118.0.5993.90 Safari/537.36', 10, 2, 42, 16, 200, 212, 1);
INSERT INTO `gateway_access_log` VALUES (14, '81dff32e-451b-501f-a863-ff3a11065bab', '2025-07-09 12:06:57', 40004, 'AK040004', 30011, '/api/interface/30011/invoke', 'GET', '10.68.59.14', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 13_5) AppleWebKit/605.1.15 Version/16.5 Safari/605.1.15', 11, 1, 137, 18, 200, 174, 1);
INSERT INTO `gateway_access_log` VALUES (15, '89485ff2-b9a5-5d78-9410-a1dc16d0ac0c', '2025-08-09 12:06:57', 40004, 'AK040004', 30024, '/api/interface/30024/invoke', 'GET', '10.68.72.15', 'okhttp/4.10.0', 16, 1, 118, 1, 200, 570, 1);
INSERT INTO `gateway_access_log` VALUES (16, '4f48a88b-4a42-51f1-b879-9bccb3c8f513', '2025-08-09 16:06:57', 40005, 'AK040005', 30012, '/api/interface/30012/invoke', 'GET', '10.69.60.16', 'curl/7.88.1', 14, 2, 95, 1, 200, 111, 1);
INSERT INTO `gateway_access_log` VALUES (17, '07fa983d-1c14-54d1-95f8-7cab406e6ad8', '2025-09-09 02:06:57', 40005, 'AK040005', 30012, '/api/interface/30012/invoke', 'GET', '10.69.60.17', 'curl/7.88.1', 6, 3, 97, 1, 200, 178, 1);
INSERT INTO `gateway_access_log` VALUES (18, 'a43cfba3-4ff3-541e-b8f6-7a1a3da15d4a', '2025-09-09 07:06:57', 40005, 'AK040005', 30013, '/api/interface/30013/invoke', 'GET', '10.69.61.18', 'PostmanRuntime/7.37.0', 15, 2, 159, 1, 200, 587, 1);
INSERT INTO `gateway_access_log` VALUES (19, 'e5ed2d20-1b5f-5fca-a9f8-f1480c8e3cdc', '2025-09-09 10:06:57', 1, 'AK000001', 30013, '/api/interface/30013/invoke', 'GET', '10.1.61.19', 'okhttp/4.10.0', 17, 1, 178, 1, 200, 432, 1);
INSERT INTO `gateway_access_log` VALUES (20, 'f8ce9b87-2344-5cfd-aded-8b2866a5eae5', '2025-04-09 12:09:36', 60001, 'AK060001', 32001, '/api/interface/32001/invoke', 'GET', '10.97.1.20', 'PostmanRuntime/7.37.0', 15, 4, 91, 1, 200, 135, 1);
INSERT INTO `gateway_access_log` VALUES (21, 'd68318ef-63bf-5fd6-9950-f8d8e4a1b1ed', '2025-05-09 12:09:36', 60001, 'AK060001', 32003, '/api/interface/32003/invoke', 'GET', '10.97.3.21', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/118.0.5993.90 Safari/537.36', 14, 3, 65, 1, 200, 516, 1);
INSERT INTO `gateway_access_log` VALUES (22, 'e7897a03-523c-5ee8-a23a-bb02c6e99da1', '2025-06-09 12:09:36', 1, 'AK000001', 32007, '/api/interface/32007/invoke', 'GET', '10.1.7.22', 'PostmanRuntime/7.37.0', 6, 2, 86, 1, 500, 518, 0);
INSERT INTO `gateway_access_log` VALUES (23, 'b6a8505e-810e-5921-81e5-ad85e2e0b83d', '2025-02-09 12:09:36', 60002, 'AK060002', 32015, '/api/interface/32015/invoke', 'POST', '10.98.15.23', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 13_5) AppleWebKit/605.1.15 Version/16.5 Safari/605.1.15', 11, 2, 36, 1, 200, 316, 1);
INSERT INTO `gateway_access_log` VALUES (24, '58778d9a-3f1e-5f7f-b81f-e28bfb6f54cd', '2025-03-09 12:09:36', 60002, 'AK060002', 32016, '/api/interface/32016/invoke', 'GET', '10.98.16.24', 'okhttp/4.10.0', 10, 1, 107, 1, 200, 306, 1);
INSERT INTO `gateway_access_log` VALUES (25, 'fa5226e5-424f-5228-99f3-534a8e138915', '2025-04-09 12:09:36', 60002, 'AK060002', 32005, '/api/interface/32005/invoke', 'POST', '10.98.5.25', 'curl/7.88.1', 17, 7, 77, 1, 200, 374, 1);
INSERT INTO `gateway_access_log` VALUES (26, '68ac7f64-f1f5-5b1c-a284-b504dba668fe', '2025-08-09 12:09:36', 1, 'AK000001', 32011, '/api/interface/32011/invoke', 'GET', '10.1.11.26', 'okhttp/4.10.0', 15, 3, 135, 1, 200, 429, 1);
INSERT INTO `gateway_access_log` VALUES (27, '72c2f150-a164-5852-8242-7a6344b242f7', '2025-07-09 12:09:36', 60003, 'AK060003', 32001, '/api/interface/32001/invoke', 'GET', '10.99.1.27', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/118.0.5993.90 Safari/537.36', 12, 3, 85, 1, 200, 578, 1);
INSERT INTO `gateway_access_log` VALUES (28, '031c4e59-087a-52ec-b421-6fa32e675f5d', '2025-03-09 12:09:36', 60004, 'AK060004', 32013, '/api/interface/32013/invoke', 'GET', '10.100.13.28', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 13_5) AppleWebKit/605.1.15 Version/16.5 Safari/605.1.15', 12, 4, 131, 1, 200, 206, 1);
INSERT INTO `gateway_access_log` VALUES (29, '37b7cde1-580d-5f31-91de-3f8464ef09ff', '2025-06-09 12:09:36', 60004, 'AK060004', 32014, '/api/interface/32014/invoke', 'GET', '10.100.14.29', 'okhttp/4.10.0', 8, 3, 111, 1, 200, 147, 1);
INSERT INTO `gateway_access_log` VALUES (30, '2b9a2088-546a-5701-b46f-bd2c00c366d3', '2025-08-09 16:09:36', 1, 'AK000001', 32011, '/api/interface/32011/invoke', 'GET', '10.1.11.30', 'okhttp/4.10.0', 16, 2, 165, 1, 200, 466, 1);
INSERT INTO `gateway_access_log` VALUES (31, 'c9740d4c-cb16-548a-807b-6fe1d27ce699', '2025-09-09 02:09:36', 60005, 'AK060005', 32011, '/api/interface/32011/invoke', 'GET', '10.101.11.31', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/118.0.5993.90 Safari/537.36', 15, 3, 82, 1, 200, 469, 1);
INSERT INTO `gateway_access_log` VALUES (32, '8f336d32-4631-5910-b40c-0218bf015bba', '2025-09-09 07:09:36', 60005, 'AK060005', 32012, '/api/interface/32012/invoke', 'GET', '10.101.12.32', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 13_5) AppleWebKit/605.1.15 Version/16.5 Safari/605.1.15', 10, 3, 49, 1, 200, 528, 1);
INSERT INTO `gateway_access_log` VALUES (33, '15f6ba60-2587-543a-b06e-cdba162fca7c', '2025-09-09 10:09:36', 60005, 'AK060005', 32012, '/api/interface/32012/invoke', 'GET', '10.101.12.33', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 13_5) AppleWebKit/605.1.15 Version/16.5 Safari/605.1.15', 11, 1, 71, 1, 200, 535, 1);
INSERT INTO `gateway_access_log` VALUES (34, '461e68a8-1b43-480c-a140-0b05ff3aa495', '2025-09-11 15:14:58', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 14, 1, 200, 4136, 1);
INSERT INTO `gateway_access_log` VALUES (35, '2e5a6459-bfaf-4aba-bf4a-5bc735e3a965', '2025-09-11 15:15:19', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 14, 1, 200, 5632, 1);
INSERT INTO `gateway_access_log` VALUES (36, '9074ccef-05f2-42c0-aca1-cae6491ab929', '2025-09-11 15:18:37', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 14, 1, 200, 323, 1);
INSERT INTO `gateway_access_log` VALUES (37, '445561f4-bc79-4605-8fa5-ea4963f192cb', '2025-09-11 15:18:52', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 14, 1, 200, 44, 1);
INSERT INTO `gateway_access_log` VALUES (38, '31ebc5f6-96a3-44d3-87dc-a1e986f68be5', '2025-09-11 15:20:30', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 11, 1, 200, 45, 1);
INSERT INTO `gateway_access_log` VALUES (39, '7b76e2c9-b9d4-4947-9298-340614ed7b24', '2025-09-11 15:21:07', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 14, 1, 200, 51, 1);
INSERT INTO `gateway_access_log` VALUES (40, 'c41215dc-3d54-4944-bf9d-907f22f89330', '2025-09-11 15:21:14', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 11, 1, 200, 38, 1);
INSERT INTO `gateway_access_log` VALUES (41, 'c38f8394-bb16-4a6f-acd5-98e0dcae8fcf', '2025-09-11 15:21:28', 1, '2445ca436fc45aba1060cae1ff7b6059', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 1, 200, 145, 1);
INSERT INTO `gateway_access_log` VALUES (42, '2334d8a7-ce67-4c7b-84de-0f16b2ad3434', '2025-09-11 15:22:01', 1, '2445ca436fc45aba1060cae1ff7b6059', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 1, 200, 25620, 1);
INSERT INTO `gateway_access_log` VALUES (45, 'bcd4401a-bbba-4556-9ce8-d31096752a10', '2025-09-11 15:35:03', 1, '2445ca436fc45aba1060cae1ff7b6059', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 1, 200, 13069, 1);
INSERT INTO `gateway_access_log` VALUES (46, '29b967b9-ca34-4639-8451-2de824281c79', '2025-09-11 15:37:42', 1, '2445ca436fc45aba1060cae1ff7b6059', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 6774, 200, 24196, 1);
INSERT INTO `gateway_access_log` VALUES (47, '51a97397-16be-467d-921f-f53ce4c4f996', '2025-09-11 15:38:27', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 14, 24, 200, 2472, 1);
INSERT INTO `gateway_access_log` VALUES (48, '1a759439-1ece-4009-97d9-e88e9eb36be2', '2025-09-11 15:38:59', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 111961, 0);
INSERT INTO `gateway_access_log` VALUES (49, 'c687beb8-3bf2-4ac1-9e10-a86d8c26ad8b', '2025-09-11 15:41:16', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 24996, 0);
INSERT INTO `gateway_access_log` VALUES (50, '4a7cde1d-ddbc-450d-8f21-3aec6947d107', '2025-09-11 15:41:21', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 20230, 0);
INSERT INTO `gateway_access_log` VALUES (51, '881db201-8bc4-43a0-9d03-1a57fdefecaa', '2025-09-11 15:41:43', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 35, 0);
INSERT INTO `gateway_access_log` VALUES (52, '476d97f6-24e2-494a-a6e2-39eee95bc063', '2025-09-11 15:41:44', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 35, 0);
INSERT INTO `gateway_access_log` VALUES (53, '788ad806-4e97-40c7-97b0-bea0217ac4b1', '2025-09-11 15:41:45', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 35, 0);
INSERT INTO `gateway_access_log` VALUES (54, 'cc45595c-7177-424b-a7cc-30b0ec5d1aed', '2025-09-11 15:41:46', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 39, 0);
INSERT INTO `gateway_access_log` VALUES (55, 'd7caca92-55a7-4a06-84f3-e0e21394f786', '2025-09-11 15:41:47', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 35, 0);
INSERT INTO `gateway_access_log` VALUES (56, '7af9188e-7398-4385-a11c-aa493937a4e7', '2025-09-11 15:41:48', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 37, 0);
INSERT INTO `gateway_access_log` VALUES (57, '29045837-ddff-44fa-ac40-71544356ed56', '2025-09-11 15:41:49', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 36, 0);
INSERT INTO `gateway_access_log` VALUES (58, 'c803c3f1-160a-4bd1-a565-6e699588c4bc', '2025-09-11 15:41:50', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 38, 0);
INSERT INTO `gateway_access_log` VALUES (59, 'b5cfa464-abb6-48da-9410-6f09a4fd01ee', '2025-09-11 15:41:51', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 33, 0);
INSERT INTO `gateway_access_log` VALUES (60, '55d09b65-24df-486b-8ff6-f0df0821cd0b', '2025-09-11 15:41:52', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 34, 0);
INSERT INTO `gateway_access_log` VALUES (61, 'e337924f-7bd3-48ec-bab8-9bea036f2c02', '2025-09-11 15:41:53', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 30, 0);
INSERT INTO `gateway_access_log` VALUES (62, 'be1b6da3-17c6-48c6-8be9-10807c24183d', '2025-09-11 15:41:54', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 27, 0);
INSERT INTO `gateway_access_log` VALUES (63, '70127759-d291-4c6f-acbd-668453117bcb', '2025-09-11 15:42:01', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 88479, 0);
INSERT INTO `gateway_access_log` VALUES (64, 'd59ce062-50d7-4d3f-ae3e-9ac2cfbb22af', '2025-09-11 15:42:38', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3540, 3550, 200, 51722, 1);
INSERT INTO `gateway_access_log` VALUES (65, '1b4474cb-54bc-4585-8263-80debf6bccbc', '2025-09-11 20:31:38', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 14, 24, 200, 688493, 1);
INSERT INTO `gateway_access_log` VALUES (69, '89bb3b5f-e041-4033-b3b1-93e0302a4203', '2025-09-11 20:53:40', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 16, 2, 3415, 3425, 200, 1816, 1);
INSERT INTO `gateway_access_log` VALUES (70, '5dc774a4-e8f1-4707-82d8-31df01deaee7', '2025-09-11 20:50:53', 1, '2445ca436fc45aba1060cae1ff7b6059', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 3415, 3425, 200, 169169, 1);
INSERT INTO `gateway_access_log` VALUES (71, 'cf20eb45-280b-4878-b69a-090962b05636', '2025-09-20 13:31:25', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 9330, 1);
INSERT INTO `gateway_access_log` VALUES (72, 'e77c3b9a-93b4-4fda-b084-79e5b5daa355', '2025-09-20 13:33:04', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 45, 1);
INSERT INTO `gateway_access_log` VALUES (73, '7052adea-2238-4a83-9551-b2b9fab90755', '2025-09-20 14:04:48', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 14, 24, 200, 91861, 1);
INSERT INTO `gateway_access_log` VALUES (74, '1b93218f-c898-45ff-aa97-46fe0605adc0', '2025-09-20 14:06:16', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 16, 2, 14, 24, 200, 3792, 1);
INSERT INTO `gateway_access_log` VALUES (75, '91050623-3c2c-4cc7-90d1-c312df81d1f6', '2025-09-20 14:06:30', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 11, 2, 14, 24, 200, 3308, 1);
INSERT INTO `gateway_access_log` VALUES (76, '2ce2f626-4003-408e-bb0d-4980c63ec8d2', '2025-09-20 14:06:32', 1, '276518e05177f03266cc3bab653c980d', 28, '/api/name', 'GET', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 16, 2, 14, 24, 200, 2251, 1);
INSERT INTO `gateway_access_log` VALUES (77, '664af543-fa83-4f05-9d4a-2266f0ea3c62', '2025-09-20 14:07:21', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 57191, 1);
INSERT INTO `gateway_access_log` VALUES (78, 'dfbd2ede-f3cb-4887-8886-74610caaad04', '2025-09-20 14:10:22', 1, '276518e05177f03266cc3bab653c980d', 26, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 19, 200, 10020, 1);
INSERT INTO `gateway_access_log` VALUES (79, '7c2d9353-1f43-4c17-9027-8b44ec48e617', '2025-09-20 14:18:41', 1, '276518e05177f03266cc3bab653c980d', 26, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 18, 200, 3032, 1);
INSERT INTO `gateway_access_log` VALUES (80, 'c5acc7eb-80f6-476b-bf59-c79a2c66d713', '2025-09-20 14:21:55', 1, '276518e05177f03266cc3bab653c980d', 26, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 18, 200, 149, 1);
INSERT INTO `gateway_access_log` VALUES (81, 'a248cd58-1642-4e4e-96a8-bd0f63913c70', '2025-09-20 14:22:18', 1, '276518e05177f03266cc3bab653c980d', 26, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 18, 200, 45, 1);
INSERT INTO `gateway_access_log` VALUES (82, 'dac331c8-8b0c-46c4-8f1a-456d05c340e2', '2025-09-20 14:58:57', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 100, 1);
INSERT INTO `gateway_access_log` VALUES (83, '6a640652-970b-4987-9a0c-6e102f88ffaf', '2025-09-21 08:16:55', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 5593, 1);
INSERT INTO `gateway_access_log` VALUES (84, 'c0117dc7-7a92-4a78-83ad-9f02de31f11d', '2025-09-21 08:23:43', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 46, 1);
INSERT INTO `gateway_access_log` VALUES (85, 'b336fcb1-8fa2-444b-b1f4-f15cc5f9af6a', '2025-09-21 08:29:06', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 45, 1);
INSERT INTO `gateway_access_log` VALUES (86, '94adb484-78cd-4bf6-b87a-3b15af116964', '2025-09-21 08:35:17', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 59, 1);
INSERT INTO `gateway_access_log` VALUES (87, 'ca88338b-db77-4b8f-9f3a-e44f2ad0a0ef', '2025-09-21 08:41:23', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 39, 1);
INSERT INTO `gateway_access_log` VALUES (88, '865e407c-4385-4f14-a16d-2d0637577d6c', '2025-09-21 08:46:10', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 43, 1);
INSERT INTO `gateway_access_log` VALUES (89, 'bae4a737-ef09-4469-aa07-4e0455802ce9', '2025-09-21 08:46:14', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 37, 1);
INSERT INTO `gateway_access_log` VALUES (90, 'b02f8f0c-0f0b-4926-91bb-0d0cae0fdd7e', '2025-09-21 08:46:22', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 36, 1);
INSERT INTO `gateway_access_log` VALUES (91, '96d52c97-1347-4ab0-ba4e-afe60cbe49d0', '2025-09-21 08:46:26', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 51, 1);
INSERT INTO `gateway_access_log` VALUES (92, 'b79e1954-2af7-4311-8efe-9fa2550e9633', '2025-09-21 08:46:27', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 41, 1);
INSERT INTO `gateway_access_log` VALUES (93, '277be640-817e-42ee-854b-d32fee42044f', '2025-09-21 08:46:33', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 35, 1);
INSERT INTO `gateway_access_log` VALUES (94, '4ef27757-a316-4020-9ec8-cf380ccb781d', '2025-09-21 08:46:42', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 34, 1);
INSERT INTO `gateway_access_log` VALUES (95, 'e0487d56-6bfa-430d-b328-520805a1ba77', '2025-09-21 08:46:47', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 33, 1);
INSERT INTO `gateway_access_log` VALUES (96, 'fd332399-b0fe-4332-92ab-4584a8f74cad', '2025-09-21 08:46:50', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 35, 1);
INSERT INTO `gateway_access_log` VALUES (97, '50c4e9d8-c268-41db-a2b4-b3ed164af944', '2025-09-21 08:46:53', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 30, 1);
INSERT INTO `gateway_access_log` VALUES (98, '220b67dc-59d7-4e7c-9671-1ae0d436aaae', '2025-09-21 08:47:14', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 41, 1);
INSERT INTO `gateway_access_log` VALUES (99, 'aeb84bf4-30e7-40a8-bee9-e198db289835', '2025-09-21 08:47:19', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 36, 1);
INSERT INTO `gateway_access_log` VALUES (100, '52800cb7-268b-49aa-bbf8-156d23256a57', '2025-09-21 08:48:00', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 63, 1);
INSERT INTO `gateway_access_log` VALUES (101, '777d390c-ce76-4a6e-8346-f8c7f7659762', '2025-09-21 08:48:05', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 36, 1);
INSERT INTO `gateway_access_log` VALUES (102, 'c27f6c30-c2ee-4836-9105-e2c29b6c250c', '2025-09-21 08:48:28', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 38, 1);
INSERT INTO `gateway_access_log` VALUES (103, 'd9df1c5d-72de-479c-b87f-717b5542bdfd', '2025-09-21 08:48:33', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 33, 1);
INSERT INTO `gateway_access_log` VALUES (104, '7261d791-7333-445a-84b7-20193174a2ab', '2025-09-21 08:49:02', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 50, 1);
INSERT INTO `gateway_access_log` VALUES (105, '6a90ff66-e27e-4e84-8437-da616ead907d', '2025-09-21 08:49:08', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 30, 1);
INSERT INTO `gateway_access_log` VALUES (106, 'cd86aa22-9b96-4e74-8764-10f943c98c44', '2025-09-21 08:49:13', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 38, 1);
INSERT INTO `gateway_access_log` VALUES (107, 'd31eefc6-4bbf-45e8-9388-ff78ebdf55e5', '2025-09-21 08:49:18', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 31, 1);
INSERT INTO `gateway_access_log` VALUES (108, '21b293f9-e372-4005-89d6-be85b221f82d', '2025-09-21 08:49:22', 1, '276518e05177f03266cc3bab653c980d', 1, '/api/name/user', 'POST', '192.168.140.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/75.0.3770.142 Safari/537.36 Hutool', 15, 0, 0, 27, 200, 38, 1);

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
) ENGINE = InnoDB AUTO_INCREMENT = 32021 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '接口信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of interface_info
-- ----------------------------
INSERT INTO `interface_info` VALUES (1, 'get获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://192.168.31.187:8090', '/api/name/user', '{\n  \"content-type\": \"application/json\"\n}', '{\n  \"content-type\": \"application/json\"\n}', '{ \"username\": \"123\"}', '{ \"name\": \"123\"}', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-09-26 11:51:15', '2025-09-20 05:25:56', 0);
INSERT INTO `interface_info` VALUES (26, 'http://localhost:8100/api/name/user', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！1', 'http://192.168.140.1:8091', '/api/name/user', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"username\": \"123\"}', NULL, NULL, 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-10-12 03:01:06', '2025-09-20 08:55:50', 0);
INSERT INTO `interface_info` VALUES (27, 'post获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8100', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"1\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-10-12 03:01:06', '2025-09-10 07:31:26', 0);
INSERT INTO `interface_info` VALUES (28, ' post获取用户名', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 1, '2024-10-12 03:04:32', '2025-09-11 04:09:42', 0);
INSERT INTO `interface_info` VALUES (29, 'getUsernameByPost8091', '哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章 哇！金色传说！你抽到了金色传说文章', 'http://localhost:8091', '/api/name/user', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"username\": \"\" }', NULL, NULL, 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'POST', 1, '2024-10-13 00:12:47', '2024-10-25 04:26:32', 0);
INSERT INTO `interface_info` VALUES (32001, '天气查询', '获取指定城市的实时天气信息.', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-08-30 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32002, '空气质量', '获取指定城市的空气质量指数', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-08-31 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32003, '地理编码', '地址转经纬度', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-09-02 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32004, '逆地理编码', '经纬度转地址', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-09-03 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32005, '汇率查询', '查询货币对汇率信息', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-08-20 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32006, '股票报价', '获取股票行情信息', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-08-22 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32007, '文本情感分析', '分析文本情感极性', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-08-25 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32008, '文本关键词提取', '抽取文本关键词', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-08-27 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32009, '图片标签识别', '识别图片场景和物体', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-08-28 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32010, '人脸检测', '检测图片中的人脸位置', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-08-29 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32011, '新闻热榜', '获取实时新闻热榜数据', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-09-06 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32012, '新闻分类', '新闻文本分类', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-09-07 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32013, '物流轨迹查询', '查询物流单号轨', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-08-26 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32014, '物流公司识别', '根据单号识别快递公司', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-08-28 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32015, '支付下单', '创建支付订单', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-08-31 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32016, '支付状态查询', '查询订单支付状态', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-09-01 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32017, '广告点击统计', '记录广告点击行为', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-08-15 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32018, '广告曝光统计', '记录广告曝光数据', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-08-17 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32019, '行政区划查询', '获取行政区划信息', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-08-21 12:09:17', '2025-09-20 09:37:31', 0);
INSERT INTO `interface_info` VALUES (32020, '邮编查询', '根据地址查询邮政编码', 'http://localhost:8090', '/api/name', '{ \"content-type\": \"application/json\" }', '{ \"content-type\": \"application/json\" }', '{ \"name\": \"123\" }', '{ \"name\": \"123\" }', 'JSON', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'GET', 2, '2025-08-22 12:09:17', '2025-09-20 09:37:31', 0);

-- ----------------------------
-- Table structure for interface_info_log
-- ----------------------------
DROP TABLE IF EXISTS `interface_info_log`;
CREATE TABLE `interface_info_log`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `code` int NOT NULL COMMENT '状态码',
  `message` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '错误信息',
  `interface_info_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `createTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `isDelete` tinyint NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1969564575686819843 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of interface_info_log
-- ----------------------------
INSERT INTO `interface_info_log` VALUES (1, 200, 'OK', 30001, 40001, '2025-09-03 12:06:57', '2025-09-03 12:06:57', 0);
INSERT INTO `interface_info_log` VALUES (2, 200, 'OK', 30002, 40001, '2025-09-04 12:06:57', '2025-09-04 12:06:57', 0);
INSERT INTO `interface_info_log` VALUES (3, 200, 'OK', 30004, 40001, '2025-09-05 12:06:57', '2025-09-05 12:06:57', 0);
INSERT INTO `interface_info_log` VALUES (4, 500, 'ERR', 30007, 1, '2025-09-06 12:06:57', '2025-09-09 12:10:55', 0);
INSERT INTO `interface_info_log` VALUES (5, 200, 'OK', 30008, 40002, '2025-09-02 12:06:57', '2025-09-02 12:06:57', 0);
INSERT INTO `interface_info_log` VALUES (6, 200, 'OK', 30009, 40002, '2025-09-03 12:06:57', '2025-09-03 12:06:57', 0);
INSERT INTO `interface_info_log` VALUES (7, 200, 'OK', 30015, 40002, '2025-09-04 12:06:57', '2025-09-04 12:06:57', 0);
INSERT INTO `interface_info_log` VALUES (8, 200, 'OK', 30012, 40002, '2025-09-08 12:06:57', '2025-09-08 12:06:57', 0);
INSERT INTO `interface_info_log` VALUES (9, 200, 'OK', 30013, 1, '2025-09-09 02:06:57', '2025-09-09 12:10:45', 0);
INSERT INTO `interface_info_log` VALUES (10, 200, 'OK', 30001, 40003, '2025-09-07 12:06:57', '2025-09-07 12:06:57', 0);
INSERT INTO `interface_info_log` VALUES (11, 200, 'OK', 30018, 1, '2025-09-08 12:06:57', '2025-09-09 12:10:53', 0);
INSERT INTO `interface_info_log` VALUES (12, 200, 'OK', 30010, 40004, '2025-09-03 12:06:57', '2025-09-03 12:06:57', 0);
INSERT INTO `interface_info_log` VALUES (13, 200, 'OK', 30023, 1, '2025-09-06 12:06:57', '2025-09-09 12:10:46', 0);
INSERT INTO `interface_info_log` VALUES (14, 200, 'OK', 30011, 40004, '2025-09-07 12:06:57', '2025-09-07 12:06:57', 0);
INSERT INTO `interface_info_log` VALUES (15, 200, 'OK', 30024, 40004, '2025-09-08 12:06:57', '2025-09-08 12:06:57', 0);
INSERT INTO `interface_info_log` VALUES (16, 200, 'OK', 30012, 40005, '2025-09-08 16:06:57', '2025-09-08 16:06:57', 0);
INSERT INTO `interface_info_log` VALUES (17, 200, 'OK', 30012, 40005, '2025-09-09 02:06:57', '2025-09-09 02:06:57', 0);
INSERT INTO `interface_info_log` VALUES (18, 200, 'OK', 30013, 40005, '2025-09-09 07:06:57', '2025-09-09 07:06:57', 0);
INSERT INTO `interface_info_log` VALUES (19, 200, 'OK', 30013, 1, '2025-09-09 10:06:57', '2025-09-09 12:10:47', 0);
INSERT INTO `interface_info_log` VALUES (20, 200, 'OK', 32001, 60001, '2025-09-04 12:09:36', '2025-09-04 12:09:36', 0);
INSERT INTO `interface_info_log` VALUES (21, 200, 'OK', 32003, 60001, '2025-09-05 12:09:36', '2025-09-05 12:09:36', 0);
INSERT INTO `interface_info_log` VALUES (22, 500, 'ERR', 32007, 1, '2025-09-06 12:09:36', '2025-09-09 12:10:48', 0);
INSERT INTO `interface_info_log` VALUES (23, 200, 'OK', 32015, 60002, '2025-09-02 12:09:36', '2025-09-02 12:09:36', 0);
INSERT INTO `interface_info_log` VALUES (24, 200, 'OK', 32016, 60002, '2025-09-03 12:09:36', '2025-09-03 12:09:36', 0);
INSERT INTO `interface_info_log` VALUES (25, 200, 'OK', 32005, 60002, '2025-09-04 12:09:36', '2025-09-04 12:09:36', 0);
INSERT INTO `interface_info_log` VALUES (26, 200, 'OK', 32011, 1, '2025-09-08 12:09:36', '2025-09-09 12:10:50', 0);
INSERT INTO `interface_info_log` VALUES (27, 200, 'OK', 32001, 60003, '2025-09-07 12:09:36', '2025-09-07 12:09:36', 0);
INSERT INTO `interface_info_log` VALUES (28, 200, 'OK', 32013, 60004, '2025-09-03 12:09:36', '2025-09-03 12:09:36', 0);
INSERT INTO `interface_info_log` VALUES (29, 200, 'OK', 32014, 60004, '2025-09-06 12:09:36', '2025-09-06 12:09:36', 0);
INSERT INTO `interface_info_log` VALUES (30, 200, 'OK', 32011, 1, '2025-09-08 16:09:36', '2025-09-09 12:10:52', 0);
INSERT INTO `interface_info_log` VALUES (31, 200, 'OK', 32011, 60005, '2025-09-09 02:09:36', '2025-09-09 02:09:36', 0);
INSERT INTO `interface_info_log` VALUES (32, 200, 'OK', 32012, 60005, '2025-09-09 07:09:36', '2025-09-09 07:09:36', 0);
INSERT INTO `interface_info_log` VALUES (33, 200, 'OK', 32012, 60005, '2025-09-09 10:09:36', '2025-09-09 10:09:36', 0);
INSERT INTO `interface_info_log` VALUES (1966002004794818561, 200, 'OK', 1, 1, '2025-09-11 04:53:06', '2025-09-11 04:54:06', 0);
INSERT INTO `interface_info_log` VALUES (1966002150286835713, 200, 'OK', 1, 1, '2025-09-11 04:53:41', '2025-09-11 04:54:07', 0);
INSERT INTO `interface_info_log` VALUES (1966003319671373825, 200, NULL, 1, 1, '2025-09-11 04:58:20', '2025-09-11 04:58:20', 0);
INSERT INTO `interface_info_log` VALUES (1966003542682517506, 200, NULL, 1, 1, '2025-09-11 04:59:13', '2025-09-11 04:59:13', 0);
INSERT INTO `interface_info_log` VALUES (1966004058183450625, 200, NULL, 1, 1, '2025-09-11 05:01:16', '2025-09-11 05:01:16', 0);
INSERT INTO `interface_info_log` VALUES (1966004274072666114, 200, NULL, 1, 1, '2025-09-11 05:02:07', '2025-09-11 05:02:07', 0);
INSERT INTO `interface_info_log` VALUES (1966004449851752449, 200, 'OK', 1, 1, '2025-09-11 05:02:49', '2025-09-11 05:02:49', 0);
INSERT INTO `interface_info_log` VALUES (1966004584220475393, 200, 'OK', 28, 1, '2025-09-11 05:03:21', '2025-09-11 05:03:21', 0);
INSERT INTO `interface_info_log` VALUES (1966004630626254850, 200, 'OK', 28, 1, '2025-09-11 05:03:32', '2025-09-11 05:03:32', 0);
INSERT INTO `interface_info_log` VALUES (1966004640742916098, 200, 'OK', 28, 1, '2025-09-11 05:03:35', '2025-09-11 05:03:35', 0);
INSERT INTO `interface_info_log` VALUES (1966004650729553922, 200, 'OK', 28, 1, '2025-09-11 05:03:37', '2025-09-11 05:03:37', 0);
INSERT INTO `interface_info_log` VALUES (1966004660774912002, 200, 'OK', 28, 1, '2025-09-11 05:03:39', '2025-09-11 05:03:39', 0);
INSERT INTO `interface_info_log` VALUES (1966004675832463362, 200, 'OK', 28, 1, '2025-09-11 05:03:43', '2025-09-11 05:03:43', 0);
INSERT INTO `interface_info_log` VALUES (1966004685080903682, 200, 'OK', 28, 1, '2025-09-11 05:03:45', '2025-09-11 05:03:45', 0);
INSERT INTO `interface_info_log` VALUES (1966004695046569985, 200, 'OK', 28, 1, '2025-09-11 05:03:47', '2025-09-11 05:03:47', 0);
INSERT INTO `interface_info_log` VALUES (1966004704798326786, 200, 'OK', 28, 1, '2025-09-11 05:03:50', '2025-09-11 05:03:50', 0);
INSERT INTO `interface_info_log` VALUES (1966004714776576002, 200, 'OK', 28, 1, '2025-09-11 05:03:52', '2025-09-11 05:03:52', 0);
INSERT INTO `interface_info_log` VALUES (1966004724507361282, 200, 'OK', 28, 1, '2025-09-11 05:03:54', '2025-09-11 05:03:54', 0);
INSERT INTO `interface_info_log` VALUES (1966004734514970625, 200, 'OK', 28, 1, '2025-09-11 05:03:57', '2025-09-11 05:03:57', 0);
INSERT INTO `interface_info_log` VALUES (1966004747785748482, 200, 'OK', 28, 1, '2025-09-11 05:04:00', '2025-09-11 05:04:00', 0);
INSERT INTO `interface_info_log` VALUES (1966004757810135041, 200, 'OK', 28, 1, '2025-09-11 05:04:02', '2025-09-11 05:04:02', 0);
INSERT INTO `interface_info_log` VALUES (1966004775619149825, 200, 'OK', 28, 1, '2025-09-11 05:04:07', '2025-09-11 05:04:07', 0);
INSERT INTO `interface_info_log` VALUES (1966004838932168705, 200, 'OK', 28, 1, '2025-09-11 05:04:22', '2025-09-11 05:04:22', 0);
INSERT INTO `interface_info_log` VALUES (1966004848897835009, 200, 'OK', 28, 1, '2025-09-11 05:04:24', '2025-09-11 05:04:24', 0);
INSERT INTO `interface_info_log` VALUES (1966004859442315266, 200, 'OK', 28, 1, '2025-09-11 05:04:27', '2025-09-11 05:04:27', 0);
INSERT INTO `interface_info_log` VALUES (1966004869265375234, 200, 'OK', 28, 1, '2025-09-11 05:04:29', '2025-09-11 05:04:29', 0);
INSERT INTO `interface_info_log` VALUES (1966004879554002945, 200, 'OK', 28, 1, '2025-09-11 05:04:31', '2025-09-11 05:04:31', 0);
INSERT INTO `interface_info_log` VALUES (1966004889406423041, 200, 'OK', 28, 1, '2025-09-11 05:04:34', '2025-09-11 05:04:34', 0);
INSERT INTO `interface_info_log` VALUES (1966004899678273537, 200, 'OK', 28, 1, '2025-09-11 05:04:36', '2025-09-11 05:04:36', 0);
INSERT INTO `interface_info_log` VALUES (1966004909912375298, 200, 'OK', 28, 1, '2025-09-11 05:04:39', '2025-09-11 05:04:39', 0);
INSERT INTO `interface_info_log` VALUES (1966004919550885890, 200, 'OK', 28, 1, '2025-09-11 05:04:41', '2025-09-11 05:04:41', 0);
INSERT INTO `interface_info_log` VALUES (1966004929495580673, 200, 'OK', 28, 1, '2025-09-11 05:04:43', '2025-09-11 05:04:43', 0);
INSERT INTO `interface_info_log` VALUES (1966004939981340674, 200, 'OK', 28, 1, '2025-09-11 05:04:46', '2025-09-11 05:04:46', 0);
INSERT INTO `interface_info_log` VALUES (1966004956930523137, 200, 'OK', 28, 1, '2025-09-11 05:04:50', '2025-09-11 05:04:50', 0);
INSERT INTO `interface_info_log` VALUES (1966004968154480641, 200, 'OK', 28, 1, '2025-09-11 05:04:53', '2025-09-11 05:04:53', 0);
INSERT INTO `interface_info_log` VALUES (1966004978237587458, 200, 'OK', 28, 1, '2025-09-11 05:04:55', '2025-09-11 05:04:55', 0);
INSERT INTO `interface_info_log` VALUES (1966004988278751233, 200, 'OK', 28, 1, '2025-09-11 05:04:57', '2025-09-11 05:04:57', 0);
INSERT INTO `interface_info_log` VALUES (1966004998173114370, 200, 'OK', 28, 1, '2025-09-11 05:05:00', '2025-09-11 05:05:00', 0);
INSERT INTO `interface_info_log` VALUES (1966005030804799490, 200, 'OK', 28, 1, '2025-09-11 05:05:08', '2025-09-11 05:05:08', 0);
INSERT INTO `interface_info_log` VALUES (1966005102355431425, 200, 'OK', 28, 1, '2025-09-11 05:05:25', '2025-09-11 05:05:25', 0);
INSERT INTO `interface_info_log` VALUES (1966005111805198337, 200, 'OK', 28, 1, '2025-09-11 05:05:27', '2025-09-11 05:05:27', 0);
INSERT INTO `interface_info_log` VALUES (1966005156327735297, 200, 'OK', 28, 1, '2025-09-11 05:05:37', '2025-09-11 05:05:37', 0);
INSERT INTO `interface_info_log` VALUES (1966005165781696513, 200, 'OK', 28, 1, '2025-09-11 05:05:40', '2025-09-11 05:05:40', 0);
INSERT INTO `interface_info_log` VALUES (1966005175298572289, 200, 'OK', 28, 1, '2025-09-11 05:05:42', '2025-09-11 05:05:42', 0);
INSERT INTO `interface_info_log` VALUES (1966005184416989185, 200, 'OK', 28, 1, '2025-09-11 05:05:44', '2025-09-11 05:05:44', 0);
INSERT INTO `interface_info_log` VALUES (1966005193355051009, 200, 'OK', 28, 1, '2025-09-11 05:05:46', '2025-09-11 05:05:46', 0);
INSERT INTO `interface_info_log` VALUES (1966005203194888193, 200, 'OK', 28, 1, '2025-09-11 05:05:49', '2025-09-11 05:05:49', 0);
INSERT INTO `interface_info_log` VALUES (1966005278197432322, 200, 'OK', 28, 1, '2025-09-11 05:06:06', '2025-09-11 05:06:06', 0);
INSERT INTO `interface_info_log` VALUES (1966005291757617153, 200, 'OK', 28, 1, '2025-09-11 05:06:10', '2025-09-11 05:06:10', 0);
INSERT INTO `interface_info_log` VALUES (1966005300720844802, 200, 'OK', 28, 1, '2025-09-11 05:06:12', '2025-09-11 05:06:12', 0);
INSERT INTO `interface_info_log` VALUES (1966005334069755906, 200, 'OK', 28, 1, '2025-09-11 05:06:20', '2025-09-11 05:06:20', 0);
INSERT INTO `interface_info_log` VALUES (1966005448905605122, 200, 'OK', 28, 1, '2025-09-11 05:06:47', '2025-09-11 05:06:47', 0);
INSERT INTO `interface_info_log` VALUES (1966006556868755458, 200, 'OK', 28, 1, '2025-09-11 05:11:11', '2025-09-11 05:11:11', 0);
INSERT INTO `interface_info_log` VALUES (1966006731121115137, 200, 'OK', 28, 1, '2025-09-11 05:11:53', '2025-09-11 05:11:53', 0);
INSERT INTO `interface_info_log` VALUES (1966006965935030273, 200, 'OK', 28, 1, '2025-09-11 05:12:49', '2025-09-11 05:12:49', 0);
INSERT INTO `interface_info_log` VALUES (1966007296270024706, 200, 'OK', 28, 1, '2025-09-11 05:14:08', '2025-09-11 05:14:08', 0);
INSERT INTO `interface_info_log` VALUES (1966007427870507009, 200, 'OK', 1, 1, '2025-09-11 05:14:39', '2025-09-11 05:14:39', 0);
INSERT INTO `interface_info_log` VALUES (1966007885649428482, 200, 'OK', 28, 1, '2025-09-11 05:16:28', '2025-09-11 05:16:28', 0);
INSERT INTO `interface_info_log` VALUES (1966009835937873922, 200, 'OK', 28, 1, '2025-09-11 05:24:13', '2025-09-11 05:24:13', 0);
INSERT INTO `interface_info_log` VALUES (1966010298540244994, 200, 'OK', 28, 1, '2025-09-11 05:26:03', '2025-09-11 05:26:03', 0);
INSERT INTO `interface_info_log` VALUES (1966013556616871938, 200, 'OK', 28, 1, '2025-09-11 05:39:00', '2025-09-11 05:39:00', 0);
INSERT INTO `interface_info_log` VALUES (1966016717238845442, 200, 'OK', 28, 1, '2025-09-11 05:51:34', '2025-09-11 05:51:34', 0);
INSERT INTO `interface_info_log` VALUES (1966016769160134658, 200, 'OK', 28, 1, '2025-09-11 05:51:46', '2025-09-11 05:51:46', 0);
INSERT INTO `interface_info_log` VALUES (1966016814412480513, 200, 'OK', 28, 1, '2025-09-11 05:51:57', '2025-09-11 05:51:57', 0);
INSERT INTO `interface_info_log` VALUES (1966018074029080578, 200, 'OK', 28, 1, '2025-09-11 05:56:57', '2025-09-11 05:56:57', 0);
INSERT INTO `interface_info_log` VALUES (1966023120431104002, 200, 'OK', 28, 1, '2025-09-11 06:17:01', '2025-09-11 06:17:01', 0);
INSERT INTO `interface_info_log` VALUES (1966023167554109441, 200, 'OK', 28, 1, '2025-09-11 06:17:12', '2025-09-11 06:17:12', 0);
INSERT INTO `interface_info_log` VALUES (1966023182171258882, 200, 'OK', 28, 1, '2025-09-11 06:17:15', '2025-09-11 06:17:15', 0);
INSERT INTO `interface_info_log` VALUES (1966023196184428546, 200, 'OK', 28, 1, '2025-09-11 06:17:19', '2025-09-11 06:17:19', 0);
INSERT INTO `interface_info_log` VALUES (1966031502974140418, 200, 'OK', 28, 1, '2025-09-11 06:50:19', '2025-09-11 06:50:19', 0);
INSERT INTO `interface_info_log` VALUES (1966031587552280577, 200, 'OK', 28, 1, '2025-09-11 06:50:39', '2025-09-11 06:50:39', 0);
INSERT INTO `interface_info_log` VALUES (1966031613984784385, 200, 'OK', 28, 1, '2025-09-11 06:50:46', '2025-09-11 06:50:46', 0);
INSERT INTO `interface_info_log` VALUES (1966032280929452033, 200, 'OK', 28, 1, '2025-09-11 06:53:25', '2025-09-11 06:53:25', 0);
INSERT INTO `interface_info_log` VALUES (1966032618029858818, 200, 'OK', 28, 1, '2025-09-11 06:54:45', '2025-09-11 06:54:45', 0);
INSERT INTO `interface_info_log` VALUES (1966032943809839105, 200, 'OK', 28, 1, '2025-09-11 06:56:03', '2025-09-11 06:56:03', 0);
INSERT INTO `interface_info_log` VALUES (1966033230574403585, 200, 'OK', 28, 1, '2025-09-11 06:57:11', '2025-09-11 06:57:11', 0);
INSERT INTO `interface_info_log` VALUES (1966033705679994881, 200, 'OK', 28, 1, '2025-09-11 06:59:04', '2025-09-11 06:59:04', 0);
INSERT INTO `interface_info_log` VALUES (1966033899423285250, 200, 'OK', 28, 1, '2025-09-11 06:59:51', '2025-09-11 06:59:51', 0);
INSERT INTO `interface_info_log` VALUES (1966033948144320513, 200, 'OK', 28, 1, '2025-09-11 07:00:02', '2025-09-11 07:00:02', 0);
INSERT INTO `interface_info_log` VALUES (1966034287106998273, 200, 'OK', 28, 1, '2025-09-11 07:01:23', '2025-09-11 07:01:23', 0);
INSERT INTO `interface_info_log` VALUES (1966037737521823745, 200, 'OK', 28, 1, '2025-09-11 07:15:06', '2025-09-11 07:15:06', 0);
INSERT INTO `interface_info_log` VALUES (1966037827602890754, 200, 'OK', 28, 1, '2025-09-11 07:15:27', '2025-09-11 07:15:27', 0);
INSERT INTO `interface_info_log` VALUES (1966038535236501505, 200, 'OK', 28, 1, '2025-09-11 07:18:16', '2025-09-11 07:18:16', 0);
INSERT INTO `interface_info_log` VALUES (1966038655734661121, 200, 'OK', 28, 1, '2025-09-11 07:18:45', '2025-09-11 07:18:45', 0);
INSERT INTO `interface_info_log` VALUES (1966038717789388802, 200, 'OK', 28, 1, '2025-09-11 07:18:59', '2025-09-11 07:18:59', 0);
INSERT INTO `interface_info_log` VALUES (1966039129250611202, 200, 'OK', 28, 1, '2025-09-11 07:20:37', '2025-09-11 07:20:37', 0);
INSERT INTO `interface_info_log` VALUES (1966039286193078274, 200, 'OK', 28, 1, '2025-09-11 07:21:15', '2025-09-11 07:21:15', 0);
INSERT INTO `interface_info_log` VALUES (1966039314601099265, 200, 'OK', 28, 1, '2025-09-11 07:21:22', '2025-09-11 07:21:22', 0);
INSERT INTO `interface_info_log` VALUES (1966039374512537601, 200, 'OK', 1, 1, '2025-09-11 07:21:36', '2025-09-11 07:21:36', 0);
INSERT INTO `interface_info_log` VALUES (1966039511410425858, 200, 'OK', 1, 1, '2025-09-11 07:22:09', '2025-09-11 07:22:09', 0);
INSERT INTO `interface_info_log` VALUES (1966042002336268289, 200, 'OK', 1, 1, '2025-09-11 07:32:02', '2025-09-11 07:32:02', 0);
INSERT INTO `interface_info_log` VALUES (1966042271098880002, 200, 'OK', 1, 1, '2025-09-11 07:33:07', '2025-09-11 07:33:07', 0);
INSERT INTO `interface_info_log` VALUES (1966042790370492418, 200, 'OK', 1, 1, '2025-09-11 07:35:10', '2025-09-11 07:35:10', 0);
INSERT INTO `interface_info_log` VALUES (1966043459114516482, 200, 'OK', 1, 1, '2025-09-11 07:37:50', '2025-09-11 07:37:50', 0);
INSERT INTO `interface_info_log` VALUES (1966043645425500161, 200, 'OK', 28, 1, '2025-09-11 07:38:34', '2025-09-11 07:38:34', 0);
INSERT INTO `interface_info_log` VALUES (1966043780997988353, 200, 'OK', 28, 1, '2025-09-11 07:39:07', '2025-09-11 07:39:07', 0);
INSERT INTO `interface_info_log` VALUES (1966044356209033217, 200, 'OK', 28, 1, '2025-09-11 07:41:24', '2025-09-11 07:41:24', 0);
INSERT INTO `interface_info_log` VALUES (1966044456780054530, 200, 'OK', 28, 1, '2025-09-11 07:41:48', '2025-09-11 07:41:48', 0);
INSERT INTO `interface_info_log` VALUES (1966044467592970242, 200, 'OK', 28, 1, '2025-09-11 07:41:50', '2025-09-11 07:41:50', 0);
INSERT INTO `interface_info_log` VALUES (1966044471762108418, 200, 'OK', 28, 1, '2025-09-11 07:41:51', '2025-09-11 07:41:51', 0);
INSERT INTO `interface_info_log` VALUES (1966044476455534593, 200, 'OK', 28, 1, '2025-09-11 07:41:52', '2025-09-11 07:41:52', 0);
INSERT INTO `interface_info_log` VALUES (1966044480670810113, 200, 'OK', 28, 1, '2025-09-11 07:41:53', '2025-09-11 07:41:53', 0);
INSERT INTO `interface_info_log` VALUES (1966044485284544513, 200, 'OK', 28, 1, '2025-09-11 07:41:54', '2025-09-11 07:41:54', 0);
INSERT INTO `interface_info_log` VALUES (1966044489772449793, 200, 'OK', 28, 1, '2025-09-11 07:41:56', '2025-09-11 07:41:56', 0);
INSERT INTO `interface_info_log` VALUES (1966044494121943042, 200, 'OK', 28, 1, '2025-09-11 07:41:57', '2025-09-11 07:41:57', 0);
INSERT INTO `interface_info_log` VALUES (1966044498333024258, 200, 'OK', 28, 1, '2025-09-11 07:41:58', '2025-09-11 07:41:58', 0);
INSERT INTO `interface_info_log` VALUES (1966044503198416898, 200, 'OK', 28, 1, '2025-09-11 07:41:59', '2025-09-11 07:41:59', 0);
INSERT INTO `interface_info_log` VALUES (1966044507388526593, 200, 'OK', 28, 1, '2025-09-11 07:42:00', '2025-09-11 07:42:00', 0);
INSERT INTO `interface_info_log` VALUES (1966044511683493889, 200, 'OK', 28, 1, '2025-09-11 07:42:01', '2025-09-11 07:42:01', 0);
INSERT INTO `interface_info_log` VALUES (1966044515856826370, 200, 'OK', 28, 1, '2025-09-11 07:42:02', '2025-09-11 07:42:02', 0);
INSERT INTO `interface_info_log` VALUES (1966044543967051777, 200, 'OK', 28, 1, '2025-09-11 07:42:08', '2025-09-11 07:42:08', 0);
INSERT INTO `interface_info_log` VALUES (1966044698439073794, 200, 'OK', 28, 1, '2025-09-11 07:42:45', '2025-09-11 07:42:45', 0);
INSERT INTO `interface_info_log` VALUES (1966117428983246850, 200, 'OK', 28, 1, '2025-09-11 12:31:45', '2025-09-11 12:31:45', 0);
INSERT INTO `interface_info_log` VALUES (1966120484554682370, 200, 'OK', 28, 1, '2025-09-11 12:43:53', '2025-09-11 12:43:53', 0);
INSERT INTO `interface_info_log` VALUES (1966121157476233218, 200, 'OK', 28, 1, '2025-09-11 12:46:34', '2025-09-11 12:46:34', 0);
INSERT INTO `interface_info_log` VALUES (1966121157795000322, 200, 'OK', 28, 1, '2025-09-11 12:46:34', '2025-09-11 12:46:34', 0);
INSERT INTO `interface_info_log` VALUES (1966121422426222594, 200, 'OK', 28, 1, '2025-09-11 12:47:37', '2025-09-11 12:47:37', 0);
INSERT INTO `interface_info_log` VALUES (1966122195725856770, 200, 'OK', 28, 1, '2025-09-11 12:50:41', '2025-09-11 12:50:41', 0);
INSERT INTO `interface_info_log` VALUES (1966122195792965634, 200, 'OK', 28, 1, '2025-09-11 12:50:41', '2025-09-11 12:50:41', 0);
INSERT INTO `interface_info_log` VALUES (1966122273450504193, 200, 'OK', 28, 1, '2025-09-11 12:51:00', '2025-09-11 12:51:00', 0);
INSERT INTO `interface_info_log` VALUES (1966122974759104514, 200, 'OK', 28, 1, '2025-09-11 12:53:47', '2025-09-11 12:53:47', 0);
INSERT INTO `interface_info_log` VALUES (1969273167797100545, 200, 'OK', 1, 1, '2025-09-20 05:31:31', '2025-09-20 05:31:31', 0);
INSERT INTO `interface_info_log` VALUES (1969273584652197890, 200, 'OK', 1, 1, '2025-09-20 05:33:11', '2025-09-20 05:33:11', 0);
INSERT INTO `interface_info_log` VALUES (1969281936140603394, 200, 'OK', 28, 1, '2025-09-20 06:06:22', '2025-09-20 06:06:22', 0);
INSERT INTO `interface_info_log` VALUES (1969281956587835394, 200, 'OK', 28, 1, '2025-09-20 06:06:27', '2025-09-20 06:06:27', 0);
INSERT INTO `interface_info_log` VALUES (1969282007225667586, 200, 'OK', 28, 1, '2025-09-20 06:06:39', '2025-09-20 06:06:39', 0);
INSERT INTO `interface_info_log` VALUES (1969282016713183234, 200, 'OK', 28, 1, '2025-09-20 06:06:41', '2025-09-20 06:06:41', 0);
INSERT INTO `interface_info_log` VALUES (1969282223433650178, 200, 'OK', 1, 1, '2025-09-20 06:07:30', '2025-09-20 06:07:30', 0);
INSERT INTO `interface_info_log` VALUES (1969282995948949506, 200, 'OK', 26, 1, '2025-09-20 06:10:35', '2025-09-20 06:10:35', 0);
INSERT INTO `interface_info_log` VALUES (1969285064969809922, 200, 'OK', 26, 1, '2025-09-20 06:18:48', '2025-09-20 06:18:48', 0);
INSERT INTO `interface_info_log` VALUES (1969285877574144002, 200, 'OK', 26, 1, '2025-09-20 06:22:02', '2025-09-20 06:22:02', 0);
INSERT INTO `interface_info_log` VALUES (1969285976287088641, 200, 'OK', 26, 1, '2025-09-20 06:22:25', '2025-09-20 06:22:25', 0);
INSERT INTO `interface_info_log` VALUES (1969295199842713602, 200, 'OK', 1, 1, '2025-09-20 06:59:04', '2025-09-20 06:59:04', 0);
INSERT INTO `interface_info_log` VALUES (1969556412606545921, 200, 'OK', 1, 1, '2025-09-21 00:17:03', '2025-09-21 00:17:03', 0);
INSERT INTO `interface_info_log` VALUES (1969558122339074049, 200, 'OK', 1, 1, '2025-09-21 00:23:50', '2025-09-21 00:23:50', 0);
INSERT INTO `interface_info_log` VALUES (1969559476507869186, 200, 'OK', 1, 1, '2025-09-21 00:29:13', '2025-09-21 00:29:13', 0);
INSERT INTO `interface_info_log` VALUES (1969561032099725314, 200, 'OK', 1, 1, '2025-09-21 00:35:24', '2025-09-21 00:35:24', 0);
INSERT INTO `interface_info_log` VALUES (1969562567294681089, 200, 'OK', 1, 1, '2025-09-21 00:41:30', '2025-09-21 00:41:30', 0);
INSERT INTO `interface_info_log` VALUES (1969563772922200066, 200, 'OK', 1, 1, '2025-09-21 00:46:18', '2025-09-21 00:46:18', 0);
INSERT INTO `interface_info_log` VALUES (1969563787581292546, 200, 'OK', 1, 1, '2025-09-21 00:46:21', '2025-09-21 00:46:21', 0);
INSERT INTO `interface_info_log` VALUES (1969563823765553154, 200, 'OK', 1, 1, '2025-09-21 00:46:30', '2025-09-21 00:46:30', 0);
INSERT INTO `interface_info_log` VALUES (1969563840609878017, 200, 'OK', 1, 1, '2025-09-21 00:46:34', '2025-09-21 00:46:34', 0);
INSERT INTO `interface_info_log` VALUES (1969563844623826945, 200, 'OK', 1, 1, '2025-09-21 00:46:35', '2025-09-21 00:46:35', 0);
INSERT INTO `interface_info_log` VALUES (1969563866727809025, 200, 'OK', 1, 1, '2025-09-21 00:46:40', '2025-09-21 00:46:40', 0);
INSERT INTO `interface_info_log` VALUES (1969563906309455874, 200, 'OK', 1, 1, '2025-09-21 00:46:49', '2025-09-21 00:46:49', 0);
INSERT INTO `interface_info_log` VALUES (1969563927738155010, 200, 'OK', 1, 1, '2025-09-21 00:46:55', '2025-09-21 00:46:55', 0);
INSERT INTO `interface_info_log` VALUES (1969563940392370178, 200, 'OK', 1, 1, '2025-09-21 00:46:58', '2025-09-21 00:46:58', 0);
INSERT INTO `interface_info_log` VALUES (1969563953587650562, 200, 'OK', 1, 1, '2025-09-21 00:47:01', '2025-09-21 00:47:01', 0);
INSERT INTO `interface_info_log` VALUES (1969564040715927553, 200, 'OK', 1, 1, '2025-09-21 00:47:21', '2025-09-21 00:47:21', 0);
INSERT INTO `interface_info_log` VALUES (1969564062824103938, 200, 'OK', 1, 1, '2025-09-21 00:47:27', '2025-09-21 00:47:27', 0);
INSERT INTO `interface_info_log` VALUES (1969564232680833026, 200, 'OK', 1, 1, '2025-09-21 00:48:07', '2025-09-21 00:48:07', 0);
INSERT INTO `interface_info_log` VALUES (1969564253060956162, 200, 'OK', 1, 1, '2025-09-21 00:48:12', '2025-09-21 00:48:12', 0);
INSERT INTO `interface_info_log` VALUES (1969564350993760258, 200, 'OK', 1, 1, '2025-09-21 00:48:35', '2025-09-21 00:48:35', 0);
INSERT INTO `interface_info_log` VALUES (1969564373303263233, 200, 'OK', 1, 1, '2025-09-21 00:48:41', '2025-09-21 00:48:41', 0);
INSERT INTO `interface_info_log` VALUES (1969564494149550082, 200, 'OK', 1, 1, '2025-09-21 00:49:10', '2025-09-21 00:49:10', 0);
INSERT INTO `interface_info_log` VALUES (1969564519621558273, 200, 'OK', 1, 1, '2025-09-21 00:49:16', '2025-09-21 00:49:16', 0);
INSERT INTO `interface_info_log` VALUES (1969564538244268033, 200, 'OK', 1, 1, '2025-09-21 00:49:20', '2025-09-21 00:49:20', 0);
INSERT INTO `interface_info_log` VALUES (1969564558892826625, 200, 'OK', 1, 1, '2025-09-21 00:49:25', '2025-09-21 00:49:25', 0);
INSERT INTO `interface_info_log` VALUES (1969564575686819842, 200, 'OK', 1, 1, '2025-09-21 00:49:29', '2025-09-21 00:49:29', 0);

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
  `accessKey` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `secretKey` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uni_userAccount`(`userAccount` ASC) USING BTREE,
  UNIQUE INDEX `uni_accessKey`(`accessKey` ASC) USING BTREE,
  UNIQUE INDEX `uni_secretKey`(`secretKey` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, '崔老爷', '12345678', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'admin', 'b0dd3697a192885d7c055db46155b26a', '2024-09-26 10:59:18', '2025-09-19 06:05:33', 0, '276518e05177f03266cc3bab653c980d', '94a63d4e74a8585c34f74141aa0a90b3');
INSERT INTO `user` VALUES (2, '山隹', '123456789', 'https://img.api.aa1.cn/2023/06/19/ffdff1ee2d2ac.jpg', 1, 'admin', 'b0dd3697a192885d7c055db46155b26a', '2024-09-26 10:59:18', '2025-09-19 06:05:33', 0, '276518e05177f03266cc3bab653c980d1', '94a63d4e74a8585c34f74141aa0a90b31');

-- ----------------------------
-- Table structure for user_interface_favorite
-- ----------------------------
DROP TABLE IF EXISTS `user_interface_favorite`;
CREATE TABLE `user_interface_favorite`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `interface_id` bigint NOT NULL,
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1=有效, 0=取消/失效',
  `createTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_iface`(`user_id` ASC, `interface_id` ASC) USING BTREE,
  INDEX `idx_user`(`user_id` ASC) USING BTREE,
  INDEX `idx_iface`(`interface_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_interface_favorite
-- ----------------------------
INSERT INTO `user_interface_favorite` VALUES (4, 60001, 32001, 1, '2025-09-04 12:10:03', '2025-09-04 12:10:03');
INSERT INTO `user_interface_favorite` VALUES (5, 60001, 32003, 1, '2025-09-05 12:10:03', '2025-09-05 12:10:03');
INSERT INTO `user_interface_favorite` VALUES (6, 60002, 32015, 1, '2025-09-02 12:10:03', '2025-09-02 12:10:03');
INSERT INTO `user_interface_favorite` VALUES (7, 60002, 32005, 1, '2025-09-04 12:10:03', '2025-09-04 12:10:03');
INSERT INTO `user_interface_favorite` VALUES (8, 60003, 32001, 1, '2025-09-07 12:10:03', '2025-09-07 12:10:03');
INSERT INTO `user_interface_favorite` VALUES (9, 60004, 32013, 1, '2025-09-03 12:10:03', '2025-09-03 12:10:03');
INSERT INTO `user_interface_favorite` VALUES (10, 60004, 32014, 1, '2025-09-06 12:10:03', '2025-09-06 12:10:03');
INSERT INTO `user_interface_favorite` VALUES (11, 60005, 32011, 1, '2025-09-08 12:10:03', '2025-09-08 12:10:03');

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
INSERT INTO `user_interface_info` VALUES (1, 1, 1, 228, 2, 0, '2024-09-29 04:08:23', '2025-09-21 00:49:29', 0);
INSERT INTO `user_interface_info` VALUES (2, 1, 26, 340, 284, 0, '2024-09-29 04:08:23', '2025-09-20 06:22:25', 0);
INSERT INTO `user_interface_info` VALUES (3, 1, 28, 222, 78, 0, '2024-10-20 07:25:44', '2025-09-11 12:50:42', 0);




-- 接口流量时序统计表（按分钟粒度）
CREATE TABLE `interface_traffic_metrics` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    `interface_info_id` BIGINT NOT NULL COMMENT '接口ID',
    `time_bucket` DATETIME NOT NULL COMMENT '时间桶（精确到分钟）',
    `request_count` INT DEFAULT 0 COMMENT '请求次数',
    `success_count` INT DEFAULT 0 COMMENT '成功次数',
    `fail_count` INT DEFAULT 0 COMMENT '失败次数',
    `avg_latency_ms` INT DEFAULT 0 COMMENT '平均响应时间（毫秒）',
    `max_latency_ms` INT DEFAULT 0 COMMENT '最大响应时间',
    `total_body_size` BIGINT DEFAULT 0 COMMENT '总请求体大小（字节）',
    `unique_users` INT DEFAULT 0 COMMENT '独立用户数',
    `unique_ips` INT DEFAULT 0 COMMENT '独立IP数',
    `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_interface_time` (`interface_info_id`, `time_bucket`),
    KEY `idx_time_bucket` (`time_bucket`),
    KEY `idx_interface_id` (`interface_info_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='接口流量时序统计表（分钟级）';

-- 接口流量时序统计表（按小时粒度）
CREATE TABLE `interface_traffic_metrics_hourly` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    `interface_info_id` BIGINT NOT NULL COMMENT '接口ID',
    `time_bucket` DATETIME NOT NULL COMMENT '时间桶（精确到小时）',
    `request_count` INT DEFAULT 0 COMMENT '请求次数',
    `success_count` INT DEFAULT 0 COMMENT '成功次数',
    `fail_count` INT DEFAULT 0 COMMENT '失败次数',
    `avg_latency_ms` INT DEFAULT 0 COMMENT '平均响应时间（毫秒）',
    `p95_latency_ms` INT DEFAULT 0 COMMENT 'P95响应时间',
    `p99_latency_ms` INT DEFAULT 0 COMMENT 'P99响应时间',
    `total_body_size` BIGINT DEFAULT 0 COMMENT '总请求体大小',
    `unique_users` INT DEFAULT 0 COMMENT '独立用户数',
    `unique_ips` INT DEFAULT 0 COMMENT '独立IP数',
    `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_interface_time` (`interface_info_id`, `time_bucket`),
    KEY `idx_time_bucket` (`time_bucket`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='接口流量时序统计表（小时级）';

-- 流量预测结果表
CREATE TABLE `interface_traffic_forecast` (
   `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
   `interface_info_id` BIGINT NOT NULL COMMENT '接口ID',
   `forecast_time` DATETIME NOT NULL COMMENT '预测时间点',
   `forecast_request_count` INT DEFAULT 0 COMMENT '预测请求量',
   `confidence_lower` INT DEFAULT 0 COMMENT '置信区间下界',
   `confidence_upper` INT DEFAULT 0 COMMENT '置信区间上界',
   `model_type` VARCHAR(50) COMMENT '预测模型类型（ARIMA/Prophet/LSTM等）',
   `model_version` VARCHAR(50) COMMENT '模型版本',
   `accuracy_score` DECIMAL(5,4) COMMENT '模型准确度评分',
   `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
   `forecast_date` DATE COMMENT '预测日期（用于分区）',
   PRIMARY KEY (`id`),
   KEY `idx_interface_time` (`interface_info_id`, `forecast_time`),
   KEY `idx_forecast_date` (`forecast_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='接口流量预测结果表';

-- 资源调度建议表
CREATE TABLE `resource_schedule_recommendation` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    `interface_info_id` BIGINT COMMENT '接口ID（null表示全局）',
    `recommendation_time` DATETIME NOT NULL COMMENT '建议生效时间',
    `current_capacity` INT COMMENT '当前容量（实例数/并发数）',
    `recommended_capacity` INT COMMENT '建议容量',
    `predicted_qps` INT COMMENT '预测QPS',
    `confidence_level` DECIMAL(5,4) COMMENT '置信度',
    `reason` VARCHAR(512) COMMENT '建议原因',
    `status` TINYINT DEFAULT 0 COMMENT '状态：0-待处理，1-已应用，2-已忽略',
    `applied_at` DATETIME COMMENT '应用时间',
    `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_status_time` (`status`, `recommendation_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='资源调度建议表';


-- ----------------------------
-- View structure for v_log_minute
-- ----------------------------
DROP VIEW IF EXISTS `v_log_minute`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_log_minute` AS select str_to_date(date_format(`interface_info_log`.`createTime`,'%Y-%m-%d %H:%i:00'),'%Y-%m-%d %H:%i:%s') AS `bucket_minute`,`interface_info_log`.`user_id` AS `user_id`,`interface_info_log`.`interface_info_id` AS `interface_info_id`,(sum((case when (`interface_info_log`.`code` between 200 and 299) then 1 else 0 end)) / count(0)) AS `ok_rate`,(count(0) / 60.0) AS `qps_user_path` from `interface_info_log` group by `bucket_minute`,`interface_info_log`.`user_id`,`interface_info_log`.`interface_info_id`;

-- ----------------------------
-- Procedure structure for mass_seed_reco
-- ----------------------------
DROP PROCEDURE IF EXISTS `mass_seed_reco`;
delimiter ;;
CREATE PROCEDURE `mass_seed_reco`(IN p_users INT,
    IN p_ifaces INT,
    IN p_days INT,
    IN p_calls_day INT,
    IN p_seed INT)
BEGIN
    DECLARE i INT DEFAULT 0;
    DECLARE u INT DEFAULT 0;
    DECLARE d INT DEFAULT 0;
    DECLARE c INT DEFAULT 0;
    DECLARE iface_id BIGINT;
    DECLARE the_user BIGINT;
    DECLARE cluster INT;
    DECLARE sub INT;
    DECLARE ts DATETIME;
    DECLARE ok INT;
    DECLARE base_iface BIGINT DEFAULT 10000;  -- 接口ID起始（避免与你现有数据冲突）
    DECLARE max_iface BIGINT;
    DECLARE user_base BIGINT DEFAULT 20000;   -- 用户ID起始（虚拟用户，无需用户表）
    DECLARE msg VARCHAR(8);

    IF p_seed > 0 THEN
        -- 用用户数/接口数一起扰动，尽量复现分布（MySQL 没有真正可设种子的 RAND，仅作为扰动）
        SET @r := RAND(p_seed + p_users + p_ifaces);
    ELSE
        SET @r := RAND();
    END IF;

    SET max_iface = base_iface + p_ifaces - 1;

    -- ========= 1) 清理冲突区间（只清理我们的造数区间，避免影响你原始数据） =========
    DELETE FROM interface_info WHERE id BETWEEN base_iface AND max_iface;
    -- 日志与收藏不清理历史，只是追加

    -- ========= 2) 造接口：p_ifaces 条，分配到 10 个业务簇 =========
    SET i = 0;
    WHILE i < p_ifaces DO
        SET @iid = base_iface + i;
        SET @cluster := (i MOD 10); -- 0~9：十个主题簇
        SET @cname :=
            CASE @cluster
                WHEN 0 THEN '天气'
                WHEN 1 THEN '地图/地理编码'
                WHEN 2 THEN 'NLP/文本'
                WHEN 3 THEN '支付/结算'
                WHEN 4 THEN '物流/快递'
                WHEN 5 THEN '电商/商品'
                WHEN 6 THEN '新闻/热榜'
                WHEN 7 THEN '媒体/多媒体'
                WHEN 8 THEN '财务/行情'
                WHEN 9 THEN '营销/广告'
            END;
        SET @name := CONCAT(@cname, '接口_', @iid);
        SET @desc := CONCAT('类别：', @cname, '；此接口用于', @cname, '相关的典型场景与能力。');

        -- createTime 分布：部分在近14天内，便于“新品位”展示
        SET @days_ago := (i MOD 45); -- 0~44天之前
        INSERT INTO interface_info(id, `name`, `description`, createTime, updateTime, isDelete)
        VALUES (@iid, @name, @desc,
                NOW() - INTERVAL @days_ago DAY,
                NOW() - INTERVAL @days_ago DAY,
                0);
        SET i = i + 1;
    END WHILE;

    -- ========= 3) 造收藏：每个用户收藏 3~6 个，倾向于其偏好簇 =========
    SET u = 0;
    WHILE u < p_users DO
        SET the_user = user_base + u;
        SET cluster = (the_user MOD 10); -- 用户偏好主簇
        SET sub     = ((the_user DIV 10) MOD 10); -- 次簇（增加多样性）

        -- 每人收藏 3~6 个
        SET i = 0;
        SET @fav_cnt := 3 + FLOOR(RAND()*4);
        WHILE i < @fav_cnt DO
            -- 在主簇/次簇里随机挑接口
            IF RAND() < 0.7 THEN
                SET @pick_cluster := cluster;
            ELSE
                SET @pick_cluster := sub;
            END IF;
            SET @offset := FLOOR(RAND()* (p_ifaces/10)); -- 簇内偏移
            SET iface_id = base_iface + @pick_cluster + (@offset*10);
            -- 避免越界
            IF iface_id > max_iface THEN
                SET iface_id = base_iface + (@pick_cluster);
            END IF;

            INSERT IGNORE INTO user_interface_favorite(user_id, interface_info_id, status, createTime, updateTime)
            VALUES (the_user, iface_id, 1, NOW() - INTERVAL (1 + FLOOR(RAND()*p_days)) DAY, NOW());
            SET i = i + 1;
        END WHILE;

        SET u = u + 1;
    END WHILE;

    -- ========= 4) 造调用日志：近 p_days 天，每人每天 p_calls_day 次 =========
    -- 成功率约 90%，错误 10%，只成功（code=200）计入推荐/热度
    SET u = 0;
    WHILE u < p_users DO
        SET the_user = user_base + u;
        SET cluster = (the_user MOD 10);
        SET sub     = ((the_user DIV 10) MOD 10);

        SET d = 0;
        WHILE d < p_days DO
            SET c = 0;
            WHILE c < p_calls_day DO
                -- 70% 来自主簇，20% 来自次簇，10% 来自其他簇
                SET @rpick := RAND();
                IF @rpick < 0.7 THEN
                    SET @pick_cluster := cluster;
                ELSEIF @rpick < 0.9 THEN
                    SET @pick_cluster := sub;
                ELSE
                    SET @pick_cluster := FLOOR(RAND()*10);
                END IF;

                SET @offset := FLOOR(RAND()*(p_ifaces/10));
                SET iface_id = base_iface + @pick_cluster + (@offset*10);
                IF iface_id > max_iface THEN
                    SET iface_id = base_iface + (@pick_cluster);
                END IF;

                -- 时间随机到当天不同小时，保证时序性
                SET @h := FLOOR(RAND()*24);
                SET ts = NOW() - INTERVAL d DAY - INTERVAL @h HOUR;

                -- 成功/失败
                SET ok = IF(RAND() < 0.9, 200, 500);
                SET msg = IF(ok=200, 'OK', 'ERR');

                INSERT INTO interface_info_log(code, message, interface_info_id, user_id, createTime, updateTime, isDelete)
                VALUES (ok, msg, iface_id, the_user, ts, ts, 0);

                SET c = c + 1;
            END WHILE;
            SET d = d + 1;
        END WHILE;

        SET u = u + 1;
    END WHILE;

    -- ========= 5) 制造“24小时飙升”的热点接口（新闻/热榜簇=6簇） =========
    -- 选取簇=6 的若干接口，在最近24h 额外打大量成功日志，相比前24h 明显上升
    SET i = 0;
    WHILE i < LEAST(10, p_ifaces/10) DO
        SET iface_id = base_iface + 6 + (i*10); -- 取簇6中的第 i 个
        -- 最近 24h：每小时 3~8 次
        SET @h = 0;
        WHILE @h < 24 DO
            SET @rpt := 3 + FLOOR(RAND()*6);
            SET c = 0;
            WHILE c < @rpt DO
                SET ts = NOW() - INTERVAL @h HOUR - INTERVAL FLOOR(RAND()*60) MINUTE;
                INSERT INTO interface_info_log(code, message, interface_info_id, user_id, createTime, updateTime, isDelete)
                VALUES (200, 'OK', iface_id, (user_base + 100000 + FLOOR(RAND()*p_users)), ts, ts, 0);
                SET c = c + 1;
            END WHILE;
            SET @h = @h + 1;
        END WHILE;
        SET i = i + 1;
    END WHILE;

    -- ========= 6) 为“新品位”加料：确保近14天内有足够新接口 =========
    -- 将最近一批接口的 createTime 更新到近14天随机日期
    SET i = 0;
    WHILE i < LEAST(ROUND(p_ifaces*0.2), 80) DO
        SET @iid2 = max_iface - i;
        UPDATE interface_info
           SET createTime = NOW() - INTERVAL FLOOR(RAND()*14) DAY,
               updateTime = NOW()
         WHERE id = @iid2;
        SET i = i + 1;
    END WHILE;

END
;;
delimiter ;

SET FOREIGN_KEY_CHECKS = 1;
