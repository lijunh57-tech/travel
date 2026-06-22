-- MySQL dump 10.13  Distrib 5.7.31, for Win64 (x86_64)
--
-- Host: localhost    Database: travel
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `route_recommend`
--

DROP TABLE IF EXISTS `route_recommend`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `route_recommend` (
  `route_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '路线ID（主键）',
  `route_name` varchar(100) NOT NULL COMMENT '路线名称（如：桂林一日精华游）',
  `route_desc` text COMMENT '路线详细说明（途经景点、耗时、特色）',
  `start_point` varchar(100) NOT NULL COMMENT '起点（如：桂林站）',
  `end_point` varchar(100) NOT NULL COMMENT '终点（如：阳朔西街）',
  `route_duration` int(11) NOT NULL COMMENT '预计耗时（单位：分钟）',
  `route_type` tinyint(4) NOT NULL DEFAULT '0' COMMENT '路线类型：0-热门推荐，1-个性化定制',
  `user_id` int(11) DEFAULT NULL COMMENT '关联用户表（仅个性化路线需填写，普通用户不可见他人定制路线）',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '状态：1-正常展示，0-下架',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`route_id`),
  KEY `idx_route_recommend_type` (`route_type`),
  KEY `idx_route_recommend_user` (`user_id`),
  CONSTRAINT `route_recommend_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COMMENT='路线推荐表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `route_recommend`
--

LOCK TABLES `route_recommend` WRITE;
/*!40000 ALTER TABLE `route_recommend` DISABLE KEYS */;
INSERT INTO `route_recommend` VALUES (1,'南京一日精华游','涵盖南京核心人文与自然景观，适合首次到访游客：总统府→夫子庙→老门东→明孝陵','南京市南京站','南京市明孝陵景区',480,0,NULL,1,'2026-02-08 21:07:16','2026-03-16 22:50:43'),(2,'南京秋景打卡游','主打秋季特色景观：梧桐大道→明孝陵石象路→音乐台，沉浸式体验南京秋日之美+喂白鸽乐趣','南京市中山陵停车场','南京市音乐台',300,0,NULL,1,'2026-02-08 21:07:16','2026-03-16 22:54:35'),(3,'南京佛系祈福游','牛首山→栖霞寺→鸡鸣寺，沉浸式体验南京佛教文化','南京市牛首山景区','南京市鸡鸣寺',360,1,2,1,'2026-02-08 21:07:18','2026-03-16 22:54:35');
/*!40000 ALTER TABLE `route_recommend` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `route_scenic_rel`
--

DROP TABLE IF EXISTS `route_scenic_rel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `route_scenic_rel` (
  `rel_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '关联ID（主键）',
  `route_id` int(11) NOT NULL COMMENT '关联路线推荐表（外键）',
  `scenic_id` int(11) NOT NULL COMMENT '关联景点信息表（外键）',
  `scenic_order` int(11) NOT NULL COMMENT '景点在路线中的顺序（如：1-第一站，2-第二站）',
  PRIMARY KEY (`rel_id`),
  UNIQUE KEY `uk_route_scenic` (`route_id`,`scenic_id`),
  KEY `scenic_id` (`scenic_id`),
  KEY `idx_route_scenic_route` (`route_id`),
  CONSTRAINT `route_scenic_rel_ibfk_1` FOREIGN KEY (`route_id`) REFERENCES `route_recommend` (`route_id`) ON DELETE CASCADE,
  CONSTRAINT `route_scenic_rel_ibfk_2` FOREIGN KEY (`scenic_id`) REFERENCES `scenic_info` (`scenic_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COMMENT='路线-景点关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `route_scenic_rel`
--

LOCK TABLES `route_scenic_rel` WRITE;
/*!40000 ALTER TABLE `route_scenic_rel` DISABLE KEYS */;
INSERT INTO `route_scenic_rel` VALUES (1,1,1,1),(2,1,2,2),(3,1,4,3),(4,1,8,4),(5,2,7,1),(6,2,8,2),(7,2,9,3);
/*!40000 ALTER TABLE `route_scenic_rel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `scenic_info`
--

DROP TABLE IF EXISTS `scenic_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `scenic_info` (
  `scenic_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '景点ID（主键）',
  `scenic_name` varchar(100) NOT NULL COMMENT '景点名称',
  `type_id` int(11) NOT NULL COMMENT '关联景点类型表（外键）',
  `address` varchar(200) NOT NULL COMMENT '景点地址',
  `opening_hours` varchar(100) NOT NULL COMMENT '开放时间（如：08:00-18:00）',
  `ticket_price` decimal(10,2) DEFAULT '0.00' COMMENT '门票价格（单位：元）',
  `scenic_desc` text COMMENT '景点详细介绍（文字讲解）',
  `audio_url` varchar(200) DEFAULT '' COMMENT '语音讲解文件URL（如：http://xxx.com/audio/xxx.mp3）',
  `scenic_img` varchar(200) DEFAULT '' COMMENT '景点封面图URL',
  `click_count` int(11) NOT NULL DEFAULT '0' COMMENT '点击量（统计热门程度）',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '状态：1-正常展示，0-下架',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `nav_url` varchar(200) DEFAULT '' COMMENT '导航URL',
  PRIMARY KEY (`scenic_id`),
  KEY `idx_scenic_info_name` (`scenic_name`),
  KEY `idx_scenic_info_type` (`type_id`),
  KEY `idx_scenic_info_click` (`click_count`),
  CONSTRAINT `scenic_info_ibfk_1` FOREIGN KEY (`type_id`) REFERENCES `scenic_type` (`type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COMMENT='景点信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scenic_info`
--

LOCK TABLES `scenic_info` WRITE;
/*!40000 ALTER TABLE `scenic_info` DISABLE KEYS */;
INSERT INTO `scenic_info` VALUES (1,'南京总统府',2,'南京市玄武区长江路292号','旺季08:30-18:00，淡季08:30-17:00，每周一闭馆',35.00,'融合明清官署、太平天国王府、民国总统府三重历史风貌，是中国近代历史的重要见证，分中轴线、东苑、西苑三大游览区域','/audio/zongtongfu.mp3','/images/scenic/zongtongfu.jpg',1203,1,'2026-02-08 21:04:38','2026-03-17 17:50:52',''),(2,'夫子庙-秦淮河风光带',2,'南京市秦淮区贡院街152号','全天开放，夜游最佳18:00-22:00',0.00,'中国四大文庙之一，秦淮河素有“十里秦淮”美誉，集科举文化、民俗文化、水乡风光于一体，春节秦淮灯会为标志性活动','/audio/fuzimiao.mp3','/images/scenic/fuzimiao.jpg',5001,1,'2026-02-08 21:04:38','2026-02-27 16:53:41',''),(3,'梅花山',1,'南京市玄武区紫金山南麓','06:30-18:30，赏梅最佳2月初-3月中旬',70.00,'被誉为“天下第一梅山”，拥有380多个品种、3.5万余株梅树，是中国四大赏梅胜地之首，与明孝陵石象路相连','/audio/meihuashan.mp3','/images/scenic/meihuashan.jpg',3802,1,'2026-02-08 21:04:38','2026-03-17 17:50:55',''),(4,'老门东历史文化街区',3,'南京市秦淮区箍桶巷128号','全天开放，商铺10:00-22:00',0.00,'南京城南传统民居街区，保留明清建筑风貌，汇聚南京特色小吃与非遗手作，春节打造“东风夜放花千树”网红打卡场景','/audio/laomendong.mp3','/images/scenic/laomendong.jpg',4202,1,'2026-02-08 21:04:38','2026-02-27 16:53:41',''),(5,'牛首山文化旅游区',4,'南京市江宁区宁丹大道18号','08:30-17:30，16:30停止入馆',98.00,'南京新晋网红地标，以“佛顶宫”为核心，融合佛教文化与现代建筑美学，佛顶骨舍利供奉于此，夜景灯光秀为特色','/audio/niushoushan.mp3','/images/scenic/niushoushan.jpg',3500,1,'2026-02-08 21:04:38','2026-02-27 16:53:41',''),(6,'红山森林动物园',5,'南京市玄武区和燕路168号','08:30-18:00，17:00停止入园',40.00,'中国唯一的城市森林动物园，以动物福利为核心，打造沉浸式游览体验，2026年春节举办“神马都吉祥”新春游园会','/audio/dongwuyuan.mp3','/images/scenic/dongwuyuan.jpg',2800,1,'2026-02-08 21:04:38','2026-02-27 16:53:41',''),(7,'梧桐大道',1,'南京市玄武区中山陵陵园路','全天开放，最佳观赏期10-11月（秋季梧桐落叶）',0.00,'南京“最美600米”，陵园路两侧百年法国梧桐成荫，是南京标志性的城市景观，秋季金黄落叶铺满道路，为网红打卡必去地','/audio/wutong.mp3','/images/scenic/wutong.jpg',6005,1,'2026-02-08 21:04:38','2026-02-27 16:53:41',''),(8,'明孝陵',2,'南京市玄武区紫金山南麓独龙阜玩珠峰下','06:30-18:30，石象路晨景最佳7:00-9:00',70.00,'明朝开国皇帝朱元璋与马皇后的合葬陵寝，世界文化遗产，石象路被誉为“南京最美600米”，秋季银杏与红枫相映成趣','/audio/mingxiaoling.mp3','/images/scenic/mingxiaoling.jpg',4515,1,'2026-02-08 21:04:38','2026-03-16 20:46:32',''),(9,'音乐台',2,'南京市玄武区中山陵陵园路3号','07:30-18:00（喂鸽子最佳时段9:00-11:00）',10.00,'中山陵核心配套建筑，以欧式扇形露天剧场为特色，常年有数百只白鸽栖息，投喂白鸽、听音乐表演是核心体验，为南京亲子打卡、拍照的热门地','/audio/yinyuetai.mp3','/images/scenic/yinyuetai.jpg',5206,1,'2026-02-08 21:04:40','2026-03-16 20:46:39',''),(12,'test1',1,'1','全天开放',0.00,'','/audio/fuzimiao.mp3','/images/scenic/default.jpg',0,1,'2026-03-06 18:12:31','2026-03-06 18:12:31','');
/*!40000 ALTER TABLE `scenic_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `scenic_type`
--

DROP TABLE IF EXISTS `scenic_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `scenic_type` (
  `type_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '类型ID（主键）',
  `type_name` varchar(50) NOT NULL COMMENT '类型名称（如：自然景观、人文古迹）',
  `type_desc` varchar(200) DEFAULT '' COMMENT '类型描述',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`type_id`),
  UNIQUE KEY `type_name` (`type_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COMMENT='景点类型表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scenic_type`
--

LOCK TABLES `scenic_type` WRITE;
/*!40000 ALTER TABLE `scenic_type` DISABLE KEYS */;
INSERT INTO `scenic_type` VALUES (1,'自然景观','以自然地貌、生态环境为核心的景点','2026-02-08 21:03:15'),(2,'人文古迹','历史建筑、文化遗址类景点','2026-02-08 21:03:15'),(3,'历史街区','保留传统风貌的城市历史街区','2026-02-08 21:03:15'),(4,'佛教文化','以佛教文化、宗教建筑为核心的景点','2026-02-08 21:03:15'),(5,'主题休闲','亲子、休闲类特色主题景点','2026-02-08 21:03:15');
/*!40000 ALTER TABLE `scenic_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user`
--

DROP TABLE IF EXISTS `sys_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sys_user` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '用户ID（主键）',
  `username` varchar(50) NOT NULL COMMENT '用户名（登录账号）',
  `password` varchar(100) NOT NULL COMMENT '密码（加密存储）',
  `real_name` varchar(50) DEFAULT '' COMMENT '真实姓名',
  `phone` varchar(20) DEFAULT '' COMMENT '手机号',
  `user_role` tinyint(4) NOT NULL DEFAULT '0' COMMENT '用户角色：0-普通游客，1-系统管理员',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  KEY `idx_sys_user_username` (`username`),
  KEY `idx_sys_user_role` (`user_role`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COMMENT='用户信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user`
--

LOCK TABLES `sys_user` WRITE;
/*!40000 ALTER TABLE `sys_user` DISABLE KEYS */;
INSERT INTO `sys_user` VALUES (1,'admin','123','管理员','13800000001',1,'2026-02-08 19:15:58','2026-02-08 19:15:58'),(2,'test','123','游客','1380000002',0,'2026-02-08 19:15:58','2026-02-08 19:15:58'),(3,'GGBob','111','猪猪侠','11122223333',0,'2026-03-06 17:49:05','2026-03-06 17:49:05');
/*!40000 ALTER TABLE `sys_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visitor_comment`
--

DROP TABLE IF EXISTS `visitor_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `visitor_comment` (
  `comment_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '评论ID',
  `scenic_id` int(11) NOT NULL COMMENT '景点ID',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `rating` tinyint(4) NOT NULL COMMENT '评分（1-5）',
  `comment_content` text COLLATE utf8mb4_unicode_ci COMMENT '评论内容',
  `comment_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '评论时间',
  PRIMARY KEY (`comment_id`),
  KEY `idx_scenic_id` (`scenic_id`),
  KEY `idx_user_id` (`user_id`),
  CONSTRAINT `fk_comment_scenic` FOREIGN KEY (`scenic_id`) REFERENCES `scenic_info` (`scenic_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_comment_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='游客评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visitor_comment`
--

LOCK TABLES `visitor_comment` WRITE;
/*!40000 ALTER TABLE `visitor_comment` DISABLE KEYS */;
INSERT INTO `visitor_comment` VALUES (1,1,2,5,'总统府风景优美，建筑宏伟，非常值得一游！','2024-02-01 02:30:00'),(2,2,2,4,'夫子庙秦淮河夜景很美，小吃也很丰富。','2024-02-02 07:20:00'),(3,4,2,5,'老门东环境很好，适合散步休闲。','2024-02-03 01:45:00'),(4,1,3,5,'总统府建筑很有特色，展示了近代历史。','2024-02-05 03:00:00'),(5,8,3,4,'明孝陵历史价值很高，建筑很壮观。','2024-02-06 06:30:00'),(6,3,3,5,'梅花山风景优美，非常长见识！','2024-02-07 08:00:00'),(7,2,1,4,'夫子庙文化底蕴深厚，是南京的名片。','2024-02-10 02:00:00'),(8,5,1,5,'牛首山风景秀丽，佛顶宫很壮观。','2024-02-11 05:20:00'),(9,6,1,4,'红山森林动物园动物种类丰富，适合带小朋友去。','2024-02-12 07:40:00'),(10,7,1,5,'梧桐大道秋天最美，拍照圣地。','2024-02-13 01:30:00'),(11,9,2,4,'音乐台环境优雅，鸽子很多，适合拍照。','2024-02-15 03:20:00'),(12,12,3,3,'test1景点还可以，但是设施偏少。','2024-02-16 06:00:00'),(13,8,2,5,'明孝陵是朱元璋的陵墓，历史价值很高。','2024-02-18 02:30:00'),(14,3,1,5,'梅花山梅花盛开时非常美丽！','2024-02-20 08:00:00'),(15,5,3,4,'牛首山文化旅游区环境优雅，值得推荐。','2024-02-22 03:00:00');
/*!40000 ALTER TABLE `visitor_comment` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-18 21:10:09
