# ************************************************************
# Sequel Pro SQL dump
# Version 4541
#
# http://www.sequelpro.com/
# https://github.com/sequelpro/sequelpro
#
# Host: 61.135.155.235 (MySQL 5.7.34)
# Database: work_flow
# Generation Time: 2025-08-05 00:01:29 +0000
# ************************************************************


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


# Dump of table effi_count_device
# ------------------------------------------------------------

DROP TABLE IF EXISTS `effi_count_device`;

CREATE TABLE `effi_count_device` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` int(11) DEFAULT NULL COMMENT '员工ID',
  `user_name` varchar(50) DEFAULT NULL COMMENT '员工',
  `work_id` int(11) DEFAULT NULL COMMENT '工作ID',
  `work_name` varchar(50) DEFAULT NULL COMMENT '员工',
  `type_id` int(11) DEFAULT NULL COMMENT '工种ID',
  `type_name` varchar(50) DEFAULT NULL COMMENT '工种',
  `alarm_id` varchar(1000) DEFAULT NULL COMMENT '围栏记录（停留记录，警告记录）',
  `target_dffi` decimal(11,2) DEFAULT NULL COMMENT '目标时效',
  `work_effi` decimal(11,2) DEFAULT NULL COMMENT '工作时效',
  `work_diff` decimal(11,2) DEFAULT NULL COMMENT '工作时间差',
  `sum_route` decimal(11,2) DEFAULT NULL COMMENT '总行程（米）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='员工角度';



# Dump of table effi_count_space
# ------------------------------------------------------------

DROP TABLE IF EXISTS `effi_count_space`;

CREATE TABLE `effi_count_space` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `work_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `type_id` int(11) DEFAULT NULL,
  `space_id` int(11) DEFAULT NULL,
  `space_area` int(11) DEFAULT NULL COMMENT '工作面积',
  `charge_area` int(11) DEFAULT NULL COMMENT '负责面积',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='场地角度';



# Dump of table effi_count_type
# ------------------------------------------------------------

DROP TABLE IF EXISTS `effi_count_type`;

CREATE TABLE `effi_count_type` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='工种角度';



# Dump of table effi_count_work
# ------------------------------------------------------------

DROP TABLE IF EXISTS `effi_count_work`;

CREATE TABLE `effi_count_work` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='工作角度';



# Dump of table effi_space
# ------------------------------------------------------------

DROP TABLE IF EXISTS `effi_space`;

CREATE TABLE `effi_space` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `title` varchar(150) NOT NULL DEFAULT '' COMMENT '场地名称',
  `fence_id` int(11) DEFAULT NULL COMMENT '围栏ID',
  `remark` varchar(500) DEFAULT NULL COMMENT '场地说明',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='工作场地（工作空间，与围栏绑定）';



# Dump of table effi_tq_alarm
# ------------------------------------------------------------

DROP TABLE IF EXISTS `effi_tq_alarm`;

