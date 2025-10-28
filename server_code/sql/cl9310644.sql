-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl9310644
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl9310644`
--

/*!40000 DROP DATABASE IF EXISTS `cl9310644`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl9310644` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl9310644`;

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
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum`
--

DROP TABLE IF EXISTS `forum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forum` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) DEFAULT NULL COMMENT '帖子标题',
  `content` longtext NOT NULL COMMENT '帖子内容',
  `parentid` bigint(20) DEFAULT NULL COMMENT '父节点id',
  `username` varchar(200) DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext COMMENT '头像',
  `isdone` varchar(200) DEFAULT NULL COMMENT '状态',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8 COMMENT='论坛交流';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum`
--

LOCK TABLES `forum` WRITE;
/*!40000 ALTER TABLE `forum` DISABLE KEYS */;
INSERT INTO `forum` VALUES (41,'2024-01-31 13:50:04','帖子标题1','帖子内容1',0,'用户名1','file/forumAvatarurl1.jpg,file/forumAvatarurl2.jpg,file/forumAvatarurl3.jpg','开放',1),(42,'2024-01-31 13:50:05','帖子标题2','帖子内容2',0,'用户名2','file/forumAvatarurl2.jpg,file/forumAvatarurl3.jpg,file/forumAvatarurl4.jpg','开放',2),(43,'2024-01-31 13:50:05','帖子标题3','帖子内容3',0,'用户名3','file/forumAvatarurl3.jpg,file/forumAvatarurl4.jpg,file/forumAvatarurl5.jpg','开放',3),(44,'2024-01-31 13:50:05','帖子标题4','帖子内容4',0,'用户名4','file/forumAvatarurl4.jpg,file/forumAvatarurl5.jpg,file/forumAvatarurl6.jpg','开放',4),(45,'2024-01-31 13:50:05','帖子标题5','帖子内容5',0,'用户名5','file/forumAvatarurl5.jpg,file/forumAvatarurl6.jpg,file/forumAvatarurl7.jpg','开放',5),(46,'2024-01-31 13:50:05','帖子标题6','帖子内容6',0,'用户名6','file/forumAvatarurl6.jpg,file/forumAvatarurl7.jpg,file/forumAvatarurl8.jpg','开放',6);
/*!40000 ALTER TABLE `forum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangjiance`
--

DROP TABLE IF EXISTS `jiankangjiance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangjiance` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `laorenzhanghao` varchar(200) DEFAULT NULL COMMENT '老人账号',
  `laorenxingming` varchar(200) DEFAULT NULL COMMENT '老人姓名',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `nianling` varchar(200) DEFAULT NULL COMMENT '年龄',
  `shengao` varchar(200) DEFAULT NULL COMMENT '身高',
  `tizhong` varchar(200) DEFAULT NULL COMMENT '体重',
  `xueya` varchar(200) DEFAULT NULL COMMENT '血压',
  `xuetang` varchar(200) DEFAULT NULL COMMENT '血糖',
  `xinlv` varchar(200) DEFAULT NULL COMMENT '心率',
  `dengjishijian` datetime DEFAULT NULL COMMENT '登记时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8 COMMENT='健康检测';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangjiance`
--

