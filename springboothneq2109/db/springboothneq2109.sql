-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: springboothneq2109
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
-- Current Database: `springboothneq2109`
--

/*!40000 DROP DATABASE IF EXISTS `springboothneq2109`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `springboothneq2109` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `springboothneq2109`;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'picture1','upload/picture1.jpg',NULL),(2,'picture2','upload/picture2.jpg',NULL),(3,'picture3','upload/picture3.jpg',NULL);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussjingdianxinxi`
--

DROP TABLE IF EXISTS `discussjingdianxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussjingdianxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `score` double DEFAULT NULL COMMENT '评分',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `istop` int(11) DEFAULT '0' COMMENT '置顶(1:置顶,0:非置顶)',
  `tuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '赞用户ids',
  `cuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '踩用户ids',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='景点信息评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussjingdianxinxi`
--

LOCK TABLES `discussjingdianxinxi` WRITE;
/*!40000 ALTER TABLE `discussjingdianxinxi` DISABLE KEYS */;
INSERT INTO `discussjingdianxinxi` VALUES (1,'2025-04-03 02:03:57',1,1743645808978,'upload/1743645808213.jpg','111','<p>1111</p>',4,'',0,0,0,'','');
/*!40000 ALTER TABLE `discussjingdianxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussjiudiankefang`
--

DROP TABLE IF EXISTS `discussjiudiankefang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussjiudiankefang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `score` double DEFAULT NULL COMMENT '评分',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `istop` int(11) DEFAULT '0' COMMENT '置顶(1:置顶,0:非置顶)',
  `tuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '赞用户ids',
  `cuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '踩用户ids',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='酒店客房评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussjiudiankefang`
--

LOCK TABLES `discussjiudiankefang` WRITE;
/*!40000 ALTER TABLE `discussjiudiankefang` DISABLE KEYS */;
INSERT INTO `discussjiudiankefang` VALUES (1,'2025-04-03 02:05:07',1,1743645808978,'upload/1743645808213.jpg','111','<p>333</p>',4,'',0,0,0,'','');
/*!40000 ALTER TABLE `discussjiudiankefang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discusslvyouluxian`
--

DROP TABLE IF EXISTS `discusslvyouluxian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discusslvyouluxian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `istop` int(11) DEFAULT '0' COMMENT '置顶(1:置顶,0:非置顶)',
  `tuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '赞用户ids',
  `cuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '踩用户ids',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='旅游路线评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discusslvyouluxian`
--

LOCK TABLES `discusslvyouluxian` WRITE;
/*!40000 ALTER TABLE `discusslvyouluxian` DISABLE KEYS */;
INSERT INTO `discusslvyouluxian` VALUES (1,'2025-04-03 02:05:45',1,1743645808978,'upload/1743645808213.jpg','111','<p>111</p>','',0,0,0,'','');
/*!40000 ALTER TABLE `discusslvyouluxian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussmeishixinxi`
--

DROP TABLE IF EXISTS `discussmeishixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussmeishixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `score` double DEFAULT NULL COMMENT '评分',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `istop` int(11) DEFAULT '0' COMMENT '置顶(1:置顶,0:非置顶)',
  `tuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '赞用户ids',
  `cuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '踩用户ids',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='美食信息评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussmeishixinxi`
--

LOCK TABLES `discussmeishixinxi` WRITE;
/*!40000 ALTER TABLE `discussmeishixinxi` DISABLE KEYS */;
INSERT INTO `discussmeishixinxi` VALUES (1,'2025-04-03 02:04:41',1,1743645808978,'upload/1743645808213.jpg','111','<p>222</p>',4,'',0,0,0,'','');
/*!40000 ALTER TABLE `discussmeishixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jingdianleixing`
--

DROP TABLE IF EXISTS `jingdianleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jingdianleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jingdianleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '景点类型',
  PRIMARY KEY (`id`),
  KEY `jingdianleixing_9j4z` (`jingdianleixing`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='景点类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jingdianleixing`
--

LOCK TABLES `jingdianleixing` WRITE;
/*!40000 ALTER TABLE `jingdianleixing` DISABLE KEYS */;
INSERT INTO `jingdianleixing` VALUES (1,'2025-04-03 01:58:58','景点类型1'),(2,'2025-04-03 01:58:58','景点类型2'),(3,'2025-04-03 01:58:58','景点类型3'),(4,'2025-04-03 01:58:58','景点类型4'),(5,'2025-04-03 01:58:58','景点类型5'),(6,'2025-04-03 01:58:58','景点类型6'),(7,'2025-04-03 01:58:58','景点类型7'),(8,'2025-04-03 01:58:58','景点类型8'),(9,'2025-04-03 02:06:47','XX类型');
/*!40000 ALTER TABLE `jingdianleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jingdianxinxi`
--

DROP TABLE IF EXISTS `jingdianxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jingdianxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jingdianmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '景点名称',
  `jingdianleixing` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '景点类型',
  `jingdiandengji` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '景点等级',
  `kaifangshijian` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '开放时间',
  `piaojia` int(11) NOT NULL COMMENT '票价',
  `yupiao` int(11) NOT NULL COMMENT '余票',
  `jingdianjieshao` longtext COLLATE utf8mb4_unicode_ci COMMENT '景点介绍',
  `youwanjianyi` longtext COLLATE utf8mb4_unicode_ci COMMENT '游玩建议',
  `jingdiantupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '景点图片',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(11) DEFAULT '0' COMMENT '点击次数',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `totalscore` double DEFAULT '0' COMMENT '评分',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  `longitude` double DEFAULT NULL COMMENT '经度',
  `latitude` double DEFAULT NULL COMMENT '纬度',
  `fulladdress` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`),
  KEY `jingdianleixing` (`jingdianleixing`),
  CONSTRAINT `jingdianxinxi_ibfk_1` FOREIGN KEY (`jingdianleixing`) REFERENCES `jingdianleixing` (`jingdianleixing`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='景点信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jingdianxinxi`
--

LOCK TABLES `jingdianxinxi` WRITE;
/*!40000 ALTER TABLE `jingdianxinxi` DISABLE KEYS */;
INSERT INTO `jingdianxinxi` VALUES (1,'2025-04-03 01:58:58','景点名称1','景点类型1','AAAAA','8:00-18:00',1,0,'景点介绍1','游玩建议1','upload/jingdianxinxi_jingdiantupian1.jpg,upload/jingdianxinxi_jingdiantupian2.jpg,upload/jingdianxinxi_jingdiantupian3.jpg',2,1,'2025-04-03 09:58:58',4,1,4,2,1,1,'宇宙银河系地球1号'),(2,'2025-04-03 01:58:58','景点名称2','景点类型2','AAAAA','8:00-18:00',2,2,'景点介绍2','游玩建议2','upload/jingdianxinxi_jingdiantupian2.jpg,upload/jingdianxinxi_jingdiantupian3.jpg,upload/jingdianxinxi_jingdiantupian4.jpg',2,2,'2025-04-03 09:58:58',2,0,0,2,2,2,'宇宙银河系地球2号'),(3,'2025-04-03 01:58:58','景点名称3','景点类型3','AAAAA','8:00-18:00',3,3,'景点介绍3','游玩建议3','upload/jingdianxinxi_jingdiantupian3.jpg,upload/jingdianxinxi_jingdiantupian4.jpg,upload/jingdianxinxi_jingdiantupian5.jpg',3,3,'2025-04-03 09:58:58',3,0,0,3,3,3,'宇宙银河系地球3号'),(4,'2025-04-03 01:58:58','景点名称4','景点类型4','AAAAA','8:00-18:00',4,4,'景点介绍4','游玩建议4','upload/jingdianxinxi_jingdiantupian4.jpg,upload/jingdianxinxi_jingdiantupian5.jpg,upload/jingdianxinxi_jingdiantupian6.jpg',4,4,'2025-04-03 09:58:58',4,0,0,4,4,4,'宇宙银河系地球4号'),(5,'2025-04-03 01:58:58','景点名称5','景点类型5','AAAAA','8:00-18:00',5,5,'景点介绍5','游玩建议5','upload/jingdianxinxi_jingdiantupian5.jpg,upload/jingdianxinxi_jingdiantupian6.jpg,upload/jingdianxinxi_jingdiantupian7.jpg',5,5,'2025-04-03 09:58:58',5,0,0,5,5,5,'宇宙银河系地球5号'),(6,'2025-04-03 01:58:58','景点名称6','景点类型6','AAAAA','8:00-18:00',6,6,'景点介绍6','游玩建议6','upload/jingdianxinxi_jingdiantupian6.jpg,upload/jingdianxinxi_jingdiantupian7.jpg,upload/jingdianxinxi_jingdiantupian8.jpg',6,6,'2025-04-03 09:58:58',6,0,0,6,6,6,'宇宙银河系地球6号'),(7,'2025-04-03 01:58:58','景点名称7','景点类型7','AAAAA','8:00-18:00',7,7,'景点介绍7','游玩建议7','upload/jingdianxinxi_jingdiantupian7.jpg,upload/jingdianxinxi_jingdiantupian8.jpg,upload/jingdianxinxi_jingdiantupian1.jpg',7,7,'2025-04-03 09:58:58',7,0,0,7,7,7,'宇宙银河系地球7号'),(8,'2025-04-03 01:58:58','景点名称8','景点类型8','AAAAA','8:00-18:00',8,8,'景点介绍8','游玩建议8','upload/jingdianxinxi_jingdiantupian8.jpg,upload/jingdianxinxi_jingdiantupian1.jpg,upload/jingdianxinxi_jingdiantupian2.jpg',8,8,'2025-04-03 09:58:58',8,0,0,8,8,8,'宇宙银河系地球8号'),(9,'2025-04-03 02:07:12','XX景点','XX类型','AAAA','8:00-18:00',50,100,'<p>编辑器支持发布图片和文字</p>','<p>编辑器支持发布图片和文字</p>','upload/1743646026459.jpg',0,0,NULL,0,0,0,0,116.01585,24.231821,'广东省梅州市梅县区南口镇下坑');
/*!40000 ALTER TABLE `jingdianxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiudiankefang`
--

DROP TABLE IF EXISTS `jiudiankefang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiudiankefang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiudianmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '酒店名称',
  `jiudianleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '酒店类型',
  `jiudianxingji` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '酒店星级',
  `kefangleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '客房类型',
  `kefangshuliang` int(11) DEFAULT NULL COMMENT '客房数量',
  `jiage` int(11) DEFAULT NULL COMMENT '价格/天',
  `lianxidianhua` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `kefangsheshi` longtext COLLATE utf8mb4_unicode_ci COMMENT '客房设施',
  `jiudiantupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '酒店图片',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(11) DEFAULT '0' COMMENT '点击次数',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `totalscore` double DEFAULT '0' COMMENT '评分',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  `longitude` double DEFAULT NULL COMMENT '经度',
  `latitude` double DEFAULT NULL COMMENT '纬度',
  `fulladdress` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='酒店客房';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiudiankefang`
--

LOCK TABLES `jiudiankefang` WRITE;
/*!40000 ALTER TABLE `jiudiankefang` DISABLE KEYS */;
INSERT INTO `jiudiankefang` VALUES (1,'2025-04-03 01:58:58','酒店名称1','酒店类型1','★★★★★','单人房',0,1,'13823888881','客房设施1','upload/jiudiankefang_jiudiantupian1.jpg,upload/jiudiankefang_jiudiantupian2.jpg,upload/jiudiankefang_jiudiantupian3.jpg','2025-04-03 09:58:58',4,1,4,2,1,1,'宇宙银河系地球1号'),(2,'2025-04-03 01:58:58','酒店名称2','酒店类型2','★★★★★','单人房',2,2,'13823888882','客房设施2','upload/jiudiankefang_jiudiantupian2.jpg,upload/jiudiankefang_jiudiantupian3.jpg,upload/jiudiankefang_jiudiantupian4.jpg','2025-04-03 09:58:58',2,0,0,2,2,2,'宇宙银河系地球2号'),(3,'2025-04-03 01:58:58','酒店名称3','酒店类型3','★★★★★','单人房',3,3,'13823888883','客房设施3','upload/jiudiankefang_jiudiantupian3.jpg,upload/jiudiankefang_jiudiantupian4.jpg,upload/jiudiankefang_jiudiantupian5.jpg','2025-04-03 09:58:58',3,0,0,3,3,3,'宇宙银河系地球3号'),(4,'2025-04-03 01:58:58','酒店名称4','酒店类型4','★★★★★','单人房',4,4,'13823888884','客房设施4','upload/jiudiankefang_jiudiantupian4.jpg,upload/jiudiankefang_jiudiantupian5.jpg,upload/jiudiankefang_jiudiantupian6.jpg','2025-04-03 09:58:58',4,0,0,4,4,4,'宇宙银河系地球4号'),(5,'2025-04-03 01:58:58','酒店名称5','酒店类型5','★★★★★','单人房',5,5,'13823888885','客房设施5','upload/jiudiankefang_jiudiantupian5.jpg,upload/jiudiankefang_jiudiantupian6.jpg,upload/jiudiankefang_jiudiantupian7.jpg','2025-04-03 09:58:58',5,0,0,5,5,5,'宇宙银河系地球5号'),(6,'2025-04-03 01:58:58','酒店名称6','酒店类型6','★★★★★','单人房',6,6,'13823888886','客房设施6','upload/jiudiankefang_jiudiantupian6.jpg,upload/jiudiankefang_jiudiantupian7.jpg,upload/jiudiankefang_jiudiantupian8.jpg','2025-04-03 09:58:58',6,0,0,6,6,6,'宇宙银河系地球6号'),(7,'2025-04-03 01:58:58','酒店名称7','酒店类型7','★★★★★','单人房',7,7,'13823888887','客房设施7','upload/jiudiankefang_jiudiantupian7.jpg,upload/jiudiankefang_jiudiantupian8.jpg,upload/jiudiankefang_jiudiantupian1.jpg','2025-04-03 09:58:58',7,0,0,7,7,7,'宇宙银河系地球7号'),(8,'2025-04-03 01:58:58','酒店名称8','酒店类型8','★★★★★','单人房',8,8,'13823888888','客房设施8','upload/jiudiankefang_jiudiantupian8.jpg,upload/jiudiankefang_jiudiantupian1.jpg,upload/jiudiankefang_jiudiantupian2.jpg','2025-04-03 09:58:58',8,0,0,8,8,8,'宇宙银河系地球8号');
/*!40000 ALTER TABLE `jiudiankefang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiudianleixing`
--

DROP TABLE IF EXISTS `jiudianleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiudianleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiudianleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '酒店类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='酒店类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiudianleixing`
--

LOCK TABLES `jiudianleixing` WRITE;
/*!40000 ALTER TABLE `jiudianleixing` DISABLE KEYS */;
INSERT INTO `jiudianleixing` VALUES (1,'2025-04-03 01:58:58','酒店类型1'),(2,'2025-04-03 01:58:58','酒店类型2'),(3,'2025-04-03 01:58:58','酒店类型3'),(4,'2025-04-03 01:58:58','酒店类型4'),(5,'2025-04-03 01:58:58','酒店类型5'),(6,'2025-04-03 01:58:58','酒店类型6'),(7,'2025-04-03 01:58:58','酒店类型7'),(8,'2025-04-03 01:58:58','酒店类型8'),(9,'2025-04-03 02:08:01','民宿酒店');
/*!40000 ALTER TABLE `jiudianleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiudiantuiding`
--

DROP TABLE IF EXISTS `jiudiantuiding`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiudiantuiding` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiudianmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '酒店名称',
  `jiudianleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '酒店类型',
  `jiudiandizhi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '酒店地址',
  `kefangleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '客房类型',
  `kefangshuliang` int(11) DEFAULT NULL COMMENT '客房数量',
  `jiage` int(11) DEFAULT NULL COMMENT '价格/天',
  `tianshu` int(11) DEFAULT NULL COMMENT '天数',
  `zongjia` double DEFAULT NULL COMMENT '总价',
  `tuidingshijian` datetime DEFAULT NULL COMMENT '退订时间',
  `tuidingyuanyin` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '退订原因',
  `jiudiantupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '酒店图片',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='酒店退订';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiudiantuiding`
--

LOCK TABLES `jiudiantuiding` WRITE;
/*!40000 ALTER TABLE `jiudiantuiding` DISABLE KEYS */;
INSERT INTO `jiudiantuiding` VALUES (1,'2025-04-03 01:58:58','酒店名称1','酒店类型1','酒店地址1','客房类型1',1,1,1,1,'2025-04-03 09:58:58','退订原因1','upload/jiudiantuiding_jiudiantupian1.jpg,upload/jiudiantuiding_jiudiantupian2.jpg,upload/jiudiantuiding_jiudiantupian3.jpg','用户账号1','用户姓名1',1,1),(2,'2025-04-03 01:58:58','酒店名称2','酒店类型2','酒店地址2','客房类型2',2,2,2,2,'2025-04-03 09:58:58','退订原因2','upload/jiudiantuiding_jiudiantupian2.jpg,upload/jiudiantuiding_jiudiantupian3.jpg,upload/jiudiantuiding_jiudiantupian4.jpg','用户账号2','用户姓名2',2,2),(3,'2025-04-03 01:58:58','酒店名称3','酒店类型3','酒店地址3','客房类型3',3,3,3,3,'2025-04-03 09:58:58','退订原因3','upload/jiudiantuiding_jiudiantupian3.jpg,upload/jiudiantuiding_jiudiantupian4.jpg,upload/jiudiantuiding_jiudiantupian5.jpg','用户账号3','用户姓名3',3,3),(4,'2025-04-03 01:58:58','酒店名称4','酒店类型4','酒店地址4','客房类型4',4,4,4,4,'2025-04-03 09:58:58','退订原因4','upload/jiudiantuiding_jiudiantupian4.jpg,upload/jiudiantuiding_jiudiantupian5.jpg,upload/jiudiantuiding_jiudiantupian6.jpg','用户账号4','用户姓名4',4,4),(5,'2025-04-03 01:58:58','酒店名称5','酒店类型5','酒店地址5','客房类型5',5,5,5,5,'2025-04-03 09:58:58','退订原因5','upload/jiudiantuiding_jiudiantupian5.jpg,upload/jiudiantuiding_jiudiantupian6.jpg,upload/jiudiantuiding_jiudiantupian7.jpg','用户账号5','用户姓名5',5,5),(6,'2025-04-03 01:58:58','酒店名称6','酒店类型6','酒店地址6','客房类型6',6,6,6,6,'2025-04-03 09:58:58','退订原因6','upload/jiudiantuiding_jiudiantupian6.jpg,upload/jiudiantuiding_jiudiantupian7.jpg,upload/jiudiantuiding_jiudiantupian8.jpg','用户账号6','用户姓名6',6,6),(7,'2025-04-03 01:58:58','酒店名称7','酒店类型7','酒店地址7','客房类型7',7,7,7,7,'2025-04-03 09:58:58','退订原因7','upload/jiudiantuiding_jiudiantupian7.jpg,upload/jiudiantuiding_jiudiantupian8.jpg,upload/jiudiantuiding_jiudiantupian1.jpg','用户账号7','用户姓名7',7,7),(8,'2025-04-03 01:58:58','酒店名称8','酒店类型8','酒店地址8','客房类型8',8,8,8,8,'2025-04-03 09:58:58','退订原因8','upload/jiudiantuiding_jiudiantupian8.jpg,upload/jiudiantuiding_jiudiantupian1.jpg,upload/jiudiantuiding_jiudiantupian2.jpg','用户账号8','用户姓名8',8,8);
/*!40000 ALTER TABLE `jiudiantuiding` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiudianyuding`
--

DROP TABLE IF EXISTS `jiudianyuding`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiudianyuding` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiudianmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '酒店名称',
  `jiudianleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '酒店类型',
  `kefangleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '客房类型',
  `kefangshuliang` int(11) DEFAULT NULL COMMENT '客房数量',
  `jiage` int(11) DEFAULT NULL COMMENT '价格/天',
  `tianshu` int(11) DEFAULT NULL COMMENT '天数',
  `zongjia` double DEFAULT NULL COMMENT '总价',
  `yudingshijian` date DEFAULT NULL COMMENT '预订时间',
  `yudingbeizhu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '预订备注',
  `jiudiantupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '酒店图片',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `ispay` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '未支付' COMMENT '是否支付',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='酒店预订';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiudianyuding`
--

LOCK TABLES `jiudianyuding` WRITE;
/*!40000 ALTER TABLE `jiudianyuding` DISABLE KEYS */;
INSERT INTO `jiudianyuding` VALUES (1,'2025-04-03 01:58:58','酒店名称1','酒店类型1','客房类型1',1,1,1,1,'2025-04-03','预订备注1','upload/jiudianyuding_jiudiantupian1.jpg,upload/jiudianyuding_jiudiantupian2.jpg,upload/jiudianyuding_jiudiantupian3.jpg','用户账号1','用户姓名1','未支付'),(2,'2025-04-03 01:58:58','酒店名称2','酒店类型2','客房类型2',2,2,2,2,'2025-04-03','预订备注2','upload/jiudianyuding_jiudiantupian2.jpg,upload/jiudianyuding_jiudiantupian3.jpg,upload/jiudianyuding_jiudiantupian4.jpg','用户账号2','用户姓名2','未支付'),(3,'2025-04-03 01:58:58','酒店名称3','酒店类型3','客房类型3',3,3,3,3,'2025-04-03','预订备注3','upload/jiudianyuding_jiudiantupian3.jpg,upload/jiudianyuding_jiudiantupian4.jpg,upload/jiudianyuding_jiudiantupian5.jpg','用户账号3','用户姓名3','未支付'),(4,'2025-04-03 01:58:58','酒店名称4','酒店类型4','客房类型4',4,4,4,4,'2025-04-03','预订备注4','upload/jiudianyuding_jiudiantupian4.jpg,upload/jiudianyuding_jiudiantupian5.jpg,upload/jiudianyuding_jiudiantupian6.jpg','用户账号4','用户姓名4','未支付'),(5,'2025-04-03 01:58:58','酒店名称5','酒店类型5','客房类型5',5,5,5,5,'2025-04-03','预订备注5','upload/jiudianyuding_jiudiantupian5.jpg,upload/jiudianyuding_jiudiantupian6.jpg,upload/jiudianyuding_jiudiantupian7.jpg','用户账号5','用户姓名5','未支付'),(6,'2025-04-03 01:58:58','酒店名称6','酒店类型6','客房类型6',6,6,6,6,'2025-04-03','预订备注6','upload/jiudianyuding_jiudiantupian6.jpg,upload/jiudianyuding_jiudiantupian7.jpg,upload/jiudianyuding_jiudiantupian8.jpg','用户账号6','用户姓名6','未支付'),(7,'2025-04-03 01:58:58','酒店名称7','酒店类型7','客房类型7',7,7,7,7,'2025-04-03','预订备注7','upload/jiudianyuding_jiudiantupian7.jpg,upload/jiudianyuding_jiudiantupian8.jpg,upload/jiudianyuding_jiudiantupian1.jpg','用户账号7','用户姓名7','未支付'),(8,'2025-04-03 01:58:58','酒店名称8','酒店类型8','客房类型8',8,8,8,8,'2025-04-03','预订备注8','upload/jiudianyuding_jiudiantupian8.jpg,upload/jiudianyuding_jiudiantupian1.jpg,upload/jiudianyuding_jiudiantupian2.jpg','用户账号8','用户姓名8','未支付'),(9,'2025-04-03 02:05:15','酒店名称1','酒店类型1','单人房',1,1,2,2,'2025-04-03','XX','upload/jiudiankefang_jiudiantupian1.jpg','111','张三','已支付');
/*!40000 ALTER TABLE `jiudianyuding` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lvyouluxian`
--

DROP TABLE IF EXISTS `lvyouluxian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lvyouluxian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jingdianmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '景点名称',
  `jingdianleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '景点类型',
  `qidian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '起点',
  `zhongdian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '终点',
  `tujingdi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '途径地',
  `jiaotongfangshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '交通方式',
  `yujishizhang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '预计时长',
  `luxianxiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '路线详情',
  `luxiantupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '路线图片',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(11) DEFAULT '0' COMMENT '点击次数',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='旅游路线';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lvyouluxian`
--

LOCK TABLES `lvyouluxian` WRITE;
/*!40000 ALTER TABLE `lvyouluxian` DISABLE KEYS */;
INSERT INTO `lvyouluxian` VALUES (1,'2025-04-03 01:58:58','景点名称1','景点类型1','起点1','终点1','途径地1','交通方式1','预计时长1','路线详情1','upload/lvyouluxian_luxiantupian1.jpg,upload/lvyouluxian_luxiantupian2.jpg,upload/lvyouluxian_luxiantupian3.jpg','2025-04-03 09:58:58',4,1,2),(2,'2025-04-03 01:58:58','景点名称2','景点类型2','起点2','终点2','途径地2','交通方式2','预计时长2','路线详情2','upload/lvyouluxian_luxiantupian2.jpg,upload/lvyouluxian_luxiantupian3.jpg,upload/lvyouluxian_luxiantupian4.jpg','2025-04-03 09:58:58',2,0,2),(3,'2025-04-03 01:58:58','景点名称3','景点类型3','起点3','终点3','途径地3','交通方式3','预计时长3','路线详情3','upload/lvyouluxian_luxiantupian3.jpg,upload/lvyouluxian_luxiantupian4.jpg,upload/lvyouluxian_luxiantupian5.jpg','2025-04-03 09:58:58',3,0,3),(4,'2025-04-03 01:58:58','景点名称4','景点类型4','起点4','终点4','途径地4','交通方式4','预计时长4','路线详情4','upload/lvyouluxian_luxiantupian4.jpg,upload/lvyouluxian_luxiantupian5.jpg,upload/lvyouluxian_luxiantupian6.jpg','2025-04-03 09:58:58',4,0,4),(5,'2025-04-03 01:58:58','景点名称5','景点类型5','起点5','终点5','途径地5','交通方式5','预计时长5','路线详情5','upload/lvyouluxian_luxiantupian5.jpg,upload/lvyouluxian_luxiantupian6.jpg,upload/lvyouluxian_luxiantupian7.jpg','2025-04-03 09:58:58',5,0,5),(6,'2025-04-03 01:58:58','景点名称6','景点类型6','起点6','终点6','途径地6','交通方式6','预计时长6','路线详情6','upload/lvyouluxian_luxiantupian6.jpg,upload/lvyouluxian_luxiantupian7.jpg,upload/lvyouluxian_luxiantupian8.jpg','2025-04-03 09:58:58',6,0,6),(7,'2025-04-03 01:58:58','景点名称7','景点类型7','起点7','终点7','途径地7','交通方式7','预计时长7','路线详情7','upload/lvyouluxian_luxiantupian7.jpg,upload/lvyouluxian_luxiantupian8.jpg,upload/lvyouluxian_luxiantupian1.jpg','2025-04-03 09:58:58',7,0,7),(8,'2025-04-03 01:58:58','景点名称8','景点类型8','起点8','终点8','途径地8','交通方式8','预计时长8','路线详情8','upload/lvyouluxian_luxiantupian8.jpg,upload/lvyouluxian_luxiantupian1.jpg,upload/lvyouluxian_luxiantupian2.jpg','2025-04-03 09:58:58',10,0,8);
/*!40000 ALTER TABLE `lvyouluxian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meishileixing`
--

DROP TABLE IF EXISTS `meishileixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `meishileixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `meishileixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '美食类型',
  PRIMARY KEY (`id`),
  KEY `meishileixing_pgc5` (`meishileixing`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='美食类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meishileixing`
--

LOCK TABLES `meishileixing` WRITE;
/*!40000 ALTER TABLE `meishileixing` DISABLE KEYS */;
INSERT INTO `meishileixing` VALUES (1,'2025-04-03 01:58:58','美食类型1'),(2,'2025-04-03 01:58:58','美食类型2'),(3,'2025-04-03 01:58:58','美食类型3'),(4,'2025-04-03 01:58:58','美食类型4'),(5,'2025-04-03 01:58:58','美食类型5'),(6,'2025-04-03 01:58:58','美食类型6'),(7,'2025-04-03 01:58:58','美食类型7'),(8,'2025-04-03 01:58:58','美食类型8'),(9,'2025-04-03 02:07:24','XX类型');
/*!40000 ALTER TABLE `meishileixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meishituiding`
--

DROP TABLE IF EXISTS `meishituiding`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `meishituiding` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dingdanbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '订单编号',
  `meishimingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '美食名称',
  `meishileixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '美食类型',
  `meishitupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '美食图片',
  `shuliang` int(11) NOT NULL COMMENT '数量',
  `jiage` int(11) DEFAULT NULL COMMENT '价格',
  `zongjia` double DEFAULT NULL COMMENT '总价',
  `goumaishijian` datetime DEFAULT NULL COMMENT '购买时间',
  `tuidingshijian` datetime DEFAULT NULL COMMENT '退订时间',
  `tuidingyuanyin` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '退订原因',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `shouji` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='美食退订';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meishituiding`
--

LOCK TABLES `meishituiding` WRITE;
/*!40000 ALTER TABLE `meishituiding` DISABLE KEYS */;
INSERT INTO `meishituiding` VALUES (1,'2025-04-03 01:58:58','订单编号1','美食名称1','美食类型1','upload/meishituiding_meishitupian1.jpg,upload/meishituiding_meishitupian2.jpg,upload/meishituiding_meishitupian3.jpg',1,1,1,'2025-04-03 09:58:58','2025-04-03 09:58:58','退订原因1','用户账号1','用户姓名1','13823888881',1,1),(2,'2025-04-03 01:58:58','订单编号2','美食名称2','美食类型2','upload/meishituiding_meishitupian2.jpg,upload/meishituiding_meishitupian3.jpg,upload/meishituiding_meishitupian4.jpg',2,2,2,'2025-04-03 09:58:58','2025-04-03 09:58:58','退订原因2','用户账号2','用户姓名2','13823888882',2,2),(3,'2025-04-03 01:58:58','订单编号3','美食名称3','美食类型3','upload/meishituiding_meishitupian3.jpg,upload/meishituiding_meishitupian4.jpg,upload/meishituiding_meishitupian5.jpg',3,3,3,'2025-04-03 09:58:58','2025-04-03 09:58:58','退订原因3','用户账号3','用户姓名3','13823888883',3,3),(4,'2025-04-03 01:58:58','订单编号4','美食名称4','美食类型4','upload/meishituiding_meishitupian4.jpg,upload/meishituiding_meishitupian5.jpg,upload/meishituiding_meishitupian6.jpg',4,4,4,'2025-04-03 09:58:58','2025-04-03 09:58:58','退订原因4','用户账号4','用户姓名4','13823888884',4,4),(5,'2025-04-03 01:58:58','订单编号5','美食名称5','美食类型5','upload/meishituiding_meishitupian5.jpg,upload/meishituiding_meishitupian6.jpg,upload/meishituiding_meishitupian7.jpg',5,5,5,'2025-04-03 09:58:58','2025-04-03 09:58:58','退订原因5','用户账号5','用户姓名5','13823888885',5,5),(6,'2025-04-03 01:58:58','订单编号6','美食名称6','美食类型6','upload/meishituiding_meishitupian6.jpg,upload/meishituiding_meishitupian7.jpg,upload/meishituiding_meishitupian8.jpg',6,6,6,'2025-04-03 09:58:58','2025-04-03 09:58:58','退订原因6','用户账号6','用户姓名6','13823888886',6,6),(7,'2025-04-03 01:58:58','订单编号7','美食名称7','美食类型7','upload/meishituiding_meishitupian7.jpg,upload/meishituiding_meishitupian8.jpg,upload/meishituiding_meishitupian1.jpg',7,7,7,'2025-04-03 09:58:58','2025-04-03 09:58:58','退订原因7','用户账号7','用户姓名7','13823888887',7,7),(8,'2025-04-03 01:58:58','订单编号8','美食名称8','美食类型8','upload/meishituiding_meishitupian8.jpg,upload/meishituiding_meishitupian1.jpg,upload/meishituiding_meishitupian2.jpg',8,8,8,'2025-04-03 09:58:58','2025-04-03 09:58:58','退订原因8','用户账号8','用户姓名8','13823888888',8,8);
/*!40000 ALTER TABLE `meishituiding` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meishixinxi`
--

DROP TABLE IF EXISTS `meishixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `meishixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `meishimingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '美食名称',
  `meishileixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '美食类型',
  `shicai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '食材',
  `kouwei` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '口味',
  `shuliang` int(11) DEFAULT NULL COMMENT '数量',
  `jiage` int(11) DEFAULT NULL COMMENT '价格',
  `meishijieshao` longtext COLLATE utf8mb4_unicode_ci COMMENT '美食介绍',
  `meishitupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '美食图片',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(11) DEFAULT '0' COMMENT '点击次数',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `totalscore` double DEFAULT '0' COMMENT '评分',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  `longitude` double DEFAULT NULL COMMENT '经度',
  `latitude` double DEFAULT NULL COMMENT '纬度',
  `fulladdress` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`),
  KEY `meishileixing` (`meishileixing`),
  CONSTRAINT `meishixinxi_ibfk_1` FOREIGN KEY (`meishileixing`) REFERENCES `meishileixing` (`meishileixing`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='美食信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meishixinxi`
--

LOCK TABLES `meishixinxi` WRITE;
/*!40000 ALTER TABLE `meishixinxi` DISABLE KEYS */;
INSERT INTO `meishixinxi` VALUES (1,'2025-04-03 01:58:58','美食名称1','美食类型1','食材1','口味1',0,1,'美食介绍1','upload/meishixinxi_meishitupian1.jpg,upload/meishixinxi_meishitupian2.jpg,upload/meishixinxi_meishitupian3.jpg',2,1,'2025-04-03 09:58:58',4,1,4,2,1,1,'宇宙银河系地球1号'),(2,'2025-04-03 01:58:58','美食名称2','美食类型2','食材2','口味2',2,2,'美食介绍2','upload/meishixinxi_meishitupian2.jpg,upload/meishixinxi_meishitupian3.jpg,upload/meishixinxi_meishitupian4.jpg',2,2,'2025-04-03 09:58:58',2,0,0,2,2,2,'宇宙银河系地球2号'),(3,'2025-04-03 01:58:58','美食名称3','美食类型3','食材3','口味3',3,3,'美食介绍3','upload/meishixinxi_meishitupian3.jpg,upload/meishixinxi_meishitupian4.jpg,upload/meishixinxi_meishitupian5.jpg',3,3,'2025-04-03 09:58:58',3,0,0,3,3,3,'宇宙银河系地球3号'),(4,'2025-04-03 01:58:58','美食名称4','美食类型4','食材4','口味4',4,4,'美食介绍4','upload/meishixinxi_meishitupian4.jpg,upload/meishixinxi_meishitupian5.jpg,upload/meishixinxi_meishitupian6.jpg',4,4,'2025-04-03 09:58:58',4,0,0,4,4,4,'宇宙银河系地球4号'),(5,'2025-04-03 01:58:58','美食名称5','美食类型5','食材5','口味5',5,5,'美食介绍5','upload/meishixinxi_meishitupian5.jpg,upload/meishixinxi_meishitupian6.jpg,upload/meishixinxi_meishitupian7.jpg',5,5,'2025-04-03 09:58:58',5,0,0,5,5,5,'宇宙银河系地球5号'),(6,'2025-04-03 01:58:58','美食名称6','美食类型6','食材6','口味6',6,6,'美食介绍6','upload/meishixinxi_meishitupian6.jpg,upload/meishixinxi_meishitupian7.jpg,upload/meishixinxi_meishitupian8.jpg',6,6,'2025-04-03 09:58:58',6,0,0,6,6,6,'宇宙银河系地球6号'),(7,'2025-04-03 01:58:58','美食名称7','美食类型7','食材7','口味7',7,7,'美食介绍7','upload/meishixinxi_meishitupian7.jpg,upload/meishixinxi_meishitupian8.jpg,upload/meishixinxi_meishitupian1.jpg',7,7,'2025-04-03 09:58:58',7,0,0,7,7,7,'宇宙银河系地球7号'),(8,'2025-04-03 01:58:58','美食名称8','美食类型8','食材8','口味8',8,8,'美食介绍8','upload/meishixinxi_meishitupian8.jpg,upload/meishixinxi_meishitupian1.jpg,upload/meishixinxi_meishitupian2.jpg',8,8,'2025-04-03 09:58:58',8,0,0,8,8,8,'宇宙银河系地球8号'),(9,'2025-04-03 02:07:49','XX美食','XX类型','XX','XX',50,50,'<p>编辑器支持发布图片和文字</p>','upload/1743646065022.webp',0,0,NULL,0,0,0,0,116.041943,24.218045,'广东省梅州市梅县区程江镇东家坑');
/*!40000 ALTER TABLE `meishixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meishiyuding`
--

DROP TABLE IF EXISTS `meishiyuding`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `meishiyuding` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dingdanbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '订单编号',
  `meishimingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '美食名称',
  `meishileixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '美食类型',
  `meishitupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '美食图片',
  `shuliang` int(11) NOT NULL COMMENT '数量',
  `jiage` int(11) DEFAULT NULL COMMENT '价格',
  `zongjia` double DEFAULT NULL COMMENT '总价',
  `yudingshijian` datetime NOT NULL COMMENT '预订时间',
  `dingdanbeizhu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '订单备注',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `shouji` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机',
  `ispay` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '未支付' COMMENT '是否支付',
  PRIMARY KEY (`id`),
  UNIQUE KEY `dingdanbianhao` (`dingdanbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='美食预订';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meishiyuding`
--

LOCK TABLES `meishiyuding` WRITE;
/*!40000 ALTER TABLE `meishiyuding` DISABLE KEYS */;
INSERT INTO `meishiyuding` VALUES (1,'2025-04-03 01:58:58','1111111111','美食名称1','美食类型1','upload/meishiyuding_meishitupian1.jpg,upload/meishiyuding_meishitupian2.jpg,upload/meishiyuding_meishitupian3.jpg',1,1,1,'2025-04-03 09:58:58','订单备注1','用户账号1','用户姓名1','13823888881','未支付'),(2,'2025-04-03 01:58:58','2222222222','美食名称2','美食类型2','upload/meishiyuding_meishitupian2.jpg,upload/meishiyuding_meishitupian3.jpg,upload/meishiyuding_meishitupian4.jpg',2,2,2,'2025-04-03 09:58:58','订单备注2','用户账号2','用户姓名2','13823888882','未支付'),(3,'2025-04-03 01:58:58','3333333333','美食名称3','美食类型3','upload/meishiyuding_meishitupian3.jpg,upload/meishiyuding_meishitupian4.jpg,upload/meishiyuding_meishitupian5.jpg',3,3,3,'2025-04-03 09:58:58','订单备注3','用户账号3','用户姓名3','13823888883','未支付'),(4,'2025-04-03 01:58:58','4444444444','美食名称4','美食类型4','upload/meishiyuding_meishitupian4.jpg,upload/meishiyuding_meishitupian5.jpg,upload/meishiyuding_meishitupian6.jpg',4,4,4,'2025-04-03 09:58:58','订单备注4','用户账号4','用户姓名4','13823888884','未支付'),(5,'2025-04-03 01:58:58','5555555555','美食名称5','美食类型5','upload/meishiyuding_meishitupian5.jpg,upload/meishiyuding_meishitupian6.jpg,upload/meishiyuding_meishitupian7.jpg',5,5,5,'2025-04-03 09:58:58','订单备注5','用户账号5','用户姓名5','13823888885','未支付'),(6,'2025-04-03 01:58:58','6666666666','美食名称6','美食类型6','upload/meishiyuding_meishitupian6.jpg,upload/meishiyuding_meishitupian7.jpg,upload/meishiyuding_meishitupian8.jpg',6,6,6,'2025-04-03 09:58:58','订单备注6','用户账号6','用户姓名6','13823888886','未支付'),(7,'2025-04-03 01:58:58','7777777777','美食名称7','美食类型7','upload/meishiyuding_meishitupian7.jpg,upload/meishiyuding_meishitupian8.jpg,upload/meishiyuding_meishitupian1.jpg',7,7,7,'2025-04-03 09:58:58','订单备注7','用户账号7','用户姓名7','13823888887','未支付'),(8,'2025-04-03 01:58:58','8888888888','美食名称8','美食类型8','upload/meishiyuding_meishitupian8.jpg,upload/meishiyuding_meishitupian1.jpg,upload/meishiyuding_meishitupian2.jpg',8,8,8,'2025-04-03 09:58:58','订单备注8','用户账号8','用户姓名8','13823888888','未支付'),(9,'2025-04-03 02:04:48','1743645911803','美食名称1','美食类型1','upload/meishixinxi_meishitupian1.jpg',1,1,1,'2025-04-03 10:00:11','XXX','111','张三','13111111111','已支付');
/*!40000 ALTER TABLE `meishiyuding` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menpiaotuiding`
--

DROP TABLE IF EXISTS `menpiaotuiding`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menpiaotuiding` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dingdanbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '订单编号',
  `jingdianmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '景点名称',
  `jingdianleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '景点类型',
  `jingdiantupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '景点图片',
  `piaojia` int(11) DEFAULT NULL COMMENT '票价',
  `yupiao` int(11) DEFAULT NULL COMMENT '票数',
  `zongjia` double DEFAULT NULL COMMENT '总价',
  `quxiaoshijian` datetime DEFAULT NULL COMMENT '取消时间',
  `quxiaoyuanyin` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '取消原因',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `shouji` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='门票退订';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menpiaotuiding`
--

LOCK TABLES `menpiaotuiding` WRITE;
/*!40000 ALTER TABLE `menpiaotuiding` DISABLE KEYS */;
INSERT INTO `menpiaotuiding` VALUES (1,'2025-04-03 01:58:58','订单编号1','景点名称1','景点类型1','upload/menpiaotuiding_jingdiantupian1.jpg,upload/menpiaotuiding_jingdiantupian2.jpg,upload/menpiaotuiding_jingdiantupian3.jpg',1,1,1,'2025-04-03 09:58:58','取消原因1','用户账号1','用户姓名1','13823888881',1,1),(2,'2025-04-03 01:58:58','订单编号2','景点名称2','景点类型2','upload/menpiaotuiding_jingdiantupian2.jpg,upload/menpiaotuiding_jingdiantupian3.jpg,upload/menpiaotuiding_jingdiantupian4.jpg',2,2,2,'2025-04-03 09:58:58','取消原因2','用户账号2','用户姓名2','13823888882',2,2),(3,'2025-04-03 01:58:58','订单编号3','景点名称3','景点类型3','upload/menpiaotuiding_jingdiantupian3.jpg,upload/menpiaotuiding_jingdiantupian4.jpg,upload/menpiaotuiding_jingdiantupian5.jpg',3,3,3,'2025-04-03 09:58:58','取消原因3','用户账号3','用户姓名3','13823888883',3,3),(4,'2025-04-03 01:58:58','订单编号4','景点名称4','景点类型4','upload/menpiaotuiding_jingdiantupian4.jpg,upload/menpiaotuiding_jingdiantupian5.jpg,upload/menpiaotuiding_jingdiantupian6.jpg',4,4,4,'2025-04-03 09:58:58','取消原因4','用户账号4','用户姓名4','13823888884',4,4),(5,'2025-04-03 01:58:58','订单编号5','景点名称5','景点类型5','upload/menpiaotuiding_jingdiantupian5.jpg,upload/menpiaotuiding_jingdiantupian6.jpg,upload/menpiaotuiding_jingdiantupian7.jpg',5,5,5,'2025-04-03 09:58:58','取消原因5','用户账号5','用户姓名5','13823888885',5,5),(6,'2025-04-03 01:58:58','订单编号6','景点名称6','景点类型6','upload/menpiaotuiding_jingdiantupian6.jpg,upload/menpiaotuiding_jingdiantupian7.jpg,upload/menpiaotuiding_jingdiantupian8.jpg',6,6,6,'2025-04-03 09:58:58','取消原因6','用户账号6','用户姓名6','13823888886',6,6),(7,'2025-04-03 01:58:58','订单编号7','景点名称7','景点类型7','upload/menpiaotuiding_jingdiantupian7.jpg,upload/menpiaotuiding_jingdiantupian8.jpg,upload/menpiaotuiding_jingdiantupian1.jpg',7,7,7,'2025-04-03 09:58:58','取消原因7','用户账号7','用户姓名7','13823888887',7,7),(8,'2025-04-03 01:58:58','订单编号8','景点名称8','景点类型8','upload/menpiaotuiding_jingdiantupian8.jpg,upload/menpiaotuiding_jingdiantupian1.jpg,upload/menpiaotuiding_jingdiantupian2.jpg',8,8,8,'2025-04-03 09:58:58','取消原因8','用户账号8','用户姓名8','13823888888',8,8);
/*!40000 ALTER TABLE `menpiaotuiding` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menpiaoyuding`
--

DROP TABLE IF EXISTS `menpiaoyuding`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menpiaoyuding` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dingdanbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '订单编号',
  `jingdianmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '景点名称',
  `jingdianleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '景点类型',
  `jingdiantupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '景点图片',
  `piaojia` int(11) DEFAULT NULL COMMENT '票价',
  `yupiao` int(11) NOT NULL COMMENT '票数',
  `zongjia` double DEFAULT NULL COMMENT '总价',
  `shiyongshijian` date NOT NULL COMMENT '使用时间',
  `dingpiaobeizhu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '订票备注',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `shouji` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机',
  `ispay` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '未支付' COMMENT '是否支付',
  PRIMARY KEY (`id`),
  UNIQUE KEY `dingdanbianhao` (`dingdanbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='门票预订';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menpiaoyuding`
--

LOCK TABLES `menpiaoyuding` WRITE;
/*!40000 ALTER TABLE `menpiaoyuding` DISABLE KEYS */;
INSERT INTO `menpiaoyuding` VALUES (1,'2025-04-03 01:58:58','1111111111','景点名称1','景点类型1','upload/menpiaoyuding_jingdiantupian1.jpg,upload/menpiaoyuding_jingdiantupian2.jpg,upload/menpiaoyuding_jingdiantupian3.jpg',1,1,1,'2025-04-03','订票备注1','用户账号1','用户姓名1','13823888881','未支付'),(2,'2025-04-03 01:58:58','2222222222','景点名称2','景点类型2','upload/menpiaoyuding_jingdiantupian2.jpg,upload/menpiaoyuding_jingdiantupian3.jpg,upload/menpiaoyuding_jingdiantupian4.jpg',2,2,2,'2025-04-03','订票备注2','用户账号2','用户姓名2','13823888882','未支付'),(3,'2025-04-03 01:58:58','3333333333','景点名称3','景点类型3','upload/menpiaoyuding_jingdiantupian3.jpg,upload/menpiaoyuding_jingdiantupian4.jpg,upload/menpiaoyuding_jingdiantupian5.jpg',3,3,3,'2025-04-03','订票备注3','用户账号3','用户姓名3','13823888883','未支付'),(4,'2025-04-03 01:58:58','4444444444','景点名称4','景点类型4','upload/menpiaoyuding_jingdiantupian4.jpg,upload/menpiaoyuding_jingdiantupian5.jpg,upload/menpiaoyuding_jingdiantupian6.jpg',4,4,4,'2025-04-03','订票备注4','用户账号4','用户姓名4','13823888884','未支付'),(5,'2025-04-03 01:58:58','5555555555','景点名称5','景点类型5','upload/menpiaoyuding_jingdiantupian5.jpg,upload/menpiaoyuding_jingdiantupian6.jpg,upload/menpiaoyuding_jingdiantupian7.jpg',5,5,5,'2025-04-03','订票备注5','用户账号5','用户姓名5','13823888885','未支付'),(6,'2025-04-03 01:58:58','6666666666','景点名称6','景点类型6','upload/menpiaoyuding_jingdiantupian6.jpg,upload/menpiaoyuding_jingdiantupian7.jpg,upload/menpiaoyuding_jingdiantupian8.jpg',6,6,6,'2025-04-03','订票备注6','用户账号6','用户姓名6','13823888886','未支付'),(7,'2025-04-03 01:58:58','7777777777','景点名称7','景点类型7','upload/menpiaoyuding_jingdiantupian7.jpg,upload/menpiaoyuding_jingdiantupian8.jpg,upload/menpiaoyuding_jingdiantupian1.jpg',7,7,7,'2025-04-03','订票备注7','用户账号7','用户姓名7','13823888887','未支付'),(8,'2025-04-03 01:58:58','8888888888','景点名称8','景点类型8','upload/menpiaoyuding_jingdiantupian8.jpg,upload/menpiaoyuding_jingdiantupian1.jpg,upload/menpiaoyuding_jingdiantupian2.jpg',8,8,8,'2025-04-03','订票备注8','用户账号8','用户姓名8','13823888888','未支付'),(9,'2025-04-03 02:04:16','1743645877331','景点名称1','景点类型1','upload/jingdianxinxi_jingdiantupian1.jpg',1,1,1,'2025-06-03','XXX','111','张三','13111111111','已支付');
/*!40000 ALTER TABLE `menpiaoyuding` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sensitivewords`
--

DROP TABLE IF EXISTS `sensitivewords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sensitivewords` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `content` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '台独,黄,毒,赌,黑鬼,我操,滚粗,算命,抢,装逼,亲日,蠢货,高丽棒子,杂种,东亚病夫' COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='敏感词';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sensitivewords`
--

LOCK TABLES `sensitivewords` WRITE;
/*!40000 ALTER TABLE `sensitivewords` DISABLE KEYS */;
INSERT INTO `sensitivewords` VALUES (1,'2025-04-03 01:58:58','台独,黄,毒,赌,黑鬼,我操,滚粗,算命,抢,装逼,亲日,蠢货,高丽棒子,杂种,东亚病夫');
/*!40000 ALTER TABLE `sensitivewords` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
INSERT INTO `storeup` VALUES (1,'2025-04-03 02:03:53',1743645808978,1,'jingdianxinxi','景点名称1','upload/jingdianxinxi_jingdiantupian1.jpg','1',NULL,NULL),(2,'2025-04-03 02:03:54',1743645808978,1,'jingdianxinxi','景点名称1','upload/jingdianxinxi_jingdiantupian1.jpg','21',NULL,NULL),(3,'2025-04-03 02:04:37',1743645808978,1,'meishixinxi','美食名称1','upload/meishixinxi_meishitupian1.jpg','1',NULL,NULL),(4,'2025-04-03 02:04:38',1743645808978,1,'meishixinxi','美食名称1','upload/meishixinxi_meishitupian1.jpg','21',NULL,NULL),(5,'2025-04-03 02:05:04',1743645808978,1,'jiudiankefang','酒店名称1','upload/jiudiankefang_jiudiantupian1.jpg','1',NULL,NULL),(6,'2025-04-03 02:05:42',1743645808978,1,'lvyouluxian','景点名称1','upload/lvyouluxian_luxiantupian1.jpg','1',NULL,NULL);
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1743645808978,'111','yonghu','用户','ny2xy3oo8e92wbnouu10tpk2eu6dfjfq','2025-04-03 02:03:32','2025-04-03 03:03:32'),(2,1,'admin','users','管理员','a9s28loij4nc2jxti420qberk6m8bfid','2025-04-03 02:06:26','2025-04-03 03:06:27');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `image` varchar(200) DEFAULT NULL COMMENT '头像',
  `role` varchar(100) DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','admin','upload/image1.jpg','管理员','2025-04-03 01:58:58');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户姓名',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '性别',
  `nianling` int(11) NOT NULL COMMENT '年龄',
  `shouji` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '手机',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `status` int(11) DEFAULT '0' COMMENT '状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1743645808979 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (11,'2025-04-03 01:58:58','用户账号1','123456','用户姓名1','男',1,'13823888881','upload/yonghu_touxiang1.jpg',0),(12,'2025-04-03 01:58:58','用户账号2','123456','用户姓名2','男',2,'13823888882','upload/yonghu_touxiang2.jpg',0),(13,'2025-04-03 01:58:58','用户账号3','123456','用户姓名3','男',3,'13823888883','upload/yonghu_touxiang3.jpg',0),(14,'2025-04-03 01:58:58','用户账号4','123456','用户姓名4','男',4,'13823888884','upload/yonghu_touxiang4.jpg',0),(15,'2025-04-03 01:58:58','用户账号5','123456','用户姓名5','男',5,'13823888885','upload/yonghu_touxiang5.jpg',0),(16,'2025-04-03 01:58:58','用户账号6','123456','用户姓名6','男',6,'13823888886','upload/yonghu_touxiang6.jpg',0),(17,'2025-04-03 01:58:58','用户账号7','123456','用户姓名7','男',7,'13823888887','upload/yonghu_touxiang7.jpg',0),(18,'2025-04-03 01:58:58','用户账号8','123456','用户姓名8','男',8,'13823888888','upload/yonghu_touxiang8.jpg',0),(1743645808978,'2025-04-03 02:03:28','111','111','张三','男',35,'13111111111','upload/1743645808213.jpg',0);
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-04-03 10:09:04