CREATE TABLE `effi_tq_alarm` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '序号',
  `imei` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备号',
  `device_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备名称',
  `alarm_addr` varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '告警地址',
  `alarm_msg` varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '告警消息',
  `alarm_type` varchar(11) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '告警类型',
  `latitude` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '经度',
  `longitude` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '纬度',
  `device_species` varchar(11) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备标识',
  `read_status` varchar(11) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '读取状态',
  `alarm_time` datetime DEFAULT NULL COMMENT '告警时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='告警信息';



# Dump of table effi_tq_devices
# ------------------------------------------------------------

DROP TABLE IF EXISTS `effi_tq_devices`;

CREATE TABLE `effi_tq_devices` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '序号',
  `imei` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'IMEI',
  `device_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备名称',
  `user_id` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '图强用户ID',
  `import_time` datetime DEFAULT NULL COMMENT '导入时间',
  `expiration_time` datetime DEFAULT NULL COMMENT '到期时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `activation_time` datetime DEFAULT NULL COMMENT '激活时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `imei` (`imei`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户列表（图强）';

LOCK TABLES `effi_tq_devices` WRITE;
/*!40000 ALTER TABLE `effi_tq_devices` DISABLE KEYS */;

INSERT INTO `effi_tq_devices` (`id`, `imei`, `device_name`, `user_id`, `import_time`, `expiration_time`, `create_time`, `activation_time`, `update_time`)
VALUES
	(1,'868755131225328','邱建红一 77905','3833081','2024-05-25 14:15:38','2034-07-07 14:39:15','2024-05-25 14:15:42','2024-07-09 14:39:15','2024-12-13 14:55:47'),
	(2,'868755131228918','王艳芬一 77906','3833081','2024-05-25 14:15:38','2034-07-07 14:45:26','2024-05-25 14:15:41','2024-07-09 14:45:26','2024-12-13 14:55:47'),
	(3,'868755131229130','李双卫一 77903','3833081','2024-05-25 14:15:38','2034-07-07 11:04:17','2024-05-25 14:15:41','2024-07-09 11:04:17','2024-12-13 14:55:47'),
	(4,'868755131229171','高连根—77902','3833081','2024-05-25 14:15:38','2034-07-07 09:12:21','2024-05-25 14:15:41','2024-07-09 09:12:21','2024-12-13 14:55:47'),
	(5,'868755131229221','员工一 77909','3833081','2024-05-25 14:15:38','2034-07-07 14:54:15','2024-05-25 14:15:41','2024-07-09 14:54:15','2024-12-13 14:55:47'),
	(6,'868755131229247','党胜利l一 77908','3833081','2024-05-25 14:15:38','2034-07-07 14:51:38','2024-05-25 14:15:41','2024-07-09 14:51:38','2024-12-13 14:55:47'),
	(7,'868755131232688','程贡献—77901','3833081','2024-05-25 14:15:38','2034-07-07 09:16:07','2024-05-25 14:15:41','2024-07-09 09:16:07','2024-12-13 14:55:47'),
	(8,'868755131233785','安定门一 77907','3833081','2024-05-25 14:15:38','2034-07-07 14:49:36','2024-05-25 14:15:41','2024-07-09 14:49:36','2024-12-13 14:55:47'),
	(9,'868755131233876','孙飞飞一 77904','3833081','2024-05-25 14:15:38','2034-07-07 14:34:42','2024-05-25 14:15:41','2024-07-09 14:34:42','2024-12-13 14:55:47');

/*!40000 ALTER TABLE `effi_tq_devices` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table effi_tq_fence
# ------------------------------------------------------------

DROP TABLE IF EXISTS `effi_tq_fence`;

CREATE TABLE `effi_tq_fence` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '序号',
  `fence_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '围栏名称',
  `fence_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '围栏ID',
  `fence_json` varchar(800) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '数据',
  `shape` enum('circle','polygon') COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '类型（circle=圆形,polygon=多边形）',
  `user_id` varchar(11) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户ID',
  `valid_flag` varchar(11) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '验证类型',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='围栏数据（图强）';

LOCK TABLES `effi_tq_fence` WRITE;
/*!40000 ALTER TABLE `effi_tq_fence` DISABLE KEYS */;

INSERT INTO `effi_tq_fence` (`id`, `fence_name`, `fence_id`, `fence_json`, `shape`, `user_id`, `valid_flag`, `create_time`)
VALUES
	(1,'广渠门外南街','2c655453c7fc4c04a7c5fda4837ccea0','[{\"lat\":39.89688854855499,\"lon\":116.45140995749634},{\"lat\":39.89698196098141,\"lon\":116.45242504272261},{\"lat\":39.896919686044725,\"lon\":116.45258224618685},{\"lat\":39.896850491603736,\"lon\":116.4527394496511},{\"lat\":39.89668442465803,\"lon\":116.452550805494},{\"lat\":39.89630039329249,\"lon\":116.4525687716042},{\"lat\":39.89613086524283,\"lon\":116.4526047038246},{\"lat\":39.89612048596074,\"lon\":116.4524699579981},{\"lat\":39.896137784763326,\"lon\":116.45207919510126},{\"lat\":39.89602015281895,\"lon\":116.45192199163702},{\"lat\":39.895982095381605,\"lon\":116.45150877110243},{\"lat\":39.89681589435683,\"lon\":116.45140546596878},{\"lat\":39.89687470966609,\"lon\":116.45138300833104},{\"lat\":39.89688854855499,\"lon\":116.45140995749634},{\"lat\":39.89688854855499,\"lon\":116.45140995749634}]','polygon','3618609','1','2024-07-15 09:32:34'),
	(2,'北里西区宝润园','2ec61368dd504dd1ab30e15ce4ee1eab','[{\"lat\":39.90624179777986,\"lon\":116.4340475085996},{\"lat\":39.90346050719157,\"lon\":116.434173271371},{\"lat\":39.903453588416355,\"lon\":116.43496378021979},{\"lat\":39.90622796079494,\"lon\":116.43487394966878},{\"lat\":39.90624179777986,\"lon\":116.4340475085996}]','polygon','3618609','1','2024-07-16 10:46:58'),
	(3,'本家润园C区','32f78166e9cd42d9b05a861eac0d493c','[{\"lat\":39.90115485586698,\"lon\":116.44205733950987},{\"lat\":39.90042489644192,\"lon\":116.44201242423438},{\"lat\":39.90040413918725,\"lon\":116.44366979790028},{\"lat\":39.90121712692426,\"lon\":116.44358895040439},{\"lat\":39.90115485586698,\"lon\":116.44205733950987}]','polygon','3618609','1','2024-07-16 09:54:12'),
	(4,'特钢小区-桶站-1','3f774426207d43b89c25cfec7656d667','[{\"lat\":39.92383829282936,\"lon\":116.19241374675946},{\"lat\":39.923841751179374,\"lon\":116.19245866203495},{\"lat\":39.92368612525359,\"lon\":116.1924631535625},{\"lat\":39.92368958361137,\"lon\":116.19241374675946},{\"lat\":39.92368958361137,\"lon\":116.19241374675946},{\"lat\":39.92383829282936,\"lon\":116.19241374675946},{\"lat\":39.92383829282936,\"lon\":116.19241374675946}]','polygon','3618609','1','2024-12-11 10:13:45'),
	(5,'忠实里南街','45437b84d5534bd6b8697d6e715af07d','[{\"lat\":39.903107510390086,\"lon\":116.45108710649616},{\"lat\":39.90308675395456,\"lon\":116.451927022148},{\"lat\":39.9015265437405,\"lon\":116.4520617679745},{\"lat\":39.9015403816825,\"lon\":116.45111405566146},{\"lat\":39.90294145872838,\"lon\":116.45097930983496},{\"lat\":39.9031040509846,\"lon\":116.45098380136253},{\"lat\":39.903107510390086,\"lon\":116.45108710649616}]','polygon','3618609','1','2024-07-16 15:21:38'),
	(6,'花市枣苑','4833d7d17c5e4ee7998a21aa18253003','[{\"lat\":39.903351744131314,\"lon\":116.43414668152789},{\"lat\":39.90340709439619,\"lon\":116.43728176775772},{\"lat\":39.90098547815923,\"lon\":116.43752431024542},{\"lat\":39.90081942131381,\"lon\":116.43582651283155},{\"lat\":39.90076406894187,\"lon\":116.4341736306932},{\"lat\":39.90076406894187,\"lon\":116.4341736306932},{\"lat\":39.903351744131314,\"lon\":116.43414668152789}]','polygon','3618609','1','2024-07-16 09:22:50'),
	(7,'东花市北里东区','566dc24dfbae4864992f1cc736e99e1f','[{\"lat\":39.90644208782735,\"lon\":116.4417614376749},{\"lat\":39.9035639428034,\"lon\":116.44203991238298},{\"lat\":39.90363313041147,\"lon\":116.4455702530372},{\"lat\":39.9043872707721,\"lon\":116.44517499861281},{\"lat\":39.904359596044365,\"lon\":116.44432160837833},{\"lat\":39.90483698351844,\"lon\":116.44425872699263},{\"lat\":39.90481622761103,\"lon\":116.44479771029862},{\"lat\":39.90478855305795,\"lon\":116.4451570325026},{\"lat\":39.90539739062277,\"lon\":116.4451570325026},{\"lat\":39.90585401521741,\"lon\":116.44362093008054},{\"lat\":39.906469761707164,\"lon\":116.44269567540528},{\"lat\":39.906511272505774,\"lon\":116.44174347156469},{\"lat\":39.906490517109646,\"lon\":116.4417344885096},{\"lat\":39.90644208782735,\"lon\":116.4417614376749}]','polygon','3618609','1','2024-07-16 09:44:31'),
	(8,'特钢小区-桶站-3','65d62b3ee55447d7a3fef3c83e258250','[{\"lat\":39.92291836546786,\"lon\":116.19242272981455},{\"lat\":39.92292182386473,\"lon\":116.19255747564105},{\"lat\":39.922883781489475,\"lon\":116.19255747564105},{\"lat\":39.922880323090666,\"lon\":116.19241374675946},{\"lat\":39.922883781489475,\"lon\":116.192418238287},{\"lat\":39.922880323090666,\"lon\":116.19240925523191},{\"lat\":39.92291836546786,\"lon\":116.19242272981455}]','polygon','3618609','1','2024-12-11 10:14:21'),
	(9,'金世纪嘉园','6f51eb3fc7c944a799a90d8b3eea35a1','[{\"lat\":39.90534619308143,\"lon\":116.45263695299255},{\"lat\":39.904886105760355,\"lon\":116.45276720729149},{\"lat\":39.9048964837042,\"lon\":116.45337805503827},{\"lat\":39.90537040811732,\"lon\":116.45333313976278},{\"lat\":39.90535311166399,\"lon\":116.45263695299255},{\"lat\":39.90534619308143,\"lon\":116.45263695299255}]','polygon','3618609','1','2024-07-16 09:55:11'),
	(10,'十万平小区','700ac1f29aa9461f880758f22427751a','[{\"lat\":39.91537968005329,\"lon\":116.18577113683536},{\"lat\":39.91340122866091,\"lon\":116.18577113683536},{\"lat\":39.913255955484225,\"lon\":116.19338876755998},{\"lat\":39.91507530666561,\"lon\":116.19342469978038},{\"lat\":39.91522057595254,\"lon\":116.19223893650721},{\"lat\":39.91533125710555,\"lon\":116.19118791906052},{\"lat\":39.91533125710555,\"lon\":116.19118791906052},{\"lat\":39.91537968005329,\"lon\":116.18577113683536}]','polygon','3618609','1','2024-07-31 12:57:07'),
	(11,'远洋德邑','73ed3c05692f43079bc06808fd99a52e','[{\"lat\":39.90155228259648,\"lon\":116.45208898663145},{\"lat\":39.90077735364215,\"lon\":116.4521563595447},{\"lat\":39.90078081316604,\"lon\":116.45288847853534},{\"lat\":39.90073237981554,\"lon\":116.45311754644038},{\"lat\":39.90060437722313,\"lon\":116.45320288546382},{\"lat\":39.90060437722313,\"lon\":116.45375534335247},{\"lat\":39.9015903369158,\"lon\":116.45371491960452},{\"lat\":39.90156612053325,\"lon\":116.45208000357636},{\"lat\":39.90155228259648,\"lon\":116.45208898663145}]','polygon','3618609','1','2024-07-16 09:55:48'),
	(12,'崇文门东大街6号楼','757c5242f51d4c7d9d33eaf4e47a5ec7','[{\"lat\":39.90645288049966,\"lon\":116.436235960483},{\"lat\":39.90622802984414,\"lon\":116.4362629096483},{\"lat\":39.90627300003475,\"lon\":116.43754299500003},{\"lat\":39.906259163056184,\"lon\":116.4383065546835},{\"lat\":39.906532442861135,\"lon\":116.43829308010085},{\"lat\":39.90645288049966,\"lon\":116.436235960483}]','polygon','3618609','1','2024-07-16 10:07:44'),
	(13,'特钢小区-桶站-2','7cf7db4c2ed94af5b1e7ef92af8e2008','[{\"lat\":39.923288412934404,\"lon\":116.1924990857829},{\"lat\":39.9232814961778,\"lon\":116.1925889163339},{\"lat\":39.92313970251256,\"lon\":116.1925709502237},{\"lat\":39.92313970251256,\"lon\":116.1924990857829},{\"lat\":39.92313970251256,\"lon\":116.1924990857829},{\"lat\":39.923288412934404,\"lon\":116.1924990857829}]','polygon','3618609','1','2024-12-11 10:14:01'),
	(14,'花市东三条','81490fc6681d4661853443af81000822','[{\"lat\":39.904823561357404,\"lon\":116.44430058802938},{\"lat\":39.904325417731776,\"lon\":116.44431406261204},{\"lat\":39.90436692984002,\"lon\":116.44514499520876},{\"lat\":39.90477859020778,\"lon\":116.44514050368122},{\"lat\":39.90477859020778,\"lon\":116.44514050368122},{\"lat\":39.904823561357404,\"lon\":116.44430058802938}]','polygon','3618609','1','2024-07-16 09:42:02'),
	(15,'富贵园一区','854a2f076ab7499abf9d02bae75d4b2a','[{\"lat\":39.90348058997474,\"lon\":116.43816579020996},{\"lat\":39.902259415604064,\"lon\":116.43824214617831},{\"lat\":39.90157790082243,\"lon\":116.43829155298135},{\"lat\":39.90138416948503,\"lon\":116.43830951909156},{\"lat\":39.90104859782631,\"lon\":116.4382690953436},{\"lat\":39.90103861626133,\"lon\":116.43835416487553},{\"lat\":39.901100887425095,\"lon\":116.44011484367509},{\"lat\":39.90202111019528,\"lon\":116.4400609453445},{\"lat\":39.90209721828769,\"lon\":116.44022264033629},{\"lat\":39.902028029116295,\"lon\":116.44161501387676},{\"lat\":39.90195192094641,\"lon\":116.44217196329295},{\"lat\":39.903584768439174,\"lon\":116.44202823441135},{\"lat\":39.90348058997474,\"lon\":116.43818375632016},{\"lat\":39.903487508747205,\"lon\":116.4381612986824},{\"lat\":39.90348058997474,\"lon\":116.43816579020996}]','polygon','3618609','1','2024-07-16 09:48:38'),
	(16,'崇文门东大街8号楼','8dc2e89dc12845198afdd38a66a764c2','[{\"lat\":39.90646325820426,\"lon\":116.43428214599881},{\"lat\":39.90622802984414,\"lon\":116.43433155280185},{\"lat\":39.906221111350625,\"lon\":116.4362629096483},{\"lat\":39.906456339734696,\"lon\":116.43623146895546},{\"lat\":39.90646325820426,\"lon\":116.43428214599881}]','polygon','3618609','1','2024-07-16 10:07:23'),
	(17,'京禧阁','8f69fbaed0b84b70b66ba5041a1c2cb5','[{\"lat\":39.906578865746354,\"lon\":116.45150616601657},{\"lat\":39.90571751233707,\"lon\":116.45159599656758},{\"lat\":39.90571751233707,\"lon\":116.45252125124286},{\"lat\":39.906599621115504,\"lon\":116.4524359122194},{\"lat\":39.906578865746354,\"lon\":116.45150616601657}]','polygon','3618609','1','2024-07-16 09:30:04'),
	(18,'中国强胡同7号院','9dd35061f6c04a189c2f99e4c5a4fe17','[{\"lat\":39.90209106052153,\"lon\":116.44019416405163},{\"lat\":39.90199419565309,\"lon\":116.44003696058738},{\"lat\":39.90122965024006,\"lon\":116.44009085891798},{\"lat\":39.90125732624212,\"lon\":116.44076009652291},{\"lat\":39.901658627005716,\"lon\":116.44076458805047},{\"lat\":39.9018039249739,\"lon\":116.4408678931841},{\"lat\":39.902077222691624,\"lon\":116.44084094401882},{\"lat\":39.90209106052153,\"lon\":116.44019416405163}]','polygon','3618609','1','2024-07-16 09:41:06'),
	(19,'丽水湾畔','a55c232fa30b438aaf978449e08c0d5e','[{\"lat\":39.90144644033226,\"lon\":116.44947545658059},{\"lat\":39.899675158412784,\"lon\":116.44961020240707},{\"lat\":39.899723592516494,\"lon\":116.44692426893225},{\"lat\":39.9014360618617,\"lon\":116.44775071000143},{\"lat\":39.90144644033226,\"lon\":116.44947545658059}]','polygon','3618609','1','2024-07-16 09:29:00'),
	(20,'123','aaa0410bdb0d4410a1e2d42d22c1eb8c','[{\"lat\":40.01248852957971,\"lon\":116.39038806420339},{\"lat\":40.0116043427026,\"lon\":116.51112032474443},{\"lat\":39.97003453728151,\"lon\":116.49732235211117},{\"lat\":39.98065052882151,\"lon\":116.37199076735905},{\"lat\":40.01248852957971,\"lon\":116.39038806420339}]','polygon','3618609','1','2024-12-30 10:11:14');

/*!40000 ALTER TABLE `effi_tq_fence` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table effi_type
# ------------------------------------------------------------

DROP TABLE IF EXISTS `effi_type`;

CREATE TABLE `effi_type` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `title` varchar(100) DEFAULT NULL COMMENT '工种名称',
  `job` varchar(500) DEFAULT NULL COMMENT '工种职责',
  `effic` decimal(11,2) DEFAULT NULL COMMENT '单位时效（米/小时）',
  `effic_remark` varchar(500) DEFAULT NULL COMMENT '时效说明',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='工种类型';



# Dump of table effi_work
# ------------------------------------------------------------

DROP TABLE IF EXISTS `effi_work`;

CREATE TABLE `effi_work` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `title` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工作标题',
  `type_id` int(11) DEFAULT NULL COMMENT '工种类型',
  `device_id` int(11) DEFAULT NULL COMMENT '工作人员',
  `space_id` int(11) DEFAULT NULL COMMENT '工作场地',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='工作内容（员工/工种/围栏）';



# Dump of table gen_table
# ------------------------------------------------------------

DROP TABLE IF EXISTS `gen_table`;

CREATE TABLE `gen_table` (
  `table_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `package_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='代码生成业务表';

LOCK TABLES `gen_table` WRITE;
/*!40000 ALTER TABLE `gen_table` DISABLE KEYS */;

INSERT INTO `gen_table` (`table_id`, `table_name`, `table_comment`, `sub_table_name`, `sub_table_fk_name`, `class_name`, `tpl_category`, `package_name`, `module_name`, `business_name`, `function_name`, `function_author`, `gen_type`, `gen_path`, `options`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,'wk_work','工作内容','wk_work_norm','work_id','WkWork','sub','com.ttjie.workflow','workflow','work','工作内容','ttjie','1','/Volumes/extend_data/project/TTJ/ttj_workflow/ttjie-workflow/src','{\"parentMenuId\":\"5\"}','admin','2024-12-13 10:35:20','','2024-12-20 17:57:58',NULL),
	(2,'wk_work_alarm','工作告警',NULL,NULL,'WkWorkAlarm','crud','com.ttjie.workflow','workflow','alarm','工作告警','ttjie','1','/Volumes/extend_data/project/TTJ/ttj_workflow/ttjie-workflow/src','{\"parentMenuId\":\"5\"}','admin','2024-12-13 10:35:20','','2024-12-20 18:23:38',NULL),
	(3,'wk_work_norm','工作指标',NULL,NULL,'WkWorkNorm','crud','com.ttjie.workflow','workflow','norm','工作指标','ttjie','1','/Volumes/extend_data/project/TTJ/ttj_workflow/ttjie-workflow/src','{\"parentMenuId\":\"5\"}','admin','2024-12-13 10:35:20','','2024-12-13 15:17:43',NULL),
	(4,'wk_work_task','工作任务',NULL,NULL,'WkWorkTask','crud','com.ttjie.workflow','workflow','task','工作任务','ttjie','1','/Volumes/extend_data/project/TTJ/ttj_workflow/ttjie-workflow/src','{\"parentMenuId\":\"5\"}','admin','2024-12-13 10:35:20','','2024-12-20 18:27:22',NULL),
	(5,'wk_work_task_norm','任务指标结果',NULL,NULL,'WkWorkTaskNorm','crud','com.ttjie.workflow','workflow','tast_norm','任务指标结果','ttjie','1','/Volumes/extend_data/project/TTJ/ttj_workflow/ttjie-workflow/src','{\"parentMenuId\":\"5\"}','admin','2024-12-13 10:35:21','','2024-12-20 18:25:48',NULL),
	(7,'sys_user','用户信息表',NULL,NULL,'SysUser','crud','com.ttjie.system','system','user','用户信息','ttjie','0','/',NULL,'admin','2024-12-13 12:31:35','',NULL,NULL),
	(8,'wk_alarm','告警信息',NULL,NULL,'WkAlarm','crud','com.ttjie.workflow','workflow','tq_alarm','告警信息','ttjie','1','/Volumes/extend_data/project/TTJ/ttj_workflow/ttjie-workflow/src','{\"parentMenuId\":\"5\"}','admin','2025-01-06 14:03:05','','2025-01-06 14:08:16',NULL),
	(9,'wk_devices','设备列表（图强）',NULL,NULL,'WkDevices','crud','com.ttjie.workflow','workflow','devices','设备列（图强）','ttjie','1','/Volumes/extend_data/project/TTJ/ttj_workflow/ttjie-workflow/src','{\"parentMenuId\":\"5\"}','admin','2025-01-06 14:03:06','','2025-01-06 14:08:26',NULL),
	(10,'wk_fence','围栏数据（图强）',NULL,NULL,'WkFence','crud','com.ttjie.workflow','workflow','fence','围栏数据（图强）','ttjie','1','/Volumes/extend_data/project/TTJ/ttj_workflow/ttjie-workflow/src','{\"parentMenuId\":5}','admin','2025-01-06 14:03:06','','2025-01-06 14:07:55',NULL);

/*!40000 ALTER TABLE `gen_table` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table gen_table_column
# ------------------------------------------------------------

DROP TABLE IF EXISTS `gen_table_column`;

CREATE TABLE `gen_table_column` (
  `column_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '字典类型',
  `relation_json` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '外表关联',
  `sort` int(11) DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='代码生成业务表字段';

LOCK TABLES `gen_table_column` WRITE;
/*!40000 ALTER TABLE `gen_table_column` DISABLE KEYS */;

INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `relation_json`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`)
VALUES
	(1,'1','id','ID','int(11) unsigned','Long','id','1','1',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,1,'admin','2024-12-13 10:35:20','','2024-12-20 18:20:09'),
	(2,'1','title','工作标题','varchar(100)','String','title','0','0','1','1','1','1','1','EQ','input','',NULL,2,'admin','2024-12-13 10:35:20','','2024-12-20 18:20:09'),
	(3,'1','desc_content','工作内容详细','varchar(800)','String','descContent','0','0',NULL,'1','1','1','1','EQ','editor','',NULL,3,'admin','2024-12-13 10:35:20','','2024-12-20 18:20:09'),
	(4,'1','type','工作类型（1=大件网格件,2=分拣桶站,3=绿化,4=保洁,5=垃圾分类）','enum(\'1\',\'2\',\'3\',\'4\',\'5\')','String','type','0','0','1','1','1','1','1','EQ','radio','',NULL,4,'admin','2024-12-13 10:35:20','','2024-12-20 18:20:09'),
	(5,'1','term','周期（1=一次性,2=工作日,3=自定义）','enum(\'1\',\'2\',\'3\')','String','term','0','0','1','1','1','1','1','EQ','input','',NULL,5,'admin','2024-12-13 10:35:20','','2024-12-20 18:20:09'),
	(6,'1','time','开始时间（如8:00～9:00）','varchar(300)','String','time','0','0','1','1','1','1','1','BETWEEN','timePicker','',NULL,6,'admin','2024-12-13 10:35:20','','2024-12-20 18:20:09'),
	(7,'1','time_range','有效时间（有效时间区间）','varchar(200)','String','timeRange','0','0','1','1','1','1','1','BETWEEN','datetime','',NULL,8,'admin','2024-12-13 10:35:20','','2024-12-20 18:20:09'),
	(8,'1','remark','备注','varchar(500)','String','remark','0','0',NULL,'1','1','1',NULL,'EQ','textarea','',NULL,10,'admin','2024-12-13 10:35:20','','2024-12-20 18:20:09'),
	(10,'1','del_flag','删除标志（0=代表存在,2=代表删除）','char(1)','String','delFlag','0','0',NULL,'0',NULL,NULL,NULL,'EQ','input','',NULL,11,'admin','2024-12-13 10:35:20','','2024-12-20 18:20:09'),
	(11,'1','create_by','创建者','varchar(64)','String','createBy','0','0',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,12,'admin','2024-12-13 10:35:20','','2024-12-20 18:20:09'),
	(12,'1','create_time','创建时间','datetime','Date','createTime','0','0',NULL,'1',NULL,NULL,NULL,'EQ','datetime','',NULL,13,'admin','2024-12-13 10:35:20','','2024-12-20 18:20:09'),
	(13,'1','update_by','更新者','varchar(64)','String','updateBy','0','0',NULL,'1','1',NULL,NULL,'EQ','input','',NULL,14,'admin','2024-12-13 10:35:20','','2024-12-20 18:20:10'),
	(14,'1','update_time','更新时间','datetime','Date','updateTime','0','0',NULL,'1','1',NULL,NULL,'EQ','datetime','',NULL,15,'admin','2024-12-13 10:35:20','','2024-12-20 18:20:10'),
	(15,'2','id','ID','int(11) unsigned','Long','id','1','1',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,1,'admin','2024-12-13 10:35:20','','2024-12-20 18:23:38'),
	(16,'2','work_id','工作ID','int(11)','Long','workId','0','0',NULL,'1','1','1','1','EQ','input','','{\"relationTable\":\"wk_work\",\"relationColumn\":\"title\",\"checkType\":\"1\",\"relationArr\":[{\"showColumn\":\"title\",\"aliasName\":\"workTitle\",\"showLabel\":\"工作标题\"}]}',2,'admin','2024-12-13 10:35:20','','2024-12-20 18:23:38'),
	(17,'2','work_task_id','任务ID','int(11)','Long','workTaskId','0','0',NULL,'1','1','1','1','EQ','input','','{\"relationTable\":\"wk_work_task\",\"relationColumn\":\"id\",\"checkType\":\"1\",\"relationArr\":[{\"showColumn\":\"title\",\"aliasName\":\"taskTitle\",\"showLabel\":\"任务标题\"}]}',3,'admin','2024-12-13 10:35:20','','2024-12-20 18:23:38'),
	(18,'2','content','告警内容','varchar(500)','String','content','0','0',NULL,'1','1','1','1','EQ','editor','',NULL,4,'admin','2024-12-13 10:35:20','','2024-12-20 18:23:38'),
	(20,'2','del_flag','删除标志（0=代表存在,2=代表删除）','char(1)','String','delFlag','0','0',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,5,'admin','2024-12-13 10:35:20','','2024-12-20 18:23:38'),
	(21,'2','create_by','创建者','varchar(64)','String','createBy','0','0',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,6,'admin','2024-12-13 10:35:20','','2024-12-20 18:23:38'),
	(22,'2','create_time','创建时间','datetime','Date','createTime','0','0',NULL,'1',NULL,NULL,NULL,'EQ','datetime','',NULL,7,'admin','2024-12-13 10:35:20','','2024-12-20 18:23:38'),
	(23,'2','update_by','更新者','varchar(64)','String','updateBy','0','0',NULL,'1','1',NULL,NULL,'EQ','input','',NULL,8,'admin','2024-12-13 10:35:20','','2024-12-20 18:23:38'),
	(24,'2','update_time','更新时间','datetime','Date','updateTime','0','0',NULL,'1','1',NULL,NULL,'EQ','datetime','',NULL,9,'admin','2024-12-13 10:35:20','','2024-12-20 18:23:38'),
	(25,'2','remark','备注','varchar(500)','String','remark','0','0',NULL,'1','1','1',NULL,'EQ','textarea','',NULL,10,'admin','2024-12-13 10:35:20','','2024-12-20 18:23:38'),
	(26,'3','id','ID','int(11) unsigned','Long','id','1','1',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,1,'admin','2024-12-13 10:35:20','','2024-12-20 16:32:59'),
	(27,'3','work_id','工作ID','int(11)','Long','workId','0','0',NULL,'1','1','1','1','EQ','input','','{\"relationTable\":\"wk_work\",\"relationColumn\":\"id\",\"checkType\":\"1\",\"relationArr\":[{\"showColumn\":\"title\",\"aliasName\":\"title\",\"showLabel\":\"工作标题\"}]}',2,'admin','2024-12-13 10:35:20','','2024-12-20 16:32:59'),
	(28,'3','type','指标类型（1=进出围栏,2=上传照片和定位）','enum(\'1\',\'2\')','String','type','0','0',NULL,'1','1','1','1','EQ','select','',NULL,3,'admin','2024-12-13 10:35:20','','2024-12-20 16:32:59'),
	(29,'3','type_obj','指标对象（围栏ID，或其他值）','varchar(100)','String','typeObj','0','0',NULL,'1','1','1','1','EQ','input','',NULL,4,'admin','2024-12-13 10:35:20','','2024-12-20 16:32:59'),
	(31,'3','del_flag','删除标志（0=代表存在,2=代表删除）','char(1)','String','delFlag','0','0',NULL,'0',NULL,NULL,NULL,'EQ','input','',NULL,5,'admin','2024-12-13 10:35:20','','2024-12-20 16:32:59'),
	(32,'3','create_by','创建者','varchar(64)','String','createBy','0','0',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,6,'admin','2024-12-13 10:35:20','','2024-12-20 16:32:59'),
	(33,'3','create_time','创建时间','datetime','Date','createTime','0','0',NULL,'1',NULL,NULL,NULL,'EQ','datetime','',NULL,7,'admin','2024-12-13 10:35:20','','2024-12-20 16:32:59'),
	(34,'3','update_by','更新者','varchar(64)','String','updateBy','0','0',NULL,'1','1',NULL,NULL,'EQ','input','',NULL,8,'admin','2024-12-13 10:35:20','','2024-12-20 16:32:59'),
	(35,'3','update_time','更新时间','datetime','Date','updateTime','0','0',NULL,'1','1',NULL,NULL,'EQ','datetime','',NULL,9,'admin','2024-12-13 10:35:20','','2024-12-20 16:32:59'),
	(36,'3','remark','备注','varchar(500)','String','remark','0','0',NULL,'1','1','1',NULL,'EQ','textarea','',NULL,10,'admin','2024-12-13 10:35:20','','2024-12-20 16:32:59'),
	(37,'4','id','ID','int(11) unsigned','Long','id','1','1',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,1,'admin','2024-12-13 10:35:20','','2024-12-20 18:27:22'),
	(38,'4','title','任务标题','int(11)','Long','title','0','0',NULL,'1','1','1','1','LIKE','input','',NULL,2,'admin','2024-12-13 10:35:20','','2024-12-20 18:27:22'),
	(39,'4','work_id','任务ID','int(11)','Long','workId','0','0',NULL,'1','1','1','1','EQ','input','','{\"relationTable\":\"wk_work\",\"relationColumn\":\"id\",\"checkType\":\"1\",\"relationArr\":[{\"showColumn\":\"title\",\"aliasName\":\"workTitle\",\"showLabel\":\"工作标题\"}]}',3,'admin','2024-12-13 10:35:20','','2024-12-20 18:27:22'),
	(40,'4','user_id','员工ID','int(11)','Long','userId','0','0',NULL,'1','1','1','1','EQ','input','','{\"relationTable\":\"sys_user\",\"relationColumn\":\"user_id\",\"checkType\":\"1\",\"relationArr\":[{\"showColumn\":\"nick_name\",\"aliasName\":\"nickName\",\"showLabel\":\"用户昵称\"}]}',4,'admin','2024-12-13 10:35:20','','2024-12-20 18:27:22'),
	(41,'4','score','评分','varchar(11)','String','score','0','0',NULL,'1','1','1','0','EQ','input','',NULL,5,'admin','2024-12-13 10:35:20','','2024-12-20 18:27:22'),
	(42,'4','state','任务状态（1=未开始,2=工作中,3=已完成,4=未完成）','enum(\'1\',\'2\',\'3\',\'4\')','String','state','0','0',NULL,'1','1','1','1','EQ','input','',NULL,6,'admin','2024-12-13 10:35:20','','2024-12-20 18:27:22'),
	(44,'4','del_flag','删除标志（0=代表存在,2=代表删除）','char(1)','String','delFlag','0','0',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,7,'admin','2024-12-13 10:35:21','','2024-12-20 18:27:22'),
	(45,'4','create_by','创建者','varchar(64)','String','createBy','0','0',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,8,'admin','2024-12-13 10:35:21','','2024-12-20 18:27:22'),
	(46,'4','create_time','创建时间','datetime','Date','createTime','0','0',NULL,'1',NULL,NULL,NULL,'EQ','datetime','',NULL,9,'admin','2024-12-13 10:35:21','','2024-12-20 18:27:22'),
	(47,'4','update_by','更新者','varchar(64)','String','updateBy','0','0',NULL,'1','1',NULL,NULL,'EQ','input','',NULL,10,'admin','2024-12-13 10:35:21','','2024-12-20 18:27:22'),
	(48,'4','update_time','更新时间','datetime','Date','updateTime','0','0',NULL,'1','1',NULL,NULL,'EQ','datetime','',NULL,11,'admin','2024-12-13 10:35:21','','2024-12-20 18:27:22'),
	(49,'4','remark','备注','varchar(500)','String','remark','0','0',NULL,'1','1','1',NULL,'EQ','textarea','',NULL,12,'admin','2024-12-13 10:35:21','','2024-12-20 18:27:22'),
	(50,'5','id','ID','int(11) unsigned','Long','id','1','1',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,1,'admin','2024-12-13 10:35:21','','2024-12-20 18:25:48'),
	(51,'5','work_task_id','任务ID','int(11)','Long','workTaskId','0','0',NULL,'1','1','1','1','EQ','input','','{\"relationTable\":\"wk_work_task\",\"relationColumn\":\"id\",\"checkType\":\"1\",\"relationArr\":[{\"showColumn\":\"title\",\"aliasName\":\"taskTitle\",\"showLabel\":\"任务标题\"}]}',2,'admin','2024-12-13 10:35:21','','2024-12-20 18:25:48'),
	(52,'5','type','指标类型（1=进出围栏,2=上传照片和定位）','enum(\'1\',\'2\')','String','type','0','0',NULL,'1','1','1','1','EQ','select','',NULL,3,'admin','2024-12-13 10:35:21','','2024-12-20 18:25:48'),
	(53,'5','type_obj','指标对象（围栏ID，或其他值）','varchar(200)','String','typeObj','0','0',NULL,'1','1','1','1','EQ','input','',NULL,4,'admin','2024-12-13 10:35:21','','2024-12-20 18:25:48'),
	(54,'5','type_value','指标结果','varchar(500)','String','typeValue','0','0',NULL,'1','1','1','1','EQ','textarea','',NULL,5,'admin','2024-12-13 10:35:21','','2024-12-20 18:25:48'),
	(56,'5','del_flag','删除标志（0=代表存在,2=代表删除）','char(1)','String','delFlag','0','0',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,6,'admin','2024-12-13 10:35:21','','2024-12-20 18:25:48'),
	(57,'5','create_by','创建者','varchar(64)','String','createBy','0','0',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,7,'admin','2024-12-13 10:35:21','','2024-12-20 18:25:48'),
	(58,'5','create_time','创建时间','datetime','Date','createTime','0','0',NULL,'1',NULL,NULL,NULL,'EQ','datetime','',NULL,8,'admin','2024-12-13 10:35:21','','2024-12-20 18:25:48'),
	(59,'5','update_by','更新者','varchar(64)','String','updateBy','0','0',NULL,'1','1',NULL,NULL,'EQ','input','',NULL,9,'admin','2024-12-13 10:35:21','','2024-12-20 18:25:48'),
	(60,'5','update_time','更新时间','datetime','Date','updateTime','0','0',NULL,'1','1',NULL,NULL,'EQ','datetime','',NULL,10,'admin','2024-12-13 10:35:21','','2024-12-20 18:25:48'),
	(61,'5','remark','备注','varchar(500)','String','remark','0','0',NULL,'1','1','1',NULL,'EQ','textarea','',NULL,11,'admin','2024-12-13 10:35:21','','2024-12-20 18:25:48'),
	(65,'1','user_ids','用户列表','varchar(500)','String','userIds','0','0',NULL,'1','1','1','1','EQ','textarea','','{\"relationTable\":\"sys_user\",\"relationColumn\":\"user_id\",\"checkType\":\"2\",\"relationArr\":[{\"showColumn\":\"nick_name\",\"aliasName\":\"nickName\",\"showLabel\":\"用户昵称\"}]}',9,'','2024-12-13 11:39:38','','2024-12-20 18:20:09'),
	(67,'7','user_id','用户ID','bigint(20)','Long','userId','1','1',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,1,'admin','2024-12-13 12:31:35','','2024-12-20 16:33:03'),
	(68,'7','dept_id','部门ID','bigint(20)','Long','deptId','0','0',NULL,'1','1','1','1','EQ','input','',NULL,2,'admin','2024-12-13 12:31:35','','2024-12-20 16:33:03'),
	(69,'7','user_name','用户账号','varchar(30)','String','userName','0','0','1','1','1','1','1','LIKE','input','',NULL,3,'admin','2024-12-13 12:31:35','','2024-12-20 16:33:03'),
	(70,'7','nick_name','用户昵称','varchar(30)','String','nickName','0','0','1','1','1','1','1','LIKE','input','',NULL,4,'admin','2024-12-13 12:31:35','','2024-12-20 16:33:03'),
	(71,'7','user_type','用户类型（00系统用户）','varchar(2)','String','userType','0','0',NULL,'1','1','1','1','EQ','select','',NULL,5,'admin','2024-12-13 12:31:35','','2024-12-20 16:33:03'),
	(72,'7','email','用户邮箱','varchar(50)','String','email','0','0',NULL,'1','1','1','1','EQ','input','',NULL,6,'admin','2024-12-13 12:31:35','','2024-12-20 16:33:03'),
	(73,'7','phonenumber','手机号码','varchar(11)','String','phonenumber','0','0',NULL,'1','1','1','1','EQ','input','',NULL,7,'admin','2024-12-13 12:31:35','','2024-12-20 16:33:03'),
	(74,'7','sex','用户性别（0男 1女 2未知）','char(1)','String','sex','0','0',NULL,'1','1','1','1','EQ','select','',NULL,8,'admin','2024-12-13 12:31:35','','2024-12-20 16:33:03'),
	(75,'7','avatar','头像地址','varchar(100)','String','avatar','0','0',NULL,'1','1','1','1','EQ','input','',NULL,9,'admin','2024-12-13 12:31:35','','2024-12-20 16:33:03'),
	(76,'7','password','密码','varchar(100)','String','password','0','0',NULL,'1','1','1','1','EQ','input','',NULL,10,'admin','2024-12-13 12:31:36','','2024-12-20 16:33:03'),
	(77,'7','status','帐号状态（0正常 1停用）','char(1)','String','status','0','0',NULL,'1','1','1','1','EQ','radio','',NULL,11,'admin','2024-12-13 12:31:36','','2024-12-20 16:33:03'),
	(78,'7','del_flag','删除标志（0代表存在 2代表删除）','char(1)','String','delFlag','0','0',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,12,'admin','2024-12-13 12:31:36','','2024-12-20 16:33:03'),
	(79,'7','login_ip','最后登录IP','varchar(128)','String','loginIp','0','0',NULL,'1','1','1','1','EQ','input','',NULL,13,'admin','2024-12-13 12:31:36','','2024-12-20 16:33:03'),
	(80,'7','login_date','最后登录时间','datetime','Date','loginDate','0','0',NULL,'1','1','1','1','EQ','datetime','',NULL,14,'admin','2024-12-13 12:31:36','','2024-12-20 16:33:03'),
	(81,'7','create_by','创建者','varchar(64)','String','createBy','0','0',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,15,'admin','2024-12-13 12:31:36','','2024-12-20 16:33:03'),
	(82,'7','create_time','创建时间','datetime','Date','createTime','0','0',NULL,'1',NULL,NULL,NULL,'EQ','datetime','',NULL,16,'admin','2024-12-13 12:31:36','','2024-12-20 16:33:03'),
	(83,'7','update_by','更新者','varchar(64)','String','updateBy','0','0',NULL,'1','1',NULL,NULL,'EQ','input','',NULL,17,'admin','2024-12-13 12:31:36','','2024-12-20 16:33:03'),
	(84,'7','update_time','更新时间','datetime','Date','updateTime','0','0',NULL,'1','1',NULL,NULL,'EQ','datetime','',NULL,18,'admin','2024-12-13 12:31:36','','2024-12-20 16:33:03'),
	(85,'7','remark','备注','varchar(500)','String','remark','0','0',NULL,'1','1','1',NULL,'EQ','textarea','',NULL,19,'admin','2024-12-13 12:31:36','','2024-12-20 16:33:03'),
	(86,'1','end_time','结束时间（如8:00～9:00）','varchar(300)','String','endTime','0','0','1','1','1','1','1','BETWEEN','timePicker','',NULL,7,'','2024-12-20 17:57:33','','2024-12-20 18:20:09'),
	(87,'8','id','序号','int(11) unsigned','Long','id','1','1',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,1,'admin','2025-01-06 14:03:05','','2025-01-06 14:08:16'),
	(88,'8','imei','设备号','varchar(30)','String','imei','0','0',NULL,'1','1','1','1','EQ','input','',NULL,2,'admin','2025-01-06 14:03:05','','2025-01-06 14:08:16'),
	(89,'8','device_name','设备名称','varchar(100)','String','deviceName','0','0',NULL,'1','1','1','1','LIKE','input','',NULL,3,'admin','2025-01-06 14:03:05','','2025-01-06 14:08:16'),
	(90,'8','alarm_addr','告警地址','varchar(300)','String','alarmAddr','0','0',NULL,'1','1','1','1','EQ','input','',NULL,4,'admin','2025-01-06 14:03:05','','2025-01-06 14:08:16'),
	(91,'8','alarm_msg','告警消息','varchar(300)','String','alarmMsg','0','0',NULL,'1','1','1','1','EQ','input','',NULL,5,'admin','2025-01-06 14:03:05','','2025-01-06 14:08:16'),
	(92,'8','alarm_type','告警类型','varchar(11)','String','alarmType','0','0',NULL,'1','1','1','1','EQ','select','',NULL,6,'admin','2025-01-06 14:03:05','','2025-01-06 14:08:16'),
	(93,'8','latitude','经度','varchar(20)','String','latitude','0','0',NULL,'1','1','1','1','EQ','input','',NULL,7,'admin','2025-01-06 14:03:05','','2025-01-06 14:08:17'),
	(94,'8','longitude','纬度','varchar(20)','String','longitude','0','0',NULL,'1','1','1','1','EQ','input','',NULL,8,'admin','2025-01-06 14:03:05','','2025-01-06 14:08:17'),
	(95,'8','device_species','设备标识','varchar(11)','String','deviceSpecies','0','0',NULL,'1','1','1','1','EQ','input','',NULL,9,'admin','2025-01-06 14:03:05','','2025-01-06 14:08:17'),
	(96,'8','read_status','读取状态','varchar(11)','String','readStatus','0','0',NULL,'1','1','1','1','EQ','radio','',NULL,10,'admin','2025-01-06 14:03:05','','2025-01-06 14:08:17'),
	(97,'8','alarm_time','告警时间','datetime','Date','alarmTime','0','0',NULL,'1','1','1','1','EQ','datetime','',NULL,11,'admin','2025-01-06 14:03:06','','2025-01-06 14:08:17'),
	(98,'8','create_time','创建时间','datetime','Date','createTime','0','0',NULL,'1',NULL,NULL,NULL,'EQ','datetime','',NULL,12,'admin','2025-01-06 14:03:06','','2025-01-06 14:08:17'),
	(99,'8','update_time','更新时间','datetime','Date','updateTime','0','0',NULL,'1','1',NULL,NULL,'EQ','datetime','',NULL,13,'admin','2025-01-06 14:03:06','','2025-01-06 14:08:17'),
	(100,'9','id','序号','int(11) unsigned','Long','id','1','1',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,1,'admin','2025-01-06 14:03:06','','2025-01-06 14:08:26'),
	(101,'9','imei','IMEI','varchar(60)','String','imei','0','0',NULL,'1','1','1','1','EQ','input','',NULL,2,'admin','2025-01-06 14:03:06','','2025-01-06 14:08:26'),
	(102,'9','device_name','设备名称','varchar(100)','String','deviceName','0','0',NULL,'1','1','1','1','LIKE','input','',NULL,3,'admin','2025-01-06 14:03:06','','2025-01-06 14:08:27'),
	(103,'9','user_id','图强用户ID','varchar(20)','String','userId','0','0',NULL,'1','1','1','1','EQ','input','',NULL,4,'admin','2025-01-06 14:03:06','','2025-01-06 14:08:27'),
	(104,'9','import_time','导入时间','datetime','Date','importTime','0','0',NULL,'1','1','1','1','EQ','datetime','',NULL,5,'admin','2025-01-06 14:03:06','','2025-01-06 14:08:27'),
	(105,'9','expiration_time','到期时间','datetime','Date','expirationTime','0','0',NULL,'1','1','1','1','EQ','datetime','',NULL,6,'admin','2025-01-06 14:03:06','','2025-01-06 14:08:27'),
	(106,'9','create_time','创建时间','datetime','Date','createTime','0','0',NULL,'1',NULL,NULL,NULL,'EQ','datetime','',NULL,7,'admin','2025-01-06 14:03:06','','2025-01-06 14:08:27'),
	(107,'9','activation_time','激活时间','datetime','Date','activationTime','0','0',NULL,'1','1','1','1','EQ','datetime','',NULL,8,'admin','2025-01-06 14:03:06','','2025-01-06 14:08:27'),
	(108,'9','update_time','更新时间','datetime','Date','updateTime','0','0',NULL,'1','1',NULL,NULL,'EQ','datetime','',NULL,9,'admin','2025-01-06 14:03:06','','2025-01-06 14:08:27'),
	(109,'10','id','序号','int(11) unsigned','Long','id','1','1',NULL,'1',NULL,NULL,NULL,'EQ','input','',NULL,1,'admin','2025-01-06 14:03:07','','2025-01-06 14:07:55'),
	(110,'10','fence_name','围栏名称','varchar(100)','String','fenceName','0','0',NULL,'1','1','1','1','LIKE','input','',NULL,2,'admin','2025-01-06 14:03:07','','2025-01-06 14:07:55'),
	(111,'10','fence_id','围栏ID','varchar(100)','String','fenceId','0','0',NULL,'1','1','1','1','EQ','input','',NULL,3,'admin','2025-01-06 14:03:07','','2025-01-06 14:07:55'),
	(112,'10','fence_json','数据','varchar(800)','String','fenceJson','0','0',NULL,'1','1','1','1','EQ','textarea','',NULL,4,'admin','2025-01-06 14:03:07','','2025-01-06 14:07:55'),
	(113,'10','shape','类型（circle=圆形,polygon=多边形）','enum(\'circle\',\'polygon\')','String','shape','0','0',NULL,'1','1','1','1','EQ',NULL,'',NULL,5,'admin','2025-01-06 14:03:07','','2025-01-06 14:07:55'),
	(114,'10','user_id','用户ID','varchar(11)','String','userId','0','0',NULL,'1','1','1','1','EQ','input','',NULL,6,'admin','2025-01-06 14:03:07','','2025-01-06 14:07:55'),
	(115,'10','valid_flag','验证类型','varchar(11)','String','validFlag','0','0',NULL,'1','1','1','1','EQ','input','',NULL,7,'admin','2025-01-06 14:03:07','','2025-01-06 14:07:55'),
	(116,'10','create_time','创建时间','datetime','Date','createTime','0','0',NULL,'1',NULL,NULL,NULL,'EQ','datetime','',NULL,8,'admin','2025-01-06 14:03:07','','2025-01-06 14:07:55');

/*!40000 ALTER TABLE `gen_table_column` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table qrtz_calendars
# ------------------------------------------------------------

DROP TABLE IF EXISTS `qrtz_calendars`;

CREATE TABLE `qrtz_calendars` (
  `sched_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`,`calendar_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='日历信息表';



# Dump of table qrtz_cron_triggers
# ------------------------------------------------------------

DROP TABLE IF EXISTS `qrtz_cron_triggers`;

CREATE TABLE `qrtz_cron_triggers` (
  `sched_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `cron_expression` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'cron表达式',
  `time_zone_id` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '时区',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Cron类型的触发器表';



# Dump of table qrtz_fired_triggers
# ------------------------------------------------------------

DROP TABLE IF EXISTS `qrtz_fired_triggers`;

CREATE TABLE `qrtz_fired_triggers` (
  `sched_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint(20) NOT NULL COMMENT '触发的时间',
  `sched_time` bigint(20) NOT NULL COMMENT '定时器制定的时间',
  `priority` int(11) NOT NULL COMMENT '优先级',
  `state` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '状态',
  `job_name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`,`entry_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='已触发的触发器表';



# Dump of table qrtz_job_details
# ------------------------------------------------------------

DROP TABLE IF EXISTS `qrtz_job_details`;

CREATE TABLE `qrtz_job_details` (
  `sched_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '任务组名',
  `description` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`,`job_name`,`job_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='任务详细信息表';



# Dump of table qrtz_locks
# ------------------------------------------------------------

DROP TABLE IF EXISTS `qrtz_locks`;

CREATE TABLE `qrtz_locks` (
  `sched_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`,`lock_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='存储的悲观锁信息表';



# Dump of table qrtz_paused_trigger_grps
# ------------------------------------------------------------

DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;

CREATE TABLE `qrtz_paused_trigger_grps` (
  `sched_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`,`trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='暂停的触发器表';



# Dump of table qrtz_scheduler_state
# ------------------------------------------------------------

DROP TABLE IF EXISTS `qrtz_scheduler_state`;

CREATE TABLE `qrtz_scheduler_state` (
  `sched_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint(20) NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint(20) NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`,`instance_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='调度器状态表';



# Dump of table qrtz_simple_triggers
# ------------------------------------------------------------

DROP TABLE IF EXISTS `qrtz_simple_triggers`;

CREATE TABLE `qrtz_simple_triggers` (
  `sched_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `repeat_count` bigint(20) NOT NULL COMMENT '重复的次数统计',
  `repeat_interval` bigint(20) NOT NULL COMMENT '重复的间隔时间',
  `times_triggered` bigint(20) NOT NULL COMMENT '已经触发的次数',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='简单触发器的信息表';



# Dump of table qrtz_simprop_triggers
# ------------------------------------------------------------

DROP TABLE IF EXISTS `qrtz_simprop_triggers`;

CREATE TABLE `qrtz_simprop_triggers` (
  `sched_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `str_prop_1` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
  `str_prop_2` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
  `str_prop_3` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
  `int_prop_1` int(11) DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
  `int_prop_2` int(11) DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
  `long_prop_1` bigint(20) DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
  `long_prop_2` bigint(20) DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
  `dec_prop_1` decimal(13,4) DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
  `dec_prop_2` decimal(13,4) DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
  `bool_prop_1` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
  `bool_prop_2` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='同步机制的行锁表';



# Dump of table qrtz_triggers
# ------------------------------------------------------------

DROP TABLE IF EXISTS `qrtz_triggers`;

CREATE TABLE `qrtz_triggers` (
  `sched_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '触发器的名字',
  `trigger_group` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '触发器所属组的名字',
  `job_name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
  `job_group` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
  `description` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '相关介绍',
  `next_fire_time` bigint(20) DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
  `prev_fire_time` bigint(20) DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
  `priority` int(11) DEFAULT NULL COMMENT '优先级',
  `trigger_state` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '触发器状态',
  `trigger_type` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '触发器的类型',
  `start_time` bigint(20) NOT NULL COMMENT '开始时间',
  `end_time` bigint(20) DEFAULT NULL COMMENT '结束时间',
  `calendar_name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '日程表名称',
  `misfire_instr` smallint(6) DEFAULT NULL COMMENT '补偿执行的策略',
  `job_data` blob COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  KEY `sched_name` (`sched_name`,`job_name`,`job_group`),
  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='触发器详细信息表';



# Dump of table sys_config
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_config`;

CREATE TABLE `sys_config` (
  `config_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) COLLATE utf8mb4_unicode_ci DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='参数配置表';

LOCK TABLES `sys_config` WRITE;
/*!40000 ALTER TABLE `sys_config` DISABLE KEYS */;

INSERT INTO `sys_config` (`config_id`, `config_name`, `config_key`, `config_value`, `config_type`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,'主框架页-默认皮肤样式名称','sys.index.skinName','skin-blue','Y','admin','2023-04-23 12:07:11','',NULL,'蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow'),
	(2,'用户管理-账号初始密码','sys.user.initPassword','123456','Y','admin','2023-04-23 12:07:11','',NULL,'初始化密码 123456'),
	(3,'主框架页-侧边栏主题','sys.index.sideTheme','theme-dark','Y','admin','2023-04-23 12:07:11','',NULL,'深色主题theme-dark，浅色主题theme-light'),
	(4,'账号自助-验证码开关','sys.account.captchaEnabled','true','Y','admin','2023-04-23 12:07:11','',NULL,'是否开启验证码功能（true开启，false关闭）'),
	(5,'账号自助-是否开启用户注册功能','sys.account.registerUser','false','Y','admin','2023-04-23 12:07:11','',NULL,'是否开启注册用户功能（true开启，false关闭）'),
	(6,'用户登录-黑名单列表','sys.login.blackIPList','','Y','admin','2023-04-23 12:07:11','',NULL,'设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');

/*!40000 ALTER TABLE `sys_config` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table sys_dept
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_dept`;

CREATE TABLE `sys_dept` (
  `dept_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint(20) DEFAULT '0' COMMENT '父部门id',
  `ancestors` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '部门名称',
  `order_num` int(11) DEFAULT '0' COMMENT '显示顺序',
  `leader` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮箱',
  `status` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='部门表';

LOCK TABLES `sys_dept` WRITE;
/*!40000 ALTER TABLE `sys_dept` DISABLE KEYS */;

INSERT INTO `sys_dept` (`dept_id`, `parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`)
VALUES
	(100,0,'0','天天洁科技',0,'天天洁','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
	(101,100,'0,100','深圳总公司',1,'天天洁','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
	(102,100,'0,100','长沙分公司',2,'天天洁','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
	(103,101,'0,100,101','研发部门',1,'天天洁','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
	(104,101,'0,100,101','市场部门',2,'天天洁','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
	(105,101,'0,100,101','测试部门',3,'天天洁','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
	(106,101,'0,100,101','财务部门',4,'天天洁','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
	(107,101,'0,100,101','运维部门',5,'天天洁','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
	(108,102,'0,100,102','市场部门',1,'天天洁','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
	(109,102,'0,100,102','财务部门',2,'天天洁','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
	(110,100,'0,100','天天洁',0,'1','13333333333','1333@11.com','0','0','admin','2025-02-13 11:21:41','',NULL),
	(111,110,'0,100,110','石景山街道',0,'刘锦涛','13333333333',NULL,'0','0','admin','2025-02-13 11:22:44','',NULL),
	(112,110,'0,100,110','崇外街道',1,'张三','15555555555',NULL,'0','0','admin','2025-08-01 09:30:04','',NULL);

/*!40000 ALTER TABLE `sys_dept` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table sys_dict_data
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_dict_data`;

CREATE TABLE `sys_dict_data` (
  `dict_code` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int(11) DEFAULT '0' COMMENT '字典排序',
  `dict_label` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) COLLATE utf8mb4_unicode_ci DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='字典数据表';

LOCK TABLES `sys_dict_data` WRITE;
/*!40000 ALTER TABLE `sys_dict_data` DISABLE KEYS */;

INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,1,'男','0','sys_user_sex','','','Y','0','admin','2023-04-23 12:07:11','',NULL,'性别男'),
	(2,2,'女','1','sys_user_sex','','','N','0','admin','2023-04-23 12:07:11','',NULL,'性别女'),
	(3,3,'未知','2','sys_user_sex','','','N','0','admin','2023-04-23 12:07:11','',NULL,'性别未知'),
	(4,1,'显示','0','sys_show_hide','','primary','Y','0','admin','2023-04-23 12:07:11','',NULL,'显示菜单'),
	(5,2,'隐藏','1','sys_show_hide','','danger','N','0','admin','2023-04-23 12:07:11','',NULL,'隐藏菜单'),
	(6,1,'正常','0','sys_normal_disable','','primary','Y','0','admin','2023-04-23 12:07:11','',NULL,'正常状态'),
	(7,2,'停用','1','sys_normal_disable','','danger','N','0','admin','2023-04-23 12:07:11','',NULL,'停用状态'),
	(8,1,'正常','0','sys_job_status','','primary','Y','0','admin','2023-04-23 12:07:11','',NULL,'正常状态'),
	(9,2,'暂停','1','sys_job_status','','danger','N','0','admin','2023-04-23 12:07:11','',NULL,'停用状态'),
	(10,1,'默认','DEFAULT','sys_job_group','','','Y','0','admin','2023-04-23 12:07:11','',NULL,'默认分组'),
	(11,2,'系统','SYSTEM','sys_job_group','','','N','0','admin','2023-04-23 12:07:11','',NULL,'系统分组'),
	(12,1,'是','Y','sys_yes_no','','primary','Y','0','admin','2023-04-23 12:07:11','',NULL,'系统默认是'),
	(13,2,'否','N','sys_yes_no','','danger','N','0','admin','2023-04-23 12:07:11','',NULL,'系统默认否'),
	(14,1,'通知','1','sys_notice_type','','warning','Y','0','admin','2023-04-23 12:07:11','',NULL,'通知'),
	(15,2,'公告','2','sys_notice_type','','success','N','0','admin','2023-04-23 12:07:11','',NULL,'公告'),
	(16,1,'正常','0','sys_notice_status','','primary','Y','0','admin','2023-04-23 12:07:11','',NULL,'正常状态'),
	(17,2,'关闭','1','sys_notice_status','','danger','N','0','admin','2023-04-23 12:07:11','',NULL,'关闭状态'),
	(18,99,'其他','0','sys_oper_type','','info','N','0','admin','2023-04-23 12:07:11','',NULL,'其他操作'),
	(19,1,'新增','1','sys_oper_type','','info','N','0','admin','2023-04-23 12:07:11','',NULL,'新增操作'),
	(20,2,'修改','2','sys_oper_type','','info','N','0','admin','2023-04-23 12:07:11','',NULL,'修改操作'),
	(21,3,'删除','3','sys_oper_type','','danger','N','0','admin','2023-04-23 12:07:11','',NULL,'删除操作'),
	(22,4,'授权','4','sys_oper_type','','primary','N','0','admin','2023-04-23 12:07:11','',NULL,'授权操作'),
	(23,5,'导出','5','sys_oper_type','','warning','N','0','admin','2023-04-23 12:07:11','',NULL,'导出操作'),
	(24,6,'导入','6','sys_oper_type','','warning','N','0','admin','2023-04-23 12:07:11','',NULL,'导入操作'),
	(25,7,'强退','7','sys_oper_type','','danger','N','0','admin','2023-04-23 12:07:11','',NULL,'强退操作'),
	(26,8,'生成代码','8','sys_oper_type','','warning','N','0','admin','2023-04-23 12:07:11','',NULL,'生成操作'),
	(27,9,'清空数据','9','sys_oper_type','','danger','N','0','admin','2023-04-23 12:07:11','',NULL,'清空操作'),
	(28,1,'成功','0','sys_common_status','','primary','N','0','admin','2023-04-23 12:07:11','',NULL,'正常状态'),
	(29,2,'失败','1','sys_common_status','','danger','N','0','admin','2023-04-23 12:07:11','',NULL,'停用状态');

/*!40000 ALTER TABLE `sys_dict_data` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table sys_dict_type
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_dict_type`;

CREATE TABLE `sys_dict_type` (
  `dict_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '字典类型',
  `status` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE KEY `dict_type` (`dict_type`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='字典类型表';

LOCK TABLES `sys_dict_type` WRITE;
/*!40000 ALTER TABLE `sys_dict_type` DISABLE KEYS */;

INSERT INTO `sys_dict_type` (`dict_id`, `dict_name`, `dict_type`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,'用户性别','sys_user_sex','0','admin','2023-04-23 12:07:11','',NULL,'用户性别列表'),
	(2,'菜单状态','sys_show_hide','0','admin','2023-04-23 12:07:11','',NULL,'菜单状态列表'),
	(3,'系统开关','sys_normal_disable','0','admin','2023-04-23 12:07:11','',NULL,'系统开关列表'),
	(4,'任务状态','sys_job_status','0','admin','2023-04-23 12:07:11','',NULL,'任务状态列表'),
	(5,'任务分组','sys_job_group','0','admin','2023-04-23 12:07:11','',NULL,'任务分组列表'),
	(6,'系统是否','sys_yes_no','0','admin','2023-04-23 12:07:11','',NULL,'系统是否列表'),
	(7,'通知类型','sys_notice_type','0','admin','2023-04-23 12:07:11','',NULL,'通知类型列表'),
	(8,'通知状态','sys_notice_status','0','admin','2023-04-23 12:07:11','',NULL,'通知状态列表'),
	(9,'操作类型','sys_oper_type','0','admin','2023-04-23 12:07:11','',NULL,'操作类型列表'),
	(10,'系统状态','sys_common_status','0','admin','2023-04-23 12:07:11','',NULL,'登录状态列表');

/*!40000 ALTER TABLE `sys_dict_type` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table sys_job
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_job`;

CREATE TABLE `sys_job` (
  `job_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`,`job_name`,`job_group`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='定时任务调度表';

LOCK TABLES `sys_job` WRITE;
/*!40000 ALTER TABLE `sys_job` DISABLE KEYS */;

INSERT INTO `sys_job` (`job_id`, `job_name`, `job_group`, `invoke_target`, `cron_expression`, `misfire_policy`, `concurrent`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,'系统默认（无参）','DEFAULT','ryTask.ryNoParams','0/10 * * * * ?','3','1','1','admin','2023-04-23 12:07:11','',NULL,''),
	(2,'系统默认（有参）','DEFAULT','ryTask.ryParams(\'ry\')','0/15 * * * * ?','3','1','1','admin','2023-04-23 12:07:11','',NULL,''),
	(3,'系统默认（多参）','DEFAULT','ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)','0/20 * * * * ?','3','1','1','admin','2023-04-23 12:07:11','',NULL,'');

/*!40000 ALTER TABLE `sys_job` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table sys_job_log
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_job_log`;

CREATE TABLE `sys_job_log` (
  `job_log_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '日志信息',
  `status` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '异常信息',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='定时任务调度日志表';



# Dump of table sys_logininfor
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_logininfor`;

CREATE TABLE `sys_logininfor` (
  `info_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '操作系统',
  `status` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '提示消息',
  `login_time` datetime DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  KEY `idx_sys_logininfor_s` (`status`) USING BTREE,
  KEY `idx_sys_logininfor_lt` (`login_time`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统访问记录';

LOCK TABLES `sys_logininfor` WRITE;
/*!40000 ALTER TABLE `sys_logininfor` DISABLE KEYS */;

INSERT INTO `sys_logininfor` (`info_id`, `user_name`, `ipaddr`, `login_location`, `browser`, `os`, `status`, `msg`, `login_time`)
VALUES
	(1,'admin','192.168.65.1','内网IP','Chrome 13','Mac OS X','1','用户不存在/密码错误','2024-12-13 10:34:26'),
	(2,'admin','192.168.65.1','内网IP','Chrome 13','Mac OS X','1','密码输入错误1次','2024-12-13 10:34:26'),
	(3,'admin','192.168.65.1','内网IP','Chrome 13','Mac OS X','0','登录成功','2024-12-13 10:34:35'),
	(4,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','登录成功','2024-12-13 11:35:38'),
	(5,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','1','验证码错误','2024-12-13 12:20:04'),
	(6,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','登录成功','2024-12-13 12:20:08'),
	(7,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','登录成功','2024-12-13 14:03:41'),
	(8,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','登录成功','2024-12-13 14:37:38'),
	(9,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','退出成功','2024-12-13 15:23:54'),
	(10,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','登录成功','2024-12-13 15:24:00'),
	(11,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','1','密码输入错误1次','2024-12-18 18:21:27'),
	(12,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','1','用户不存在/密码错误','2024-12-18 18:21:27'),
	(13,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','登录成功','2024-12-18 18:21:34'),
	(14,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','登录成功','2024-12-20 11:13:40'),
	(15,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','登录成功','2024-12-20 12:38:24'),
	(16,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','1','验证码已失效','2024-12-20 13:59:19'),
	(17,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','登录成功','2024-12-20 13:59:22'),
	(18,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','登录成功','2024-12-20 14:55:48'),
	(19,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','登录成功','2024-12-20 19:02:27'),
	(20,'admin','39.185.222.129','XX XX','Chrome 12','Mac OS X','0','登录成功','2025-01-02 22:41:19'),
	(21,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','登录成功','2025-01-06 14:02:53'),
	(22,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','退出成功','2025-01-06 14:22:29'),
	(23,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','登录成功','2025-01-06 14:22:35'),
	(24,'admin','127.0.0.1','内网IP','Chrome 13','Mac OS X','0','登录成功','2025-01-06 16:02:32'),
	(25,'admin','125.114.83.68','XX XX','Chrome 13','Mac OS X','0','登录成功','2025-01-10 14:48:50'),
	(26,'admin','125.114.83.68','XX XX','Chrome 13','Mac OS X','0','退出成功','2025-01-10 14:49:24'),
	(27,'admin','114.244.197.47','XX XX','Chrome 11','Mac OS X','0','登录成功','2025-01-20 16:45:05'),
	(28,'admin','114.244.197.47','XX XX','Chrome 11','Mac OS X','1','验证码错误','2025-01-21 14:09:54'),
	(29,'admin','114.244.197.47','XX XX','Chrome 11','Mac OS X','0','登录成功','2025-01-21 14:09:57'),
	(30,'admin','114.244.197.47','XX XX','Chrome 11','Mac OS X','0','登录成功','2025-01-21 16:08:02'),
	(31,'admin','114.244.197.47','XX XX','Chrome 11','Mac OS X','0','登录成功','2025-01-22 09:54:41'),
	(32,'admin','114.244.197.47','XX XX','Chrome 11','Mac OS X','1','验证码已失效','2025-01-22 13:41:29'),
	(33,'admin','114.244.197.47','XX XX','Chrome 11','Mac OS X','1','验证码错误','2025-01-22 13:41:35'),
	(34,'admin','114.244.197.47','XX XX','Chrome 11','Mac OS X','0','登录成功','2025-01-22 13:41:38'),
	(35,'admin','114.244.197.47','XX XX','Chrome 12','Windows 10','0','登录成功','2025-02-10 13:34:28'),
	(36,'admin','127.0.0.1','内网IP','Chrome 12','Windows 10','0','登录成功','2025-02-10 16:26:53'),
	(37,'admin','114.244.197.47','XX XX','Chrome 12','Windows 10','0','登录成功','2025-02-10 16:29:28'),
	(38,'admin','114.244.197.47','XX XX','Chrome 12','Windows 10','0','登录成功','2025-02-13 11:20:02'),
	(39,'admin','114.244.197.47','XX XX','Chrome 12','Windows 10','0','登录成功','2025-02-13 13:47:37'),
	(40,'admin','114.244.197.47','XX XX','Chrome 12','Windows 10','0','登录成功','2025-02-13 15:46:48'),
	(41,'admin','114.244.197.47','XX XX','Chrome 12','Windows 10','0','登录成功','2025-02-13 16:43:19'),
	(42,'admin','114.244.197.47','XX XX','Chrome 12','Windows 10','0','登录成功','2025-02-14 10:11:54'),
	(43,'admin','114.244.197.47','XX XX','Chrome 12','Windows 10','0','登录成功','2025-02-14 15:23:04'),
	(44,'admin','125.114.83.77','XX XX','Chrome 13','Mac OS X','0','登录成功','2025-03-05 15:39:14'),
	(45,'admin','192.238.136.60','XX XX','Robot/Spider','Unknown','1','密码输入错误1次','2025-05-21 21:01:16'),
	(46,'admin','192.238.136.60','XX XX','Robot/Spider','Unknown','1','用户不存在/密码错误','2025-05-21 21:01:16'),
	(47,'admin','192.238.136.60','XX XX','Robot/Spider','Unknown','0','登录成功','2025-05-21 21:01:22'),
	(48,'admin','192.238.136.60','XX XX','Robot/Spider','Unknown','1','密码输入错误1次','2025-05-31 14:42:37'),
	(49,'admin','192.238.136.60','XX XX','Robot/Spider','Unknown','1','用户不存在/密码错误','2025-05-31 14:42:37'),
	(50,'admin','192.238.136.60','XX XX','Robot/Spider','Unknown','0','登录成功','2025-05-31 14:42:44'),
	(51,'admin','183.131.51.68','XX XX','Chrome','Windows 10','1','验证码已失效','2025-06-02 17:17:53'),
	(52,'ry','183.131.51.68','XX XX','Chrome','Windows 10','1','验证码已失效','2025-06-02 17:17:54'),
	(53,'admin','183.131.51.68','XX XX','Chrome','Windows 10','1','验证码已失效','2025-06-02 17:17:55'),
	(54,'ry','183.131.51.68','XX XX','Chrome','Windows 10','1','验证码已失效','2025-06-02 17:17:55'),
	(55,'test','183.131.51.68','XX XX','Chrome','Windows 10','1','验证码已失效','2025-06-02 17:17:56'),
	(56,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-07-22 17:01:54'),
	(57,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-07-22 17:33:36'),
	(58,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-07-23 09:26:08'),
	(59,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-07-23 10:25:57'),
	(60,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-07-23 14:56:13'),
	(61,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','1','验证码已失效','2025-07-23 16:36:32'),
	(62,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-07-23 16:36:35'),
	(63,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-07-24 15:35:56'),
	(64,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','1','验证码已失效','2025-07-25 09:21:53'),
	(65,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','1','验证码错误','2025-07-25 09:21:56'),
	(66,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-07-25 09:22:00'),
	(67,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-07-25 11:01:32'),
	(68,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-07-25 13:49:54'),
	(69,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','1','验证码已失效','2025-07-25 15:23:10'),
	(70,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-07-25 15:23:14'),
	(71,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-07-28 16:24:59'),
	(72,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-07-29 10:48:38'),
	(73,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-07-31 15:36:32'),
	(74,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-08-01 09:12:32'),
	(75,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-08-01 10:02:15'),
	(76,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-08-01 13:37:50'),
	(77,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-08-01 15:29:53'),
	(78,'admin','114.244.194.171','XX XX','Chrome 12','Windows 10','0','登录成功','2025-08-04 09:14:34');

/*!40000 ALTER TABLE `sys_logininfor` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table sys_menu
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_menu`;

CREATE TABLE `sys_menu` (
  `menu_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint(20) DEFAULT '0' COMMENT '父菜单ID',
  `order_num` int(11) DEFAULT '0' COMMENT '显示顺序',
  `path` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '路由参数',
  `is_frame` int(11) DEFAULT '1' COMMENT '是否为外链（0是 1否）',
  `is_cache` int(11) DEFAULT '0' COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='菜单权限表';

LOCK TABLES `sys_menu` WRITE;
/*!40000 ALTER TABLE `sys_menu` DISABLE KEYS */;

INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,'系统管理',0,1,'system',NULL,'',1,0,'M','0','0','','system','admin','2023-04-23 12:07:11','',NULL,'系统管理目录'),
	(2,'系统监控',0,2,'monitor',NULL,'',1,0,'M','0','0','','monitor','admin','2023-04-23 12:07:11','',NULL,'系统监控目录'),
	(3,'系统工具',0,3,'tool',NULL,'',1,0,'M','0','0','','tool','admin','2023-04-23 12:07:11','',NULL,'系统工具目录'),
	(4,'天天洁官网',0,4,'http://ttjie.vip',NULL,'',0,0,'M','1','0','','guide','admin','2023-04-23 12:07:11','admin','2023-04-23 12:15:23','天天洁官网地址'),
	(5,'工作任务',0,5,'work',NULL,'',1,0,'M','0','0','','list','admin','2023-04-23 12:07:11','admin','2024-12-13 12:59:24','工作任务目录'),
	(100,'用户管理',1,1,'user','system/user/index','',1,0,'C','0','0','system:user:list','user','admin','2023-04-23 12:07:11','',NULL,'用户管理菜单'),
	(101,'角色管理',1,2,'role','system/role/index','',1,0,'C','0','0','system:role:list','peoples','admin','2023-04-23 12:07:11','',NULL,'角色管理菜单'),
	(102,'菜单管理',1,3,'menu','system/menu/index','',1,0,'C','0','0','system:menu:list','tree-table','admin','2023-04-23 12:07:11','',NULL,'菜单管理菜单'),
	(103,'部门管理',1,4,'dept','system/dept/index','',1,0,'C','0','0','system:dept:list','tree','admin','2023-04-23 12:07:11','',NULL,'部门管理菜单'),
	(104,'岗位管理',1,5,'post','system/post/index','',1,0,'C','0','0','system:post:list','post','admin','2023-04-23 12:07:11','',NULL,'岗位管理菜单'),
	(105,'字典管理',1,6,'dict','system/dict/index','',1,0,'C','0','0','system:dict:list','dict','admin','2023-04-23 12:07:11','',NULL,'字典管理菜单'),
	(106,'参数设置',1,7,'config','system/config/index','',1,0,'C','0','0','system:config:list','edit','admin','2023-04-23 12:07:11','',NULL,'参数设置菜单'),
	(107,'通知公告',1,8,'notice','system/notice/index','',1,0,'C','0','0','system:notice:list','message','admin','2023-04-23 12:07:11','',NULL,'通知公告菜单'),
	(108,'日志管理',1,9,'log','','',1,0,'M','0','0','','log','admin','2023-04-23 12:07:11','',NULL,'日志管理菜单'),
	(109,'在线用户',2,1,'online','monitor/online/index','',1,0,'C','0','0','monitor:online:list','online','admin','2023-04-23 12:07:11','',NULL,'在线用户菜单'),
	(110,'定时任务',2,2,'job','monitor/job/index','',1,0,'C','0','0','monitor:job:list','job','admin','2023-04-23 12:07:11','',NULL,'定时任务菜单'),
	(111,'数据监控',2,3,'druid','monitor/druid/index','',1,0,'C','0','0','monitor:druid:list','druid','admin','2023-04-23 12:07:11','',NULL,'数据监控菜单'),
	(112,'服务监控',2,4,'server','monitor/server/index','',1,0,'C','0','0','monitor:server:list','server','admin','2023-04-23 12:07:11','',NULL,'服务监控菜单'),
	(113,'缓存监控',2,5,'cache','monitor/cache/index','',1,0,'C','0','0','monitor:cache:list','redis','admin','2023-04-23 12:07:11','',NULL,'缓存监控菜单'),
	(114,'缓存列表',2,6,'cacheList','monitor/cache/list','',1,0,'C','0','0','monitor:cache:list','redis-list','admin','2023-04-23 12:07:11','',NULL,'缓存列表菜单'),
	(115,'表单构建',3,1,'build','tool/build/index','',1,0,'C','0','0','tool:build:list','build','admin','2023-04-23 12:07:11','',NULL,'表单构建菜单'),
	(116,'代码生成',3,2,'gen','tool/gen/index','',1,0,'C','0','0','tool:gen:list','code','admin','2023-04-23 12:07:11','',NULL,'代码生成菜单'),
	(117,'系统接口',3,3,'swagger','tool/swagger/index','',1,0,'C','0','0','tool:swagger:list','swagger','admin','2023-04-23 12:07:11','',NULL,'系统接口菜单'),
	(500,'操作日志',108,1,'operlog','monitor/operlog/index','',1,0,'C','0','0','monitor:operlog:list','form','admin','2023-04-23 12:07:11','',NULL,'操作日志菜单'),
	(501,'登录日志',108,2,'logininfor','monitor/logininfor/index','',1,0,'C','0','0','monitor:logininfor:list','logininfor','admin','2023-04-23 12:07:11','',NULL,'登录日志菜单'),
	(1000,'用户查询',100,1,'','','',1,0,'F','0','0','system:user:query','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1001,'用户新增',100,2,'','','',1,0,'F','0','0','system:user:add','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1002,'用户修改',100,3,'','','',1,0,'F','0','0','system:user:edit','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1003,'用户删除',100,4,'','','',1,0,'F','0','0','system:user:remove','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1004,'用户导出',100,5,'','','',1,0,'F','0','0','system:user:export','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1005,'用户导入',100,6,'','','',1,0,'F','0','0','system:user:import','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1006,'重置密码',100,7,'','','',1,0,'F','0','0','system:user:resetPwd','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1007,'角色查询',101,1,'','','',1,0,'F','0','0','system:role:query','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1008,'角色新增',101,2,'','','',1,0,'F','0','0','system:role:add','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1009,'角色修改',101,3,'','','',1,0,'F','0','0','system:role:edit','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1010,'角色删除',101,4,'','','',1,0,'F','0','0','system:role:remove','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1011,'角色导出',101,5,'','','',1,0,'F','0','0','system:role:export','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1012,'菜单查询',102,1,'','','',1,0,'F','0','0','system:menu:query','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1013,'菜单新增',102,2,'','','',1,0,'F','0','0','system:menu:add','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1014,'菜单修改',102,3,'','','',1,0,'F','0','0','system:menu:edit','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1015,'菜单删除',102,4,'','','',1,0,'F','0','0','system:menu:remove','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1016,'部门查询',103,1,'','','',1,0,'F','0','0','system:dept:query','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1017,'部门新增',103,2,'','','',1,0,'F','0','0','system:dept:add','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1018,'部门修改',103,3,'','','',1,0,'F','0','0','system:dept:edit','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1019,'部门删除',103,4,'','','',1,0,'F','0','0','system:dept:remove','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1020,'岗位查询',104,1,'','','',1,0,'F','0','0','system:post:query','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1021,'岗位新增',104,2,'','','',1,0,'F','0','0','system:post:add','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1022,'岗位修改',104,3,'','','',1,0,'F','0','0','system:post:edit','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1023,'岗位删除',104,4,'','','',1,0,'F','0','0','system:post:remove','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1024,'岗位导出',104,5,'','','',1,0,'F','0','0','system:post:export','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1025,'字典查询',105,1,'#','','',1,0,'F','0','0','system:dict:query','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1026,'字典新增',105,2,'#','','',1,0,'F','0','0','system:dict:add','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1027,'字典修改',105,3,'#','','',1,0,'F','0','0','system:dict:edit','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1028,'字典删除',105,4,'#','','',1,0,'F','0','0','system:dict:remove','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1029,'字典导出',105,5,'#','','',1,0,'F','0','0','system:dict:export','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1030,'参数查询',106,1,'#','','',1,0,'F','0','0','system:config:query','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1031,'参数新增',106,2,'#','','',1,0,'F','0','0','system:config:add','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1032,'参数修改',106,3,'#','','',1,0,'F','0','0','system:config:edit','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1033,'参数删除',106,4,'#','','',1,0,'F','0','0','system:config:remove','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1034,'参数导出',106,5,'#','','',1,0,'F','0','0','system:config:export','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1035,'公告查询',107,1,'#','','',1,0,'F','0','0','system:notice:query','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1036,'公告新增',107,2,'#','','',1,0,'F','0','0','system:notice:add','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1037,'公告修改',107,3,'#','','',1,0,'F','0','0','system:notice:edit','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1038,'公告删除',107,4,'#','','',1,0,'F','0','0','system:notice:remove','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1039,'操作查询',500,1,'#','','',1,0,'F','0','0','monitor:operlog:query','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1040,'操作删除',500,2,'#','','',1,0,'F','0','0','monitor:operlog:remove','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1041,'日志导出',500,3,'#','','',1,0,'F','0','0','monitor:operlog:export','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1042,'登录查询',501,1,'#','','',1,0,'F','0','0','monitor:logininfor:query','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1043,'登录删除',501,2,'#','','',1,0,'F','0','0','monitor:logininfor:remove','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1044,'日志导出',501,3,'#','','',1,0,'F','0','0','monitor:logininfor:export','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1045,'账户解锁',501,4,'#','','',1,0,'F','0','0','monitor:logininfor:unlock','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1046,'在线查询',109,1,'#','','',1,0,'F','0','0','monitor:online:query','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1047,'批量强退',109,2,'#','','',1,0,'F','0','0','monitor:online:batchLogout','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1048,'单条强退',109,3,'#','','',1,0,'F','0','0','monitor:online:forceLogout','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1049,'任务查询',110,1,'#','','',1,0,'F','0','0','monitor:job:query','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1050,'任务新增',110,2,'#','','',1,0,'F','0','0','monitor:job:add','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1051,'任务修改',110,3,'#','','',1,0,'F','0','0','monitor:job:edit','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1052,'任务删除',110,4,'#','','',1,0,'F','0','0','monitor:job:remove','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1053,'状态修改',110,5,'#','','',1,0,'F','0','0','monitor:job:changeStatus','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1054,'任务导出',110,6,'#','','',1,0,'F','0','0','monitor:job:export','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1055,'生成查询',116,1,'#','','',1,0,'F','0','0','tool:gen:query','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1056,'生成修改',116,2,'#','','',1,0,'F','0','0','tool:gen:edit','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1057,'生成删除',116,3,'#','','',1,0,'F','0','0','tool:gen:remove','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1058,'导入代码',116,4,'#','','',1,0,'F','0','0','tool:gen:import','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1059,'预览代码',116,5,'#','','',1,0,'F','0','0','tool:gen:preview','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1060,'生成代码',116,6,'#','','',1,0,'F','0','0','tool:gen:code','#','admin','2023-04-23 12:07:11','',NULL,''),
	(1061,'工作内容',5,1,'work','workflow/work/index',NULL,1,0,'C','0','0','workflow:work:list','#','admin','2024-12-13 12:58:35','',NULL,'工作内容菜单'),
	(1062,'工作内容查询',1061,1,'#','',NULL,1,0,'F','0','0','workflow:work:query','#','admin','2024-12-13 12:58:35','',NULL,''),
	(1063,'工作内容新增',1061,2,'#','',NULL,1,0,'F','0','0','workflow:work:add','#','admin','2024-12-13 12:58:35','',NULL,''),
	(1064,'工作内容修改',1061,3,'#','',NULL,1,0,'F','0','0','workflow:work:edit','#','admin','2024-12-13 12:58:35','',NULL,''),
	(1065,'工作内容删除',1061,4,'#','',NULL,1,0,'F','0','0','workflow:work:remove','#','admin','2024-12-13 12:58:35','',NULL,''),
	(1066,'工作内容导出',1061,5,'#','',NULL,1,0,'F','0','0','workflow:work:export','#','admin','2024-12-13 12:58:35','',NULL,''),
	(1067,'工作指标',5,1,'norm','workflow/norm/index',NULL,1,0,'C','0','0','workflow:norm:list','#','admin','2024-12-13 15:05:18','',NULL,'工作指标菜单'),
	(1068,'工作指标查询',1067,1,'#','',NULL,1,0,'F','0','0','workflow:norm:query','#','admin','2024-12-13 15:05:18','',NULL,''),
	(1069,'工作指标新增',1067,2,'#','',NULL,1,0,'F','0','0','workflow:norm:add','#','admin','2024-12-13 15:05:18','',NULL,''),
	(1070,'工作指标修改',1067,3,'#','',NULL,1,0,'F','0','0','workflow:norm:edit','#','admin','2024-12-13 15:05:18','',NULL,''),
	(1071,'工作指标删除',1067,4,'#','',NULL,1,0,'F','0','0','workflow:norm:remove','#','admin','2024-12-13 15:05:18','',NULL,''),
	(1072,'工作指标导出',1067,5,'#','',NULL,1,0,'F','0','0','workflow:norm:export','#','admin','2024-12-13 15:05:18','',NULL,''),
	(1073,'工作告警',5,1,'alarm','workflow/alarm/index',NULL,1,0,'C','0','0','workflow:alarm:list','#','admin','2024-12-13 15:19:18','',NULL,'工作告警菜单'),
	(1074,'工作告警查询',1073,1,'#','',NULL,1,0,'F','0','0','workflow:alarm:query','#','admin','2024-12-13 15:19:18','',NULL,''),
	(1075,'工作告警新增',1073,2,'#','',NULL,1,0,'F','0','0','workflow:alarm:add','#','admin','2024-12-13 15:19:18','',NULL,''),
	(1076,'工作告警修改',1073,3,'#','',NULL,1,0,'F','0','0','workflow:alarm:edit','#','admin','2024-12-13 15:19:18','',NULL,''),
	(1077,'工作告警删除',1073,4,'#','',NULL,1,0,'F','0','0','workflow:alarm:remove','#','admin','2024-12-13 15:19:18','',NULL,''),
	(1078,'工作告警导出',1073,5,'#','',NULL,1,0,'F','0','0','workflow:alarm:export','#','admin','2024-12-13 15:19:18','',NULL,''),
	(1079,'工作任务',5,1,'task','workflow/task/index',NULL,1,0,'C','0','0','workflow:task:list','#','admin','2024-12-13 15:19:31','',NULL,'工作任务菜单'),
	(1080,'工作任务查询',1079,1,'#','',NULL,1,0,'F','0','0','workflow:task:query','#','admin','2024-12-13 15:19:31','',NULL,''),
	(1081,'工作任务新增',1079,2,'#','',NULL,1,0,'F','0','0','workflow:task:add','#','admin','2024-12-13 15:19:31','',NULL,''),
	(1082,'工作任务修改',1079,3,'#','',NULL,1,0,'F','0','0','workflow:task:edit','#','admin','2024-12-13 15:19:31','',NULL,''),
	(1083,'工作任务删除',1079,4,'#','',NULL,1,0,'F','0','0','workflow:task:remove','#','admin','2024-12-13 15:19:31','',NULL,''),
	(1084,'工作任务导出',1079,5,'#','',NULL,1,0,'F','0','0','workflow:task:export','#','admin','2024-12-13 15:19:31','',NULL,''),
	(1091,'任务指标结果',5,1,'tast_norm','workflow/tast_norm/index',NULL,1,0,'C','0','0','workflow:tast_norm:list','#','admin','2024-12-13 15:33:26','',NULL,'任务指标结果菜单'),
	(1092,'任务指标结果查询',1091,1,'#','',NULL,1,0,'F','0','0','workflow:tast_norm:query','#','admin','2024-12-13 15:33:26','',NULL,''),
	(1093,'任务指标结果新增',1091,2,'#','',NULL,1,0,'F','0','0','workflow:tast_norm:add','#','admin','2024-12-13 15:33:26','',NULL,''),
	(1094,'任务指标结果修改',1091,3,'#','',NULL,1,0,'F','0','0','workflow:tast_norm:edit','#','admin','2024-12-13 15:33:26','',NULL,''),
	(1095,'任务指标结果删除',1091,4,'#','',NULL,1,0,'F','0','0','workflow:tast_norm:remove','#','admin','2024-12-13 15:33:26','',NULL,''),
	(1096,'任务指标结果导出',1091,5,'#','',NULL,1,0,'F','0','0','workflow:tast_norm:export','#','admin','2024-12-13 15:33:26','',NULL,''),
	(1097,'告警信息',5,1,'tq_alarm','workflow/tq_alarm/index',NULL,1,0,'C','0','0','workflow:tq_alarm:list','#','admin','2025-01-06 14:08:58','',NULL,'告警信息菜单'),
	(1098,'告警信息查询',1097,1,'#','',NULL,1,0,'F','0','0','workflow:tq_alarm:query','#','admin','2025-01-06 14:08:58','',NULL,''),
	(1099,'告警信息新增',1097,2,'#','',NULL,1,0,'F','0','0','workflow:tq_alarm:add','#','admin','2025-01-06 14:08:58','',NULL,''),
	(1100,'告警信息修改',1097,3,'#','',NULL,1,0,'F','0','0','workflow:tq_alarm:edit','#','admin','2025-01-06 14:08:58','',NULL,''),
	(1101,'告警信息删除',1097,4,'#','',NULL,1,0,'F','0','0','workflow:tq_alarm:remove','#','admin','2025-01-06 14:08:58','',NULL,''),
	(1102,'告警信息导出',1097,5,'#','',NULL,1,0,'F','0','0','workflow:tq_alarm:export','#','admin','2025-01-06 14:08:58','',NULL,''),
	(1103,'设备列（图强）',5,1,'devices','workflow/devices/index',NULL,1,0,'C','0','0','workflow:devices:list','#','admin','2025-01-06 14:09:09','',NULL,'设备列（图强）菜单'),
	(1104,'设备列（图强）查询',1103,1,'#','',NULL,1,0,'F','0','0','workflow:devices:query','#','admin','2025-01-06 14:09:09','',NULL,''),
	(1105,'设备列（图强）新增',1103,2,'#','',NULL,1,0,'F','0','0','workflow:devices:add','#','admin','2025-01-06 14:09:09','',NULL,''),
	(1106,'设备列（图强）修改',1103,3,'#','',NULL,1,0,'F','0','0','workflow:devices:edit','#','admin','2025-01-06 14:09:10','',NULL,''),
	(1107,'设备列（图强）删除',1103,4,'#','',NULL,1,0,'F','0','0','workflow:devices:remove','#','admin','2025-01-06 14:09:10','',NULL,''),
	(1108,'设备列（图强）导出',1103,5,'#','',NULL,1,0,'F','0','0','workflow:devices:export','#','admin','2025-01-06 14:09:10','',NULL,''),
	(1109,'围栏数据（图强）',5,1,'fence','workflow/fence/index',NULL,1,0,'C','0','0','workflow:fence:list','#','admin','2025-01-06 14:09:20','',NULL,'围栏数据（图强）菜单'),
	(1110,'围栏数据（图强）查询',1109,1,'#','',NULL,1,0,'F','0','0','workflow:fence:query','#','admin','2025-01-06 14:09:20','',NULL,''),
	(1111,'围栏数据（图强）新增',1109,2,'#','',NULL,1,0,'F','0','0','workflow:fence:add','#','admin','2025-01-06 14:09:20','',NULL,''),
	(1112,'围栏数据（图强）修改',1109,3,'#','',NULL,1,0,'F','0','0','workflow:fence:edit','#','admin','2025-01-06 14:09:20','',NULL,''),
	(1113,'围栏数据（图强）删除',1109,4,'#','',NULL,1,0,'F','0','0','workflow:fence:remove','#','admin','2025-01-06 14:09:20','',NULL,''),
	(1114,'围栏数据（图强）导出',1109,5,'#','',NULL,1,0,'F','0','0','workflow:fence:export','#','admin','2025-01-06 14:09:20','',NULL,'');

/*!40000 ALTER TABLE `sys_menu` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table sys_notice
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_notice`;

CREATE TABLE `sys_notice` (
  `notice_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longtext COLLATE utf8mb4_unicode_ci COMMENT '公告内容',
  `status` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='通知公告表';

LOCK TABLES `sys_notice` WRITE;
/*!40000 ALTER TABLE `sys_notice` DISABLE KEYS */;

INSERT INTO `sys_notice` (`notice_id`, `notice_title`, `notice_type`, `notice_content`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,'温馨提醒：2018-07-01 天天洁新版本发布啦','2','新版本内容','0','admin','2023-04-23 12:07:11','',NULL,'管理员'),
	(2,'维护通知：2018-07-01 天天洁系统凌晨维护','1','维护内容','0','admin','2023-04-23 12:07:11','',NULL,'管理员');

/*!40000 ALTER TABLE `sys_notice` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table sys_oper_log
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_oper_log`;

CREATE TABLE `sys_oper_log` (
  `oper_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '模块标题',
  `business_type` int(11) DEFAULT '0' COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '请求方式',
  `operator_type` int(11) DEFAULT '0' COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '返回参数',
  `status` int(11) DEFAULT '0' COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint(20) DEFAULT '0' COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  KEY `idx_sys_oper_log_bt` (`business_type`) USING BTREE,
  KEY `idx_sys_oper_log_s` (`status`) USING BTREE,
  KEY `idx_sys_oper_log_ot` (`oper_time`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='操作日志记录';

LOCK TABLES `sys_oper_log` WRITE;
/*!40000 ALTER TABLE `sys_oper_log` DISABLE KEYS */;

INSERT INTO `sys_oper_log` (`oper_id`, `title`, `business_type`, `method`, `request_method`, `operator_type`, `oper_name`, `dept_name`, `oper_url`, `oper_ip`, `oper_location`, `oper_param`, `json_result`, `status`, `error_msg`, `oper_time`, `cost_time`)
VALUES
	(1,'代码生成',6,'com.ttjie.generator.controller.GenController.importTableSave()','POST',1,'admin',NULL,'/tool/gen/importTable','192.168.65.1','内网IP','{\"tables\":\"wk_work_alarm,wk_work,wk_work_users,wk_work_task_norm,wk_work_task,wk_work_norm\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 10:35:21',838),
	(2,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','192.168.65.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 10:35:45',224),
	(3,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','192.168.65.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 10:35:44\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 10:35:44\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 10:35:44\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQue','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 10:38:19',118),
	(4,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','192.168.65.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 10:38:32',115),
	(5,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 10:38:31\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 10:38:32\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 10:38:32\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQu','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 10:50:41',87),
	(6,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 10:50:45',110),
	(7,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 10:50:45\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 10:50:45\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 10:50:45\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"0\",\"isPk\":\"0\",\"isQuer','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 10:54:06',59),
	(8,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 10:54:10',76),
	(9,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 10:54:10\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 10:54:10\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"0\",\"isPk\":\"0\",\"isQuery\":\"0\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 10:54:10\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQu','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 10:54:28',50),
	(10,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 10:54:28\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 10:54:28\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"0\",\"isPk\":\"0\",\"isQuery\":\"0\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 10:54:28\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQu','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 10:54:49',40),
	(11,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 10:54:53',62),
	(12,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 11:39:38',104),
	(13,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 11:39:38\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 11:39:38\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 11:39:38\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQue','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 11:39:43',79),
	(14,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 11:39:46',64),
	(15,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 11:39:46\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 11:39:46\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 11:39:46\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQue','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 11:42:23',151),
	(16,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 11:42:28',81),
	(17,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 11:42:28\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"0\",\"isPk\":\"0\",\"isQuery\":\"0\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 11:42:28\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 11:42:28\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQu','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 11:42:49',102),
	(18,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 11:42:49\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"0\",\"isPk\":\"0\",\"isQuery\":\"0\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 11:42:49\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 11:42:49\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQ','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 11:43:07',106),
	(19,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 11:43:19',69),
	(20,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 11:43:19\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 11:43:19\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 11:43:19\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuer','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:20:20',96),
	(21,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:20:27',90),
	(22,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:20:26\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:20:26\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:20:26\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuer','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:24:27',107),
	(23,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:24:36',90),
	(24,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:24:36\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:24:36\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:24:36\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":false,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"0\",\"isQue','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:30:02',96),
	(25,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:30:05',92),
	(26,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:30:05\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:30:05\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:30:05\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":false,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"0\",\"isQue','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:30:49',59),
	(27,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:30:52',71),
	(28,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:30:52\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:30:52\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:30:52\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":false,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"0\",\"isQue','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:31:27',51),
	(29,'代码生成',6,'com.ttjie.generator.controller.GenController.importTableSave()','POST',1,'admin',NULL,'/tool/gen/importTable','127.0.0.1','内网IP','{\"tables\":\"sys_user\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:31:36',77),
	(30,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:31:27\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:31:27\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:31:27\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":false,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"0\",\"isQue','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:32:09',77),
	(31,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:32:14',56),
	(32,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:32:14\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:32:14\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:32:14\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":false,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"0\",\"isQue','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:33:32',43),
	(33,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:33:37',145),
	(34,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:38:54',199),
	(35,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:38:56',172),
	(36,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:38:54\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:38:54\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:38:54\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":false,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"0\",\"isList\":\"1\",\"isPk\":\"0\",\"isQue','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:58:27',132),
	(37,'菜单管理',2,'com.ttjie.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"children\":[],\"createTime\":\"2023-04-23 12:07:11\",\"icon\":\"list\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":5,\"menuName\":\"工作任务\",\"menuType\":\"M\",\"orderNum\":5,\"params\":{},\"parentId\":0,\"path\":\"work\",\"perms\":\"\",\"query\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 12:59:24',13),
	(38,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 14:50:00',168),
	(39,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 14:56:58',159),
	(40,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:58:26\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:58:26\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 12:58:26\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"is','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:02:07',87),
	(41,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"norm\",\"className\":\"WkWorkNorm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":26,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"工作ID\",\"columnId\":27,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"指标类型\",\"columnId\":28,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"type\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"TypeObj\",\"columnComment\":\"指标对象\",\"columnId\":29,\"columnName\":\"type_obj\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"typeObj\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryTyp','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:02:55',51),
	(42,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"norm\",\"className\":\"WkWorkNorm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":26,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:02:55\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"工作ID\",\"columnId\":27,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work\\\",\\\"relationColumn\\\":\\\"id\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"title\\\",\\\"showLabel\\\":\\\"工作标题\\\"}]}\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:02:55\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"指标类型\",\"columnId\":28,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"type\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:02:55\",\"usableColumn\":false},{\"capJavaField\":\"TypeObj\",\"columnComment\":\"指标对象\",\"columnId\":29,\"columnName\":\"type_obj\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"cr','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:03:29',200),
	(43,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"norm\",\"className\":\"WkWorkNorm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":26,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:02:55\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"工作ID\",\"columnId\":27,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work\\\",\\\"relationColumn\\\":\\\"id\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"title\\\",\\\"showLabel\\\":\\\"工作标题\\\"}]}\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:02:55\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"指标类型\",\"columnId\":28,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"type\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:02:55\",\"usableColumn\":false},{\"capJavaField\":\"TypeObj\",\"columnComment\":\"指标对象\",\"columnId\":29,\"columnName\":\"type_obj\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"cr','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:04:55',53),
	(44,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_norm/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:05:00',54),
	(45,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:09:57',121),
	(46,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:09:57\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:09:57\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:09:57\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\"','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:10:27',68),
	(47,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:10:31',198),
	(48,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:10:26\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:10:26\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:10:26\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\"','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:13:49',95),
	(49,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:13:53',182),
	(50,'工作内容',1,'com.ttjie.workflow.controller.WkWorkController.add()','POST',1,'admin',NULL,'/workflow/work','127.0.0.1','内网IP','{\"createTime\":\"2024-12-13 15:14:42\",\"descContent\":\"<p>1</p>\",\"id\":1,\"normIds\":\"1\",\"params\":{},\"remark\":\"1\",\"term\":1,\"time\":\"1\",\"timeRange\":\"1\",\"title\":\"1\",\"userIds\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:14:42',25),
	(51,'工作指标',1,'com.ttjie.workflow.controller.WkWorkNormController.add()','POST',1,'admin',NULL,'/workflow/norm','127.0.0.1','内网IP','{\"createTime\":\"2024-12-13 15:14:57\",\"id\":1,\"params\":{},\"remark\":\"1\",\"status\":\"0\",\"type\":1,\"typeObj\":\"1\",\"workId\":1}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:14:58',8),
	(52,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"alarm\",\"className\":\"WkWorkAlarm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"id\",\"columnId\":15,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"工作ID\",\"columnId\":16,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"WorkTaskId\",\"columnComment\":\"任务ID\",\"columnId\":17,\"columnName\":\"work_task_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workTaskId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Content\",\"columnComment\":\"告警内容\",\"columnId\":18,\"columnName\":\"content\",\"columnType\":\"varchar(500)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"content\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:15:39',94),
	(53,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"task\",\"className\":\"WkWorkTask\",\"columns\":[{\"capJavaField\":\"Id\",\"columnId\":37,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"任务标题\",\"columnId\":38,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"任务ID\",\"columnId\":39,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"员工ID\",\"columnId\":40,\"columnName\":\"user_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sor','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:15:53',56),
	(54,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"norm\",\"className\":\"WkWorkTaskNorm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnId\":50,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"WorkTaskId\",\"columnComment\":\"任务ID\",\"columnId\":51,\"columnName\":\"work_task_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workTaskId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"指标类型\",\"columnId\":52,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"type\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"TypeObj\",\"columnComment\":\"指标对象\",\"columnId\":53,\"columnName\":\"type_obj\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"typeObj\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"re','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:16:07',48),
	(55,'代码生成',3,'com.ttjie.generator.controller.GenController.remove()','DELETE',1,'admin',NULL,'/tool/gen/6','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:16:27',12),
	(56,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"alarm\",\"className\":\"WkWorkAlarm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"id\",\"columnId\":15,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:15:39\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"工作ID\",\"columnId\":16,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:15:39\",\"usableColumn\":false},{\"capJavaField\":\"WorkTaskId\",\"columnComment\":\"任务ID\",\"columnId\":17,\"columnName\":\"work_task_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workTaskId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:15:39\",\"usableColumn\":false},{\"capJavaField\":\"Content\",\"columnComment\":\"告警内容\",\"columnId\":18,\"columnName\":\"content\",\"columnType\":\"varchar(500)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:17:10',44),
	(57,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_alarm/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:17:14',179),
	(58,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"norm\",\"className\":\"WkWorkNorm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":26,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:04:54\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"工作ID\",\"columnId\":27,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work\\\",\\\"relationColumn\\\":\\\"id\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"title\\\",\\\"showLabel\\\":\\\"工作标题\\\"}]}\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:04:54\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"指标类型\",\"columnId\":28,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"type\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:04:54\",\"usableColumn\":false},{\"capJavaField\":\"TypeObj\",\"columnComment\":\"指标对象\",\"columnId\":29,\"columnName\":\"type_obj\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"cr','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:17:43',46),
	(59,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"task\",\"className\":\"WkWorkTask\",\"columns\":[{\"capJavaField\":\"Id\",\"columnId\":37,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:15:53\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"任务标题\",\"columnId\":38,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:15:53\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"任务ID\",\"columnId\":39,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:15:53\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"员工ID\",\"columnId\":40,\"columnName\":\"user_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"userId\"','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:17:53',44),
	(60,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"alarm\",\"className\":\"WkWorkAlarm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"id\",\"columnId\":15,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:17:10\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"工作ID\",\"columnId\":16,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:17:10\",\"usableColumn\":false},{\"capJavaField\":\"WorkTaskId\",\"columnComment\":\"任务ID\",\"columnId\":17,\"columnName\":\"work_task_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workTaskId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:17:10\",\"usableColumn\":false},{\"capJavaField\":\"Content\",\"columnComment\":\"告警内容\",\"columnId\":18,\"columnName\":\"content\",\"columnType\":\"varchar(500)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:17:59',35),
	(61,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"norm\",\"className\":\"WkWorkTaskNorm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnId\":50,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:16:07\",\"usableColumn\":false},{\"capJavaField\":\"WorkTaskId\",\"columnComment\":\"任务ID\",\"columnId\":51,\"columnName\":\"work_task_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workTaskId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:16:07\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"指标类型\",\"columnId\":52,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"type\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:16:07\",\"usableColumn\":false},{\"capJavaField\":\"TypeObj\",\"columnComment\":\"指标对象\",\"columnId\":53,\"columnName\":\"type_obj\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"ja','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:18:09',36),
	(62,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_alarm/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:18:33',41),
	(63,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_norm/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:18:34',145),
	(64,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_task/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:18:35',43),
	(65,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_task_norm/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:18:36',65),
	(66,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:20:41',67),
	(67,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work_alarm','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:20:43',66),
	(68,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work_norm','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:20:44',67),
	(69,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work_task','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:20:46',61),
	(70,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work_task_norm','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:20:47',76),
	(71,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/sys_user','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:20:48',64),
	(72,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:20:51',41),
	(73,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_alarm/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:20:52',35),
	(74,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_norm/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:20:53',42),
	(75,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_task/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:20:54',52),
	(76,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_task_norm/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:20:56',35),
	(77,'代码生成',8,'com.ttjie.generator.controller.GenController.batchGenCode()','GET',1,'admin',NULL,'/tool/gen/batchGenCode','127.0.0.1','内网IP','{\"tables\":\"sys_user\"}',NULL,0,NULL,'2024-12-13 15:20:57',47),
	(78,'代码生成',8,'com.ttjie.generator.controller.GenController.batchGenCode()','GET',1,'admin',NULL,'/tool/gen/batchGenCode','127.0.0.1','内网IP','{\"tables\":\"sys_user\"}',NULL,0,NULL,'2024-12-13 15:21:00',38),
	(79,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"tast_norm\",\"className\":\"WkWorkTaskNorm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":50,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:20:47\",\"usableColumn\":false},{\"capJavaField\":\"WorkTaskId\",\"columnComment\":\"任务ID\",\"columnId\":51,\"columnName\":\"work_task_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workTaskId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:20:47\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"指标类型\",\"columnId\":52,\"columnName\":\"type\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"type\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2024-12-13 15:20:47\",\"usableColumn\":false},{\"capJavaField\":\"TypeObj\",\"columnComment\":\"指标对象\",\"columnId\":53,\"columnName\":\"type_obj\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"i','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:22:40',35),
	(80,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_task_norm/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-13 15:22:44',31),
	(81,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-18 18:21:44',124),
	(82,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-18 18:24:30',182),
	(83,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-18 18:29:16',166),
	(84,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 11:14:01',108),
	(85,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 11:14:19',29),
	(86,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/backend','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 11:16:01',23),
	(87,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 11:16:13',72),
	(88,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 11:29:27',30),
	(89,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/backend','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 12:38:33',141),
	(90,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/backend','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 12:38:40',29),
	(91,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/backend','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 12:39:34',31),
	(92,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/backend','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 12:41:54',161),
	(93,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 12:42:20',34),
	(94,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 12:42:27',48),
	(95,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 12:43:38',37),
	(96,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 12:48:09',315),
	(97,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/backend','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 12:48:26',30),
	(98,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 12:51:15',161),
	(99,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 12:52:16',327),
	(100,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 12:53:42',256),
	(101,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 12:54:33',248),
	(102,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 13:59:32',143),
	(103,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 14:01:00',90),
	(104,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 14:01:08',237),
	(105,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 14:19:18',186),
	(106,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 14:25:00',345),
	(107,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 14:55:54',257),
	(108,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}',NULL,1,'Lexical error,   Encountered: \"s\" (115), after : \".\" at vm/vue/index.vue.vm[line 484, column 76]','2024-12-20 15:01:09',362),
	(109,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}',NULL,1,'Lexical error,   Encountered: \"s\" (115), after : \".\" at vm/vue/index.vue.vm[line 484, column 76]','2024-12-20 15:01:19',53),
	(110,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}',NULL,1,'Lexical error,   Encountered: \"s\" (115), after : \".\" at vm/vue/index.vue.vm[line 484, column 76]','2024-12-20 15:12:02',320),
	(111,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}',NULL,1,'Encountered \"split\" at vm/vue/index.vue.vm[line 505, column 26]\nWas expecting one of:\n    \"[\" ...\n    \"]\" ...\n    \"{\" ...\n    <WHITESPACE> ...\n    <NEWLINE> ...\n    <STRING_LITERAL> ...\n    \"true\" ...\n    \"false\" ...\n    <INTEGER_LITERAL> ...\n    <FLOATING_POINT_LITERAL> ...\n    <IDENTIFIER> ...\n    <OLD_IDENTIFIER> ...\n    \"{\" ...\n    <WHITESPACE> ...\n    <NEWLINE> ...\n    <IDENTIFIER> ...\n    <OLD_IDENTIFIER> ...\n    \"{\" ...\n    <INTEGER_LITERAL> ...\n    ','2024-12-20 15:22:09',174),
	(112,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}',NULL,1,'Encountered \"split\" at vm/vue/index.vue.vm[line 505, column 26]\nWas expecting one of:\n    \"[\" ...\n    \"]\" ...\n    \"{\" ...\n    <WHITESPACE> ...\n    <NEWLINE> ...\n    <STRING_LITERAL> ...\n    \"true\" ...\n    \"false\" ...\n    <INTEGER_LITERAL> ...\n    <FLOATING_POINT_LITERAL> ...\n    <IDENTIFIER> ...\n    <OLD_IDENTIFIER> ...\n    \"{\" ...\n    <WHITESPACE> ...\n    <NEWLINE> ...\n    <IDENTIFIER> ...\n    <OLD_IDENTIFIER> ...\n    \"{\" ...\n    <INTEGER_LITERAL> ...\n    ','2024-12-20 15:22:38',61),
	(113,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 15:37:25',220),
	(114,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 15:38:39',336),
	(115,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 15:39:51',794),
	(116,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 15:46:58',897),
	(117,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 15:48:41',426),
	(118,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 15:50:26',232),
	(119,'工作内容',2,'com.ttjie.workflow.controller.ext.WkWorkExtController.edit()','PUT',1,'admin',NULL,'/workflow/work','127.0.0.1','内网IP','{\"createBy\":\"\",\"createTime\":\"2024-12-13 15:14:43\",\"delFlag\":\"0\",\"descContent\":\"<p>1</p>\",\"id\":1,\"nickName\":\"超级管理员\",\"normIds\":\"1\",\"params\":{},\"remark\":\"1\",\"status\":\"0\",\"term\":\"1\",\"time\":\"1\",\"timeRange\":\"1\",\"title\":\"1\",\"type\":\"2\",\"updateBy\":\"\",\"updateTime\":\"2024-12-20 15:51:30\",\"userIds\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 15:51:30',19),
	(120,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 15:58:08',179),
	(121,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:06:32',172),
	(122,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:08:35',323),
	(123,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:14:54',345),
	(124,'工作内容',2,'com.ttjie.workflow.controller.ext.WkWorkExtController.edit()','PUT',1,'admin',NULL,'/workflow/work','127.0.0.1','内网IP','{\"createBy\":\"\",\"createTime\":\"2024-12-13 15:14:43\",\"delFlag\":\"0\",\"descContent\":\"<p>1</p>\",\"id\":1,\"nickName\":\"超级管理员\",\"normIds\":\"1\",\"params\":{},\"remark\":\"1\",\"status\":\"0\",\"term\":\"1\",\"time\":\"1\",\"timeRange\":\"1\",\"title\":\"1\",\"type\":\"2\",\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:15:22\",\"userIds\":\"1,2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:15:22',18),
	(125,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:18:00',426),
	(126,'工作内容',1,'com.ttjie.workflow.controller.ext.WkWorkExtController.add()','POST',1,'admin',NULL,'/workflow/work','127.0.0.1','内网IP','{\"createTime\":\"2024-12-20 16:18:40\",\"descContent\":\"<p>测试工作内容</p>\",\"normIds\":\"11\",\"params\":{},\"remark\":\"11\",\"term\":\"2\",\"time\":\"1\",\"timeRange\":\"1\",\"title\":\"测试工作内容\",\"type\":\"4\",\"userIds\":\"1,2\"}',NULL,1,'\n### Error updating database.  Cause: java.sql.SQLException: Data truncated for column \'type\' at row 1\n### The error may exist in file [/Volumes/extend_data/project/TTJ/ttj_workflow/ttjie-workflow/target/classes/mapper/workflow/WkWorkMapper.xml]\n### The error may involve com.ttjie.workflow.mapper.WkWorkMapper.insertWkWork-Inline\n### The error occurred while setting parameters\n### SQL: insert into wk_work          ( title,             desc_content,             type,             term,             time,             time_range,             user_ids,             norm_ids,             remark,                                                    create_time )           values ( ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,             ?,                                                    ? )\n### Cause: java.sql.SQLException: Data truncated for column \'type\' at row 1\n; Data truncated for column \'type\' at row 1; nested exception is java.sql.SQLException: Data truncated for column \'type\' at row 1','2024-12-20 16:18:40',61),
	(127,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:21:02',68),
	(128,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:22:08',184),
	(129,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:22:17',84),
	(130,'工作内容',1,'com.ttjie.workflow.controller.ext.WkWorkExtController.add()','POST',1,'admin',NULL,'/workflow/work','127.0.0.1','内网IP','{\"createTime\":\"2024-12-20 16:22:42\",\"descContent\":\"<p>543</p>\",\"id\":2,\"normIds\":\"3\",\"params\":{},\"remark\":\"3\",\"term\":\"1\",\"time\":\"4\",\"timeRange\":\"3\",\"title\":\"4535\",\"type\":\"5\",\"userIds\":\"2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:22:42',17),
	(131,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 14:01:00\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 14:01:00\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"varchar(800)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 14:01:00\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型（1=大件网格件,2=分拣桶站,3=绿化,4=保洁,5=垃圾分类）\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"enum(\'1\',\'2\',\'3\')\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":true,\"isEd','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:23:50',121),
	(132,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/backend','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:24:05',42),
	(133,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:24:07',59),
	(134,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:32:55',83),
	(135,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work_alarm','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:32:57',84),
	(136,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work_norm','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:32:59',95),
	(137,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work_task','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:33:00',82),
	(138,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work_task_norm','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:33:02',112),
	(139,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/sys_user','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:33:03',70),
	(140,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:33:14',51),
	(141,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_alarm/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:33:15',40),
	(142,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_norm/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:33:16',39),
	(143,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_task/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:33:17',36),
	(144,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_task_norm/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:33:18',37),
	(145,'代码生成',8,'com.ttjie.generator.controller.GenController.batchGenCode()','GET',1,'admin',NULL,'/tool/gen/batchGenCode','127.0.0.1','内网IP','{\"tables\":\"sys_user\"}',NULL,0,NULL,'2024-12-20 16:33:19',54),
	(146,'工作指标',1,'com.ttjie.workflow.controller.ext.WkWorkNormExtController.add()','POST',1,'admin',NULL,'/workflow/norm','127.0.0.1','内网IP','{\"createTime\":\"2024-12-20 16:35:13\",\"id\":2,\"params\":{},\"remark\":\"1\",\"type\":\"2\",\"typeObj\":\"11\",\"workId\":2}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:35:13',26),
	(147,'工作内容',2,'com.ttjie.workflow.controller.ext.WkWorkExtController.edit()','PUT',1,'admin',NULL,'/workflow/work','127.0.0.1','内网IP','{\"createBy\":\"\",\"createTime\":\"2024-12-13 15:14:43\",\"delFlag\":\"0\",\"descContent\":\"<p>扫地工作</p>\",\"id\":1,\"nickName\":\"超级管理员,天天洁\",\"normIds\":\"1\",\"params\":{},\"remark\":\"1\",\"term\":\"1\",\"time\":\"1\",\"timeRange\":\"1\",\"title\":\"扫地工作\",\"type\":\"2\",\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:35:44\",\"userIds\":\"1,2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:35:44',17),
	(148,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:32:55\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:32:55\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"varchar(800)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:32:55\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型（1=大件网格件,2=分拣桶站,3=绿化,4=保洁,5=垃圾分类）\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"enum(\'1\',\'2\',\'3\',\'4\',\'5\')\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":tr','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:38:35',86),
	(149,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:38:39',238),
	(150,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:38:35\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:38:35\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"varchar(800)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:38:35\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型（1=大件网格件,2=分拣桶站,3=绿化,4=保洁,5=垃圾分类）\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"enum(\'1\',\'2\',\'3\',\'4\',\'5\')\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":tr','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:41:50',61),
	(151,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:41:53',67),
	(152,'工作内容',2,'com.ttjie.workflow.controller.ext.WkWorkExtController.edit()','PUT',1,'admin',NULL,'/workflow/work','127.0.0.1','内网IP','{\"createBy\":\"\",\"createTime\":\"2024-12-13 15:14:43\",\"delFlag\":\"0\",\"descContent\":\"<p>扫地工作</p>\",\"id\":1,\"nickName\":\"超级管理员,天天洁\",\"normIds\":\"1\",\"params\":{},\"remark\":\"1\",\"term\":\"1\",\"time\":\"2024-12-05\",\"timeRange\":\"2024-12-14\",\"title\":\"扫地工作\",\"type\":\"2\",\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:54:21\",\"userIds\":\"1,2\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:54:21',8),
	(153,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:41:50\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:41:50\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"varchar(800)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:41:50\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型（1=大件网格件,2=分拣桶站,3=绿化,4=保洁,5=垃圾分类）\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"enum(\'1\',\'2\',\'3\',\'4\',\'5\')\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":tr','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:58:00',83),
	(154,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:58:46',64),
	(155,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 16:58:48',58),
	(156,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:14:08',103),
	(157,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:19:44',177),
	(158,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:58:46\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:58:46\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"varchar(800)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:58:46\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型（1=大件网格件,2=分拣桶站,3=绿化,4=保洁,5=垃圾分类）\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"enum(\'1\',\'2\',\'3\',\'4\',\'5\')\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":tr','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:21:12',79),
	(159,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:21:22',56),
	(160,'工作内容',2,'com.ttjie.workflow.controller.ext.WkWorkExtController.edit()','PUT',1,'admin',NULL,'/workflow/work','127.0.0.1','内网IP','{\"createBy\":\"\",\"createTime\":\"2024-12-13 15:14:43\",\"delFlag\":\"0\",\"descContent\":\"<p>扫地工作</p>\",\"id\":1,\"params\":{},\"remark\":\"1\",\"term\":\"1\",\"time\":\"2024-12-05\",\"timeRange\":\"2024-12-14\",\"title\":\"扫地工作\",\"type\":\"2\",\"updateBy\":\"\",\"updateTime\":\"2024-12-20 17:21:55\",\"userIds\":\"1,2\",\"wkWorkNormList\":[{\"createBy\":\"\",\"createTime\":\"2024-12-13 15:14:58\",\"delFlag\":\"0\",\"id\":1,\"params\":{},\"remark\":\"1\",\"type\":\"1\",\"typeObj\":\"1\",\"updateBy\":\"\",\"workId\":1},{\"params\":{},\"remark\":\"\",\"type\":\"2\",\"typeObj\":\"09\",\"workId\":1}]}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:21:55',29),
	(161,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 17:21:12\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 17:21:12\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"varchar(800)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 17:21:12\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型（1=大件网格件,2=分拣桶站,3=绿化,4=保洁,5=垃圾分类）\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"enum(\'1\',\'2\',\'3\',\'4\',\'5\')\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":tr','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:22:38',58),
	(162,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:22:41',51),
	(163,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:37:03',244),
	(164,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 17:37:02\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 17:37:02\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"varchar(800)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 17:37:02\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型（1=大件网格件,2=分拣桶站,3=绿化,4=保洁,5=垃圾分类）\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"enum(\'1\',\'2\',\'3\',\'4\',\'5\')\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":tr','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:37:15',64),
	(165,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:37:18',197),
	(166,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:41:48',182),
	(167,'工作内容',2,'com.ttjie.workflow.controller.ext.WkWorkExtController.edit()','PUT',1,'admin',NULL,'/workflow/work','127.0.0.1','内网IP','{\"createBy\":\"\",\"createTime\":\"2024-12-20 16:22:42\",\"delFlag\":\"0\",\"descContent\":\"<p>543</p>\",\"id\":2,\"params\":{},\"remark\":\"3\",\"term\":\"1\",\"time\":\"2024-12-20T09:43:46.000Z\",\"timeRange\":\"2024-12-02\",\"title\":\"4535\",\"type\":\"5\",\"updateBy\":\"\",\"updateTime\":\"2024-12-20 17:43:54\",\"userIds\":\"2\",\"wkWorkNormList\":[{\"createBy\":\"\",\"createTime\":\"2024-12-20 16:35:14\",\"delFlag\":\"0\",\"id\":2,\"params\":{},\"remark\":\"1\",\"type\":\"2\",\"typeObj\":\"11\",\"updateBy\":\"\",\"workId\":2}]}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:43:54',40),
	(168,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:47:50',234),
	(169,'工作内容',2,'com.ttjie.workflow.controller.ext.WkWorkExtController.edit()','PUT',1,'admin',NULL,'/workflow/work','127.0.0.1','内网IP','{\"createBy\":\"\",\"createTime\":\"2024-12-20 16:22:42\",\"delFlag\":\"0\",\"descContent\":\"<p>543</p>\",\"id\":2,\"params\":{},\"remark\":\"3\",\"term\":\"1\",\"time\":\"2024-12-20T09:43:46.000Z\",\"timeRange\":\"2024-12-02\",\"title\":\"4535\",\"type\":\"5\",\"updateBy\":\"\",\"updateTime\":\"2024-12-20 17:48:12\",\"userIds\":\"2\",\"wkWorkNormList\":[{\"createBy\":\"\",\"createTime\":\"2024-12-20 16:35:14\",\"delFlag\":\"0\",\"id\":2,\"params\":{},\"remark\":\"1\",\"type\":\"2\",\"typeObj\":\"11\",\"updateBy\":\"\",\"workId\":2}]}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:48:12',40),
	(170,'工作内容',2,'com.ttjie.workflow.controller.ext.WkWorkExtController.edit()','PUT',1,'admin',NULL,'/workflow/work','127.0.0.1','内网IP','{\"createBy\":\"\",\"createTime\":\"2024-12-20 16:22:42\",\"delFlag\":\"0\",\"descContent\":\"<p>543</p>\",\"id\":2,\"params\":{},\"remark\":\"3\",\"term\":\"1\",\"time\":\"2024-12-20T09:43:46.000Z\",\"timeRange\":\"2024-12-02\",\"title\":\"4535\",\"type\":\"5\",\"updateBy\":\"\",\"updateTime\":\"2024-12-20 17:56:14\",\"userIds\":\"2\",\"wkWorkNormList\":[{\"createBy\":\"\",\"createTime\":\"2024-12-20 16:35:14\",\"delFlag\":\"0\",\"id\":2,\"params\":{},\"remark\":\"1\",\"type\":\"2\",\"typeObj\":\"11\",\"updateBy\":\"\",\"workId\":2}]}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:56:14',48),
	(171,'工作内容',2,'com.ttjie.workflow.controller.ext.WkWorkExtController.edit()','PUT',1,'admin',NULL,'/workflow/work','127.0.0.1','内网IP','{\"createBy\":\"\",\"createTime\":\"2024-12-20 16:22:42\",\"delFlag\":\"0\",\"descContent\":\"<p>543</p>\",\"id\":2,\"params\":{},\"remark\":\"344\",\"term\":\"2\",\"time\":\"10:43:46\",\"timeRange\":\"2024-12-02\",\"title\":\"4535\",\"type\":\"2\",\"updateBy\":\"\",\"updateTime\":\"2024-12-20 17:56:31\",\"userIds\":\"2\",\"wkWorkNormList\":[{\"createBy\":\"\",\"createTime\":\"2024-12-20 16:35:14\",\"delFlag\":\"0\",\"id\":2,\"params\":{},\"remark\":\"1\",\"type\":\"2\",\"typeObj\":\"11\",\"updateBy\":\"\",\"workId\":2}]}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:56:31',14),
	(172,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:57:33',117),
	(173,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"work\",\"className\":\"WkWork\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 17:57:33\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"工作标题\",\"columnId\":2,\"columnName\":\"title\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 17:57:33\",\"usableColumn\":false},{\"capJavaField\":\"DescContent\",\"columnComment\":\"工作内容详细\",\"columnId\":3,\"columnName\":\"desc_content\",\"columnType\":\"varchar(800)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"editor\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"descContent\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 17:57:33\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"工作类型（1=大件网格件,2=分拣桶站,3=绿化,4=保洁,5=垃圾分类）\",\"columnId\":4,\"columnName\":\"type\",\"columnType\":\"enum(\'1\',\'2\',\'3\',\'4\',\'5\')\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":tr','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:57:58',64),
	(174,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 17:58:01',206),
	(175,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:04:41',196),
	(176,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:06:28',198),
	(177,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:06:29',358),
	(178,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:09:59',169),
	(179,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:10:00',167),
	(180,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:10:58',139),
	(181,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:10:59',166),
	(182,'代码生成',2,'com.ttjie.generator.controller.GenController.synchDb()','GET',1,'admin',NULL,'/tool/gen/synchDb/wk_work','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:20:10',190),
	(183,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:20:12',206),
	(184,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"alarm\",\"className\":\"WkWorkAlarm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":15,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:32:57\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"工作ID\",\"columnId\":16,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work\\\",\\\"relationColumn\\\":\\\"title\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"title\\\",\\\"showLabel\\\":\\\"工作标题\\\"}]}\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:32:57\",\"usableColumn\":false},{\"capJavaField\":\"WorkTaskId\",\"columnComment\":\"任务ID\",\"columnId\":17,\"columnName\":\"work_task_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workTaskId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:32:57\",\"usableColumn\":false},{\"capJavaField\":\"Content\",\"columnComment\":\"告警内容\",\"columnId\":18,\"columnName\":\"content\",\"columnType\":\"varchar(500)\"','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:21:22',61),
	(185,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"alarm\",\"className\":\"WkWorkAlarm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":15,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:32:57\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"工作ID\",\"columnId\":16,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work\\\",\\\"relationColumn\\\":\\\"title\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"title\\\",\\\"showLabel\\\":\\\"工作标题\\\"}]}\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:32:57\",\"usableColumn\":false},{\"capJavaField\":\"WorkTaskId\",\"columnComment\":\"任务ID\",\"columnId\":17,\"columnName\":\"work_task_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workTaskId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work_task\\\",\\\"relationColumn\\\":\\\"id\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"\\\",\\\"showLabel\\\":\\\"任务标题\\\"}]}\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\"','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:23:11',58),
	(186,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"alarm\",\"className\":\"WkWorkAlarm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":15,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:32:57\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"工作ID\",\"columnId\":16,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work\\\",\\\"relationColumn\\\":\\\"title\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"title\\\",\\\"showLabel\\\":\\\"工作标题\\\"}]}\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:32:57\",\"usableColumn\":false},{\"capJavaField\":\"WorkTaskId\",\"columnComment\":\"任务ID\",\"columnId\":17,\"columnName\":\"work_task_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workTaskId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work_task\\\",\\\"relationColumn\\\":\\\"id\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"taskTitle\\\",\\\"showLabel\\\":\\\"任务标题\\\"}]}\",\"required\":false,\"sort\":3,\"superColumn\":false,','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:23:21',51),
	(187,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"alarm\",\"className\":\"WkWorkAlarm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":15,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:32:57\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"工作ID\",\"columnId\":16,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work\\\",\\\"relationColumn\\\":\\\"title\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"workTitle\\\",\\\"showLabel\\\":\\\"工作标题\\\"}]}\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:32:57\",\"usableColumn\":false},{\"capJavaField\":\"WorkTaskId\",\"columnComment\":\"任务ID\",\"columnId\":17,\"columnName\":\"work_task_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workTaskId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work_task\\\",\\\"relationColumn\\\":\\\"id\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"taskTitle\\\",\\\"showLabel\\\":\\\"任务标题\\\"}]}\",\"required\":false,\"sort\":3,\"superColumn\":fa','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:23:32',44),
	(188,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"alarm\",\"className\":\"WkWorkAlarm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":15,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:32:57\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"工作ID\",\"columnId\":16,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work\\\",\\\"relationColumn\\\":\\\"title\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"workTitle\\\",\\\"showLabel\\\":\\\"工作标题\\\"}]}\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:32:57\",\"usableColumn\":false},{\"capJavaField\":\"WorkTaskId\",\"columnComment\":\"任务ID\",\"columnId\":17,\"columnName\":\"work_task_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workTaskId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work_task\\\",\\\"relationColumn\\\":\\\"id\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"taskTitle\\\",\\\"showLabel\\\":\\\"任务标题\\\"}]}\",\"required\":false,\"sort\":3,\"superColumn\":fa','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:23:38',41),
	(189,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"task\",\"className\":\"WkWorkTask\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":37,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:00\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"任务标题\",\"columnId\":38,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:00\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"任务ID\",\"columnId\":39,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work\\\",\\\"relationColumn\\\":\\\"id\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"title\\\",\\\"showLabel\\\":\\\"工作标题\\\"}]}\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:00\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"员工ID\",\"columnId\":40,\"columnName\":\"user_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createT','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:24:27',60),
	(190,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"task\",\"className\":\"WkWorkTask\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":37,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:00\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"任务标题\",\"columnId\":38,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:00\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"任务ID\",\"columnId\":39,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work\\\",\\\"relationColumn\\\":\\\"id\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"workTitle\\\",\\\"showLabel\\\":\\\"工作标题\\\"}]}\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:00\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"员工ID\",\"columnId\":40,\"columnName\":\"user_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"cre','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:24:34',51),
	(191,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"task\",\"className\":\"WkWorkTask\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":37,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:00\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"任务标题\",\"columnId\":38,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:00\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"任务ID\",\"columnId\":39,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work\\\",\\\"relationColumn\\\":\\\"id\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"workTitle\\\",\\\"showLabel\\\":\\\"工作标题\\\"}]}\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:00\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"员工ID\",\"columnId\":40,\"columnName\":\"user_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"cre','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:24:50',60),
	(192,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"task\",\"className\":\"WkWorkTask\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":37,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:00\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"任务标题\",\"columnId\":38,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:00\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"任务ID\",\"columnId\":39,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work\\\",\\\"relationColumn\\\":\\\"id\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"workTitle\\\",\\\"showLabel\\\":\\\"工作标题\\\"}]}\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:00\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"员工ID\",\"columnId\":40,\"columnName\":\"user_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"cre','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:25:06',39),
	(193,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_task/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:25:11',44),
	(194,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"tast_norm\",\"className\":\"WkWorkTaskNorm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":50,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:01\",\"usableColumn\":false},{\"capJavaField\":\"WorkTaskId\",\"columnComment\":\"任务ID\",\"columnId\":51,\"columnName\":\"work_task_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workTaskId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work_task\\\",\\\"relationColumn\\\":\\\"id\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"title\\\",\\\"showLabel\\\":\\\"任务标题\\\"}]}\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:01\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"指标类型（1=进出围栏,2=上传照片和定位）\",\"columnId\":52,\"columnName\":\"type\",\"columnType\":\"enum(\'1\',\'2\')\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"type\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:01\",\"usableColumn\":false},{\"capJavaField\":\"TypeObj\",\"columnComment\":\"指标对象（围栏ID，或其他值）\",\"columnId\":53,\"columnNam','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:25:34',47),
	(195,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"tast_norm\",\"className\":\"WkWorkTaskNorm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":50,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:01\",\"usableColumn\":false},{\"capJavaField\":\"WorkTaskId\",\"columnComment\":\"任务ID\",\"columnId\":51,\"columnName\":\"work_task_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workTaskId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work_task\\\",\\\"relationColumn\\\":\\\"id\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"taskTitle\\\",\\\"showLabel\\\":\\\"任务标题\\\"}]}\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:01\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"指标类型（1=进出围栏,2=上传照片和定位）\",\"columnId\":52,\"columnName\":\"type\",\"columnType\":\"enum(\'1\',\'2\')\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"type\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:01\",\"usableColumn\":false},{\"capJavaField\":\"TypeObj\",\"columnComment\":\"指标对象（围栏ID，或其他值）\",\"columnId\":53,\"colum','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:25:40',60),
	(196,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"tast_norm\",\"className\":\"WkWorkTaskNorm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":50,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:01\",\"usableColumn\":false},{\"capJavaField\":\"WorkTaskId\",\"columnComment\":\"任务ID\",\"columnId\":51,\"columnName\":\"work_task_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workTaskId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work_task\\\",\\\"relationColumn\\\":\\\"id\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"taskTitle\\\",\\\"showLabel\\\":\\\"任务标题\\\"}]}\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:01\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"指标类型（1=进出围栏,2=上传照片和定位）\",\"columnId\":52,\"columnName\":\"type\",\"columnType\":\"enum(\'1\',\'2\')\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"type\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 16:33:01\",\"usableColumn\":false},{\"capJavaField\":\"TypeObj\",\"columnComment\":\"指标对象（围栏ID，或其他值）\",\"columnId\":53,\"colum','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:25:48',35),
	(197,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_work_task_norm/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:25:51',43),
	(198,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"task\",\"className\":\"WkWorkTask\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":37,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 18:25:06\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"任务标题\",\"columnId\":38,\"columnName\":\"title\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"title\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 18:25:06\",\"usableColumn\":false},{\"capJavaField\":\"WorkId\",\"columnComment\":\"任务ID\",\"columnId\":39,\"columnName\":\"work_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-12-13 10:35:20\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"workId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"relationJson\":\"{\\\"relationTable\\\":\\\"wk_work\\\",\\\"relationColumn\\\":\\\"id\\\",\\\"checkType\\\":\\\"1\\\",\\\"relationArr\\\":[{\\\"showColumn\\\":\\\"title\\\",\\\"aliasName\\\":\\\"workTitle\\\",\\\"showLabel\\\":\\\"工作标题\\\"}]}\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"updateTime\":\"2024-12-20 18:25:06\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"员工ID\",\"columnId\":40,\"columnName\":\"user_id\",\"columnType\":\"int(11)\",\"createBy\":\"admin\",\"c','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2024-12-20 18:27:22',71),
	(199,'代码生成',6,'com.ttjie.generator.controller.GenController.importTableSave()','POST',1,'admin',NULL,'/tool/gen/importTable','127.0.0.1','内网IP','{\"tables\":\"wk_alarm,wk_fence,wk_devices\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-01-06 14:03:07',2442),
	(200,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"tqalarm\",\"className\":\"WkAlarm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"序号\",\"columnId\":87,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:05\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Imei\",\"columnComment\":\"设备号\",\"columnId\":88,\"columnName\":\"imei\",\"columnType\":\"varchar(30)\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:05\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"imei\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"DeviceName\",\"columnComment\":\"设备名称\",\"columnId\":89,\"columnName\":\"device_name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:05\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"deviceName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"AlarmAddr\",\"columnComment\":\"告警地址\",\"columnId\":90,\"columnName\":\"alarm_addr\",\"columnType\":\"varchar(300)\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:05\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"alarmAddr\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"p','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-01-06 14:06:31',1166),
	(201,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"tqdevices\",\"className\":\"WkDevices\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"序号\",\"columnId\":100,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:06\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Imei\",\"columnComment\":\"IMEI\",\"columnId\":101,\"columnName\":\"imei\",\"columnType\":\"varchar(60)\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:06\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"imei\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"DeviceName\",\"columnComment\":\"设备名称\",\"columnId\":102,\"columnName\":\"device_name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:06\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"deviceName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"图强用户ID\",\"columnId\":103,\"columnName\":\"user_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:06\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"userId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-01-06 14:07:05',783),
	(202,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"fence\",\"className\":\"WkFence\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"序号\",\"columnId\":109,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:07\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FenceName\",\"columnComment\":\"围栏名称\",\"columnId\":110,\"columnName\":\"fence_name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"fenceName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FenceId\",\"columnComment\":\"围栏ID\",\"columnId\":111,\"columnName\":\"fence_id\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"fenceId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FenceJson\",\"columnComment\":\"数据\",\"columnId\":112,\"columnName\":\"fence_json\",\"columnType\":\"varchar(800)\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"textarea\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"fenceJson\",\"javaType\":\"String\",\"list\":true','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-01-06 14:07:55',670),
	(203,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"tq_alarm\",\"className\":\"WkAlarm\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"序号\",\"columnId\":87,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:05\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"updateTime\":\"2025-01-06 14:06:30\",\"usableColumn\":false},{\"capJavaField\":\"Imei\",\"columnComment\":\"设备号\",\"columnId\":88,\"columnName\":\"imei\",\"columnType\":\"varchar(30)\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:05\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"imei\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"updateTime\":\"2025-01-06 14:06:30\",\"usableColumn\":false},{\"capJavaField\":\"DeviceName\",\"columnComment\":\"设备名称\",\"columnId\":89,\"columnName\":\"device_name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:05\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"deviceName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"updateTime\":\"2025-01-06 14:06:30\",\"usableColumn\":false},{\"capJavaField\":\"AlarmAddr\",\"columnComment\":\"告警地址\",\"columnId\":90,\"columnName\":\"alarm_addr\",\"columnType\":\"varchar(300)\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:05\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"i','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-01-06 14:08:17',1163),
	(204,'代码生成',2,'com.ttjie.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"businessName\":\"devices\",\"className\":\"WkDevices\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"序号\",\"columnId\":100,\"columnName\":\"id\",\"columnType\":\"int(11) unsigned\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:06\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"updateTime\":\"2025-01-06 14:07:05\",\"usableColumn\":false},{\"capJavaField\":\"Imei\",\"columnComment\":\"IMEI\",\"columnId\":101,\"columnName\":\"imei\",\"columnType\":\"varchar(60)\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:06\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"imei\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"updateTime\":\"2025-01-06 14:07:05\",\"usableColumn\":false},{\"capJavaField\":\"DeviceName\",\"columnComment\":\"设备名称\",\"columnId\":102,\"columnName\":\"device_name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:06\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"javaField\":\"deviceName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"updateTime\":\"2025-01-06 14:07:05\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"图强用户ID\",\"columnId\":103,\"columnName\":\"user_id\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2025-01-06 14:03:06\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-01-06 14:08:27',809),
	(205,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_alarm/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-01-06 14:08:32',196),
	(206,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_devices/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-01-06 14:08:34',96),
	(207,'代码生成',8,'com.ttjie.generator.controller.GenController.genCode()','GET',1,'admin',NULL,'/tool/gen/genCode/wk_fence/front','127.0.0.1','内网IP','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-01-06 14:08:35',82),
	(208,'工作内容',1,'com.ttjie.workflow.controller.ext.WkWorkExtController.add()','POST',1,'admin',NULL,'/workflow/work','114.244.197.47','XX XX','{\"createTime\":\"2025-01-21 14:11:48\",\"descContent\":\"<p>123</p>\",\"endTime\":\"17:11:05\",\"id\":3,\"params\":{},\"remark\":\"wewqe\",\"term\":\"2\",\"time\":\"07:10:54\",\"timeRange\":\"2025-01-31\",\"title\":\"2\",\"type\":\"2\",\"userIds\":\"2\",\"wkWorkNormList\":[{\"params\":{},\"remark\":\"\",\"type\":\"1\",\"typeObj\":\"qwe\",\"workId\":3}]}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-01-21 14:11:48',81),
	(209,'工作任务',1,'com.ttjie.workflow.controller.ext.WkWorkTaskExtController.add()','POST',1,'admin',NULL,'/workflow/task','114.244.197.47','XX XX','{\"createTime\":\"2025-01-21 14:13:04\",\"id\":1,\"params\":{},\"state\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-01-21 14:13:04',54),
	(210,'工作任务',3,'com.ttjie.workflow.controller.ext.WkWorkTaskExtController.remove()','DELETE',1,'admin',NULL,'/workflow/task/1','114.244.197.47','XX XX','{}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-01-21 14:13:09',66),
	(211,'任务指标结果',5,'com.ttjie.workflow.controller.ext.WkWorkTaskNormExtController.export()','POST',1,'admin',NULL,'/workflow/tast_norm/export','114.244.197.47','XX XX','{\"pageSize\":\"10\",\"pageNum\":\"1\"}',NULL,0,NULL,'2025-01-21 14:13:24',1229),
	(212,'部门管理',1,'com.ttjie.web.controller.system.SysDeptController.add()','POST',1,'admin',NULL,'/system/dept','114.244.197.47','XX XX','{\"ancestors\":\"0,100\",\"children\":[],\"createBy\":\"admin\",\"deptName\":\"天天洁\",\"email\":\"1333@11.com\",\"leader\":\"1\",\"orderNum\":0,\"params\":{},\"parentId\":100,\"phone\":\"13333333333\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 11:21:41',34),
	(213,'部门管理',1,'com.ttjie.web.controller.system.SysDeptController.add()','POST',1,'admin',NULL,'/system/dept','114.244.197.47','XX XX','{\"ancestors\":\"0,100,110\",\"children\":[],\"createBy\":\"admin\",\"deptName\":\"石景山街道\",\"leader\":\"刘锦涛\",\"orderNum\":0,\"params\":{},\"parentId\":110,\"phone\":\"13333333333\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 11:22:44',53),
	(214,'岗位管理',2,'com.ttjie.web.controller.system.SysPostController.edit()','PUT',1,'admin',NULL,'/system/post','114.244.197.47','XX XX','{\"createBy\":\"admin\",\"createTime\":\"2023-04-23 12:07:11\",\"flag\":false,\"params\":{},\"postCode\":\"cleaning\",\"postId\":4,\"postName\":\"保洁\",\"postSort\":4,\"remark\":\"\",\"status\":\"0\",\"updateBy\":\"admin\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 11:24:23',60),
	(215,'岗位管理',1,'com.ttjie.web.controller.system.SysPostController.add()','POST',1,'admin',NULL,'/system/post','114.244.197.47','XX XX','{\"createBy\":\"admin\",\"flag\":false,\"params\":{},\"postCode\":\"recycler\",\"postId\":5,\"postName\":\"回收员\",\"postSort\":0,\"remark\":\"负责回收废品、厨余垃圾清运\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 11:25:38',62),
	(216,'岗位管理',2,'com.ttjie.web.controller.system.SysPostController.edit()','PUT',1,'admin',NULL,'/system/post','114.244.197.47','XX XX','{\"createBy\":\"admin\",\"createTime\":\"2023-04-23 12:07:11\",\"flag\":false,\"params\":{},\"postCode\":\"cleaning\",\"postId\":4,\"postName\":\"保洁\",\"postSort\":4,\"remark\":\"负责扫街、清运桶\",\"status\":\"0\",\"updateBy\":\"admin\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 11:26:10',58),
	(217,'岗位管理',1,'com.ttjie.web.controller.system.SysPostController.add()','POST',1,'admin',NULL,'/system/post','114.244.197.47','XX XX','{\"createBy\":\"admin\",\"flag\":false,\"params\":{},\"postCode\":\"grid\",\"postId\":6,\"postName\":\"大件网格员\",\"postSort\":0,\"remark\":\"大件垃圾网格员\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 11:27:42',71),
	(218,'岗位管理',1,'com.ttjie.web.controller.system.SysPostController.add()','POST',1,'admin',NULL,'/system/post','114.244.197.47','XX XX','{\"createBy\":\"admin\",\"flag\":false,\"params\":{},\"postCode\":\"sorting\",\"postId\":7,\"postName\":\"分拣员\",\"postSort\":0,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 11:28:52',46),
	(219,'用户管理',1,'com.ttjie.web.controller.system.SysUserController.add()','POST',1,'admin',NULL,'/system/user','114.244.197.47','XX XX','{\"admin\":false,\"createBy\":\"admin\",\"deptId\":110,\"nickName\":\"保洁1\",\"params\":{},\"postIds\":[4],\"roleIds\":[2],\"sex\":\"1\",\"status\":\"0\",\"userId\":3,\"userName\":\"baojie1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 11:59:13',151),
	(220,'用户管理',1,'com.ttjie.web.controller.system.SysUserController.add()','POST',1,'admin',NULL,'/system/user','114.244.197.47','XX XX','{\"admin\":false,\"createBy\":\"admin\",\"deptId\":111,\"nickName\":\"垃圾分类\",\"params\":{},\"postIds\":[5],\"roleIds\":[],\"sex\":\"0\",\"status\":\"0\",\"userId\":4,\"userName\":\"lajifenlei\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 12:12:42',163),
	(221,'用户管理',2,'com.ttjie.web.controller.system.SysUserController.edit()','PUT',1,'admin',NULL,'/system/user','114.244.197.47','XX XX','{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2025-02-13 12:12:42\",\"delFlag\":\"0\",\"dept\":{\"ancestors\":\"0,100,110\",\"children\":[],\"deptId\":111,\"deptName\":\"石景山街道\",\"leader\":\"刘锦涛\",\"orderNum\":0,\"params\":{},\"parentId\":110,\"status\":\"0\"},\"deptId\":111,\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"垃圾分类\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[5],\"roleIds\":[2],\"roles\":[],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":4,\"userName\":\"lajifenlei\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 12:13:12',95),
	(222,'用户管理',2,'com.ttjie.web.controller.system.SysUserController.edit()','PUT',1,'admin',NULL,'/system/user','114.244.197.47','XX XX','{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2025-02-13 11:59:12\",\"delFlag\":\"0\",\"dept\":{\"ancestors\":\"0,100\",\"children\":[],\"deptId\":110,\"deptName\":\"天天洁\",\"leader\":\"1\",\"orderNum\":0,\"params\":{},\"parentId\":100,\"status\":\"0\"},\"deptId\":111,\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"保洁1\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[4],\"roleIds\":[2],\"roles\":[{\"admin\":false,\"dataScope\":\"2\",\"deptCheckStrictly\":false,\"flag\":false,\"menuCheckStrictly\":false,\"params\":{},\"roleId\":2,\"roleKey\":\"common\",\"roleName\":\"普通角色\",\"roleSort\":2,\"status\":\"0\"}],\"sex\":\"1\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":3,\"userName\":\"baojie1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 12:13:20',118),
	(223,'用户管理',1,'com.ttjie.web.controller.system.SysUserController.add()','POST',1,'admin',NULL,'/system/user','114.244.197.47','XX XX','{\"admin\":false,\"createBy\":\"admin\",\"deptId\":111,\"nickName\":\"大件网格员\",\"params\":{},\"postIds\":[6],\"roleIds\":[2],\"sex\":\"0\",\"status\":\"0\",\"userId\":5,\"userName\":\"grider\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 12:16:34',163),
	(224,'用户管理',1,'com.ttjie.web.controller.system.SysUserController.add()','POST',1,'admin',NULL,'/system/user','114.244.197.47','XX XX','{\"admin\":false,\"createBy\":\"admin\",\"deptId\":111,\"nickName\":\"分拣桶站\",\"params\":{},\"postIds\":[7],\"roleIds\":[2],\"sex\":\"0\",\"status\":\"0\",\"userId\":6,\"userName\":\"fenjian\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 12:17:11',167),
	(225,'岗位管理',2,'com.ttjie.web.controller.system.SysPostController.edit()','PUT',1,'admin',NULL,'/system/post','114.244.197.47','XX XX','{\"createBy\":\"admin\",\"createTime\":\"2023-04-23 12:07:11\",\"flag\":false,\"params\":{},\"postCode\":\"sweep\",\"postId\":4,\"postName\":\"扫街\",\"postSort\":4,\"remark\":\"扫街\",\"status\":\"0\",\"updateBy\":\"admin\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 13:48:28',71),
	(226,'岗位管理',1,'com.ttjie.web.controller.system.SysPostController.add()','POST',1,'admin',NULL,'/system/post','114.244.197.47','XX XX','{\"createBy\":\"admin\",\"flag\":false,\"params\":{},\"postCode\":\"cleantrash\",\"postId\":8,\"postName\":\"清运桶站\",\"postSort\":0,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 13:51:11',73),
	(227,'岗位管理',1,'com.ttjie.web.controller.system.SysPostController.add()','POST',1,'admin',NULL,'/system/post','114.244.197.47','XX XX','{\"createBy\":\"admin\",\"flag\":false,\"params\":{},\"postCode\":\"kitchen\",\"postId\":9,\"postName\":\"厨余垃圾\",\"postSort\":0,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 13:54:19',34),
	(228,'岗位管理',1,'com.ttjie.web.controller.system.SysPostController.add()','POST',1,'admin',NULL,'/system/post','114.244.197.47','XX XX','{\"createBy\":\"admin\",\"flag\":false,\"params\":{},\"postCode\":\"transBucket\",\"postId\":10,\"postName\":\"拉桶\",\"postSort\":0,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 13:58:11',59),
	(229,'岗位管理',1,'com.ttjie.web.controller.system.SysPostController.add()','POST',1,'admin',NULL,'/system/post','114.244.197.47','XX XX','{\"createBy\":\"admin\",\"flag\":false,\"params\":{},\"postCode\":\"greening\",\"postId\":11,\"postName\":\"绿化\",\"postSort\":0,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 14:01:11',48),
	(230,'用户管理',2,'com.ttjie.web.controller.system.SysUserController.edit()','PUT',1,'admin',NULL,'/system/user','114.244.197.47','XX XX','{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2025-02-13 11:59:12\",\"delFlag\":\"0\",\"dept\":{\"ancestors\":\"0,100,110\",\"children\":[],\"deptId\":111,\"deptName\":\"石景山街道\",\"leader\":\"刘锦涛\",\"orderNum\":0,\"params\":{},\"parentId\":110,\"status\":\"0\"},\"deptId\":111,\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"保洁1\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[4,8],\"roleIds\":[2],\"roles\":[{\"admin\":false,\"dataScope\":\"2\",\"deptCheckStrictly\":false,\"flag\":false,\"menuCheckStrictly\":false,\"params\":{},\"roleId\":2,\"roleKey\":\"common\",\"roleName\":\"普通角色\",\"roleSort\":2,\"status\":\"0\"}],\"sex\":\"1\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":3,\"userName\":\"baojie1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 14:03:24',66),
	(231,'用户管理',2,'com.ttjie.web.controller.system.SysUserController.edit()','PUT',1,'admin',NULL,'/system/user','114.244.197.47','XX XX','{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2025-02-13 12:12:42\",\"delFlag\":\"0\",\"dept\":{\"ancestors\":\"0,100,110\",\"children\":[],\"deptId\":111,\"deptName\":\"石景山街道\",\"leader\":\"刘锦涛\",\"orderNum\":0,\"params\":{},\"parentId\":110,\"status\":\"0\"},\"deptId\":111,\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"垃圾分类\",\"params\":{},\"phonenumber\":\"\",\"postIds\":[5,9],\"roleIds\":[2],\"roles\":[{\"admin\":false,\"dataScope\":\"2\",\"deptCheckStrictly\":false,\"flag\":false,\"menuCheckStrictly\":false,\"params\":{},\"roleId\":2,\"roleKey\":\"common\",\"roleName\":\"普通角色\",\"roleSort\":2,\"status\":\"0\"}],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":4,\"userName\":\"lajifenlei\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 14:03:44',75),
	(232,'用户管理',1,'com.ttjie.web.controller.system.SysUserController.add()','POST',1,'admin',NULL,'/system/user','114.244.197.47','XX XX','{\"admin\":false,\"createBy\":\"admin\",\"deptId\":111,\"nickName\":\"分拣拉桶\",\"params\":{},\"postIds\":[7,10],\"remark\":\"分拣拉桶\",\"roleIds\":[2],\"sex\":\"0\",\"status\":\"0\",\"userId\":7,\"userName\":\"fjlt\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-02-13 14:04:56',144),
	(233,'角色管理',5,'com.ttjie.web.controller.system.SysRoleController.export()','POST',1,'admin',NULL,'/system/role/export','114.244.197.47','XX XX','{\"pageSize\":\"10\",\"pageNum\":\"1\"}',NULL,0,NULL,'2025-02-13 16:44:15',66),
	(234,'角色管理',2,'com.ttjie.web.controller.system.SysRoleController.edit()','PUT',1,'admin',NULL,'/system/role','114.244.194.171','XX XX','{\"admin\":false,\"createTime\":\"2023-04-23 12:07:11\",\"dataScope\":\"2\",\"delFlag\":\"0\",\"deptCheckStrictly\":true,\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[1,100,1000,1001,1002,1003,1004,1005,1006,101,1007,1008,1009,1010,1011,102,1012,1013,1014,1015,103,1016,1017,1018,1019,104,1020,1021,1022,1023,1024,105,1025,1026,1027,1028,1029,106,1030,1031,1032,1033,1034,107,1035,1036,1037,1038,108,500,1039,1040,1041,501,1042,1043,1044,1045,2,109,1046,1047,1048,110,1049,1050,1051,1052,1053,1054,111,112,113,114,3,115,116,1055,1056,1057,1058,1059,1060,117,4],\"params\":{},\"remark\":\"普通角色\",\"roleId\":2,\"roleKey\":\"common\",\"roleName\":\"普通员工\",\"roleSort\":2,\"status\":\"0\",\"updateBy\":\"admin\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-08-01 09:19:01',202),
	(235,'角色管理',1,'com.ttjie.web.controller.system.SysRoleController.add()','POST',1,'admin',NULL,'/system/role','114.244.194.171','XX XX','{\"admin\":false,\"createBy\":\"admin\",\"deptCheckStrictly\":true,\"deptIds\":[],\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[1,100,101,102,103,104,105,106,107,108,500,501,2,109,110,1000,1001,1002,1003,1004,1006,1007,1011,1012,1016,1020,1024,1025,1030,1035,1036,1037,1039,1042,1046,1049,111,112,113,114,5,1061,1062,1063,1064,1065,1066,1067,1068,1069,1070,1071,1072,1073,1074,1075,1076,1077,1078,1079,1080,1081,1082,1083,1084,1091,1092,1093,1094,1095,1096,1097,1098,1099,1100,1101,1102,1103,1104,1105,1106,1107,1108,1109,1110,1111,1112,1113,1114],\"params\":{},\"roleId\":3,\"roleKey\":\"manager\",\"roleName\":\"部门经理\",\"roleSort\":0,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-08-01 09:25:20',183),
	(236,'用户管理',1,'com.ttjie.web.controller.system.SysUserController.add()','POST',1,'admin',NULL,'/system/user','114.244.194.171','XX XX','{\"admin\":false,\"createBy\":\"admin\",\"deptId\":110,\"nickName\":\"张三\",\"params\":{},\"phonenumber\":\"15555555555\",\"postIds\":[2],\"roleIds\":[3],\"sex\":\"0\",\"status\":\"0\",\"userId\":8,\"userName\":\"zhangsan\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-08-01 09:27:26',313),
	(237,'部门管理',1,'com.ttjie.web.controller.system.SysDeptController.add()','POST',1,'admin',NULL,'/system/dept','114.244.194.171','XX XX','{\"ancestors\":\"0,100,110\",\"children\":[],\"createBy\":\"admin\",\"deptName\":\"崇外街道\",\"leader\":\"张三\",\"orderNum\":1,\"params\":{},\"parentId\":110,\"phone\":\"15555555555\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-08-01 09:30:04',50),
	(238,'用户管理',2,'com.ttjie.web.controller.system.SysUserController.edit()','PUT',1,'admin',NULL,'/system/user','114.244.194.171','XX XX','{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2025-08-01 09:27:25\",\"delFlag\":\"0\",\"dept\":{\"ancestors\":\"0,100\",\"children\":[],\"deptId\":110,\"deptName\":\"天天洁\",\"leader\":\"1\",\"orderNum\":0,\"params\":{},\"parentId\":100,\"status\":\"0\"},\"deptId\":112,\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"张三\",\"params\":{},\"phonenumber\":\"15555555555\",\"postIds\":[2],\"roleIds\":[3],\"roles\":[{\"admin\":false,\"dataScope\":\"1\",\"deptCheckStrictly\":false,\"flag\":false,\"menuCheckStrictly\":false,\"params\":{},\"roleId\":3,\"roleKey\":\"manager\",\"roleName\":\"部门经理\",\"roleSort\":0,\"status\":\"0\"}],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":8,\"userName\":\"zhangsan\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-08-01 09:30:54',93),
	(239,'用户管理',2,'com.ttjie.web.controller.system.SysUserController.edit()','PUT',1,'admin',NULL,'/system/user','114.244.194.171','XX XX','{\"admin\":false,\"avatar\":\"\",\"createBy\":\"admin\",\"createTime\":\"2025-08-01 09:27:25\",\"delFlag\":\"0\",\"dept\":{\"ancestors\":\"0,100,110\",\"children\":[],\"deptId\":112,\"deptName\":\"崇外街道\",\"leader\":\"张三\",\"orderNum\":1,\"params\":{},\"parentId\":110,\"status\":\"0\"},\"deptId\":112,\"email\":\"\",\"loginIp\":\"\",\"nickName\":\"张三\",\"params\":{},\"phonenumber\":\"15555555555\",\"postIds\":[2],\"remark\":\"部门经理\",\"roleIds\":[3],\"roles\":[{\"admin\":false,\"dataScope\":\"1\",\"deptCheckStrictly\":false,\"flag\":false,\"menuCheckStrictly\":false,\"params\":{},\"roleId\":3,\"roleKey\":\"manager\",\"roleName\":\"部门经理\",\"roleSort\":0,\"status\":\"0\"}],\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"userId\":8,\"userName\":\"zhangsan\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-08-01 09:31:12',76),
	(240,'工作内容',2,'com.ttjie.workflow.controller.ext.WkWorkExtController.edit()','PUT',1,'admin',NULL,'/workflow/work','114.244.194.171','XX XX','{\"createBy\":\"\",\"createTime\":\"2024-12-13 15:14:43\",\"delFlag\":\"0\",\"descContent\":\"<p>扫地工作</p>\",\"endTime\":\"13:59:21\",\"id\":1,\"params\":{},\"remark\":\"1\",\"term\":\"1\",\"time\":\"2024-12-05\",\"timeRange\":\"2024-12-14\",\"title\":\"扫地工作\",\"type\":\"2\",\"updateBy\":\"\",\"updateTime\":\"2025-08-01 14:03:21\",\"userIds\":\"3\",\"wkWorkNormList\":[{\"createBy\":\"\",\"createTime\":\"2024-12-13 15:14:58\",\"delFlag\":\"0\",\"id\":1,\"params\":{},\"remark\":\"1\",\"type\":\"1\",\"typeObj\":\"1\",\"updateBy\":\"\",\"workId\":1},{\"id\":3,\"params\":{},\"remark\":\"\",\"type\":\"2\",\"typeObj\":\"09\",\"workId\":1}]}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-08-01 14:03:21',96),
	(241,'工作内容',2,'com.ttjie.workflow.controller.ext.WkWorkExtController.edit()','PUT',1,'admin',NULL,'/workflow/work','114.244.194.171','XX XX','{\"createBy\":\"\",\"createTime\":\"2024-12-13 15:14:43\",\"delFlag\":\"0\",\"descContent\":\"<p>扫地工作</p>\",\"endTime\":\"13:59:21\",\"id\":1,\"params\":{},\"remark\":\"1\",\"term\":\"1\",\"time\":\"2024-12-05\",\"timeRange\":\"2025-08-20\",\"title\":\"扫地工作\",\"type\":\"2\",\"updateBy\":\"\",\"updateTime\":\"2025-08-01 14:03:39\",\"userIds\":\"3\",\"wkWorkNormList\":[{\"createBy\":\"\",\"createTime\":\"2024-12-13 15:14:58\",\"delFlag\":\"0\",\"id\":1,\"params\":{},\"remark\":\"1\",\"type\":\"1\",\"typeObj\":\"1\",\"updateBy\":\"\",\"workId\":1},{\"id\":3,\"params\":{},\"remark\":\"\",\"type\":\"2\",\"typeObj\":\"09\",\"workId\":1}]}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-08-01 14:03:39',57);

/*!40000 ALTER TABLE `sys_oper_log` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table sys_post
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_post`;

CREATE TABLE `sys_post` (
  `post_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int(11) NOT NULL COMMENT '显示顺序',
  `status` char(1) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='岗位信息表';

LOCK TABLES `sys_post` WRITE;
/*!40000 ALTER TABLE `sys_post` DISABLE KEYS */;

INSERT INTO `sys_post` (`post_id`, `post_code`, `post_name`, `post_sort`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,'ceo','董事长',1,'0','admin','2023-04-23 12:07:11','',NULL,''),
	(2,'se','项目经理',2,'0','admin','2023-04-23 12:07:11','',NULL,''),
	(3,'hr','人力资源',3,'0','admin','2023-04-23 12:07:11','',NULL,''),
	(4,'sweep','扫街',4,'0','admin','2023-04-23 12:07:11','admin','2025-02-13 13:48:28','扫街'),
	(5,'recycler','回收员',0,'0','admin','2025-02-13 11:25:38','',NULL,'负责回收废品、厨余垃圾清运'),
	(6,'grid','大件网格员',0,'0','admin','2025-02-13 11:27:42','',NULL,'大件垃圾网格员'),
	(7,'sorting','分拣员',0,'0','admin','2025-02-13 11:28:52','',NULL,NULL),
	(8,'cleantrash','清运桶站',0,'0','admin','2025-02-13 13:51:11','',NULL,NULL),
	(9,'kitchen','厨余垃圾',0,'0','admin','2025-02-13 13:54:19','',NULL,NULL),
	(10,'transBucket','拉桶',0,'0','admin','2025-02-13 13:58:11','',NULL,NULL),
	(11,'greening','绿化',0,'0','admin','2025-02-13 14:01:10','',NULL,NULL);

/*!40000 ALTER TABLE `sys_post` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table sys_role
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_role`;

CREATE TABLE `sys_role` (
  `role_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int(11) NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) DEFAULT '1' COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) DEFAULT '1' COMMENT '部门树选择项是否关联显示',
  `status` char(1) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='角色信息表';

LOCK TABLES `sys_role` WRITE;
/*!40000 ALTER TABLE `sys_role` DISABLE KEYS */;

INSERT INTO `sys_role` (`role_id`, `role_name`, `role_key`, `role_sort`, `data_scope`, `menu_check_strictly`, `dept_check_strictly`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
	(1,'超级管理员','admin',1,'1',1,1,'0','0','admin','2023-04-23 12:07:11','',NULL,'超级管理员'),
	(2,'普通员工','common',2,'2',1,1,'0','0','admin','2023-04-23 12:07:11','admin','2025-08-01 09:19:01','普通角色'),
	(3,'部门经理','manager',0,'1',1,1,'0','0','admin','2025-08-01 09:25:19','',NULL,NULL);

/*!40000 ALTER TABLE `sys_role` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table sys_role_dept
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_role_dept`;

CREATE TABLE `sys_role_dept` (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `dept_id` bigint(20) NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`,`dept_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='角色和部门关联表';

LOCK TABLES `sys_role_dept` WRITE;
/*!40000 ALTER TABLE `sys_role_dept` DISABLE KEYS */;

INSERT INTO `sys_role_dept` (`role_id`, `dept_id`)
VALUES
	(2,100),
	(2,101),
	(2,105);

/*!40000 ALTER TABLE `sys_role_dept` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table sys_role_menu
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_role_menu`;

CREATE TABLE `sys_role_menu` (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `menu_id` bigint(20) NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`,`menu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='角色和菜单关联表';

LOCK TABLES `sys_role_menu` WRITE;
/*!40000 ALTER TABLE `sys_role_menu` DISABLE KEYS */;

INSERT INTO `sys_role_menu` (`role_id`, `menu_id`)
VALUES
	(2,1),
	(2,2),
	(2,3),
	(2,4),
	(2,100),
	(2,101),
	(2,102),
	(2,103),
	(2,104),
	(2,105),
	(2,106),
	(2,107),
	(2,108),
	(2,109),
	(2,110),
	(2,111),
	(2,112),
	(2,113),
	(2,114),
	(2,115),
	(2,116),
	(2,117),
	(2,500),
	(2,501),
	(2,1000),
	(2,1001),
	(2,1002),
	(2,1003),
	(2,1004),
	(2,1005),
	(2,1006),
	(2,1007),
	(2,1008),
	(2,1009),
	(2,1010),
	(2,1011),
	(2,1012),
	(2,1013),
	(2,1014),
	(2,1015),
	(2,1016),
	(2,1017),
	(2,1018),
	(2,1019),
	(2,1020),
	(2,1021),
	(2,1022),
	(2,1023),
	(2,1024),
	(2,1025),
	(2,1026),
	(2,1027),
	(2,1028),
	(2,1029),
	(2,1030),
	(2,1031),
	(2,1032),
	(2,1033),
	(2,1034),
	(2,1035),
	(2,1036),
	(2,1037),
	(2,1038),
	(2,1039),
	(2,1040),
	(2,1041),
	(2,1042),
	(2,1043),
	(2,1044),
	(2,1045),
	(2,1046),
	(2,1047),
	(2,1048),
	(2,1049),
	(2,1050),
	(2,1051),
	(2,1052),
	(2,1053),
	(2,1054),
	(2,1055),
	(2,1056),
	(2,1057),
	(2,1058),
	(2,1059),
	(2,1060),
	(3,1),
	(3,2),
	(3,5),
	(3,100),
	(3,101),
	(3,102),
	(3,103),
	(3,104),
	(3,105),
	(3,106),
	(3,107),
	(3,108),
	(3,109),
	(3,110),
	(3,111),
	(3,112),
	(3,113),
	(3,114),
	(3,500),
	(3,501),
	(3,1000),
	(3,1001),
	(3,1002),
	(3,1003),
	(3,1004),
	(3,1006),
	(3,1007),
	(3,1011),
	(3,1012),
	(3,1016),
	(3,1020),
	(3,1024),
	(3,1025),
	(3,1030),
	(3,1035),
	(3,1036),
	(3,1037),
	(3,1039),
	(3,1042),
	(3,1046),
	(3,1049),
	(3,1061),
	(3,1062),
	(3,1063),
	(3,1064),
	(3,1065),
	(3,1066),
	(3,1067),
	(3,1068),
	(3,1069),
	(3,1070),
	(3,1071),
	(3,1072),
	(3,1073),
	(3,1074),
	(3,1075),
	(3,1076),
	(3,1077),
	(3,1078),
	(3,1079),
	(3,1080),
	(3,1081),
	(3,1082),
	(3,1083),
	(3,1084),
	(3,1091),
	(3,1092),
	(3,1093),
	(3,1094),
	(3,1095),
	(3,1096),
	(3,1097),
	(3,1098),
	(3,1099),
	(3,1100),
	(3,1101),
	(3,1102),
	(3,1103),
	(3,1104),
	(3,1105),
	(3,1106),
	(3,1107),
	(3,1108),
	(3,1109),
	(3,1110),
	(3,1111),
	(3,1112),
	(3,1113),
	(3,1114);

/*!40000 ALTER TABLE `sys_role_menu` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table sys_user
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_user`;

CREATE TABLE `sys_user` (
  `user_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint(20) DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '手机号码',
  `sex` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '密码',
  `status` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
  `del_flag` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime DEFAULT NULL COMMENT '最后登录时间',
  `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `imei` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备号（图强绑定使用）',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户信息表';

LOCK TABLES `sys_user` WRITE;
/*!40000 ALTER TABLE `sys_user` DISABLE KEYS */;

INSERT INTO `sys_user` (`user_id`, `dept_id`, `user_name`, `nick_name`, `user_type`, `email`, `phonenumber`, `sex`, `avatar`, `password`, `status`, `del_flag`, `login_ip`, `login_date`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`, `imei`)
VALUES
	(1,103,'admin','超级管理员','00','super-admin@163.com','13800001111','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','114.244.194.171','2025-08-04 09:14:34','admin','2023-04-23 12:07:11','','2025-08-04 09:14:34','管理员',NULL),
	(2,105,'ry','天天洁','00','ry@qq.com','15666666666','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','127.0.0.1','2023-04-23 12:07:11','admin','2023-04-23 12:07:11','',NULL,'测试员',NULL),
	(3,111,'baojie1','保洁1','00','','','1','','$2a$10$CPBukIZtcNhBtkmHwvyPCexpX7Y9vOMmHsiW872vxbR0WUb6YtJGq','0','0','',NULL,'admin','2025-02-13 11:59:12','admin','2025-02-13 14:03:24',NULL,NULL),
	(4,111,'lajifenlei','垃圾分类','00','','','0','','$2a$10$azUGkd0dlHYPRB5MKWP28uLyVrRfqicxyqbS8pX6V5xkURY.M6WNi','0','0','',NULL,'admin','2025-02-13 12:12:42','admin','2025-02-13 14:03:44',NULL,NULL),
	(5,111,'grider','大件网格员','00','','','0','','$2a$10$CVIVopNfElaIv.xszAB/KuMiE78eG//Mj0S7e4YKEWvqLSuEcy3pG','0','0','',NULL,'admin','2025-02-13 12:16:34','',NULL,NULL,NULL),
	(6,111,'fenjian','分拣桶站','00','','','0','','$2a$10$.43rMzY7fitwfklF3dXB5OlBpcvbr6o8lJ77xyqGZ134F1KFOSOKm','0','0','',NULL,'admin','2025-02-13 12:17:11','',NULL,NULL,NULL),
	(7,111,'fjlt','分拣拉桶','00','','','0','','$2a$10$vCfvbvd9.27nPj/QLvE6JeMOI3ryiRk1IWYEiqng3YSZQWgSu1c2q','0','0','',NULL,'admin','2025-02-13 14:04:56','',NULL,'分拣拉桶',NULL),
	(8,112,'zhangsan','张三','00','','15555555555','0','','$2a$10$oVu8Gno3Npbgc4PmSJH3IOiX4GMBfUxp2CxTiIP3zfHsOhrUr/TiC','0','0','',NULL,'admin','2025-08-01 09:27:25','admin','2025-08-01 09:31:12','部门经理',NULL);

/*!40000 ALTER TABLE `sys_user` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table sys_user_post
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_user_post`;

CREATE TABLE `sys_user_post` (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `post_id` bigint(20) NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`,`post_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户与岗位关联表';

LOCK TABLES `sys_user_post` WRITE;
/*!40000 ALTER TABLE `sys_user_post` DISABLE KEYS */;

INSERT INTO `sys_user_post` (`user_id`, `post_id`)
VALUES
	(1,1),
	(2,2),
	(3,4),
	(3,8),
	(4,5),
	(4,9),
	(5,6),
	(6,7),
	(7,7),
	(7,10),
	(8,2);

/*!40000 ALTER TABLE `sys_user_post` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table sys_user_role
# ------------------------------------------------------------

DROP TABLE IF EXISTS `sys_user_role`;

CREATE TABLE `sys_user_role` (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`,`role_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户和角色关联表';

LOCK TABLES `sys_user_role` WRITE;
/*!40000 ALTER TABLE `sys_user_role` DISABLE KEYS */;

INSERT INTO `sys_user_role` (`user_id`, `role_id`)
VALUES
	(1,1),
	(2,2),
	(3,2),
	(4,2),
	(5,2),
	(6,2),
	(7,2),
	(8,3);

/*!40000 ALTER TABLE `sys_user_role` ENABLE KEYS */;
UNLOCK TABLES;



/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
