-- 旅游系统数据库建表脚本
-- 数据库：travel
-- 字符集：UTF8

-- 1. 用户表 (sys_user)
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
  `user_id` INT NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` VARCHAR(50) NOT NULL COMMENT '登录用户名',
  `password` VARCHAR(100) NOT NULL COMMENT '加密密码',
  `real_name` VARCHAR(50) DEFAULT NULL COMMENT '真实姓名',
  `phone` VARCHAR(20) DEFAULT NULL COMMENT '手机号',
  `user_role` TINYINT NOT NULL DEFAULT 0 COMMENT '用户角色：0-普通游客，1-管理员',
  `create_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `uk_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统用户表';

-- 2. 景点类型表 (scenic_type)
DROP TABLE IF EXISTS `scenic_type`;
CREATE TABLE `scenic_type` (
  `type_id` INT NOT NULL AUTO_INCREMENT COMMENT '类型ID',
  `type_name` VARCHAR(50) NOT NULL COMMENT '类型名称',
  `type_desc` VARCHAR(200) DEFAULT NULL COMMENT '类型描述',
  `create_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`type_id`),
  UNIQUE KEY `uk_type_name` (`type_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='景点类型表';

-- 3. 景点信息表 (scenic_info)
DROP TABLE IF EXISTS `scenic_info`;
CREATE TABLE `scenic_info` (
  `scenic_id` INT NOT NULL AUTO_INCREMENT COMMENT '景点ID',
  `scenic_name` VARCHAR(100) NOT NULL COMMENT '景点名称',
  `type_id` INT NOT NULL COMMENT '类型ID',
  `address` VARCHAR(200) NOT NULL COMMENT '地址',
  `opening_hours` VARCHAR(100) DEFAULT NULL COMMENT '开放时间',
  `ticket_price` DECIMAL(10,2) DEFAULT 0.00 COMMENT '门票价格',
  `scenic_desc` TEXT COMMENT '景点描述',
  `scenic_img` VARCHAR(500) DEFAULT NULL COMMENT '封面图URL',
  `audio_url` VARCHAR(500) DEFAULT NULL COMMENT '语音讲解URL',
  `nav_url` VARCHAR(500) DEFAULT NULL COMMENT '导航URL',
  `click_count` INT NOT NULL DEFAULT 0 COMMENT '点击量',
  `status` TINYINT NOT NULL DEFAULT 1 COMMENT '状态：0-下架，1-正常',
  `create_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`scenic_id`),
  KEY `idx_type_id` (`type_id`),
  KEY `idx_status` (`status`),
  CONSTRAINT `fk_scenic_type` FOREIGN KEY (`type_id`) REFERENCES `scenic_type` (`type_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='景点信息表';

-- 4. 用户收藏表 (user_collection)
DROP TABLE IF EXISTS `user_collection`;
CREATE TABLE `user_collection` (
  `collection_id` INT NOT NULL AUTO_INCREMENT COMMENT '收藏ID',
  `user_id` INT NOT NULL COMMENT '用户ID',
  `scenic_id` INT NOT NULL COMMENT '景点ID',
  `create_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '收藏时间',
  PRIMARY KEY (`collection_id`),
  UNIQUE KEY `uk_user_scenic` (`user_id`, `scenic_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_scenic_id` (`scenic_id`),
  CONSTRAINT `fk_collection_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_collection_scenic` FOREIGN KEY (`scenic_id`) REFERENCES `scenic_info` (`scenic_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户收藏表';

-- 5. 旅游路线表 (travel_route)
DROP TABLE IF EXISTS `travel_route`;
CREATE TABLE `travel_route` (
  `route_id` INT NOT NULL AUTO_INCREMENT COMMENT '路线ID',
  `route_name` VARCHAR(100) NOT NULL COMMENT '路线名称',
  `route_desc` TEXT COMMENT '路线描述',
  `duration` VARCHAR(50) DEFAULT NULL COMMENT '预计时长',
  `difficulty` TINYINT DEFAULT 1 COMMENT '难度等级：1-简单，2-中等，3-困难',
  `create_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`route_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='旅游路线表';

-- 6. 路线景点关联表 (route_scenic_rel)
DROP TABLE IF EXISTS `route_scenic_rel`;
CREATE TABLE `route_scenic_rel` (
  `rel_id` INT NOT NULL AUTO_INCREMENT COMMENT '关联ID',
  `route_id` INT NOT NULL COMMENT '路线ID',
  `scenic_id` INT NOT NULL COMMENT '景点ID',
  `order_num` INT NOT NULL DEFAULT 1 COMMENT '顺序号',
  PRIMARY KEY (`rel_id`),
  UNIQUE KEY `uk_route_scenic` (`route_id`, `scenic_id`),
  KEY `idx_route_id` (`route_id`),
  KEY `idx_scenic_id` (`scenic_id`),
  CONSTRAINT `fk_rel_route` FOREIGN KEY (`route_id`) REFERENCES `travel_route` (`route_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_rel_scenic` FOREIGN KEY (`scenic_id`) REFERENCES `scenic_info` (`scenic_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='路线景点关联表';

-- 7. 游客评论表 (visitor_comment)
DROP TABLE IF EXISTS `visitor_comment`;
CREATE TABLE `visitor_comment` (
  `comment_id` INT NOT NULL AUTO_INCREMENT COMMENT '评论ID',
  `scenic_id` INT NOT NULL COMMENT '景点ID',
  `user_id` INT NOT NULL COMMENT '用户ID',
  `rating` TINYINT NOT NULL COMMENT '评分（1-5）',
  `comment_content` TEXT COMMENT '评论内容',
  `comment_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '评论时间',
  PRIMARY KEY (`comment_id`),
  KEY `idx_scenic_id` (`scenic_id`),
  KEY `idx_user_id` (`user_id`),
  CONSTRAINT `fk_comment_scenic` FOREIGN KEY (`scenic_id`) REFERENCES `scenic_info` (`scenic_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_comment_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='游客评论表';