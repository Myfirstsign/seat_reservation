/*
 Navicat Premium Data Transfer

 Source Server         : home
 Source Server Type    : MySQL
 Source Server Version : 80032 (8.0.32)
 Source Host           : localhost:3306
 Source Schema         : seat_reservation

 Target Server Type    : MySQL
 Target Server Version : 80032 (8.0.32)
 File Encoding         : 65001

 Date: 31/12/2024 14:53:54
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '账号',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '名称',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '电话',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '管理员信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES (1, 'admin', 'admin', '管理员', 'http://localhost:9090/files/download/avatar.png', 'ADMIN', '13988997788', 'admin@xm.com');

-- ----------------------------
-- Table structure for apply
-- ----------------------------
DROP TABLE IF EXISTS `apply`;
CREATE TABLE `apply`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` int NULL DEFAULT NULL COMMENT '用户id%name%name|用户名称',
  `room_id` int NULL DEFAULT NULL COMMENT '自习室id%name%name|自习室名称',
  `seat_id` int NULL DEFAULT NULL COMMENT '座位id%seat_number%seat_number|座位编号',
  `day` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '预约日期',
  `start_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '开始时间',
  `end_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '结束时间',
  `reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '申请原因',
  `create_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '申请状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '座位预约' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of apply
-- ----------------------------
INSERT INTO `apply` VALUES (1, 1, 1, 1, '2024-12-29', '05:45', '06:30', '无', '2024-12-29 15:06:40', '已通过');
INSERT INTO `apply` VALUES (2, 1, 1, 4, '2025-01-01', '06:00', '09:30', '看书', '2024-12-30 22:17:28', '已通过');

-- ----------------------------
-- Table structure for credit_score
-- ----------------------------
DROP TABLE IF EXISTS `credit_score`;
CREATE TABLE `credit_score`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_id` int NULL DEFAULT NULL COMMENT '用户id%name%name|用户名称',
  `type_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '类型名称',
  `score` int NULL DEFAULT NULL COMMENT '分数',
  `reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '原因',
  `create_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '信用分信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of credit_score
-- ----------------------------
INSERT INTO `credit_score` VALUES (1, 1, '增加', 10, '信誉良好', '2024-12-29 17:10:38');
INSERT INTO `credit_score` VALUES (2, 1, '减少', 10, '超过时间未达到', '2024-12-30 22:18:45');

-- ----------------------------
-- Table structure for feedback
-- ----------------------------
DROP TABLE IF EXISTS `feedback`;
CREATE TABLE `feedback`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` int NULL DEFAULT NULL COMMENT '用户id%name%name|用户名称,avatar|用户头像',
  `feedback_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '反馈内容',
  `feedback_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '反馈时间',
  `admin_id` int NULL DEFAULT NULL COMMENT '管理员id%name%name|管理员名称,avatar|管理员头像',
  `reply_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '回复内容',
  `reply_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '回复时间',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '反馈状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '反馈信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of feedback
-- ----------------------------
INSERT INTO `feedback` VALUES (2, 1, '我有问题', '2024-12-29 16:38:03', 1, '什么问题', '2024-12-29 16:41:03', '已回复');
INSERT INTO `feedback` VALUES (3, 2, '我有问题', '2024-12-29 16:53:47', 1, '什么问题', '2024-12-29 16:53:59', '已回复');
INSERT INTO `feedback` VALUES (4, 1, '自习室能不能加一点座位', '2024-12-30 22:18:03', 1, 'OK', '2024-12-30 22:19:18', '已回复');

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '标题',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '内容',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '系统公告' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of notice
-- ----------------------------
INSERT INTO `notice` VALUES (1, '系统内侧', '系统功能已全部开发完成，开始进入测试阶段。', '2024-11-29 11:43:13');
INSERT INTO `notice` VALUES (2, '系统上线', '所有功能都已完成，可以正常上线，发布版本v1.0。', '2024-11-29 11:43:20');
INSERT INTO `notice` VALUES (3, '系统优化功能优化', '优化了系统的相关功能和用户操作体验。', '2024-11-29 11:43:18');

-- ----------------------------
-- Table structure for room
-- ----------------------------
DROP TABLE IF EXISTS `room`;
CREATE TABLE `room`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '自习室名称',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '自习室图片',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '自习室地址',
  `principal_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '负责人名称',
  `principal_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '负责人电话',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '自习室信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of room
-- ----------------------------
INSERT INTO `room` VALUES (1, '一楼自习室101', 'http://localhost:9090/files/download/1735446246116-自习室101.jpg', '合肥市中心图书馆一楼101室', '李四', '18056806885');
INSERT INTO `room` VALUES (2, '一楼自习室102', 'http://localhost:9090/files/download/1735446295891-自习室102.jpg', '合肥市中心图书馆一楼102室', '李四', '18056806885');
INSERT INTO `room` VALUES (3, '一楼自习室103', 'http://localhost:9090/files/download/1735446341156-自习室103.jpg', '合肥市中心图书馆一楼103室', '李四', '18056806885');
INSERT INTO `room` VALUES (4, '二楼自习室201', 'http://localhost:9090/files/download/1735446508385-自习室201.jpg', '合肥市中心图书馆二·楼201室', '吴宇', '18056806885');
INSERT INTO `room` VALUES (5, '二楼自习室202', 'http://localhost:9090/files/download/1735446563123-自习室202.jpg', '合肥市中心图书馆二·楼202室', '吴宇', '18056806885');
INSERT INTO `room` VALUES (6, '二楼自习室203', 'http://localhost:9090/files/download/1735446593365-自习室203.jpg', '合肥市中心图书馆二·楼203室', '吴宇', '18056806885');

-- ----------------------------
-- Table structure for seat
-- ----------------------------
DROP TABLE IF EXISTS `seat`;
CREATE TABLE `seat`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `room_id` int NULL DEFAULT NULL COMMENT '自习室id%name%name|自习室名称',
  `seat_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '座位编号',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '座位位置',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '座位状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '座位信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of seat
-- ----------------------------
INSERT INTO `seat` VALUES (1, 1, 'zw-101-01', '1排1列01', '空闲中');
INSERT INTO `seat` VALUES (2, 1, 'zw-101-02', '1排1列02', '空闲中');
INSERT INTO `seat` VALUES (3, 1, 'zw-101-03', '1排2列01', '空闲中');
INSERT INTO `seat` VALUES (4, 1, 'zw-101-04', '1排2列02', '空闲中');
INSERT INTO `seat` VALUES (5, 1, 'zw-101-05', '1排3列01', '空闲中');
INSERT INTO `seat` VALUES (6, 1, 'zw-101-06', '1排3列06', '空闲中');
INSERT INTO `seat` VALUES (7, 1, 'zw-101-07', '2排1列01', '空闲中');
INSERT INTO `seat` VALUES (8, 1, 'zw-101-08', '2排1列02', '空闲中');
INSERT INTO `seat` VALUES (9, 1, 'zw-101-09', '2排2列01', '空闲中');
INSERT INTO `seat` VALUES (10, 1, 'zw-101-10', '3排2列02', '空闲中');
INSERT INTO `seat` VALUES (11, 1, 'zw-101-11', '3排1列01', '空闲中');
INSERT INTO `seat` VALUES (12, 1, 'zw-101-12', '3排1列02', '空闲中');
INSERT INTO `seat` VALUES (13, 2, 'zw-102-01', '1排2列01', '空闲中');
INSERT INTO `seat` VALUES (14, 2, 'zw-102-02', '1排1列02', '空闲中');
INSERT INTO `seat` VALUES (15, 3, 'zw-103-01', '1排1列01', '空闲中');
INSERT INTO `seat` VALUES (16, 3, 'zw-101-02', '1排2列02', '空闲中');
INSERT INTO `seat` VALUES (17, 4, 'zw-201-01', '1排1列01', '空闲中');
INSERT INTO `seat` VALUES (18, 4, 'zw-201-02', '1排1列02', '空闲中');
INSERT INTO `seat` VALUES (19, 5, 'zw-202-01', '1排1列01', '空闲中');
INSERT INTO `seat` VALUES (20, 6, 'zw-203-01', '1排1列01', '空闲中');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '账号',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '姓名',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '电话',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `credit_score` int NULL DEFAULT NULL COMMENT '信誉分',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 'zhangsan', '123', '张三', 'http://localhost:9090/files/download/1732850195487-柯基.jpeg', 'USER', '18800001111', 'zhangsan@xm.com', 10);
INSERT INTO `user` VALUES (2, 'lisi', '123', '李四', 'http://localhost:9090/files/download/1732850291716-拉布拉多.jpeg', 'USER', '18899990000', 'lisi@xm.com', 0);

SET FOREIGN_KEY_CHECKS = 1;