LOCK TABLES `jiankangjiance` WRITE;
/*!40000 ALTER TABLE `jiankangjiance` DISABLE KEYS */;
INSERT INTO `jiankangjiance` VALUES (61,'2024-01-31 13:50:05','老人账号1','老人姓名1','性别1','年龄1','身高1','体重1','血压1','血糖1','心率1','2024-01-31 21:50:05'),(62,'2024-01-31 13:50:05','老人账号2','老人姓名2','性别2','年龄2','身高2','体重2','血压2','血糖2','心率2','2024-01-31 21:50:05'),(63,'2024-01-31 13:50:05','老人账号3','老人姓名3','性别3','年龄3','身高3','体重3','血压3','血糖3','心率3','2024-01-31 21:50:05'),(64,'2024-01-31 13:50:05','老人账号4','老人姓名4','性别4','年龄4','身高4','体重4','血压4','血糖4','心率4','2024-01-31 21:50:05'),(65,'2024-01-31 13:50:05','老人账号5','老人姓名5','性别5','年龄5','身高5','体重5','血压5','血糖5','心率5','2024-01-31 21:50:05'),(66,'2024-01-31 13:50:05','老人账号6','老人姓名6','性别6','年龄6','身高6','体重6','血压6','血糖6','心率6','2024-01-31 21:50:05');
/*!40000 ALTER TABLE `jiankangjiance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangjianyi`
--

DROP TABLE IF EXISTS `jiankangjianyi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangjianyi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `laorenzhanghao` varchar(200) DEFAULT NULL COMMENT '老人账号',
  `laorenxingming` varchar(200) DEFAULT NULL COMMENT '老人姓名',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `nianling` varchar(200) DEFAULT NULL COMMENT '年龄',
  `shengao` varchar(200) DEFAULT NULL COMMENT '身高',
  `tizhong` varchar(200) DEFAULT NULL COMMENT '体重',
  `xueya` varchar(200) DEFAULT NULL COMMENT '血压',
  `xuetang` varchar(200) DEFAULT NULL COMMENT '血糖',
  `xinlv` varchar(200) DEFAULT NULL COMMENT '心率',
  `qianzaifengxian` longtext COMMENT '潜在风险',
  `jiankangjianyi` longtext COMMENT '健康建议',
  `yongyaoxinxi` longtext COMMENT '用药信息',
  `jianyishijian` datetime DEFAULT NULL COMMENT '建议时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8 COMMENT='健康建议';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangjianyi`
--

LOCK TABLES `jiankangjianyi` WRITE;
/*!40000 ALTER TABLE `jiankangjianyi` DISABLE KEYS */;
INSERT INTO `jiankangjianyi` VALUES (71,'2024-01-31 13:50:05','老人账号1','老人姓名1','性别1','年龄1','身高1','体重1','血压1','血糖1','心率1','潜在风险1','健康建议1','用药信息1','2024-01-31 21:50:05'),(72,'2024-01-31 13:50:05','老人账号2','老人姓名2','性别2','年龄2','身高2','体重2','血压2','血糖2','心率2','潜在风险2','健康建议2','用药信息2','2024-01-31 21:50:05'),(73,'2024-01-31 13:50:05','老人账号3','老人姓名3','性别3','年龄3','身高3','体重3','血压3','血糖3','心率3','潜在风险3','健康建议3','用药信息3','2024-01-31 21:50:05'),(74,'2024-01-31 13:50:05','老人账号4','老人姓名4','性别4','年龄4','身高4','体重4','血压4','血糖4','心率4','潜在风险4','健康建议4','用药信息4','2024-01-31 21:50:05'),(75,'2024-01-31 13:50:05','老人账号5','老人姓名5','性别5','年龄5','身高5','体重5','血压5','血糖5','心率5','潜在风险5','健康建议5','用药信息5','2024-01-31 21:50:05'),(76,'2024-01-31 13:50:05','老人账号6','老人姓名6','性别6','年龄6','身高6','体重6','血压6','血糖6','心率6','潜在风险6','健康建议6','用药信息6','2024-01-31 21:50:05');
/*!40000 ALTER TABLE `jiankangjianyi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jinjitongzhi`
--

DROP TABLE IF EXISTS `jinjitongzhi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jinjitongzhi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) DEFAULT NULL COMMENT '标题',
  `fengmian` longtext COMMENT '封面',
  `neirong` varchar(200) DEFAULT NULL COMMENT '内容',
  `jinjichengdu` varchar(200) DEFAULT NULL COMMENT '紧急程度',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8 COMMENT='紧急通知';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jinjitongzhi`
--

LOCK TABLES `jinjitongzhi` WRITE;
/*!40000 ALTER TABLE `jinjitongzhi` DISABLE KEYS */;
INSERT INTO `jinjitongzhi` VALUES (111,'2024-01-31 13:50:05','标题1','file/jinjitongzhiFengmian1.jpg,file/jinjitongzhiFengmian2.jpg,file/jinjitongzhiFengmian3.jpg','内容1','紧急程度1','2024-01-31 21:50:05'),(112,'2024-01-31 13:50:05','标题2','file/jinjitongzhiFengmian2.jpg,file/jinjitongzhiFengmian3.jpg,file/jinjitongzhiFengmian4.jpg','内容2','紧急程度2','2024-01-31 21:50:05'),(113,'2024-01-31 13:50:05','标题3','file/jinjitongzhiFengmian3.jpg,file/jinjitongzhiFengmian4.jpg,file/jinjitongzhiFengmian5.jpg','内容3','紧急程度3','2024-01-31 21:50:05'),(114,'2024-01-31 13:50:05','标题4','file/jinjitongzhiFengmian4.jpg,file/jinjitongzhiFengmian5.jpg,file/jinjitongzhiFengmian6.jpg','内容4','紧急程度4','2024-01-31 21:50:05'),(115,'2024-01-31 13:50:05','标题5','file/jinjitongzhiFengmian5.jpg,file/jinjitongzhiFengmian6.jpg,file/jinjitongzhiFengmian7.jpg','内容5','紧急程度5','2024-01-31 21:50:05'),(116,'2024-01-31 13:50:05','标题6','file/jinjitongzhiFengmian6.jpg,file/jinjitongzhiFengmian7.jpg,file/jinjitongzhiFengmian8.jpg','内容6','紧急程度6','2024-01-31 21:50:05');
/*!40000 ALTER TABLE `jinjitongzhi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `laoren`
--

DROP TABLE IF EXISTS `laoren`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `laoren` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `laorenzhanghao` varchar(200) NOT NULL COMMENT '老人账号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `laorenxingming` varchar(200) NOT NULL COMMENT '老人姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `nianling` varchar(200) DEFAULT NULL COMMENT '年龄',
  `jiatingzhuzhi` varchar(200) DEFAULT NULL COMMENT '家庭住址',
  `jinjilianxiren` varchar(200) DEFAULT NULL COMMENT '紧急联系人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `laorenzhanghao` (`laorenzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8 COMMENT='老人';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `laoren`
--

LOCK TABLES `laoren` WRITE;
/*!40000 ALTER TABLE `laoren` DISABLE KEYS */;
INSERT INTO `laoren` VALUES (51,'2024-01-31 13:50:05','老人账号1','123456','老人姓名1','file/laorenTouxiang1.jpg','男','19819881111','年龄1','家庭住址1','紧急联系人1'),(52,'2024-01-31 13:50:05','老人账号2','123456','老人姓名2','file/laorenTouxiang2.jpg','男','19819881112','年龄2','家庭住址2','紧急联系人2'),(53,'2024-01-31 13:50:05','老人账号3','123456','老人姓名3','file/laorenTouxiang3.jpg','男','19819881113','年龄3','家庭住址3','紧急联系人3'),(54,'2024-01-31 13:50:05','老人账号4','123456','老人姓名4','file/laorenTouxiang4.jpg','男','19819881114','年龄4','家庭住址4','紧急联系人4'),(55,'2024-01-31 13:50:05','老人账号5','123456','老人姓名5','file/laorenTouxiang5.jpg','男','19819881115','年龄5','家庭住址5','紧急联系人5'),(56,'2024-01-31 13:50:05','老人账号6','123456','老人姓名6','file/laorenTouxiang6.jpg','男','19819881116','年龄6','家庭住址6','紧急联系人6');
/*!40000 ALTER TABLE `laoren` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-01-31 13:50:05','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"},{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"},{\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"}],\"fontClass\":\"icon-common29\",\"menu\":\"管理员管理\",\"unicode\":\"&#xee2e;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"饮食提醒\",\"menuJump\":\"列表\",\"tableName\":\"yinshitixing\"},{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"查看\",\"删除\",\"分析\"],\"menu\":\"饮食记录\",\"menuJump\":\"列表\",\"tableName\":\"yinshijilu\"},{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"修改\",\"删除\",\"查看\"],\"menu\":\"饮食分析\",\"menuJump\":\"列表\",\"tableName\":\"yinshifenxi\"}],\"fontClass\":\"icon-common50\",\"menu\":\"饮食管理\",\"unicode\":\"&#xef96;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"健康建议\",\"menuJump\":\"列表\",\"tableName\":\"jiankangjianyi\"},{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"查看\",\"删除\",\"建议\"],\"menu\":\"健康检测\",\"menuJump\":\"列表\",\"tableName\":\"jiankangjiance\"}],\"fontClass\":\"icon-common49\",\"menu\":\"健康数据管理\",\"unicode\":\"&#xef79;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"论坛交流\",\"tableName\":\"forum\"}],\"menu\":\"论坛管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"养老院\",\"menuJump\":\"列表\",\"tableName\":\"yanglaoyuan\"}],\"fontClass\":\"icon-common40\",\"menu\":\"养老院管理\",\"unicode\":\"&#xeebb;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"老人\",\"menuJump\":\"列表\",\"tableName\":\"laoren\"}],\"fontClass\":\"icon-user4\",\"menu\":\"老人管理\",\"unicode\":\"&#xef9a;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"查看\"],\"menu\":\"紧急通知\",\"menuJump\":\"列表\",\"tableName\":\"jinjitongzhi\"}],\"menu\":\"紧急通知管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"查看\"],\"menu\":\"养老院\",\"menuJump\":\"列表\",\"tableName\":\"yanglaoyuan\"}],\"menu\":\"养老院管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"论坛交流\",\"menuJump\":\"列表\",\"tableName\":\"forum\"}],\"menu\":\"论坛交流\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"健康建议\",\"menuJump\":\"列表\",\"tableName\":\"jiankangjianyi\"},{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"健康检测\",\"menuJump\":\"列表\",\"tableName\":\"jiankangjiance\"}],\"fontClass\":\"icon-common49\",\"menu\":\"健康数据管理\",\"unicode\":\"&#xef79;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"分析\"],\"menu\":\"饮食记录\",\"menuJump\":\"列表\",\"tableName\":\"yinshijilu\"},{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"饮食分析\",\"menuJump\":\"列表\",\"tableName\":\"yinshifenxi\"},{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"饮食提醒\",\"menuJump\":\"列表\",\"tableName\":\"yinshitixing\"}],\"fontClass\":\"icon-common50\",\"menu\":\"饮食管理\",\"unicode\":\"&#xef96;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"查看\"],\"menu\":\"我的发布\",\"menuJump\":\"14\",\"tableName\":\"forum\"}],\"menu\":\"论坛管理\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"查看\"],\"menu\":\"紧急通知\",\"menuJump\":\"列表\",\"tableName\":\"jinjitongzhi\"}],\"menu\":\"紧急通知管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"查看\"],\"menu\":\"养老院\",\"menuJump\":\"列表\",\"tableName\":\"yanglaoyuan\"}],\"menu\":\"养老院管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"论坛交流\",\"menuJump\":\"列表\",\"tableName\":\"forum\"}],\"menu\":\"论坛交流\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"老人\",\"tableName\":\"laoren\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `introduction` longtext COMMENT '简介',
  `picture` longtext NOT NULL COMMENT '图片',
  `content` longtext NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8 COMMENT='公告信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (31,'2024-01-31 13:50:04','青花瓷','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起','file/newsPicture1.jpg','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起， 隔江千万里，在瓶底书前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起， 晕开了局，如传世的青花瓷自顾自美丽，你眼带笑意，色白花青的锦鲤跃然于碗底，临摹宋体落款时却惦记着你，你隐藏在窑烧里千年的秘密，极细腻犹如绣花针落地，帘外芭蕉惹骤雨门环惹铜绿，而我路过那江南小镇惹了你，在泼墨山水画里，你从墨色深处被隐去，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天色等烟雨 ，而我在等你，月色被打捞起， 晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起 ，晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意。'),(32,'2024-01-31 13:50:04','理想三旬','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在','file/newsPicture2.jpg','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在，青春又醉倒在，籍籍无名的怀，靠嬉笑来虚度，聚散得慷慨，辗转却去不到，对的站台，如果漂泊是成长，必经的路牌，你迷醒岁月中，那贫瘠的未来，像遗憾季节里，未结果的爱，弄脏了每一页诗，吻最疼痛的告白，而风声吹到这，已不需要释怀，就老去吧，孤独别醒来，渴望的离开只是无处停摆就歌唱吧，眼睛眯起来而热泪的崩坏，只是没抵达的存在，就甜蜜地忍耐，繁星润湿窗台，光影跳动着像在，困倦里说爱，再无谓的感慨，以为明白，梦倒塌的地方，今已爬满青苔。'),(33,'2024-01-31 13:50:04','七里香','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠','file/newsPicture3.jpg','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，雨下整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，你是我唯一想要的了解，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，那饱满的稻穗幸福了这个季节，而你的脸颊像田里熟透的番茄，你突然对我说七里香的名字很美，我此刻却只想亲吻你倔强的嘴，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，是我唯一想要的了解。'),(34,'2024-01-31 13:50:04','江南','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸','file/newsPicture4.jpg','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天 抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，相信爱一天抵过永远。在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂。'),(35,'2024-01-31 13:50:04','那些你很冒险的梦','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落','file/newsPicture5.jpg','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心有多执着就加倍心痛，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，我不想放手 你松开的左手，你爱的放纵 我白不回天空，我输了 累了，但你再也 不回头，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，你真的不懂 我的爱已降落。'),(36,'2024-01-31 13:50:04','孤勇者','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望','file/newsPicture6.jpg','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望，不肯哭一场，爱你破烂的衣裳，却敢堵命运的枪，爱你和我那么像，缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，他们说 要戒了你的狂，就像擦掉了污垢，他们说 要顺台阶而上，而代价是低头，那就让我 不可 乘风，你一样骄傲着 那种孤勇，谁说对弈平凡的不算英雄，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你破烂的衣裳 却敢堵命运的枪，爱你和我那么像 缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，你的斑驳 与众不同 与众不同，你的沉默 震耳欲聋 震耳欲聋，You Are The Hero，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你来自于蛮荒 一生不借谁的光，你将造你的城邦 在废墟之上，去吗 去啊 以最卑微的梦，战吗 战啊 以最孤高的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄。');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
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
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-01-31 13:50:05','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yanglaoyuan`
--

DROP TABLE IF EXISTS `yanglaoyuan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yanglaoyuan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yanglaoyuanmingcheng` varchar(200) NOT NULL COMMENT '养老院名称',
  `tupian` longtext COMMENT '图片',
  `sheshi` longtext COMMENT '设施',
  `kerongnarenshu` int(11) DEFAULT NULL COMMENT '可容纳人数',
  `yanglaoyuanxiangqing` longtext COMMENT '养老院详情',
  `yanglaoyuandizhi` varchar(200) DEFAULT NULL COMMENT '养老院地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8 COMMENT='养老院';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yanglaoyuan`
--

LOCK TABLES `yanglaoyuan` WRITE;
/*!40000 ALTER TABLE `yanglaoyuan` DISABLE KEYS */;
INSERT INTO `yanglaoyuan` VALUES (121,'2024-01-31 13:50:05','养老院名称1','file/yanglaoyuanTupian1.jpg,file/yanglaoyuanTupian2.jpg,file/yanglaoyuanTupian3.jpg','设施1',1,'养老院详情1','养老院地址1'),(122,'2024-01-31 13:50:05','养老院名称2','file/yanglaoyuanTupian2.jpg,file/yanglaoyuanTupian3.jpg,file/yanglaoyuanTupian4.jpg','设施2',2,'养老院详情2','养老院地址2'),(123,'2024-01-31 13:50:05','养老院名称3','file/yanglaoyuanTupian3.jpg,file/yanglaoyuanTupian4.jpg,file/yanglaoyuanTupian5.jpg','设施3',3,'养老院详情3','养老院地址3'),(124,'2024-01-31 13:50:05','养老院名称4','file/yanglaoyuanTupian4.jpg,file/yanglaoyuanTupian5.jpg,file/yanglaoyuanTupian6.jpg','设施4',4,'养老院详情4','养老院地址4'),(125,'2024-01-31 13:50:05','养老院名称5','file/yanglaoyuanTupian5.jpg,file/yanglaoyuanTupian6.jpg,file/yanglaoyuanTupian7.jpg','设施5',5,'养老院详情5','养老院地址5'),(126,'2024-01-31 13:50:05','养老院名称6','file/yanglaoyuanTupian6.jpg,file/yanglaoyuanTupian7.jpg,file/yanglaoyuanTupian8.jpg','设施6',6,'养老院详情6','养老院地址6');
/*!40000 ALTER TABLE `yanglaoyuan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yinshifenxi`
--

DROP TABLE IF EXISTS `yinshifenxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yinshifenxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `laorenzhanghao` varchar(200) NOT NULL COMMENT '老人账号',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `nianling` varchar(200) DEFAULT NULL COMMENT '年龄',
  `shiwumingcheng` varchar(200) NOT NULL COMMENT '食物名称',
  `yingyangchengfen` longtext COMMENT '营养成分',
  `yinshijianyi` longtext COMMENT '饮食建议',
  `jianyishijian` datetime DEFAULT NULL COMMENT '建议时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8 COMMENT='饮食分析';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yinshifenxi`
--

LOCK TABLES `yinshifenxi` WRITE;
/*!40000 ALTER TABLE `yinshifenxi` DISABLE KEYS */;
INSERT INTO `yinshifenxi` VALUES (91,'2024-01-31 13:50:05','老人账号1','性别1','年龄1','食物名称1','营养成分1','饮食建议1','2024-01-31 21:50:05'),(92,'2024-01-31 13:50:05','老人账号2','性别2','年龄2','食物名称2','营养成分2','饮食建议2','2024-01-31 21:50:05'),(93,'2024-01-31 13:50:05','老人账号3','性别3','年龄3','食物名称3','营养成分3','饮食建议3','2024-01-31 21:50:05'),(94,'2024-01-31 13:50:05','老人账号4','性别4','年龄4','食物名称4','营养成分4','饮食建议4','2024-01-31 21:50:05'),(95,'2024-01-31 13:50:05','老人账号5','性别5','年龄5','食物名称5','营养成分5','饮食建议5','2024-01-31 21:50:05'),(96,'2024-01-31 13:50:05','老人账号6','性别6','年龄6','食物名称6','营养成分6','饮食建议6','2024-01-31 21:50:05');
/*!40000 ALTER TABLE `yinshifenxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yinshijilu`
--

DROP TABLE IF EXISTS `yinshijilu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yinshijilu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `laorenzhanghao` varchar(200) NOT NULL COMMENT '老人账号',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `nianling` varchar(200) DEFAULT NULL COMMENT '年龄',
  `shiwumingcheng` varchar(200) NOT NULL COMMENT '食物名称',
  `shuliang` varchar(200) NOT NULL COMMENT '数量',
  `jilushijian` datetime DEFAULT NULL COMMENT '记录时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8 COMMENT='饮食记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yinshijilu`
--

LOCK TABLES `yinshijilu` WRITE;
/*!40000 ALTER TABLE `yinshijilu` DISABLE KEYS */;
INSERT INTO `yinshijilu` VALUES (81,'2024-01-31 13:50:05','老人账号1','性别1','年龄1','食物名称1','数量1','2024-01-31 21:50:05'),(82,'2024-01-31 13:50:05','老人账号2','性别2','年龄2','食物名称2','数量2','2024-01-31 21:50:05'),(83,'2024-01-31 13:50:05','老人账号3','性别3','年龄3','食物名称3','数量3','2024-01-31 21:50:05'),(84,'2024-01-31 13:50:05','老人账号4','性别4','年龄4','食物名称4','数量4','2024-01-31 21:50:05'),(85,'2024-01-31 13:50:05','老人账号5','性别5','年龄5','食物名称5','数量5','2024-01-31 21:50:05'),(86,'2024-01-31 13:50:05','老人账号6','性别6','年龄6','食物名称6','数量6','2024-01-31 21:50:05');
/*!40000 ALTER TABLE `yinshijilu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yinshitixing`
--

DROP TABLE IF EXISTS `yinshitixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yinshitixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `laorenzhanghao` varchar(200) NOT NULL COMMENT '老人账号',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `nianling` varchar(200) DEFAULT NULL COMMENT '年龄',
  `tixingbiaoti` varchar(200) DEFAULT NULL COMMENT '提醒标题',
  `shiwumingcheng` varchar(200) NOT NULL COMMENT '食物名称',
  `yinshimubiao` longtext COMMENT '饮食目标',
  `yinshishijian` datetime DEFAULT NULL COMMENT '饮食时间',
  `shiyongliang` varchar(200) DEFAULT NULL COMMENT '食用量',
  `tixingshijian` datetime DEFAULT NULL COMMENT '提醒时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8 COMMENT='饮食提醒';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yinshitixing`
--

LOCK TABLES `yinshitixing` WRITE;
/*!40000 ALTER TABLE `yinshitixing` DISABLE KEYS */;
INSERT INTO `yinshitixing` VALUES (101,'2024-01-31 13:50:05','老人账号1','性别1','年龄1','提醒标题1','食物名称1','饮食目标1','2024-01-31 21:50:05','食用量1','2024-01-31 21:50:05'),(102,'2024-01-31 13:50:05','老人账号2','性别2','年龄2','提醒标题2','食物名称2','饮食目标2','2024-01-31 21:50:05','食用量2','2024-01-31 21:50:05'),(103,'2024-01-31 13:50:05','老人账号3','性别3','年龄3','提醒标题3','食物名称3','饮食目标3','2024-01-31 21:50:05','食用量3','2024-01-31 21:50:05'),(104,'2024-01-31 13:50:05','老人账号4','性别4','年龄4','提醒标题4','食物名称4','饮食目标4','2024-01-31 21:50:05','食用量4','2024-01-31 21:50:05'),(105,'2024-01-31 13:50:05','老人账号5','性别5','年龄5','提醒标题5','食物名称5','饮食目标5','2024-01-31 21:50:05','食用量5','2024-01-31 21:50:05'),(106,'2024-01-31 13:50:05','老人账号6','性别6','年龄6','提醒标题6','食物名称6','饮食目标6','2024-01-31 21:50:05','食用量6','2024-01-31 21:50:05');
/*!40000 ALTER TABLE `yinshitixing` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-02-08 15:30:36
