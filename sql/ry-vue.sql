create database if not exists `ry-vue` DEFAULT CHARACTER SET utf8mb4 DEFAULT COLLATE utf8mb4_unicode_ci;
use `ry-vue`;
# ************************************************************
# Sequel Pro SQL dump
# Version 5446
#
# https://www.sequelpro.com/
# https://github.com/sequelpro/sequelpro
#
# Host: 127.0.0.1 (MySQL 5.7.44)
# Database: ry-vue
# Generation Time: 2024-12-12 13:32:29 +0000
# ************************************************************


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
SET NAMES utf8mb4;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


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



# Dump of table magic_api_backup
# ------------------------------------------------------------

DROP TABLE IF EXISTS `magic_api_backup`;

CREATE TABLE `magic_api_backup` (
                                    `id` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '原对象ID',
                                    `create_date` bigint(20) NOT NULL COMMENT '备份时间',
                                    `tag` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标签',
                                    `type` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '类型',
                                    `name` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '原名称',
                                    `content` blob COMMENT '备份内容',
                                    `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '操作人',
                                    PRIMARY KEY (`id`,`create_date`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;



# Dump of table magic_api_file
# ------------------------------------------------------------

DROP TABLE IF EXISTS `magic_api_file`;

CREATE TABLE `magic_api_file` (
                                  `file_path` varchar(512) COLLATE utf8mb4_unicode_ci NOT NULL,
                                  `file_content` mediumtext COLLATE utf8mb4_unicode_ci,
                                  PRIMARY KEY (`file_path`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

LOCK TABLES `magic_api_file` WRITE;
/*!40000 ALTER TABLE `magic_api_file` DISABLE KEYS */;

INSERT INTO `magic_api_file` (`file_path`, `file_content`)
VALUES
    ('/magic-api/api/','this is directory'),
    ('/magic-api/api/会员信息/','this is directory'),
    ('/magic-api/api/会员信息/group.json','{\n  \"properties\" : { },\n  \"id\" : \"22d963729d2440e38d9ddba57ffe8896\",\n  \"name\" : \"会员信息\",\n  \"type\" : \"api\",\n  \"parentId\" : \"0\",\n  \"path\" : \"user\",\n  \"createTime\" : 1683962295403,\n  \"updateTime\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"paths\" : [ ],\n  \"options\" : [ ]\n}'),
    ('/magic-api/api/会员信息/会员基本信息.ms','{\n  \"properties\" : { },\n  \"id\" : \"2cd1eb82fb414de48d9ddc68486190a2\",\n  \"script\" : null,\n  \"groupId\" : \"22d963729d2440e38d9ddba57ffe8896\",\n  \"name\" : \"会员基本信息\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691889007261,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"baseinfo\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": {\\n        \\\"id\\\": 1,\\n        \\\"picture\\\": null,\\n        \\\"nickName\\\": \\\"小明\\\",\\n        \\\"realName\\\": \\\"小明明\\\",\\n        \\\"gender\\\": \\\"0\\\",\\n        \\\"mobile\\\": \\\"13677778764\\\",\\n        \\\"email\\\": \\\"7483543@qq.com\\\"\\n    },\\n    \\\"timestamp\\\": 1684880714919,\\n    \\\"executeTime\\\": 4\\n}\",\n  \"description\" : \"id,昵称，性别，手机，邮箱,\",\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : {\n    \"name\" : \"\",\n    \"value\" : \"\",\n    \"description\" : \"\",\n    \"required\" : false,\n    \"dataType\" : \"Object\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : \"\",\n    \"error\" : \"\",\n    \"expression\" : \"\",\n    \"children\" : [ {\n      \"name\" : \"code\",\n      \"value\" : \"1\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"message\",\n      \"value\" : \"success\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"String\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"data\",\n      \"value\" : \"\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Object\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ {\n        \"name\" : \"id\",\n        \"value\" : \"WEI1321\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"String\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      }, {\n        \"name\" : \"nickName\",\n        \"value\" : \"不一样的水\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"String\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      }, {\n        \"name\" : \"realName\",\n        \"value\" : \"\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"String\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      }, {\n        \"name\" : \"gender\",\n        \"value\" : \"1\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Integer\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      }, {\n        \"name\" : \"mobile\",\n        \"value\" : \"1323333243\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"String\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      }, {\n        \"name\" : \"email\",\n        \"value\" : \"72834@qq.com\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"String\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      } ]\n    }, {\n      \"name\" : \"timestamp\",\n      \"value\" : \"1684500410911\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Long\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"executeTime\",\n      \"value\" : \"4\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    } ]\n  }\n}\r\n================================\r\nreturn db.selectOne(\"select id,concat(\'VIP8610\', id) uid, picture,nick_name,real_name,gender,mobile,email from edu_member\")\n// return {\n//     desc: \"id,昵称，性别，手机，邮箱,\",\n//     id: \"WEI1321\",\n//     nickName: \"不一样的水\",\n//     realName: \"\",\n//     gender: 1,\n//     mobile: \"1323333243\",\n//     email: \"72834@qq.com\"\n// }'),
    ('/magic-api/api/会员信息/会员订单列表.ms','{\n  \"properties\" : { },\n  \"id\" : \"c3adfced1de04cfaa8635221ba6f64a0\",\n  \"script\" : null,\n  \"groupId\" : \"22d963729d2440e38d9ddba57ffe8896\",\n  \"name\" : \"会员订单列表\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691196066108,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"myOrderList\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": [{\\n        \\\"title\\\": \\\" 初级会计实务, 学习精选\\\",\\n        \\\"createTime\\\": \\\"2023-08-05 08:16:40\\\",\\n        \\\"price\\\": 10900\\n    }],\\n    \\\"timestamp\\\": 1691195845218,\\n    \\\"executeTime\\\": 9\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\nimport org.ssssssss.example.utils.ThreadLocalUtil\n\nvar loginUser = ThreadLocalUtil.getLoginUser();\nvar memberId = loginUser.getId();\n\nvar orderList = db.select(\"\"\"\n    select \n        title,DATE_FORMAT(update_time, \'%Y-%m-%d %H:%i:%S\') create_time,(pay_price/100) price\n    from\n        edu_order\n    where\n        member_id = #{memberId}\n\"\"\");\n\nvar tArr = []\nvar pTitle = []\norderList.forEach(item =>{\n    var title = item.title;\n    if(title) {\n        tArr = title.split(\"\\\\|\")\n        for (ii in tArr) {\n            var tStr = ii.split(\",\")[1];\n            pTitle.push(tStr);\n        }\n    }\n    item.title = pTitle.join(\",\");\n});\n\nreturn orderList'),
    ('/magic-api/api/会员信息/我的考试.ms','{\n  \"properties\" : { },\n  \"id\" : \"e4c28397f1334ce4ba43651ff9a61256\",\n  \"script\" : null,\n  \"groupId\" : \"22d963729d2440e38d9ddba57ffe8896\",\n  \"name\" : \"我的考试\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691202032788,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"myExam\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ {\n    \"name\" : \"subjectId\",\n    \"value\" : null,\n    \"description\" : null,\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": [{\\n        \\\"id\\\": 9,\\n        \\\"title\\\": \\\"初级会计实务全真模拟题(一)\\\",\\n        \\\"createTime\\\": \\\"2023-08-04 22:11:12\\\",\\n        \\\"score\\\": 4.0\\n    }, {\\n        \\\"id\\\": 10,\\n        \\\"title\\\": \\\"初级会计实务全真模拟题(一)\\\",\\n        \\\"createTime\\\": \\\"2023-08-04 22:18:07\\\",\\n        \\\"score\\\": 0.0\\n    }],\\n    \\\"timestamp\\\": 1691198299458,\\n    \\\"executeTime\\\": 4\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\n/**\n * 我的考试 : 获取全真模拟考试记录\n */\nimport org.ssssssss.example.utils.ThreadLocalUtil\n\nvar loginUser = ThreadLocalUtil.getLoginUser();\nvar memberId = loginUser.getId();\n\nvar examList = db.select(\"\"\"\n    select \n        id, title, DATE_FORMAT(create_time, \'%Y-%m-%d %H:%i:%S\') create_time, (objective_score+subjective_score) score\n    from edu_exam where member_id = #{memberId}\n\n    and `type` = \'simulate\'\n    <if test=\"subjectId\">\n    and subject_id = #{subjectId}\n    </if>\n\"\"\");\n\nreturn examList'),
    ('/magic-api/api/会员信息/考试提醒-课程.ms','{\n  \"properties\" : { },\n  \"id\" : \"a7cdde5011434de79d2af5e60f08dfec\",\n  \"script\" : null,\n  \"groupId\" : \"22d963729d2440e38d9ddba57ffe8896\",\n  \"name\" : \"考试提醒-课程\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691886458501,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"examNotice/{subjectId}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"subjectId\",\n    \"value\" : \"6\",\n    \"description\" : null,\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": {\\n        \\\"type\\\": \\\"apply\\\",\\n        \\\"dayNum\\\": 222\\n    },\\n    \\\"timestamp\\\": 1684803901565,\\n    \\\"executeTime\\\": 26\\n}\",\n  \"description\" : \"考试提醒传课程ID\",\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : {\n    \"name\" : \"\",\n    \"value\" : \"\",\n    \"description\" : \"\",\n    \"required\" : false,\n    \"dataType\" : \"Object\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : \"\",\n    \"error\" : \"\",\n    \"expression\" : \"\",\n    \"children\" : [ {\n      \"name\" : \"code\",\n      \"value\" : \"1\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"message\",\n      \"value\" : \"success\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"String\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"data\",\n      \"value\" : \"\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Object\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ {\n        \"name\" : \"type\",\n        \"value\" : \"apply\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"String\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      }, {\n        \"name\" : \"dayNum\",\n        \"value\" : \"222\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Integer\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      } ]\n    }, {\n      \"name\" : \"timestamp\",\n      \"value\" : \"1684803901565\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Long\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"executeTime\",\n      \"value\" : \"26\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    } ]\n  }\n}\r\n================================\r\n/** 返回三种不同状态：报名，打印，考试；剩余天数 */\n\n\nreturn {\n    desc: \'报名，打印，考试: apply print exam\',\n    type: \"apply\", // \n    dayNum: 210\n}'),
    ('/magic-api/api/会员信息/获取已购买课程列表.ms','{\n  \"properties\" : { },\n  \"id\" : \"9ad92bb0639a43b692ad3b8498293827\",\n  \"script\" : null,\n  \"groupId\" : \"22d963729d2440e38d9ddba57ffe8896\",\n  \"name\" : \"获取已购买课程列表\",\n  \"createTime\" : null,\n  \"updateTime\" : 1685431122261,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"buyedSubjectList\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": [{\\n        \\\"id\\\": 6,\\n        \\\"title\\\": \\\"经济法基础\\\",\\n        \\\"type\\\": \\\"subject\\\"\\n    }, {\\n        \\\"id\\\": 7,\\n        \\\"title\\\": \\\"中级会计实务\\\",\\n        \\\"type\\\": \\\"subject\\\"\\n    }],\\n    \\\"timestamp\\\": 1685430984470,\\n    \\\"executeTime\\\": 62\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : {\n    \"name\" : \"\",\n    \"value\" : \"\",\n    \"description\" : \"\",\n    \"required\" : false,\n    \"dataType\" : \"Object\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : \"\",\n    \"error\" : \"\",\n    \"expression\" : \"\",\n    \"children\" : [ {\n      \"name\" : \"code\",\n      \"value\" : \"1\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"message\",\n      \"value\" : \"success\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"String\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"data\",\n      \"value\" : \"\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Array\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ {\n        \"name\" : \"\",\n        \"value\" : \"\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Object\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ {\n          \"name\" : \"id\",\n          \"value\" : \"6\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"Integer\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        }, {\n          \"name\" : \"title\",\n          \"value\" : \"经济法基础\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"String\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        }, {\n          \"name\" : \"type\",\n          \"value\" : \"subject\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"String\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        } ]\n      } ]\n    }, {\n      \"name\" : \"timestamp\",\n      \"value\" : \"1685430984470\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Long\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"executeTime\",\n      \"value\" : \"62\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    } ]\n  }\n}\r\n================================\r\nimport org.ssssssss.example.utils.ThreadLocalUtil\n\nvar loginUser = ThreadLocalUtil.getLoginUser();\nvar memberId = loginUser.getId();\nreturn db.select(\"\"\"\nselect \n    id, title as name, type \nfrom \n    edu_subject_mojor \nwhere \n    id in(select subject_id from edu_subject_expire where member_id=#{memberId})\n\"\"\");'),
    ('/magic-api/api/会员信息/课程到期时间.ms','{\n  \"properties\" : { },\n  \"id\" : \"9e08960546a2404d8bec68f6e400bd17\",\n  \"script\" : null,\n  \"groupId\" : \"22d963729d2440e38d9ddba57ffe8896\",\n  \"name\" : \"课程到期时间\",\n  \"createTime\" : null,\n  \"updateTime\" : 1684500926868,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"subjectExpiration/{subjectId}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"subjectId\",\n    \"value\" : \"1\",\n    \"description\" : null,\n    \"required\" : true,\n    \"dataType\" : \"Long\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": [{\\n        \\\"subjectId\\\": 1,\\n        \\\"subjectTitle\\\": \\\"初级会计职称\\\",\\n        \\\"expirNum\\\": 100\\n    }],\\n    \\\"timestamp\\\": 1684500920825,\\n    \\\"executeTime\\\": 4\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : {\n    \"name\" : \"\",\n    \"value\" : \"\",\n    \"description\" : \"\",\n    \"required\" : false,\n    \"dataType\" : \"Object\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : \"\",\n    \"error\" : \"\",\n    \"expression\" : \"\",\n    \"children\" : [ {\n      \"name\" : \"code\",\n      \"value\" : \"1\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"message\",\n      \"value\" : \"success\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"String\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"data\",\n      \"value\" : \"\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Array\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ {\n        \"name\" : \"\",\n        \"value\" : \"\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Object\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ {\n          \"name\" : \"subjectId\",\n          \"value\" : \"1\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"Integer\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        }, {\n          \"name\" : \"subjectTitle\",\n          \"value\" : \"初级会计职称\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"String\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        }, {\n          \"name\" : \"expirNum\",\n          \"value\" : \"100\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"Integer\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        } ]\n      } ]\n    }, {\n      \"name\" : \"timestamp\",\n      \"value\" : \"1684500920825\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Long\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"executeTime\",\n      \"value\" : \"4\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    } ]\n  }\n}\r\n================================\r\n// 返回列表，已购买的课程有效期时间\nreturn [{\n        subjectId: 1,\n        subjectTitle:\"初级会计职称\",\n        expirNum: 100\n    }\n]'),
    ('/magic-api/api/会员信息/课程数据统计-章节练习-个人中心.ms','{\n  \"properties\" : { },\n  \"id\" : \"65b989b2614c4098b94868fb7ca59b90\",\n  \"script\" : null,\n  \"groupId\" : \"22d963729d2440e38d9ddba57ffe8896\",\n  \"name\" : \"课程数据统计-章节练习-个人中心\",\n  \"createTime\" : null,\n  \"updateTime\" : 1684802535337,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"practiceCount/{subjectId}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"subjectId\",\n    \"value\" : \"1\",\n    \"description\" : null,\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": {\\n        \\\"desc\\\": \\\"课程总共多少题数，(今日练题数，错题数，章节练习正确率)，每日一练打卡数、个人中心(累计练习天、累计答题数，正确率)\\\",\\n        \\\"quesTotal\\\": 1233,\\n        \\\"todayNum\\\": 22,\\n        \\\"wrongNum\\\": 21,\\n        \\\"accuracy\\\": 0.12,\\n        \\\"dailyNum\\\": 132,\\n        \\\"practiseSum\\\": 70,\\n        \\\"sloveSum\\\": 1222,\\n        \\\"allAccuracy\\\": 0.65\\n    },\\n    \\\"timestamp\\\": 1684802118450,\\n    \\\"executeTime\\\": 4\\n}\",\n  \"description\" : \"章节练录统计：课程总共多少题数，(今日练题数，错题数，章节练习正确率)，每日一练打卡数、个人中心(累计练习天、累计答题数，正确率)\",\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : {\n    \"name\" : \"\",\n    \"value\" : \"\",\n    \"description\" : \"\",\n    \"required\" : false,\n    \"dataType\" : \"Object\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : \"\",\n    \"error\" : \"\",\n    \"expression\" : \"\",\n    \"children\" : [ {\n      \"name\" : \"code\",\n      \"value\" : \"1\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"message\",\n      \"value\" : \"success\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"String\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"data\",\n      \"value\" : \"\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Object\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ {\n        \"name\" : \"desc\",\n        \"value\" : \"课程总共多少题数，(今日练题数，错题数，章节练习正确率)，每日一练打卡数、个人中心(累计练习天、累计答题数，正确率)\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"String\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      }, {\n        \"name\" : \"quesTotal\",\n        \"value\" : \"1233\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Integer\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      }, {\n        \"name\" : \"todayNum\",\n        \"value\" : \"22\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Integer\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      }, {\n        \"name\" : \"wrongNum\",\n        \"value\" : \"21\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Integer\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      }, {\n        \"name\" : \"accuracy\",\n        \"value\" : \"0.12\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Double\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      }, {\n        \"name\" : \"dailyNum\",\n        \"value\" : \"132\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Integer\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      }, {\n        \"name\" : \"practiseSum\",\n        \"value\" : \"70\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Integer\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      }, {\n        \"name\" : \"sloveSum\",\n        \"value\" : \"1222\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Integer\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      }, {\n        \"name\" : \"allAccuracy\",\n        \"value\" : \"0.65\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Double\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      } ]\n    }, {\n      \"name\" : \"timestamp\",\n      \"value\" : \"1684801369559\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Long\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"executeTime\",\n      \"value\" : \"26\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    } ]\n  }\n}\r\n================================\r\n\nreturn {\n    desc: \"课程总共多少题数，(今日练题数，错题数，章节练习正确率)，每日一练打卡数、个人中心(累计练习天、累计答题数，正确率)\",\n    quesTotal: 1233,\n    todayNum: 22,\n    wrongNum: 21,\n    accuracy: 0.69,\n    dailyNum: 132,\n    practiseSum: 70,\n    sloveSum: 1222,\n    allAccuracy: 0.65\n}'),
    ('/magic-api/api/会员信息/错题收藏.ms','{\n  \"properties\" : { },\n  \"id\" : \"e53c4de11b084bf2bca4d9fe5c557b4f\",\n  \"script\" : null,\n  \"groupId\" : \"22d963729d2440e38d9ddba57ffe8896\",\n  \"name\" : \"错题收藏\",\n  \"createTime\" : null,\n  \"updateTime\" : 1684806469217,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"errorAndfavor/{subjectId}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"subjectId\",\n    \"value\" : \"1\",\n    \"description\" : null,\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": {\\n        \\\"wrongNum\\\": 156,\\n        \\\"favorNum\\\": 211\\n    },\\n    \\\"timestamp\\\": 1684802426020,\\n    \\\"executeTime\\\": 36\\n}\",\n  \"description\" : \"错题和收藏数据接口，传课程ID\",\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\nreturn {\n    desc: \'错题数wrongNum, 收藏favorNum\',\n    wrongNum: 156,\n    favorNum: 211\n}'),
    ('/magic-api/api/商城/','this is directory'),
    ('/magic-api/api/商城/group.json','{\n  \"properties\" : { },\n  \"id\" : \"8ce9e3cafdf24f2bb9eabb1303821e66\",\n  \"name\" : \"商城\",\n  \"type\" : \"api\",\n  \"parentId\" : \"0\",\n  \"path\" : \"mall\",\n  \"createTime\" : 1684806615025,\n  \"updateTime\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"paths\" : [ ],\n  \"options\" : [ ]\n}'),
    ('/magic-api/api/商城/学习精选.ms','{\n  \"properties\" : { },\n  \"id\" : \"71f62cf5d62c4046b445354f852b3854\",\n  \"script\" : null,\n  \"groupId\" : \"8ce9e3cafdf24f2bb9eabb1303821e66\",\n  \"name\" : \"学习精选\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691197454858,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"studyChoice\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ {\n    \"name\" : \"subjectId\",\n    \"value\" : \"\",\n    \"description\" : null,\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": [{\\n        \\\"id\\\": 3,\\n        \\\"image\\\": \\\"/profile/upload/2023/07/24/截屏2023-07-24 下午8.56.04_20230724205747A004.png\\\",\\n        \\\"title\\\": \\\"学习精选\\\",\\n        \\\"price\\\": \\\"10.00\\\",\\n        \\\"buyNum\\\": 0\\n    }, {\\n        \\\"id\\\": 4,\\n        \\\"image\\\": \\\"/profile/upload/2023/07/24/截屏2023-07-24 下午8.56.04_20230724205747A004.png\\\",\\n        \\\"title\\\": \\\"学习精选-02\\\",\\n        \\\"price\\\": \\\"10.00\\\",\\n        \\\"buyNum\\\": 0\\n    }],\\n    \\\"timestamp\\\": 1691196913902,\\n    \\\"executeTime\\\": 3\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : {\n    \"name\" : \"\",\n    \"value\" : \"\",\n    \"description\" : \"\",\n    \"required\" : false,\n    \"dataType\" : \"Object\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : \"\",\n    \"error\" : \"\",\n    \"expression\" : \"\",\n    \"children\" : [ {\n      \"name\" : \"code\",\n      \"value\" : \"1\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"message\",\n      \"value\" : \"success\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"String\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"data\",\n      \"value\" : \"\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Array\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ {\n        \"name\" : \"\",\n        \"value\" : \"\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Object\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ {\n          \"name\" : \"id\",\n          \"value\" : \"1\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"Integer\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        }, {\n          \"name\" : \"title\",\n          \"value\" : \"初级会计实务\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"String\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        }, {\n          \"name\" : \"price\",\n          \"value\" : \"80\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"Integer\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        }, {\n          \"name\" : \"buyNum\",\n          \"value\" : \"1\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"Integer\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        } ]\n      } ]\n    }, {\n      \"name\" : \"timestamp\",\n      \"value\" : \"1684879770663\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Long\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"executeTime\",\n      \"value\" : \"6\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    } ]\n  }\n}\r\n================================\r\nimport org.ssssssss.example.utils.ThreadLocalUtil\n\n/**\n * 获取当前用户课程再查出对应课程的所有精选商品\n * 查询是否已购买标识\n * */ \nvar loginUser = ThreadLocalUtil.getLoginUser();\nvar memberId = loginUser.getId();\n\n\nvar productList = db.select(\"\"\"\nselect \n    id,image,title,sub_title,FORMAT((price/100), 2) price,ifnull(buy_num,0) buy_num\nfrom \n    edu_product \nwhere \n    type = \'study\' \n    and subject_id in\n        (SELECT\n	        subject_id\n        FROM\n            edu_subject_expire\n        WHERE\n            member_id = #{memberId}\n            and (expire_time is null or expire_time > now())\n    )\n    <if test=\"subjectId\">\n    and subject_id=#{subjectId}\n    </if>\n\n\"\"\");\n\nreturn productList;'),
    ('/magic-api/api/微信小程序/','this is directory'),
    ('/magic-api/api/微信小程序/group.json','{\n  \"properties\" : { },\n  \"id\" : \"4737dad1a98d4ea0852c609258a69498\",\n  \"name\" : \"微信小程序\",\n  \"type\" : \"api\",\n  \"parentId\" : \"0\",\n  \"path\" : \"miniprogram\",\n  \"createTime\" : 1683380002567,\n  \"updateTime\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"paths\" : [ ],\n  \"options\" : [ ]\n}'),
    ('/magic-api/api/微信小程序/登录.ms','{\n  \"properties\" : { },\n  \"id\" : \"a071ae9548bc411889083194e68f986b\",\n  \"script\" : null,\n  \"groupId\" : \"4737dad1a98d4ea0852c609258a69498\",\n  \"name\" : \"登录\",\n  \"createTime\" : null,\n  \"updateTime\" : 1683463432210,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"login\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": -1,\\n    \\\"message\\\": \\\"系统内部出现错误\\\",\\n    \\\"data\\\": null,\\n    \\\"timestamp\\\": 1683463390057,\\n    \\\"executeTime\\\": 59\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\nimport weapp;\nimport \'@/miniprogram/getService\' as getService\n\ntry{\n    var wxService = getService();\n    var session = wxService.getUserService().getSessionInfo(code);\n    var sessionKey = session.getSessionKey(); // sessionKey可以缓存到redis\n    // 登录接口，code从小程序来的，只能获取openid： weapp.login(wxService,code).getOpenid();\n    // 获取手机号接口，参数在小程序端获取并post： wxService.getUserService().getPhoneNoInfo(sessionKey,encryptedData,iv);\n    // 获取用户昵称，参数在小程序端获取并post：wxService.getUserService().getUserInfo(sessionKey,encryptedData,iv)\n}catch(e){\n    return e.getMessage()\n}'),
    ('/magic-api/api/测试接口/','this is directory'),
    ('/magic-api/api/测试接口/deleteTest.ms','{\n  \"properties\" : { },\n  \"id\" : \"976da047f02f442c91d14750ebfc273b\",\n  \"script\" : null,\n  \"groupId\" : \"84ddae1a7fe74b3a8279c57e786080b7\",\n  \"name\" : \"deleteTest\",\n  \"createTime\" : 1691762698580,\n  \"updateTime\" : null,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"deleteTest\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ ],\n  \"responseBody\" : null,\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\ndb.table(\'edu_question_paper_test\').where().and().eq(\'id\', 1).delete()\n\nreturn \'Hello magic-api\''),
    ('/magic-api/api/测试接口/group.json','{\n  \"properties\" : { },\n  \"id\" : \"84ddae1a7fe74b3a8279c57e786080b7\",\n  \"name\" : \"测试接口\",\n  \"type\" : \"api\",\n  \"parentId\" : \"0\",\n  \"path\" : \"test\",\n  \"createTime\" : 1691762603195,\n  \"updateTime\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"paths\" : [ ],\n  \"options\" : [ ]\n}'),
    ('/magic-api/api/章节练习/','this is directory'),
    ('/magic-api/api/章节练习/group.json','{\n  \"properties\" : { },\n  \"id\" : \"195556422bc44717b303f66117c2591b\",\n  \"name\" : \"章节练习\",\n  \"type\" : \"api\",\n  \"parentId\" : \"0\",\n  \"path\" : \"chapterPractice\",\n  \"createTime\" : null,\n  \"updateTime\" : 1684882998930,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"paths\" : [ ],\n  \"options\" : [ ]\n}'),
    ('/magic-api/api/章节练习/章节树列表.ms','{\n  \"properties\" : { },\n  \"id\" : \"1685d4f675d7416a8b6d06ac69cf7c68\",\n  \"script\" : null,\n  \"groupId\" : \"195556422bc44717b303f66117c2591b\",\n  \"name\" : \"章节树列表\",\n  \"createTime\" : null,\n  \"updateTime\" : 1684893564147,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"treeList/{subjectId}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"subjectId\",\n    \"value\" : \"6\",\n    \"description\" : null,\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": [{\\n        \\\"id\\\": 1,\\n        \\\"pid\\\": 0,\\n        \\\"subjectId\\\": 6,\\n        \\\"title\\\": \\\"第一章：总论\\\",\\n        \\\"children\\\": [{\\n            \\\"id\\\": 9,\\n            \\\"pid\\\": 1,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第一节：法律基础\\\"\\n        }, {\\n            \\\"id\\\": 10,\\n            \\\"pid\\\": 1,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第二节：经济纠纷的解决途径\\\"\\n        }, {\\n            \\\"id\\\": 11,\\n            \\\"pid\\\": 1,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第三节：法律责任\\\"\\n        }]\\n    }, {\\n        \\\"id\\\": 2,\\n        \\\"pid\\\": 0,\\n        \\\"subjectId\\\": 6,\\n        \\\"title\\\": \\\"第二章：会计法律制度\\\",\\n        \\\"children\\\": [{\\n            \\\"id\\\": 12,\\n            \\\"pid\\\": 2,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第一节：会计法律制度概述\\\"\\n        }, {\\n            \\\"id\\\": 13,\\n            \\\"pid\\\": 2,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第二节：会计核算与监督\\\"\\n        }, {\\n            \\\"id\\\": 14,\\n            \\\"pid\\\": 2,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第三节：会计机构和会计人员\\\"\\n        }, {\\n            \\\"id\\\": 15,\\n            \\\"pid\\\": 2,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第四节:会计职业道德\\\"\\n        }, {\\n            \\\"id\\\": 16,\\n            \\\"pid\\\": 2,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第五节:违反会计法律制度的法律责任\\\"\\n        }]\\n    }, {\\n        \\\"id\\\": 3,\\n        \\\"pid\\\": 0,\\n        \\\"subjectId\\\": 6,\\n        \\\"title\\\": \\\"第三章：支付结算法律制度\\\",\\n        \\\"children\\\": [{\\n            \\\"id\\\": 17,\\n            \\\"pid\\\": 3,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第一节：支付结算概述\\\"\\n        }, {\\n            \\\"id\\\": 18,\\n            \\\"pid\\\": 3,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第二节：银行结算账户\\\"\\n        }, {\\n            \\\"id\\\": 19,\\n            \\\"pid\\\": 3,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第三节：票据\\\"\\n        }, {\\n            \\\"id\\\": 20,\\n            \\\"pid\\\": 3,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第四节：银行卡\\\"\\n        }, {\\n            \\\"id\\\": 21,\\n            \\\"pid\\\": 3,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第五节：网上支付\\\"\\n        }, {\\n            \\\"id\\\": 22,\\n            \\\"pid\\\": 3,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第六节：结算方式和其他支付工具\\\"\\n        }, {\\n            \\\"id\\\": 23,\\n            \\\"pid\\\": 3,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第七节：结算纪律与法律责任\\\"\\n        }]\\n    }, {\\n        \\\"id\\\": 4,\\n        \\\"pid\\\": 0,\\n        \\\"subjectId\\\": 6,\\n        \\\"title\\\": \\\"第四章：增值税、消费税法律制度\\\",\\n        \\\"children\\\": [{\\n            \\\"id\\\": 24,\\n            \\\"pid\\\": 4,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第一节:税收法律制度概述\\\"\\n        }, {\\n            \\\"id\\\": 25,\\n            \\\"pid\\\": 4,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第二节：增值税法律制度\\\"\\n        }, {\\n            \\\"id\\\": 26,\\n            \\\"pid\\\": 4,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第三节：消费税法律制度\\\"\\n        }]\\n    }, {\\n        \\\"id\\\": 5,\\n        \\\"pid\\\": 0,\\n        \\\"subjectId\\\": 6,\\n        \\\"title\\\": \\\"第五章：企业所得税、个人所得税法律制度\\\",\\n        \\\"children\\\": [{\\n            \\\"id\\\": 27,\\n            \\\"pid\\\": 5,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第一节：企业所得税法律制度\\\"\\n        }, {\\n            \\\"id\\\": 28,\\n            \\\"pid\\\": 5,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第二节：个人所得税法律制度\\\"\\n        }]\\n    }, {\\n        \\\"id\\\": 6,\\n        \\\"pid\\\": 0,\\n        \\\"subjectId\\\": 6,\\n        \\\"title\\\": \\\"第六章：其他税收法律制度\\\",\\n        \\\"children\\\": [{\\n            \\\"id\\\": 29,\\n            \\\"pid\\\": 6,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第一节：房产税法律制度\\\"\\n        }, {\\n            \\\"id\\\": 30,\\n            \\\"pid\\\": 6,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第二节：契税法律制度\\\"\\n        }, {\\n            \\\"id\\\": 31,\\n            \\\"pid\\\": 6,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第三节：土地增值税法律制度\\\"\\n        }, {\\n            \\\"id\\\": 32,\\n            \\\"pid\\\": 6,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第四节：城镇土地使用税法律制度\\\"\\n        }, {\\n            \\\"id\\\": 33,\\n            \\\"pid\\\": 6,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第五节：车船税法律制度\\\"\\n        }, {\\n            \\\"id\\\": 34,\\n            \\\"pid\\\": 6,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第六节：印花税法律制度\\\"\\n        }, {\\n            \\\"id\\\": 35,\\n            \\\"pid\\\": 6,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第七节：资源税法律制度\\\"\\n        }, {\\n            \\\"id\\\": 36,\\n            \\\"pid\\\": 6,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第八节：其他相关税收法律制度\\\"\\n        }]\\n    }, {\\n        \\\"id\\\": 7,\\n        \\\"pid\\\": 0,\\n        \\\"subjectId\\\": 6,\\n        \\\"title\\\": \\\"第七章：税收征收管理法律制度\\\",\\n        \\\"children\\\": [{\\n            \\\"id\\\": 37,\\n            \\\"pid\\\": 7,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第一节：税收征收管理法概述\\\"\\n        }, {\\n            \\\"id\\\": 38,\\n            \\\"pid\\\": 7,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第二节：税务管理\\\"\\n        }, {\\n            \\\"id\\\": 39,\\n            \\\"pid\\\": 7,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第三节：税款征收与税务检查\\\"\\n        }, {\\n            \\\"id\\\": 40,\\n            \\\"pid\\\": 7,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第四节：税务行政复议\\\"\\n        }, {\\n            \\\"id\\\": 41,\\n            \\\"pid\\\": 7,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第五节：税收法律责任\\\"\\n        }]\\n    }, {\\n        \\\"id\\\": 8,\\n        \\\"pid\\\": 0,\\n        \\\"subjectId\\\": 6,\\n        \\\"title\\\": \\\"第八章：劳动合同与社会保险法律制度\\\",\\n        \\\"children\\\": [{\\n            \\\"id\\\": 42,\\n            \\\"pid\\\": 8,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第一节：劳动合同法律制度\\\"\\n        }, {\\n            \\\"id\\\": 43,\\n            \\\"pid\\\": 8,\\n            \\\"subjectId\\\": 6,\\n            \\\"title\\\": \\\"第二节：社会保险法律制度\\\"\\n        }]\\n    }],\\n    \\\"timestamp\\\": 1684885801081,\\n    \\\"executeTime\\\": 10\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : {\n    \"name\" : \"\",\n    \"value\" : \"\",\n    \"description\" : \"\",\n    \"required\" : false,\n    \"dataType\" : \"Object\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : \"\",\n    \"error\" : \"\",\n    \"expression\" : \"\",\n    \"children\" : [ {\n      \"name\" : \"code\",\n      \"value\" : \"1\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"message\",\n      \"value\" : \"success\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"String\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"data\",\n      \"value\" : \"\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Array\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ {\n        \"name\" : \"\",\n        \"value\" : \"\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Object\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ {\n          \"name\" : \"id\",\n          \"value\" : \"1\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"Integer\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        }, {\n          \"name\" : \"pid\",\n          \"value\" : \"0\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"Integer\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        }, {\n          \"name\" : \"subjectId\",\n          \"value\" : \"6\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"Integer\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        }, {\n          \"name\" : \"title\",\n          \"value\" : \"第一章：总论\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"String\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        }, {\n          \"name\" : \"children\",\n          \"value\" : \"\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"Array\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ {\n            \"name\" : \"\",\n            \"value\" : \"\",\n            \"description\" : \"\",\n            \"required\" : false,\n            \"dataType\" : \"Object\",\n            \"type\" : null,\n            \"defaultValue\" : null,\n            \"validateType\" : \"\",\n            \"error\" : \"\",\n            \"expression\" : \"\",\n            \"children\" : [ {\n              \"name\" : \"id\",\n              \"value\" : \"9\",\n              \"description\" : \"\",\n              \"required\" : false,\n              \"dataType\" : \"Integer\",\n              \"type\" : null,\n              \"defaultValue\" : null,\n              \"validateType\" : \"\",\n              \"error\" : \"\",\n              \"expression\" : \"\",\n              \"children\" : [ ]\n            }, {\n              \"name\" : \"pid\",\n              \"value\" : \"1\",\n              \"description\" : \"\",\n              \"required\" : false,\n              \"dataType\" : \"Integer\",\n              \"type\" : null,\n              \"defaultValue\" : null,\n              \"validateType\" : \"\",\n              \"error\" : \"\",\n              \"expression\" : \"\",\n              \"children\" : [ ]\n            }, {\n              \"name\" : \"subjectId\",\n              \"value\" : \"6\",\n              \"description\" : \"\",\n              \"required\" : false,\n              \"dataType\" : \"Integer\",\n              \"type\" : null,\n              \"defaultValue\" : null,\n              \"validateType\" : \"\",\n              \"error\" : \"\",\n              \"expression\" : \"\",\n              \"children\" : [ ]\n            }, {\n              \"name\" : \"title\",\n              \"value\" : \"第一节：法律基础\",\n              \"description\" : \"\",\n              \"required\" : false,\n              \"dataType\" : \"String\",\n              \"type\" : null,\n              \"defaultValue\" : null,\n              \"validateType\" : \"\",\n              \"error\" : \"\",\n              \"expression\" : \"\",\n              \"children\" : [ ]\n            } ]\n          } ]\n        } ]\n      } ]\n    }, {\n      \"name\" : \"timestamp\",\n      \"value\" : \"1684885801081\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Long\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"executeTime\",\n      \"value\" : \"10\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    } ]\n  }\n}\r\n================================\r\nvar list = db.select(\"select id,pid,subject_id,title from edu_subject_chapter where subject_id = #{subjectId}\");\n\nvar parent = list.filter(item => item.pid == 0)\n.each(it => {\n    it.children = list.filter(itt => itt.pid == it.id);\n})\n\nreturn parent;'),
    ('/magic-api/api/系统设置/','this is directory'),
    ('/magic-api/api/系统设置/group.json','{\n  \"properties\" : { },\n  \"id\" : \"527d03c57e7e4b4dace66242ce327c18\",\n  \"name\" : \"系统设置\",\n  \"type\" : \"api\",\n  \"parentId\" : \"0\",\n  \"path\" : \"setting\",\n  \"createTime\" : 1683193144055,\n  \"updateTime\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"paths\" : [ ],\n  \"options\" : [ ]\n}'),
    ('/magic-api/api/系统设置/获取字典数据.ms','{\n  \"properties\" : { },\n  \"id\" : \"18679c1f75284ce6be0119e46e604031\",\n  \"script\" : null,\n  \"groupId\" : \"527d03c57e7e4b4dace66242ce327c18\",\n  \"name\" : \"获取字典数据\",\n  \"createTime\" : null,\n  \"updateTime\" : 1690520326577,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"dict/{dictType}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"dictType\",\n    \"value\" : \"edu_question_from\",\n    \"description\" : null,\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": [{\\n        \\\"dictLabel\\\": \\\"历年真题\\\",\\n        \\\"dictValue\\\": \\\"real\\\",\\n        \\\"dictCode\\\": 113\\n    }, {\\n        \\\"dictLabel\\\": \\\"学习精选\\\",\\n        \\\"dictValue\\\": \\\"study\\\",\\n        \\\"dictCode\\\": 114\\n    }, {\\n        \\\"dictLabel\\\": \\\"全真模拟\\\",\\n        \\\"dictValue\\\": \\\"simulate\\\",\\n        \\\"dictCode\\\": 115\\n    }, {\\n        \\\"dictLabel\\\": \\\"章节试题\\\",\\n        \\\"dictValue\\\": \\\"practise\\\",\\n        \\\"dictCode\\\": 116\\n    }, {\\n        \\\"dictLabel\\\": \\\"智能模考\\\",\\n        \\\"dictValue\\\": \\\"mind\\\",\\n        \\\"dictCode\\\": 121\\n    }],\\n    \\\"timestamp\\\": 1690520315099,\\n    \\\"executeTime\\\": 4\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\nreturn db.table(\'sys_dict_data\')\n.columns(\'dict_label\', \'dict_value\', \'dict_code\')\n.where().and().eq(\'dict_type\', dictType)\n.select();'),
    ('/magic-api/api/系统设置/获取考试时间.ms','{\n  \"properties\" : { },\n  \"id\" : \"bf01460d27b44fd3a59e6a301e1fa427\",\n  \"script\" : null,\n  \"groupId\" : \"527d03c57e7e4b4dace66242ce327c18\",\n  \"name\" : \"获取考试时间\",\n  \"createTime\" : null,\n  \"updateTime\" : 1684501139962,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"examList\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ ],\n  \"responseBody\" : null,\n  \"description\" : \"获到考试地区时间表，包涵报名，打印准考证，考试提醒\",\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\nreturn [{\n    \n}\n]'),
    ('/magic-api/api/系统设置/获取通知.ms','{\n  \"properties\" : { },\n  \"id\" : \"copy1683202962523d84833\",\n  \"script\" : null,\n  \"groupId\" : \"527d03c57e7e4b4dace66242ce327c18\",\n  \"name\" : \"获取通知\",\n  \"createTime\" : null,\n  \"updateTime\" : 1684762379063,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"notice\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": [{\\n        \\\"notice_id\\\": 1,\\n        \\\"notice_title\\\": \\\"温馨提醒：2018-07-01 若依新版本发布啦\\\"\\n    }, {\\n        \\\"notice_id\\\": 3,\\n        \\\"notice_title\\\": \\\"初级会计职称最新2022年上半年题库资料更新\\\"\\n    }],\\n    \\\"timestamp\\\": 1684761634963,\\n    \\\"executeTime\\\": 3\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : {\n    \"name\" : \"\",\n    \"value\" : \"\",\n    \"description\" : \"\",\n    \"required\" : false,\n    \"dataType\" : \"Object\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : \"\",\n    \"error\" : \"\",\n    \"expression\" : \"\",\n    \"children\" : [ {\n      \"name\" : \"code\",\n      \"value\" : \"1\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"message\",\n      \"value\" : \"success\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"String\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"data\",\n      \"value\" : \"\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Array\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ {\n        \"name\" : \"\",\n        \"value\" : \"\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Object\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ {\n          \"name\" : \"notice_id\",\n          \"value\" : \"3\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"Integer\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        }, {\n          \"name\" : \"notice_title\",\n          \"value\" : \"初级会计职称最新2022年上半年题库资料更新\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"String\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        } ]\n      } ]\n    }, {\n      \"name\" : \"timestamp\",\n      \"value\" : \"1684760332572\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Long\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"executeTime\",\n      \"value\" : \"5\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    } ]\n  }\n}\r\n================================\r\nreturn db.select(\'select Notice_id, notice_title from sys_notice where notice_type = 2\')\n//select(\"select notice_id, notice_title from sys_notice where notice_type=2 order by notice_id desc\")'),
    ('/magic-api/api/系统设置/获取首页广告banner.ms','{\n  \"properties\" : { },\n  \"id\" : \"ee333cc07d144a2396d95c8566366046\",\n  \"script\" : null,\n  \"groupId\" : \"527d03c57e7e4b4dace66242ce327c18\",\n  \"name\" : \"获取首页广告banner\",\n  \"createTime\" : null,\n  \"updateTime\" : 1684797657642,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"banners\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": [{\\n        \\\"image\\\": \\\"/image/aa\\\"\\n    }],\\n    \\\"timestamp\\\": 1684797602290,\\n    \\\"executeTime\\\": 7\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : {\n    \"name\" : \"\",\n    \"value\" : \"\",\n    \"description\" : \"\",\n    \"required\" : false,\n    \"dataType\" : \"Object\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : \"\",\n    \"error\" : \"\",\n    \"expression\" : \"\",\n    \"children\" : [ {\n      \"name\" : \"code\",\n      \"value\" : \"1\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"message\",\n      \"value\" : \"success\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"String\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"data\",\n      \"value\" : \"\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Array\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ {\n        \"name\" : \"\",\n        \"value\" : \"\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Object\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ {\n          \"name\" : \"image\",\n          \"value\" : \"/image/aa\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"String\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ ]\n        } ]\n      } ]\n    }, {\n      \"name\" : \"timestamp\",\n      \"value\" : \"1684797569972\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Long\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"executeTime\",\n      \"value\" : \"7\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    } ]\n  }\n}\r\n================================\r\nimport com.alibaba.fastjson.JSONArray\nimport com.alibaba.fastjson.JSON\n\nvar bannerObj = db.selectOne(\"select conf_json from edu_setting_front where conf_identify=\'banner\'\")\n\nreturn bannerObj.confJson::json'),
    ('/magic-api/api/试卷考试/','this is directory'),
    ('/magic-api/api/试卷考试/group.json','{\n  \"properties\" : { },\n  \"id\" : \"4eb1c13c01c04a009a240022cbdececa\",\n  \"name\" : \"试卷考试\",\n  \"type\" : \"api\",\n  \"parentId\" : \"0\",\n  \"path\" : \"exam\",\n  \"createTime\" : 1685576469021,\n  \"updateTime\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"paths\" : [ ],\n  \"options\" : [ ]\n}'),
    ('/magic-api/api/试卷考试/交卷.ms','{\n  \"properties\" : { },\n  \"id\" : \"38411dd2fe9f4a898aff4bc35ad7463e\",\n  \"script\" : null,\n  \"groupId\" : \"4eb1c13c01c04a009a240022cbdececa\",\n  \"name\" : \"交卷\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691228196530,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"handPaper/{examId}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"examId\",\n    \"value\" : \"10\",\n    \"description\" : null,\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": {\\n        \\\"objScore\\\": {\\n            \\\"sumSco\\\": 0,\\n            \\\"trueNum\\\": 0\\n        },\\n        \\\"queScore\\\": {\\n            \\\"radio\\\": 2,\\n            \\\"multiple\\\": 2,\\n            \\\"indefinite\\\": 2,\\n            \\\"judge\\\": 2,\\n            \\\"subjective\\\": 10\\n        }\\n    },\\n    \\\"timestamp\\\": 1691228186494,\\n    \\\"executeTime\\\": 16\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\nimport java.time.ZoneOffset\nimport java.time.LocalDateTime\n/** \n * ----- 交卷计算分数\n * actual_time 实际用时\n * score 得分,\n * incomp_count 未作题数,\n * comp_count 已作题数,\n * objective_count 客观题数,\n * objective_score 客观题得分,\n * paper_time 交卷时间:不为空则考试结束,\n * subjective_score 主观题得分,\n **/ \n\n/**\n * 判断是否已交卷，已交卷不再重新计算，判断条件为:交卷时间不为空\n */\n// examId\nvar exam = db.table(\'edu_exam\').where().eq(\'id\',examId).selectOne();\nif (exam.actualTime){\n    \n    // 已交卷\n    return \'已交卷\';\n}\nvar subjectId = exam.subjectId;\nvar paperId = exam.paperId;\n\n// 单选题 radio, 多选题 multiple, 不定选题 indefinite, 判断题 judge, 主观题 subjective\n// 试题分值 edu_setting_question subject_id test_type(radio,multiple,indefinite,) score\nvar queScore = db.selectOne(\"\"\"\nSELECT (SELECT score from edu_setting_question where test_type = \'radio\' and subject_id = #{subjectId}) radio,\n(SELECT score from edu_setting_question where test_type = \'multiple\' and subject_id = #{subjectId}) multiple,\n(SELECT score from edu_setting_question where test_type = \'indefinite\' and subject_id = #{subjectId}) indefinite,\n(SELECT score from edu_setting_question where test_type = \'judge\' and subject_id = #{subjectId}) judge,\n(SELECT score from edu_setting_question where test_type = \'subjective\' and subject_id = #{subjectId}) subjective\n\"\"\");\nvar radioScore = queScore.radio;\nvar multipleScore = queScore.multiple;\nvar indefiniteScore = queScore.indefinite;\nvar judgeScore = queScore.judge;\nvar subjectiveScore = queScore.subjective;\n\n// 查询试卷试题数 edu_question_paper [edu_question_paper_test paper_id test_id] \n// [edu_question_test type 单选/多选/判断/不定选择/主观]\n/**\n * 查询总题数，已作题数: 计算[未作题数]\n */\n// 总题数\nvar allNum = db.selectInt(\"select count(1) num from edu_question_paper_test where paper_id=#{paperId}\"); \n\n// 已作题数\nvar alredyNum = db.selectInt(\"select count(1) from edu_exam_answer where exam_id=#{examId}\"); \n\n// 未作题数\nvar unNum = allNum - alredyNum;\n\n// 客观题数\nvar objectiveCount = db.selectInt(\"\"\"\n    select \n        count(1) num\n    from \n        (SELECT \n            a.id,b.type\n            from ( select id, test_id from edu_question_paper_test where paper_id=#{paperId}) a left join edu_question_test b on a.test_id = b.id\n        ) c\n    where \n        c.type in(\'radio\', \'multiple\', \'indefinite\', \'judge\')\n\"\"\");\n\n/**\n * 客观题得分;\n * 题类型: 单选题 radio, 多选题 multiple, 不定选题 indefinite, 判断题 judge, 主观题 subjective\n * 主观题: 用户自已填写\n * 计算各个类型题目正确题数，乘于类型题目分值\n */\nvar objScore = db.selectOne(\n\"\"\"\nSELECT\n	ifnull(sum(case type WHEN \'radio\' then num*#{radioScore} \n                    WHEN \'multiple\' then num*#{multipleScore} \n                    WHEN \'indefinite\' then num *#{indefiniteScore} \n                    WHEN type = \'judge\' then num *#{judgeScore} else 0 end), 0) sum_sco,\n                    ifnull(sum(1), 0) true_num\nFROM	\n	(SELECT\n		b.type, count(1) num\n	FROM\n		(SELECT \n			answer, test_id\n		FROM\n			edu_exam_answer						\n		WHERE exam_id=#{examId}\n		) a \n		INNER JOIN edu_question_test b on a.test_id = b.id and b.type in(\'radio\', \'multiple\', \'indefinite\', \'judge\')\n	WHERE a.answer = b.answer\n	GROUP BY b.type\n	) c\n\"\"\");\n\n\n/** {{实际用时}} 当前时间 - 考试创建时间 */\nvar nowTimeMs = Calendar.getInstance().getTimeInMillis();\nvar cTimeMs = exam.createTime.toInstant(ZoneOffset.ofHours(8)).toEpochMilli();\nvar actualTime = (nowTimeMs - cTimeMs)/1000; // 单位秒\n\n/** {{得分}} 答对是题数 * 对应类型分数值 累加  */\nvar sumSco = objScore.sumSco + exam.subjectiveScore;\n\n/** {{未作题数}} */\n/** {{已作题数}} */\n/** {{作对客观题数}} */\n/** {{客观题得分}} */\n/** {{交卷时间}} */\n/** {{主观题得分}} */\nvar examUpdateObj = {\n    id: examId,\n    actual_time: actualTime, // 实际用时\n    score: sumSco, // 得分 - 所有得分\n    incomp_count: unNum, // 未作题数\n    comp_count: alredyNum, // 已作题数\n    objective_count: objectiveCount, // 客观题数\n    objective_score: objScore.sumSco, // 客观题得分\n    obj_true_count: objScore.trueNum, // 正确客观题数\n    paper_time: Calendar.getInstance().getTime(), // 交卷时间 - 当前时间\n}\n\n\n\ndb.table(\'edu_exam\').primary(\'id\').update(examUpdateObj);\n\nreturn \"ok\";//{objectiveCount,sumSco, objScore,examUpdateObj}'),
    ('/magic-api/api/试卷考试/作题记录列表.ms','{\n  \"properties\" : { },\n  \"id\" : \"e417327c2fc84513b2e7fdf3f788bd81\",\n  \"script\" : null,\n  \"groupId\" : \"4eb1c13c01c04a009a240022cbdececa\",\n  \"name\" : \"作题记录列表\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691226772510,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"examLog/{subjectId}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ {\n    \"name\" : \"type\",\n    \"value\" : \"study\",\n    \"description\" : null,\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"title\",\n    \"value\" : \"\",\n    \"description\" : null,\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"subjectId\",\n    \"value\" : \"0\",\n    \"description\" : \"课程ID\",\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": -1,\\n    \\\"message\\\": \\\"系统内部出现错误\\\",\\n    \\\"data\\\": null,\\n    \\\"timestamp\\\": 1691226746978,\\n    \\\"executeTime\\\": 111\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\nimport org.ssssssss.example.utils.ThreadLocalUtil\nvar loginUser = ThreadLocalUtil.getLoginUser(); \nvar memberId = loginUser.id;\n\nvar examList = db.select(\"\"\"\nselect \n    id, type, title, incomp_count, comp_count, obj_true_count, objective_count, actual_time, score,\n    DATE_FORMAT(create_time, \'%Y-%m-%d %H:%i:%S\') create_time\nfrom \n    edu_exam\nwhere \n    member_id = #{memberId}\n    <if test=\"subjectId and subjectId != \'0\'\">\n    and subject_id = #{subjectId}\n    </if>\n    <if test=\"type\"> and type = #{type}</if>\n    <if test=\"title\"> and title like concat(\"%\",#{title}, \"%\")</if>\n\"\"\");\nreturn examList'),
    ('/magic-api/api/试卷考试/作题选择答案.ms','{\n  \"properties\" : { },\n  \"id\" : \"1bdb4e89675840bb9ef9f25b602ff137\",\n  \"script\" : null,\n  \"groupId\" : \"4eb1c13c01c04a009a240022cbdececa\",\n  \"name\" : \"作题选择答案\",\n  \"createTime\" : null,\n  \"updateTime\" : 1690413139611,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"doAnswer/{examId}/{testId}\",\n  \"method\" : \"POST\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"{\\\"answer\\\": 2}\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"testId\",\n    \"value\" : \"1\",\n    \"description\" : \"试题ID\",\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"examId\",\n    \"value\" : \"4\",\n    \"description\" : \"考试ID\",\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": \\\"ok\\\",\\n    \\\"timestamp\\\": 1688548824080,\\n    \\\"executeTime\\\": 18\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : {\n    \"name\" : \"\",\n    \"value\" : \"\",\n    \"description\" : \"\",\n    \"required\" : false,\n    \"dataType\" : \"Object\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : \"\",\n    \"error\" : \"\",\n    \"expression\" : \"\",\n    \"children\" : [ {\n      \"name\" : \"code\",\n      \"value\" : \"1\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"message\",\n      \"value\" : \"success\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"String\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"data\",\n      \"value\" : \"ok\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"String\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"timestamp\",\n      \"value\" : \"1688548120865\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Long\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"executeTime\",\n      \"value\" : \"17\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    } ]\n  }\n}\r\n================================\r\n// 存在替换，不存在插入\nvar row = db.table(\'edu_exam_answer\')\n    .where().and().eq(\'exam_id\',examId).and().eq(\'test_id\',testId)\n    .selectOne();\n\nif(row) {\n    db.table(\'edu_exam_answer\')\n    .primary(\'id\')\n    .update({id:row.id, answer:body.answer});\n} else {\n    db.table(\'edu_exam_answer\').insert({\n        test_id:testId,\n        exam_id:examId,\n        answer: body.answer\n    });\n}\nreturn row;//\'Hello magic-api\'+answer+\'-\'+testId;'),
    ('/magic-api/api/试卷考试/创建智能模试试卷.ms','{\n  \"properties\" : { },\n  \"id\" : \"b86fd94c6aa142adaa77d00da7e58427\",\n  \"script\" : null,\n  \"groupId\" : \"4eb1c13c01c04a009a240022cbdececa\",\n  \"name\" : \"创建智能模试试卷\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691504463044,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"createMindPaper\",\n  \"method\" : \"POST\",\n  \"parameters\" : [ {\n    \"name\" : \"num\",\n    \"value\" : \"10\",\n    \"description\" : \"题目数量\",\n    \"required\" : true,\n    \"dataType\" : \"Integer\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"subjectId\",\n    \"value\" : \"6\",\n    \"description\" : \"科目ID\",\n    \"required\" : true,\n    \"dataType\" : \"Integer\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"makeType\",\n    \"value\" : \"random\",\n    \"description\" : null,\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"cIds\",\n    \"value\" : \"1\",\n    \"description\" : null,\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": {\\n        \\\"paperId\\\": 29\\n    },\\n    \\\"timestamp\\\": 1691327257900,\\n    \\\"executeTime\\\": 105\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\nimport \'@/paper/createPaper\' as createPaper\nimport log;\nimport org.ssssssss.example.utils.ThreadLocalUtil\nvar loginUser = ThreadLocalUtil.getLoginUser(); \nvar memberId = loginUser.id;\n\n\nvar paperId = db.selectValue(\"select id from edu_question_paper where type=\'mind\' and member_id=#{memberId}\")\nif(paperId) \n{\n    return {paperId}\n}\n// 创建智能试卷 - 试题来源 [章节练习]\n// makeType: 随机/已作/全新/错题\n// subjectId:\n// num \n// cIds 章节ID\n\n/**\n 智能模考:\n    最小量: 30， 20\n试题比例设置:\n    1 最小最大数量 60 ~ 80\n    2 单选:多选:不定项:判断，百分比例\n    3 主观题: 7~8 (是否有，没有的话，平均分配到别的类型上)\n    评分: 总分，所有题总分。\n */\n\nvar queMin = 10;\nvar queMax = 60;\n\nvar result = createPaper(\'mind\', num, subjectId, cIds, makeType);\n\nreturn {paperId, result}'),
    ('/magic-api/api/试卷考试/创建章节练习试卷.ms','{\n  \"properties\" : { },\n  \"id\" : \"51ba0ae931504ca0beba90c88b50252a\",\n  \"script\" : null,\n  \"groupId\" : \"4eb1c13c01c04a009a240022cbdececa\",\n  \"name\" : \"创建章节练习试卷\",\n  \"createTime\" : null,\n  \"updateTime\" : 1685843803951,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"createChapterExam/{type}/{entityId}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"type\",\n    \"value\" : \"chapter\",\n    \"description\" : \"章节：chapter/section\",\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"entityId\",\n    \"value\" : \"1\",\n    \"description\" : \"章节id\",\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": {\\n        \\\"insertTestId\\\": [],\\n        \\\"deleteTestId\\\": []\\n    },\\n    \\\"timestamp\\\": 1685843751642,\\n    \\\"executeTime\\\": 12\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\n/// 创建章节试卷\n/**\n * 1、先查询是否已经创建过试卷；\n * 2、更新试卷和试题关联\n */\n\n// 1\n/**\n  类型:历年真题real,学习精选study,全真模拟simulate,章节试题practise,智能模考mind\n */\nvar paperId = db.selectValue(\"select id from edu_question_paper where chapter_type=#{type} and chapter_id=#{entityId}\")\nif( ! paperId) \n{\n    var chapterObj = db.select(\"select * from edu_subject_chapter where id=#{entityId}\");\n    var subjectId = chapterObj.subjectId;\n    var title = chapterObj.title;\n\n    paperId = db.table(\"edu_question_paper\").insert({\n        subject_id: subjectId,\n        title: title,\n        type: \'practise\',\n        make_type: \'\',\n        chapter_type: type,\n        chapter_id: entityId,\n        create_time: new Date()\n    });\n}\n\n// 2 \nvar questionList = db.select(\"\"\"\n        select id from edu_question_test \n        <where>\n            <if test=\"type == \'chapter\'\">\n                and chapter_id1 = #{entityId}\n            </if>\n            <else> \n                and chapter_id2 = #{entityId}\n            </else>\n        </where>\n    \"\"\").map((item)=> item.id);\n\n\n    // edu_question_paper_test 关联表\n\n    var testList = db.select(\"select test_id from edu_question_paper_test where paper_id=#{paperId}\").map((item) => item.testId);\n\n    // 差集\n    var insertTestId = questionList.filter((item)=>testList.indexOf(item) == -1);\n    var deleteTestId = testList.filter((item)=>questionList.indexOf(item) == -1);\n\ninsertTestId.forEach((item) => {\n    db.table(\"edu_question_paper_test\").insert({\n        test_id: item,\n        paper_id: paperId,\n        create_time: new Date()\n    })\n});\n\ndeleteTestId.forEach((item)=>{\n    db.table(\"edu_question_paper_test\")\n    .where()\n    .eq(\'test_id\', item).and().eq(\'paper_id\',paperId)\n    .delete();\n})\n    \nreturn \"ok\"'),
    ('/magic-api/api/试卷考试/创建获取每日一练试卷.ms','{\n  \"properties\" : { },\n  \"id\" : \"83ee9c3eca4d48b880ccd8e9692b06bc\",\n  \"script\" : null,\n  \"groupId\" : \"4eb1c13c01c04a009a240022cbdececa\",\n  \"name\" : \"创建获取每日一练试卷\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691846661273,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"createDailyPaper/{subjectId}\",\n  \"method\" : \"POST\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"subjectId\",\n    \"value\" : \"6\",\n    \"description\" : null,\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": {\\n        \\\"paperId\\\": 35,\\n        \\\"empty\\\": false,\\n        \\\"examId\\\": 12\\n    },\\n    \\\"timestamp\\\": 1691844150136,\\n    \\\"executeTime\\\": 9\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\nimport \'@/paper/createPaper\' as createPaper\nimport log;\n\n/**\n * 获取或创建当前会员的每日一练试卷\n */\nimport org.ssssssss.example.utils.ThreadLocalUtil\nvar loginUser = ThreadLocalUtil.getLoginUser();\nvar memberId = loginUser.id;\n\nvar dailyPaper = db.selectOne(\"\"\"\nselect \n    id,create_time,title,(select id from edu_exam where paper_id = edu_question_paper.id) exam_id\nfrom\n    edu_question_paper\nwhere\n    subject_id = #{subjectId}\n    and type = \'daily\'\n    and member_id = #{memberId}\n\"\"\");\n\nvar nowTimeStr = date_format(now(), \'yyyy-MM-dd\')\nvar paperId = 0;\nvar paperTime = \'\'; // 试卷时间，如果为当天，不重置试卷。\nvar examId = \'\';\nif(dailyPaper) {\n    paperId = dailyPaper.id;\n    paperTime = date_format(dailyPaper.createTime, \'yyyy-MM-dd\');\n    examId = dailyPaper.examId;\n} \n\nlog.info(nowTimeStr, paperTime)\n\n// 无需重置试卷\nif(nowTimeStr == paperTime) {\n    return {paperId, empty: false, examId}\n} else if(paperTime) {\n    db.table(\'edu_question_paper\').primary(\'id\').update({\n        id: paperId,\n        create_time: now()\n    });\n    // 删除试卷关联\n    db.table(\'edu_question_paper_test\').where().and().eq(\'paper_id\', paperId).delete();\n\n    if(examId) {\n        db.table(\'edu_exam_answer\').where().and().eq(\'exam_id\', examId).delete();\n        // 历史试卷数据清零 ***********\n\n        // TODO \n    }\n}\n\n// 创建试卷关联\nvar result = createPaper(\'daily\', null, subjectId, null, \'random\');\n\nreturn {paperId, empty: result, examId}'),
    ('/magic-api/api/试卷考试/开始考试-章节练习-试卷.ms','{\n  \"properties\" : { },\n  \"id\" : \"55a29fc607524664bfce5f9ff8445571\",\n  \"script\" : null,\n  \"groupId\" : \"4eb1c13c01c04a009a240022cbdececa\",\n  \"name\" : \"开始考试-章节练习-试卷\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691846360911,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"startChapter/{paperId}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"paperId\",\n    \"value\" : \"1\",\n    \"description\" : null,\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": -1,\\n    \\\"message\\\": \\\"系统内部出现错误\\\",\\n    \\\"data\\\": null,\\n    \\\"timestamp\\\": 1685929065420,\\n    \\\"executeTime\\\": 20\\n}\",\n  \"description\" : \"考试表中插入一条数据\",\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\nimport org.ssssssss.example.utils.ThreadLocalUtil\n/**\n * params: paperId\n * 插入考试，正在考试一只有一条记录。\n * 1、先查询正在考试的存在返回\n * 2、不存在插入返回\n * 类型:历年真题real,学习精选study,全真模拟simulate,章节试题practise,智能模考mind\n */\nvar loginUser = ThreadLocalUtil.getLoginUser();\nvar memberId = loginUser.id;\nvar paper = db.table(\'edu_question_paper\').where().eq(\'id\', paperId).select();\nvar pType = paper.type;\n\nvar examId = 0;\nvar eduExam = db.selectOne(\"\"\"\n    select * from edu_exam where paper_id =#{paperId} and member_id = #{memberId}\n    <if test=\"pType != \'daily\'\">\n        and paper_time is null\n    </if>\n\"\"\");\n\nif( ! eduExam) {\n    // init insert\n    examId = db.table(\'edu_exam\').insert({\n        title: paper.title,\n        member_id: loginUser.id,\n        subject_id: paper.subjectId,\n        paper_id: paper.id,\n        type: pType, //\'practise\',\n        actual_time: 0, // 实际用时\n        score: 0, // 得分\n        incomp_count: 0, // 未作题数\n        comp_count: 0, // 已作题数\n        objective_count: 0, // 客观题数\n        objective_score: 0, // 客观题得分\n        subjective_score: 0 // 主观题得分\n    });\n} else {\n    examId = eduExam.id;\n}\n\n// 考试时间时长\nvar paperTime = 60 * 60 // 计时为60分\nif (\'practise\' != paper.type) {\n    var subjectObj = db.table(\'edu_subject_mojor\').where().eq(\'id\', paper.subjectId).selectOne()\n    paperTime = subjectObj.examDuration * 60; // 转秒\n}\nreturn {\n    paperTime,\n    examId\n}'),
    ('/magic-api/api/试卷考试/考试作题日志列表.ms','{\n  \"properties\" : { },\n  \"id\" : \"c6417edd0f9346c6b7cbde07ed96ad36\",\n  \"script\" : null,\n  \"groupId\" : \"4eb1c13c01c04a009a240022cbdececa\",\n  \"name\" : \"考试作题日志列表\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691158819210,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"examLogDetail/{examId}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ {\n    \"name\" : \"type\",\n    \"value\" : \"err\",\n    \"description\" : \"err/all全部或只显示错误\",\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"subjectiveFlag\",\n    \"value\" : \"yes\",\n    \"description\" : \"yes/no 是否显示主观题\",\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"examId\",\n    \"value\" : \"4\",\n    \"description\" : null,\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": [{\\n        \\\"type\\\": \\\"radio\\\",\\n        \\\"title\\\": \\\"单选题\\\",\\n        \\\"children\\\": [{\\n            \\\"id\\\": 1,\\n            \\\"type\\\": \\\"radio\\\",\\n            \\\"analysis\\\": \\\"平等主体的公民、法人和其他组织之间发生的合同纠纷和其他财产权益纠纷，可以仲裁；婚姻、收养、监护、扶养、继承纠纷（与人身关系有关）和行政争议（不平等主体）不适用仲裁。\\\",\\n            \\\"answer\\\": \\\"B\\\",\\n            \\\"options\\\": null,\\n            \\\"material\\\": null,\\n            \\\"content\\\": \\\"下列各项纠纷，可以提请仲裁的有（   ）。\\\",\\n            \\\"choiseAnswer\\\": \\\"A\\\",\\n            \\\"collection\\\": \\\"yes\\\",\\n            \\\"option\\\": [{\\n                \\\"key\\\": \\\"A\\\",\\n                \\\"remark\\\": \\\"婚姻纠纷\\\"\\n            }, {\\n                \\\"key\\\": \\\"B\\\",\\n                \\\"remark\\\": \\\"财产权益纠纷\\\"\\n            }, {\\n                \\\"key\\\": \\\"C\\\",\\n                \\\"remark\\\": \\\"关于继承的纠纷\\\"\\n            }, {\\n                \\\"key\\\": \\\"D\\\",\\n                \\\"remark\\\": \\\"关于收养的纠纷\\\"\\n            }]\\n        }]\\n    }, {\\n        \\\"type\\\": \\\"multiple\\\",\\n        \\\"title\\\": \\\"多选题\\\",\\n        \\\"children\\\": [{\\n            \\\"id\\\": 4,\\n            \\\"type\\\": \\\"multiple\\\",\\n            \\\"analysis\\\": \\\"自然人民事行为能力的判定主要看两个因素：（1）年龄；（2）精神状态。其中年龄≥8周岁且＜18周岁，但排除≥16周岁＜18周岁，且以自己的劳动收入为主要生活来源的自然人。精神状态上不能完全辨认自己行为的成年人属于限制民事行为能力。\\\",\\n            \\\"answer\\\": \\\"CD\\\",\\n            \\\"options\\\": null,\\n            \\\"material\\\": null,\\n            \\\"content\\\": \\\"下列自然人中，属于限制民事行为能力人的有（   ）。\\\",\\n            \\\"choiseAnswer\\\": \\\"B\\\",\\n            \\\"collection\\\": \\\"yes\\\",\\n            \\\"option\\\": [{\\n                \\\"key\\\": \\\"A\\\",\\n                \\\"remark\\\": \\\"范某，20周岁，有精神障碍，不能辨认自己的行为\\\"\\n            }, {\\n                \\\"key\\\": \\\"B\\\",\\n                \\\"remark\\\": \\\"孙某，7周岁，不能辨认自己的行为\\\"\\n            }, {\\n                \\\"key\\\": \\\"C\\\",\\n                \\\"remark\\\": \\\"周某，15周岁，系体操队专业运动员\\\",\\n                \\\"answer\\\": true\\n            }, {\\n                \\\"key\\\": \\\"D\\\",\\n                \\\"remark\\\": \\\"杨某，13周岁，系大学少年班在校大学生\\\",\\n                \\\"answer\\\": true\\n            }]\\n        }, {\\n            \\\"id\\\": 6,\\n            \\\"type\\\": \\\"multiple\\\",\\n            \\\"analysis\\\": \\\"选项A，贷记卡持卡人非现金交易可享受免息还款期和最低还款额待遇；选项B，贷记卡（信用卡）持卡人通过ATM机办理现金提取业务，每卡每日累计不得超过人民币1万元，2万元超出其规定范围；选项C，借记卡持卡人通过ATM机办理现金提取业务，每卡每日累计不得超过人民币2万元，1万元在其规定范围内；选项D，储值卡的面值或卡内币值不得超过1000元人民币。\\\",\\n            \\\"answer\\\": \\\"BD\\\",\\n            \\\"options\\\": null,\\n            \\\"material\\\": null,\\n            \\\"content\\\": \\\"根据支付结算法律制度的规定，下列情形中，不可能发生的有（   ）。\\\",\\n            \\\"choiseAnswer\\\": \\\"C\\\",\\n            \\\"collection\\\": \\\"yes\\\",\\n            \\\"option\\\": [{\\n                \\\"key\\\": \\\"A\\\",\\n                \\\"remark\\\": \\\"贷记卡持卡人刷卡消费，可享受最低还款额待遇\\\"\\n            }, {\\n                \\\"key\\\": \\\"B\\\",\\n                \\\"remark\\\": \\\"贷记卡持卡人通过ATM机办理现金提取业务，当日提现2万元人民币\\\",\\n                \\\"answer\\\": true\\n            }, {\\n                \\\"key\\\": \\\"C\\\",\\n                \\\"remark\\\": \\\"借记卡持卡人通过ATM机办理现金提取业务，当日提现1万元人民币\\\"\\n            }, {\\n                \\\"key\\\": \\\"D\\\",\\n                \\\"remark\\\": \\\"储值卡的面值可以为2 000元人民币\\\",\\n                \\\"answer\\\": true\\n            }]\\n        }, {\\n            \\\"id\\\": 5,\\n            \\\"type\\\": \\\"multiple\\\",\\n            \\\"analysis\\\": \\\"会计专业技术资格分为：初级职称、中级职称和高级职称三个级别。\\\",\\n            \\\"answer\\\": \\\"ABC\\\",\\n            \\\"options\\\": null,\\n            \\\"material\\\": null,\\n            \\\"content\\\": \\\"会计专业技术资格是哪些（   ）\\\",\\n            \\\"choiseAnswer\\\": \\\"D\\\",\\n            \\\"collection\\\": \\\"yes\\\",\\n            \\\"option\\\": [{\\n                \\\"key\\\": \\\"A\\\",\\n                \\\"remark\\\": \\\"初级职称\\\",\\n                \\\"answer\\\": true\\n            }, {\\n                \\\"key\\\": \\\"B\\\",\\n                \\\"remark\\\": \\\"中级职称\\\",\\n                \\\"answer\\\": true\\n            }, {\\n                \\\"key\\\": \\\"C\\\",\\n                \\\"remark\\\": \\\"高级职称\\\",\\n                \\\"answer\\\": true\\n            }, {\\n                \\\"key\\\": \\\"D\\\",\\n                \\\"remark\\\": \\\"注册会计师\\\"\\n            }]\\n        }]\\n    }, {\\n        \\\"type\\\": \\\"indefinite\\\",\\n        \\\"title\\\": \\\"不定项\\\",\\n        \\\"children\\\": [{\\n            \\\"id\\\": 10,\\n            \\\"type\\\": \\\"indefinite\\\",\\n            \\\"analysis\\\": \\\"金融商品转让，按照卖出价扣除买入价后的余额为销售额。转让金融商品出现的正负差，按盈亏相抵后的余额为销售额。若相抵后出现负差，可结转下一纳税期与下期转让金融商品销售额相抵，但年末时仍出现负差的，不得转入下一个会计年度。\\\",\\n            \\\"answer\\\": \\\"B\\\",\\n            \\\"options\\\": null,\\n            \\\"material\\\": \\\"（一）甲商业银行为增值税一般统税人，2019年第二季度经营情况如下，\\\\n（1）提供贷款服务取得含增值税利息收入6360万元，支付存款利息2862万元，，提供直接收费金融服务取得含增值税销售额1272万元。\\\\n（2）发生金融商品转让业务，金融商品卖出价2289.6万元，相关金融商品买入价2120万元。第一季度金融商品转让出现负差58.3万元。\\\\n（3）购进各分支行经营用设备一批，取得墙值税专用发票注明税额80万元，购进办公用品，取得增值税专用发票注明税额13万元；购进办公用小汽车一辆取得增值税专用发票注明税额3.39万元；购进用于职工福利的货物一批，取得增值税专用发票注明税额0.26万元。\\\\n（4）销售自己使用过的一批办公设备，取得含增值税销售额10.506万元。该批办公设备2013年购入，按固定资产核算。\\\\n已知：金融服务增值税税率为6%；销售自己使用过的固定资产，按照简易办法依照3%征收率减按2%征收增值税；取得的扣税凭证已通过税务机关认证。\\\\n\\\",\\n            \\\"content\\\": \\\"计算甲商业银行第二季度金融商品转让增值税销项税额的下列算式中，正确的是（   ）。\\\",\\n            \\\"choiseAnswer\\\": \\\"A\\\",\\n            \\\"collection\\\": \\\"yes\\\",\\n            \\\"option\\\": [{\\n                \\\"key\\\": \\\"A\\\",\\n                \\\"remark\\\": \\\"2289.6÷（1+6%）×6%=129.6万元\\\"\\n            }, {\\n                \\\"key\\\": \\\"B\\\",\\n                \\\"remark\\\": \\\"（2289.6-2120-58.3）÷（1+6%）×6%=6.3万元\\\",\\n                \\\"answer\\\": true\\n            }, {\\n                \\\"key\\\": \\\"C\\\",\\n                \\\"remark\\\": \\\"（2289.6-58.3）÷（1+6%）×6%=126.3万元\\\"\\n            }, {\\n                \\\"key\\\": \\\"D\\\",\\n                \\\"remark\\\": \\\"（2289.6-2120）×6%=10176万元\\\"\\n            }]\\n        }, {\\n            \\\"id\\\": 11,\\n            \\\"type\\\": \\\"indefinite\\\",\\n            \\\"analysis\\\": \\\"用于简易计税方法的计税项目、免征增值税项目、集体福利或者个人消费的购进货物、加工修理修配劳务、服务、无形资产和不动产的进项税不得抵扣。\\\",\\n            \\\"answer\\\": \\\"ABC\\\",\\n            \\\"options\\\": null,\\n            \\\"material\\\": \\\"（一）甲商业银行为增值税一般统税人，2019年第二季度经营情况如下，\\\\n（1）提供贷款服务取得含增值税利息收入6360万元，支付存款利息2862万元，，提供直接收费金融服务取得含增值税销售额1272万元。\\\\n（2）发生金融商品转让业务，金融商品卖出价2289.6万元，相关金融商品买入价2120万元。第一季度金融商品转让出现负差58.3万元。\\\\n（3）购进各分支行经营用设备一批，取得墙值税专用发票注明税额80万元，购进办公用品，取得增值税专用发票注明税额13万元；购进办公用小汽车一辆取得增值税专用发票注明税额3.39万元；购进用于职工福利的货物一批，取得增值税专用发票注明税额0.26万元。\\\\n（4）销售自己使用过的一批办公设备，取得含增值税销售额10.506万元。该批办公设备2013年购入，按固定资产核算。\\\\n已知：金融服务增值税税率为6%；销售自己使用过的固定资产，按照简易办法依照3%征收率减按2%征收增值税；取得的扣税凭证已通过税务机关认证。\\\\n\\\",\\n            \\\"content\\\": \\\"甲商业银行的下列进项税额中，准予从销项税中抵扣的是（   ）。\\\",\\n            \\\"choiseAnswer\\\": \\\"C\\\",\\n            \\\"collection\\\": \\\"yes\\\",\\n            \\\"option\\\": [{\\n                \\\"key\\\": \\\"A\\\",\\n                \\\"remark\\\": \\\"购进办公用品的进项税额13万元\\\",\\n                \\\"answer\\\": true\\n            }, {\\n                \\\"key\\\": \\\"B\\\",\\n                \\\"remark\\\": \\\"购进各分支行经营用设备的进项税80万元\\\",\\n                \\\"answer\\\": true\\n            }, {\\n                \\\"key\\\": \\\"C\\\",\\n                \\\"remark\\\": \\\"购进办公用小汽车的进项税额3.39万元\\\",\\n                \\\"answer\\\": true\\n            }, {\\n                \\\"key\\\": \\\"D\\\",\\n                \\\"remark\\\": \\\"购进用于职工福利的货物的进项积额0.26万元\\\"\\n            }]\\n        }]\\n    }, {\\n        \\\"type\\\": \\\"judge\\\",\\n        \\\"title\\\": \\\"判断题\\\",\\n        \\\"children\\\": []\\n    }, {\\n        \\\"type\\\": \\\"subjective\\\",\\n        \\\"title\\\": \\\"主观题\\\",\\n        \\\"children\\\": [{\\n            \\\"id\\\": 12,\\n            \\\"type\\\": \\\"subjective\\\",\\n            \\\"analysis\\\": \\\"\\\",\\n            \\\"answer\\\": \\\"（1）当前A产品的单位边际贡献=60－24=36（元）\\\\n当前A产品的边际贡献率=36/60=60%\\\\n当前A产品的盈亏平衡点的业务量=72000/（60－24）=2000（件）\\\\n安全边际率=（10000－2000）/10000=80%\\\\n（2）计划期单价=60×（1－10%）=54（元/件）；\\\\n计划期单位边际贡献=54－24=30（元）；\\\\n计划期总销量=10000×（1＋20%）=12000（件）；\\\\n盈亏平衡点的业务量=72000/30=2400（件）\\\\n盈亏平衡作业率=2400/12000=20%\\\",\\n            \\\"options\\\": null,\\n            \\\"material\\\": \\\"材料一：甲公司生产销售A产品，产销平衡，目前单价为60元/件，单位变动成本24元/件，固定成本总额72000元，目前销售量水平为10000件，计划期决定降价10%，预计产品销售量将提高20%，计划单位变动成本和固定成本总额不变。\\\",\\n            \\\"content\\\": \\\"要求：\\\\n（1）计算当前A产品的单位边际贡献，边际贡献率和安全边际率。\\\\n（2）计算计划期A产品的盈亏平衡点的业务量和盈亏平衡作业率。\\\",\\n            \\\"choiseAnswer\\\": \\\"1\\\",\\n            \\\"collection\\\": \\\"yes\\\",\\n            \\\"option\\\": null\\n        }, {\\n            \\\"id\\\": 15,\\n            \\\"type\\\": \\\"subjective\\\",\\n            \\\"analysis\\\": null,\\n            \\\"answer\\\": \\\"（1）①2019年的利润=3×（90－40）－100=50（万元）\\\\n2020年的利润=3×（1＋10%）×（90－40）－100=65（万元）\\\\n利润增长百分比=（65－50）/50=30%\\\\n②利润对销售量的敏感系数=30%/10%=3\\\\n（2）①2020年的利润=3×[90×（1＋10%）－40]－100=77（万元）\\\\n利润增长百分比=（77－50）/50=54%\\\\n②利润对单价的敏感系数=54%/10%=5.4\\\\n（3）提高A产品单价导致的利润增长百分比高于提高产销量导致的利润增长百分比，故应当选择提高A产品单价。\\\\n\\\",\\n            \\\"options\\\": null,\\n            \\\"material\\\": \\\"甲公司2019年A产品产销量为3万件，单价为90元/件，单位变动成本为40元/件，固定成本总额为100万元。预计2020年A产品的市场需求持续增加，甲公司面临以下两种可能的情形，并从中作出决策。\\\\n情形1：A产品单价保持不变，产销量将增加10%。\\\\n情形2：A产品单价提高10%，产销量将保持不变。\\\\n\\\",\\n            \\\"content\\\": \\\"（1）根据情形1，计算：①利润增长百分比；②利润对销售量的敏感系数。\\\\n（2）根据情形2，计算：①利润增长百分比；②利润对单价的敏感系数。\\\\n（3）判断甲公司是否应当选择提高A产品单价。\\\\n\\\",\\n            \\\"choiseAnswer\\\": \\\"432432\\\",\\n            \\\"collection\\\": \\\"yes\\\"\\n        }]\\n    }],\\n    \\\"timestamp\\\": 1691113487681,\\n    \\\"executeTime\\\": 12\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\nvar exam = db.table(\'edu_exam\').where().eq(\'id\',examId).selectOne();\nvar paperId = exam.paperId;\n\n// type=err/all, subjectiveFlag=no/yes\n\n\nvar examQueList = db.select(\"\"\"\nSELECT\n	c.*, d.answer choise_answer, \'yes\' `collection`\nFROM\n(SELECT\n	b.id, b.type, b.analysis, b.answer, b.options, b.material, b.content\nFROM\n(SELECT\n	*\nFROM\n	edu_question_paper_test\nWHERE \n	paper_id = #{paperId}) a\nINNER JOIN edu_question_test b ON a.test_id = b.id \n    <if test=\"\'yes\' != subjectiveFlag\">\n        and b.type != \'subjective\'\n    </if>\n    ) c\n\n    \n    <if test=\"\'err\' == type\">\n    INNER JOIN edu_exam_answer d ON exam_id = #{examId} and d.test_id = c.id\n        and d.answer != c.answer\n    </if>\n    <else>\n    LEFT JOIN edu_exam_answer d ON exam_id = #{examId} and d.test_id = c.id    \n    </else>\n    \n    \n\"\"\");\n\nexamQueList.forEach(que=>{\n    if(que.options) {\n        que.option = que.options::json;\n        que.options = null;\n    }\n});\n\nvar questionTypeArr = [ // 前端显示顺序\n    {type: \'radio\', title:\'单选题\'},\n    {type: \'multiple\', title:\'多选题\'},\n    {type: \'indefinite\', title:\'不定项\'},\n    {type: \'judge\', title:\'判断题\'},\n    \n];\n\nif(\'yes\' == subjectiveFlag) {\n    questionTypeArr.push({type: \'subjective\', title:\'主观题\'});\n}\n\nvar retArr = [];\nquestionTypeArr.forEach((qType) => {\n    qType.children = examQueList.filter((item) => item.type == qType.type)\n    if(qType.children.length > 0) {\n        retArr.push(qType);\n    }\n})\n\nreturn retArr'),
    ('/magic-api/api/试卷考试/获取章节考试试题.ms','{\n  \"properties\" : { },\n  \"id\" : \"61c809daaa1e46e391215ee8d540bec0\",\n  \"script\" : null,\n  \"groupId\" : \"4eb1c13c01c04a009a240022cbdececa\",\n  \"name\" : \"获取章节考试试题\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691331873080,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"fetchExamQuestion/{type}/{entityId}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"type\",\n    \"value\" : \"chapter\",\n    \"description\" : \"章节：chapter/section\",\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"entityId\",\n    \"value\" : \"1\",\n    \"description\" : \"章节id\",\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": {\\n        \\\"paperId\\\": 14,\\n        \\\"questionTypeArr\\\": [{\\n            \\\"type\\\": \\\"radio\\\",\\n            \\\"title\\\": \\\"单选题\\\",\\n            \\\"children\\\": [{\\n                \\\"id\\\": 1,\\n                \\\"content\\\": \\\"下列各项纠纷，可以提请仲裁的有（   ）。\\\",\\n                \\\"type\\\": \\\"radio\\\",\\n                \\\"analysis\\\": \\\"平等主体的公民、法人和其他组织之间发生的合同纠纷和其他财产权益纠纷，可以仲裁；婚姻、收养、监护、扶养、继承纠纷（与人身关系有关）和行政争议（不平等主体）不适用仲裁。\\\",\\n                \\\"answer\\\": \\\"B\\\",\\n                \\\"options\\\": null,\\n                \\\"material\\\": null,\\n                \\\"option\\\": [{\\n                    \\\"key\\\": \\\"A\\\",\\n                    \\\"remark\\\": \\\"婚姻纠纷\\\"\\n                }, {\\n                    \\\"key\\\": \\\"B\\\",\\n                    \\\"remark\\\": \\\"财产权益纠纷\\\"\\n                }, {\\n                    \\\"key\\\": \\\"C\\\",\\n                    \\\"remark\\\": \\\"关于继承的纠纷\\\"\\n                }, {\\n                    \\\"key\\\": \\\"D\\\",\\n                    \\\"remark\\\": \\\"关于收养的纠纷\\\"\\n                }]\\n            }, {\\n                \\\"id\\\": 2,\\n                \\\"content\\\": \\\"下列刑事责任形式中，不属于主刑的有（   ）。\\\",\\n                \\\"type\\\": \\\"radio\\\",\\n                \\\"analysis\\\": \\\"主刑包括：管制；拘役；有期徒刑；无期徒刑；死刑。\\\",\\n                \\\"answer\\\": \\\"C\\\",\\n                \\\"options\\\": null,\\n                \\\"material\\\": null,\\n                \\\"option\\\": [{\\n                    \\\"key\\\": \\\"A\\\",\\n                    \\\"remark\\\": \\\"无期徒刑\\\"\\n                }, {\\n                    \\\"key\\\": \\\"B\\\",\\n                    \\\"remark\\\": \\\"拘役\\\"\\n                }, {\\n                    \\\"key\\\": \\\"C\\\",\\n                    \\\"remark\\\": \\\"驱逐出境\\\"\\n                }, {\\n                    \\\"key\\\": \\\"D\\\",\\n                    \\\"remark\\\": \\\"管制\\\"\\n                }]\\n            }, {\\n                \\\"id\\\": 3,\\n                \\\"content\\\": \\\"根据会计法律制度的要求，下列各项会计档案需要定期保管的是（   ）。\\\",\\n                \\\"type\\\": \\\"radio\\\",\\n                \\\"analysis\\\": \\\"解析：档案的保管期限分为定期和永久，定期的又可以分为10年和30年两档。一般的凭证、账簿的保管年限都为30年，而会计档案鉴定意见书、会计档案保管清册、会计档案销毁清册、年度财务报告都为永久保存。\\\",\\n                \\\"answer\\\": \\\"A\\\",\\n                \\\"options\\\": null,\\n                \\\"material\\\": null\\n            }]\\n        }, {\\n            \\\"type\\\": \\\"multiple\\\",\\n            \\\"title\\\": \\\"多选题\\\",\\n            \\\"children\\\": [{\\n                \\\"id\\\": 4,\\n                \\\"content\\\": \\\"下列自然人中，属于限制民事行为能力人的有（   ）。\\\",\\n                \\\"type\\\": \\\"multiple\\\",\\n                \\\"analysis\\\": \\\"自然人民事行为能力的判定主要看两个因素：（1）年龄；（2）精神状态。其中年龄≥8周岁且＜18周岁，但排除≥16周岁＜18周岁，且以自己的劳动收入为主要生活来源的自然人。精神状态上不能完全辨认自己行为的成年人属于限制民事行为能力。\\\",\\n                \\\"answer\\\": \\\"CD\\\",\\n                \\\"options\\\": null,\\n                \\\"material\\\": null,\\n                \\\"option\\\": [{\\n                    \\\"key\\\": \\\"A\\\",\\n                    \\\"remark\\\": \\\"范某，20周岁，有精神障碍，不能辨认自己的行为\\\"\\n                }, {\\n                    \\\"key\\\": \\\"B\\\",\\n                    \\\"remark\\\": \\\"孙某，7周岁，不能辨认自己的行为\\\"\\n                }, {\\n                    \\\"key\\\": \\\"C\\\",\\n                    \\\"remark\\\": \\\"周某，15周岁，系体操队专业运动员\\\",\\n                    \\\"answer\\\": true\\n                }, {\\n                    \\\"key\\\": \\\"D\\\",\\n                    \\\"remark\\\": \\\"杨某，13周岁，系大学少年班在校大学生\\\",\\n                    \\\"answer\\\": true\\n                }]\\n            }, {\\n                \\\"id\\\": 5,\\n                \\\"content\\\": \\\"会计专业技术资格是哪些（   ）\\\",\\n                \\\"type\\\": \\\"multiple\\\",\\n                \\\"analysis\\\": \\\"会计专业技术资格分为：初级职称、中级职称和高级职称三个级别。\\\",\\n                \\\"answer\\\": \\\"ABC\\\",\\n                \\\"options\\\": null,\\n                \\\"material\\\": null,\\n                \\\"option\\\": [{\\n                    \\\"key\\\": \\\"A\\\",\\n                    \\\"remark\\\": \\\"初级职称\\\",\\n                    \\\"answer\\\": true\\n                }, {\\n                    \\\"key\\\": \\\"B\\\",\\n                    \\\"remark\\\": \\\"中级职称\\\",\\n                    \\\"answer\\\": true\\n                }, {\\n                    \\\"key\\\": \\\"C\\\",\\n                    \\\"remark\\\": \\\"高级职称\\\",\\n                    \\\"answer\\\": true\\n                }, {\\n                    \\\"key\\\": \\\"D\\\",\\n                    \\\"remark\\\": \\\"注册会计师\\\"\\n                }]\\n            }, {\\n                \\\"id\\\": 6,\\n                \\\"content\\\": \\\"根据支付结算法律制度的规定，下列情形中，不可能发生的有（   ）。\\\",\\n                \\\"type\\\": \\\"multiple\\\",\\n                \\\"analysis\\\": \\\"选项A，贷记卡持卡人非现金交易可享受免息还款期和最低还款额待遇；选项B，贷记卡（信用卡）持卡人通过ATM机办理现金提取业务，每卡每日累计不得超过人民币1万元，2万元超出其规定范围；选项C，借记卡持卡人通过ATM机办理现金提取业务，每卡每日累计不得超过人民币2万元，1万元在其规定范围内；选项D，储值卡的面值或卡内币值不得超过1000元人民币。\\\",\\n                \\\"answer\\\": \\\"BD\\\",\\n                \\\"options\\\": null,\\n                \\\"material\\\": null,\\n                \\\"option\\\": [{\\n                    \\\"key\\\": \\\"A\\\",\\n                    \\\"remark\\\": \\\"贷记卡持卡人刷卡消费，可享受最低还款额待遇\\\"\\n                }, {\\n                    \\\"key\\\": \\\"B\\\",\\n                    \\\"remark\\\": \\\"贷记卡持卡人通过ATM机办理现金提取业务，当日提现2万元人民币\\\",\\n                    \\\"answer\\\": true\\n                }, {\\n                    \\\"key\\\": \\\"C\\\",\\n                    \\\"remark\\\": \\\"借记卡持卡人通过ATM机办理现金提取业务，当日提现1万元人民币\\\"\\n                }, {\\n                    \\\"key\\\": \\\"D\\\",\\n                    \\\"remark\\\": \\\"储值卡的面值可以为2 000元人民币\\\",\\n                    \\\"answer\\\": true\\n                }]\\n            }]\\n        }, {\\n            \\\"type\\\": \\\"indefinite\\\",\\n            \\\"title\\\": \\\"不定项\\\",\\n            \\\"children\\\": [{\\n                \\\"id\\\": 9,\\n                \\\"content\\\": \\\"计算甲商业银行第二季度贷款服务和直接收费金融服务增值税销项税额的下列算式中，正确的是（   ）。\\\",\\n                \\\"type\\\": \\\"indefinite\\\",\\n                \\\"analysis\\\": \\\"（1）贷款服务，以提供贷款服务取得的全部利息及利息性质的收入为销售额。（2）直接收费金融服务，以提供直接收费金融服务收取的手续费、佣金、酬金、管理费、服务费、经手费、开户费、过户费、结算费、转托管费等各类费用为销售额。\\\",\\n                \\\"answer\\\": \\\"D\\\",\\n                \\\"options\\\": null,\\n                \\\"material\\\": \\\"（一）甲商业银行为增值税一般统税人，2019年第二季度经营情况如下，\\\\n（1）提供贷款服务取得含增值税利息收入6360万元，支付存款利息2862万元，，提供直接收费金融服务取得含增值税销售额1272万元。\\\\n（2）发生金融商品转让业务，金融商品卖出价2289.6万元，相关金融商品买入价2120万元。第一季度金融商品转让出现负差58.3万元。\\\\n（3）购进各分支行经营用设备一批，取得墙值税专用发票注明税额80万元，购进办公用品，取得增值税专用发票注明税额13万元；购进办公用小汽车一辆取得增值税专用发票注明税额3.39万元；购进用于职工福利的货物一批，取得增值税专用发票注明税额0.26万元。\\\\n（4）销售自己使用过的一批办公设备，取得含增值税销售额10.506万元。该批办公设备2013年购入，按固定资产核算。\\\\n已知：金融服务增值税税率为6%；销售自己使用过的固定资产，按照简易办法依照3%征收率减按2%征收增值税；取得的扣税凭证已通过税务机关认证。\\\\n\\\",\\n                \\\"option\\\": [{\\n                    \\\"key\\\": \\\"A\\\",\\n                    \\\"remark\\\": \\\"（6360-2862）÷（1+6%）×6%+1272×6%=274.32万元\\\"\\n                }, {\\n                    \\\"key\\\": \\\"B\\\",\\n                    \\\"remark\\\": \\\"（6360-2862+1272）÷（1+6%）×6%=270万元\\\"\\n                }, {\\n                    \\\"key\\\": \\\"C\\\",\\n                    \\\"remark\\\": \\\"（6360+1272）×6%=457.92万元\\\"\\n                }, {\\n                    \\\"key\\\": \\\"D\\\",\\n                    \\\"remark\\\": \\\"（6360+1272）÷（1+6%）×6%=432万元\\\",\\n                    \\\"answer\\\": true\\n                }]\\n            }, {\\n                \\\"id\\\": 10,\\n                \\\"content\\\": \\\"计算甲商业银行第二季度金融商品转让增值税销项税额的下列算式中，正确的是（   ）。\\\",\\n                \\\"type\\\": \\\"indefinite\\\",\\n                \\\"analysis\\\": \\\"金融商品转让，按照卖出价扣除买入价后的余额为销售额。转让金融商品出现的正负差，按盈亏相抵后的余额为销售额。若相抵后出现负差，可结转下一纳税期与下期转让金融商品销售额相抵，但年末时仍出现负差的，不得转入下一个会计年度。\\\",\\n                \\\"answer\\\": \\\"B\\\",\\n                \\\"options\\\": null,\\n                \\\"material\\\": \\\"（一）甲商业银行为增值税一般统税人，2019年第二季度经营情况如下，\\\\n（1）提供贷款服务取得含增值税利息收入6360万元，支付存款利息2862万元，，提供直接收费金融服务取得含增值税销售额1272万元。\\\\n（2）发生金融商品转让业务，金融商品卖出价2289.6万元，相关金融商品买入价2120万元。第一季度金融商品转让出现负差58.3万元。\\\\n（3）购进各分支行经营用设备一批，取得墙值税专用发票注明税额80万元，购进办公用品，取得增值税专用发票注明税额13万元；购进办公用小汽车一辆取得增值税专用发票注明税额3.39万元；购进用于职工福利的货物一批，取得增值税专用发票注明税额0.26万元。\\\\n（4）销售自己使用过的一批办公设备，取得含增值税销售额10.506万元。该批办公设备2013年购入，按固定资产核算。\\\\n已知：金融服务增值税税率为6%；销售自己使用过的固定资产，按照简易办法依照3%征收率减按2%征收增值税；取得的扣税凭证已通过税务机关认证。\\\\n\\\",\\n                \\\"option\\\": [{\\n                    \\\"key\\\": \\\"A\\\",\\n                    \\\"remark\\\": \\\"2289.6÷（1+6%）×6%=129.6万元\\\"\\n                }, {\\n                    \\\"key\\\": \\\"B\\\",\\n                    \\\"remark\\\": \\\"（2289.6-2120-58.3）÷（1+6%）×6%=6.3万元\\\",\\n                    \\\"answer\\\": true\\n                }, {\\n                    \\\"key\\\": \\\"C\\\",\\n                    \\\"remark\\\": \\\"（2289.6-58.3）÷（1+6%）×6%=126.3万元\\\"\\n                }, {\\n                    \\\"key\\\": \\\"D\\\",\\n                    \\\"remark\\\": \\\"（2289.6-2120）×6%=10176万元\\\"\\n                }]\\n            }, {\\n                \\\"id\\\": 11,\\n                \\\"content\\\": \\\"甲商业银行的下列进项税额中，准予从销项税中抵扣的是（   ）。\\\",\\n                \\\"type\\\": \\\"indefinite\\\",\\n                \\\"analysis\\\": \\\"用于简易计税方法的计税项目、免征增值税项目、集体福利或者个人消费的购进货物、加工修理修配劳务、服务、无形资产和不动产的进项税不得抵扣。\\\",\\n                \\\"answer\\\": \\\"ABC\\\",\\n                \\\"options\\\": null,\\n                \\\"material\\\": \\\"（一）甲商业银行为增值税一般统税人，2019年第二季度经营情况如下，\\\\n（1）提供贷款服务取得含增值税利息收入6360万元，支付存款利息2862万元，，提供直接收费金融服务取得含增值税销售额1272万元。\\\\n（2）发生金融商品转让业务，金融商品卖出价2289.6万元，相关金融商品买入价2120万元。第一季度金融商品转让出现负差58.3万元。\\\\n（3）购进各分支行经营用设备一批，取得墙值税专用发票注明税额80万元，购进办公用品，取得增值税专用发票注明税额13万元；购进办公用小汽车一辆取得增值税专用发票注明税额3.39万元；购进用于职工福利的货物一批，取得增值税专用发票注明税额0.26万元。\\\\n（4）销售自己使用过的一批办公设备，取得含增值税销售额10.506万元。该批办公设备2013年购入，按固定资产核算。\\\\n已知：金融服务增值税税率为6%；销售自己使用过的固定资产，按照简易办法依照3%征收率减按2%征收增值税；取得的扣税凭证已通过税务机关认证。\\\\n\\\",\\n                \\\"option\\\": [{\\n                    \\\"key\\\": \\\"A\\\",\\n                    \\\"remark\\\": \\\"购进办公用品的进项税额13万元\\\",\\n                    \\\"answer\\\": true\\n                }, {\\n                    \\\"key\\\": \\\"B\\\",\\n                    \\\"remark\\\": \\\"购进各分支行经营用设备的进项税80万元\\\",\\n                    \\\"answer\\\": true\\n                }, {\\n                    \\\"key\\\": \\\"C\\\",\\n                    \\\"remark\\\": \\\"购进办公用小汽车的进项税额3.39万元\\\",\\n                    \\\"answer\\\": true\\n                }, {\\n                    \\\"key\\\": \\\"D\\\",\\n                    \\\"remark\\\": \\\"购进用于职工福利的货物的进项积额0.26万元\\\"\\n                }]\\n            }]\\n        }, {\\n            \\\"type\\\": \\\"judge\\\",\\n            \\\"title\\\": \\\"判断题\\\",\\n            \\\"children\\\": [{\\n                \\\"id\\\": 7,\\n                \\\"content\\\": \\\"行政复议决定书一经送达即发生法律效力。（   ）\\\",\\n                \\\"type\\\": \\\"judge\\\",\\n                \\\"analysis\\\": \\\"行政复议决定书一经送达，即发生法律效力。裁决书自作出之日起发生法律效力。一审诉讼判决书送达15日内不上诉生效，二审诉讼判决书“作出”生效。\\\",\\n                \\\"answer\\\": \\\"A\\\",\\n                \\\"options\\\": null,\\n                \\\"material\\\": null\\n            }, {\\n                \\\"id\\\": 8,\\n                \\\"content\\\": \\\"票据金额应以中文大写和阿拉伯小写数字同时记载，两者必须一致， 两者不一致的，以中文大写金额数字为准。（   ）\\\",\\n                \\\"type\\\": \\\"judge\\\",\\n                \\\"analysis\\\": \\\"票据金额应以中文大写和阿拉伯数码同时记载，二者必须一致，二者不一致的票据无效。\\\",\\n                \\\"answer\\\": \\\"B\\\",\\n                \\\"options\\\": null,\\n                \\\"material\\\": null\\n            }]\\n        }, {\\n            \\\"type\\\": \\\"subjective\\\",\\n            \\\"title\\\": \\\"主观题\\\",\\n            \\\"children\\\": [{\\n                \\\"id\\\": 12,\\n                \\\"content\\\": \\\"要求：\\\\n（1）计算当前A产品的单位边际贡献，边际贡献率和安全边际率。\\\\n（2）计算计划期A产品的盈亏平衡点的业务量和盈亏平衡作业率。\\\",\\n                \\\"type\\\": \\\"subjective\\\",\\n                \\\"analysis\\\": \\\"\\\",\\n                \\\"answer\\\": \\\"（1）当前A产品的单位边际贡献=60－24=36（元）\\\\n当前A产品的边际贡献率=36/60=60%\\\\n当前A产品的盈亏平衡点的业务量=72000/（60－24）=2000（件）\\\\n安全边际率=（10000－2000）/10000=80%\\\\n（2）计划期单价=60×（1－10%）=54（元/件）；\\\\n计划期单位边际贡献=54－24=30（元）；\\\\n计划期总销量=10000×（1＋20%）=12000（件）；\\\\n盈亏平衡点的业务量=72000/30=2400（件）\\\\n盈亏平衡作业率=2400/12000=20%\\\",\\n                \\\"options\\\": null,\\n                \\\"material\\\": \\\"材料一：甲公司生产销售A产品，产销平衡，目前单价为60元/件，单位变动成本24元/件，固定成本总额72000元，目前销售量水平为10000件，计划期决定降价10%，预计产品销售量将提高20%，计划单位变动成本和固定成本总额不变。\\\",\\n                \\\"option\\\": null\\n            }, {\\n                \\\"id\\\": 15,\\n                \\\"content\\\": \\\"（1）根据情形1，计算：①利润增长百分比；②利润对销售量的敏感系数。\\\\n（2）根据情形2，计算：①利润增长百分比；②利润对单价的敏感系数。\\\\n（3）判断甲公司是否应当选择提高A产品单价。\\\\n\\\",\\n                \\\"type\\\": \\\"subjective\\\",\\n                \\\"analysis\\\": null,\\n                \\\"answer\\\": \\\"（1）①2019年的利润=3×（90－40）－100=50（万元）\\\\n2020年的利润=3×（1＋10%）×（90－40）－100=65（万元）\\\\n利润增长百分比=（65－50）/50=30%\\\\n②利润对销售量的敏感系数=30%/10%=3\\\\n（2）①2020年的利润=3×[90×（1＋10%）－40]－100=77（万元）\\\\n利润增长百分比=（77－50）/50=54%\\\\n②利润对单价的敏感系数=54%/10%=5.4\\\\n（3）提高A产品单价导致的利润增长百分比高于提高产销量导致的利润增长百分比，故应当选择提高A产品单价。\\\\n\\\",\\n                \\\"options\\\": null,\\n                \\\"material\\\": \\\"甲公司2019年A产品产销量为3万件，单价为90元/件，单位变动成本为40元/件，固定成本总额为100万元。预计2020年A产品的市场需求持续增加，甲公司面临以下两种可能的情形，并从中作出决策。\\\\n情形1：A产品单价保持不变，产销量将增加10%。\\\\n情形2：A产品单价提高10%，产销量将保持不变。\\\\n\\\"\\n            }]\\n        }]\\n    },\\n    \\\"timestamp\\\": 1690412348094,\\n    \\\"executeTime\\\": 58\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : {\n    \"name\" : \"\",\n    \"value\" : \"\",\n    \"description\" : \"\",\n    \"required\" : false,\n    \"dataType\" : \"Object\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : \"\",\n    \"error\" : \"\",\n    \"expression\" : \"\",\n    \"children\" : [ {\n      \"name\" : \"code\",\n      \"value\" : \"1\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"message\",\n      \"value\" : \"success\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"String\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"data\",\n      \"value\" : \"\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Object\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ {\n        \"name\" : \"paperId\",\n        \"value\" : \"14\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Integer\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ ]\n      }, {\n        \"name\" : \"questionList\",\n        \"value\" : \"\",\n        \"description\" : \"\",\n        \"required\" : false,\n        \"dataType\" : \"Array\",\n        \"type\" : null,\n        \"defaultValue\" : null,\n        \"validateType\" : \"\",\n        \"error\" : \"\",\n        \"expression\" : \"\",\n        \"children\" : [ {\n          \"name\" : \"\",\n          \"value\" : \"\",\n          \"description\" : \"\",\n          \"required\" : false,\n          \"dataType\" : \"Object\",\n          \"type\" : null,\n          \"defaultValue\" : null,\n          \"validateType\" : \"\",\n          \"error\" : \"\",\n          \"expression\" : \"\",\n          \"children\" : [ {\n            \"name\" : \"id\",\n            \"value\" : \"1\",\n            \"description\" : \"\",\n            \"required\" : false,\n            \"dataType\" : \"Integer\",\n            \"type\" : null,\n            \"defaultValue\" : null,\n            \"validateType\" : \"\",\n            \"error\" : \"\",\n            \"expression\" : \"\",\n            \"children\" : [ ]\n          }, {\n            \"name\" : \"content\",\n            \"value\" : \"下列各项纠纷，可以提请仲裁的有（   ）。\",\n            \"description\" : \"\",\n            \"required\" : false,\n            \"dataType\" : \"String\",\n            \"type\" : null,\n            \"defaultValue\" : null,\n            \"validateType\" : \"\",\n            \"error\" : \"\",\n            \"expression\" : \"\",\n            \"children\" : [ ]\n          }, {\n            \"name\" : \"type\",\n            \"value\" : \"单选\",\n            \"description\" : \"\",\n            \"required\" : false,\n            \"dataType\" : \"String\",\n            \"type\" : null,\n            \"defaultValue\" : null,\n            \"validateType\" : \"\",\n            \"error\" : \"\",\n            \"expression\" : \"\",\n            \"children\" : [ ]\n          }, {\n            \"name\" : \"analysis\",\n            \"value\" : \"平等主体的公民、法人和其他组织之间发生的合同纠纷和其他财产权益纠纷，可以仲裁；婚姻、收养、监护、扶养、继承纠纷（与人身关系有关）和行政争议（不平等主体）不适用仲裁。\",\n            \"description\" : \"\",\n            \"required\" : false,\n            \"dataType\" : \"String\",\n            \"type\" : null,\n            \"defaultValue\" : null,\n            \"validateType\" : \"\",\n            \"error\" : \"\",\n            \"expression\" : \"\",\n            \"children\" : [ ]\n          }, {\n            \"name\" : \"subjectiveJson\",\n            \"value\" : \"null\",\n            \"description\" : \"\",\n            \"required\" : false,\n            \"dataType\" : \"Object\",\n            \"type\" : null,\n            \"defaultValue\" : null,\n            \"validateType\" : \"\",\n            \"error\" : \"\",\n            \"expression\" : \"\",\n            \"children\" : [ ]\n          }, {\n            \"name\" : \"testResult\",\n            \"value\" : \"null\",\n            \"description\" : \"\",\n            \"required\" : false,\n            \"dataType\" : \"Object\",\n            \"type\" : null,\n            \"defaultValue\" : null,\n            \"validateType\" : \"\",\n            \"error\" : \"\",\n            \"expression\" : \"\",\n            \"children\" : [ ]\n          }, {\n            \"name\" : \"option\",\n            \"value\" : \"\",\n            \"description\" : \"\",\n            \"required\" : false,\n            \"dataType\" : \"Array\",\n            \"type\" : null,\n            \"defaultValue\" : null,\n            \"validateType\" : \"\",\n            \"error\" : \"\",\n            \"expression\" : \"\",\n            \"children\" : [ {\n              \"name\" : \"\",\n              \"value\" : \"\",\n              \"description\" : \"\",\n              \"required\" : false,\n              \"dataType\" : \"Object\",\n              \"type\" : null,\n              \"defaultValue\" : null,\n              \"validateType\" : \"\",\n              \"error\" : \"\",\n              \"expression\" : \"\",\n              \"children\" : [ {\n                \"name\" : \"id\",\n                \"value\" : \"1\",\n                \"description\" : \"\",\n                \"required\" : false,\n                \"dataType\" : \"Integer\",\n                \"type\" : null,\n                \"defaultValue\" : null,\n                \"validateType\" : \"\",\n                \"error\" : \"\",\n                \"expression\" : \"\",\n                \"children\" : [ ]\n              }, {\n                \"name\" : \"testId\",\n                \"value\" : \"1\",\n                \"description\" : \"\",\n                \"required\" : false,\n                \"dataType\" : \"Integer\",\n                \"type\" : null,\n                \"defaultValue\" : null,\n                \"validateType\" : \"\",\n                \"error\" : \"\",\n                \"expression\" : \"\",\n                \"children\" : [ ]\n              }, {\n                \"name\" : \"content\",\n                \"value\" : \"婚姻纠纷\",\n                \"description\" : \"\",\n                \"required\" : false,\n                \"dataType\" : \"String\",\n                \"type\" : null,\n                \"defaultValue\" : null,\n                \"validateType\" : \"\",\n                \"error\" : \"\",\n                \"expression\" : \"\",\n                \"children\" : [ ]\n              }, {\n                \"name\" : \"answer\",\n                \"value\" : \"false\",\n                \"description\" : \"\",\n                \"required\" : false,\n                \"dataType\" : \"String\",\n                \"type\" : null,\n                \"defaultValue\" : null,\n                \"validateType\" : \"\",\n                \"error\" : \"\",\n                \"expression\" : \"\",\n                \"children\" : [ ]\n              }, {\n                \"name\" : \"analysis\",\n                \"value\" : \"null\",\n                \"description\" : \"\",\n                \"required\" : false,\n                \"dataType\" : \"Object\",\n                \"type\" : null,\n                \"defaultValue\" : null,\n                \"validateType\" : \"\",\n                \"error\" : \"\",\n                \"expression\" : \"\",\n                \"children\" : [ ]\n              } ]\n            } ]\n          } ]\n        } ]\n      } ]\n    }, {\n      \"name\" : \"timestamp\",\n      \"value\" : \"1686209488706\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Long\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    }, {\n      \"name\" : \"executeTime\",\n      \"value\" : \"31\",\n      \"description\" : \"\",\n      \"required\" : false,\n      \"dataType\" : \"Integer\",\n      \"type\" : null,\n      \"defaultValue\" : null,\n      \"validateType\" : \"\",\n      \"error\" : \"\",\n      \"expression\" : \"\",\n      \"children\" : [ ]\n    } ]\n  }\n}\r\n================================\r\nimport \'@get:/exam/createChapterExam/{type}/{entityId}\' as createChapterExam;\n\n// 单选题 radio, 多选题 multiple, 不定选题 indefinite, 判断题 judge, 主观题 subjective\n// 创建章节练录试题试卷\nif( !paperId) {\n    // 传试卷ID时不创建章节练习\n    createChapterExam()\n}\n\nvar paId = paperId; // 有可能传0 练习题是会传0\n\nif( !(paId && paId != 0)) {\n    paId = db.selectValue(\"\"\"\n        select id from edu_question_paper \n        where 1 = 1 \n        and chapter_type=#{type}\n        and chapter_id=#{entityId}\n    \"\"\")\n}\n\n\n// collection 需要查出是否已收藏此题\n\nvar questionList = db.select(\"\"\"\n    select \n        id,content,`type`,analysis,answer,options,material\n    from\n        edu_question_test\n    where\n        id in(select test_id from edu_question_paper_test where paper_id=#{paId})\n    \"\"\");\n\nquestionList.forEach(que=>{\n    if(que.options) {\n        que.option = que.options::json;\n        que.options = null;\n    }\n});\n\n// 数据按试题类型分组：顺序(单选题，多选题，不定项，判断题，主观题)\n// 单选题 radio, 多选题 multiple, 不定选题 indefinite, 判断题 judge, 主观题 subjective\nvar questionTypeArr = [ // 前端显示顺序\n    {type: \'radio\', title:\'单选题\'},\n    {type: \'multiple\', title:\'多选题\'},\n    {type: \'indefinite\', title:\'不定项\'},\n    {type: \'judge\', title:\'判断题\'},\n    {type: \'subjective\', title:\'主观题\'}\n];\n\nquestionTypeArr.forEach((qType) => {\n    qType.children = questionList.filter((item) => item.type == qType.type)\n})\n\nreturn {paperId: paId, questionTypeArr};'),
    ('/magic-api/api/试卷考试/获取考试-习题报告.ms','{\n  \"properties\" : { },\n  \"id\" : \"d8c9755e9787436891e141400dda37e0\",\n  \"script\" : null,\n  \"groupId\" : \"4eb1c13c01c04a009a240022cbdececa\",\n  \"name\" : \"获取考试-习题报告\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691117828872,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"fetchExamReport/{examId}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"examId\",\n    \"value\" : \"3\",\n    \"description\" : null,\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": {\\n        \\\"actualTime\\\": 0,\\n        \\\"objectiveCount\\\": 0,\\n        \\\"objectiveScore\\\": 0.0,\\n        \\\"subjectiveScore\\\": 0,\\n        \\\"totalScore\\\": 22,\\n        \\\"typeScoreSum\\\": [{\\n            \\\"score\\\": 6,\\n            \\\"type\\\": \\\"radio\\\"\\n        }, {\\n            \\\"score\\\": 6,\\n            \\\"type\\\": \\\"multiple\\\"\\n        }, {\\n            \\\"score\\\": 4,\\n            \\\"type\\\": \\\"judge\\\"\\n        }, {\\n            \\\"score\\\": 6,\\n            \\\"type\\\": \\\"indefinite\\\"\\n        }, {\\n            \\\"score\\\": 0,\\n            \\\"type\\\": \\\"subjective\\\"\\n        }],\\n        \\\"subjectId\\\": 5,\\n        \\\"paperId\\\": 1\\n    },\\n    \\\"timestamp\\\": 1691117814571,\\n    \\\"executeTime\\\": 12\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\n\nvar exam = db.table(\'edu_exam\').where().eq(\'id\', examId).selectOne();\nvar paperId = exam.paperId;\nvar subjectId = exam.subjectId;\n\nvar list = db.select(\"\"\"SELECT\n	c.type,\n	case when b.answer is null then \'notSelected\' \n	when b.answer = c.answer then \'correct\' else \'error\' end `status`\nFROM\n	(SELECT\n		test_id\n	FROM\n		edu_question_paper_test\n	WHERE\n		paper_id = #{paperId}) a LEFT JOIN\n	(SELECT\n		*\n	FROM\n		edu_exam_answer\n	WHERE\n		exam_id = #{examId}) b ON a.test_id = b.test_id\nLEFT JOIN edu_question_test c ON a.test_id = c.id\"\"\");\n\n/**\n * 计算试卷总分 - 客观题和主观题\n */\nvar typeScoreSum = db.select(\"\"\"\nSELECT\n	IFNULL((c.nn * d.score), 0) score, c.type\nFROM\n	(SELECT\n		b.type, count(1) nn\n	FROM\n		(SELECT\n			test_id\n		FROM\n			edu_question_paper_test\n		WHERE\n			paper_id = #{paperId}) a\n			\n		LEFT JOIN edu_question_test b on a.test_id = b.id\n	GROUP BY type) c\n	LEFT JOIN  (SELECT\n		test_type, score\n	FROM\n		edu_setting_question\n	WHERE subject_id = #{subjectId}) d ON d.test_type = c.type\n\"\"\");\n\n// 总分\nvar totalScore = 0;\ntypeScoreSum.forEach(item =>{\n    totalScore += item.score;\n})\n\n\nvar questionTypeArr = [ // 前端显示顺序\n    {type: \'radio\', title:\'单选题\'},\n    {type: \'multiple\', title:\'多选题\'},\n    {type: \'indefinite\', title:\'不定项\'},\n    {type: \'judge\', title:\'判断题\'},\n    {type: \'subjective\', title:\'主观题\'}\n];\n\nvar serialNum = 1;\nquestionTypeArr.forEach((qType) => {\n    var chi = list.filter((item) => item.type == qType.type);\n    chi.forEach(item =>{\n        item.serialNum = serialNum ++;\n    });\n    qType.children = chi;\n})\n\n\n\nreturn {\n    list: questionTypeArr,\n    actualTime: exam.actualTime,\n    objectiveCount: exam.objectiveCount,\n    objectiveScore: exam.objectiveScore,\n    subjectiveScore: 0,\n    totalScore,\n}'),
    ('/magic-api/api/试卷试题/','this is directory'),
    ('/magic-api/api/试卷试题/group.json','{\n  \"properties\" : { },\n  \"id\" : \"68a0790592b7423a846235e4d249e7ff\",\n  \"name\" : \"试卷试题\",\n  \"type\" : \"api\",\n  \"parentId\" : \"0\",\n  \"path\" : \"question\",\n  \"createTime\" : 1683193234437,\n  \"updateTime\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"paths\" : [ ],\n  \"options\" : [ ]\n}'),
    ('/magic-api/api/试卷试题/知识点获取收藏或错误.ms','{\n  \"properties\" : { },\n  \"id\" : \"16512941ec564d1c9b97b926ca025676\",\n  \"script\" : null,\n  \"groupId\" : \"68a0790592b7423a846235e4d249e7ff\",\n  \"name\" : \"知识点获取收藏或错误\",\n  \"createTime\" : null,\n  \"updateTime\" : 1690684996264,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"fetchChapterForNum/{subjectId}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ {\n    \"name\" : \"type\",\n    \"value\" : \"err\",\n    \"description\" : null,\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"subjectId\",\n    \"value\" : \"6\",\n    \"description\" : null,\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": [{\\n        \\\"id\\\": 1,\\n        \\\"pid\\\": 0,\\n        \\\"title\\\": \\\"第一章：总论\\\",\\n        \\\"num\\\": 2,\\n        \\\"children\\\": [{\\n            \\\"id\\\": 9,\\n            \\\"pid\\\": 1,\\n            \\\"title\\\": \\\"第一节：法律基础\\\",\\n            \\\"num\\\": 1\\n        }, {\\n            \\\"id\\\": 10,\\n            \\\"pid\\\": 1,\\n            \\\"title\\\": \\\"第二节：经济纠纷的解决途径\\\",\\n            \\\"num\\\": 1\\n        }]\\n    }],\\n    \\\"timestamp\\\": 1690684995262,\\n    \\\"executeTime\\\": 4\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\nimport org.ssssssss.example.utils.ThreadLocalUtil\n\nvar loginUser = ThreadLocalUtil.getLoginUser();\nvar memberId = loginUser.getId();\n\nvar chapterList = db.select(\"\"\"\nSELECT\n	distinct a.*, b.num\nFROM\n	(SELECT\n		id, pid, title\n	FROM\n		edu_subject_chapter\n	WHERE subject_id = #{subjectId}\n	) a\nINNER JOIN	\n	(SELECT\n		chapter_id1, chapter_id2, count(1) num\n	FROM\n		edu_question_favor\n	WHERE member_id = #{memberId}\n    <if test=\"type\"> and type=#{type}</if>\n	GROUP BY chapter_id2) b	\n	on a.id = b.chapter_id2 or a.id = b.chapter_id1\n\"\"\");\n\n// 处理成 tree\nvar father = chapterList.filter(item => item.pid == 0);\nvar treeRes = [];\nfather.forEach(item =>{\n    var children = chapterList.filter(ii => ii.pid == item.id);\n    var num = 0;\n    children.forEach(ch =>{num += ch.num});\n    treeRes.push({...item, children, num});\n});\n\nreturn treeRes'),
    ('/magic-api/api/试卷试题/获取收藏或错题列表.ms','{\n  \"properties\" : { },\n  \"id\" : \"9eaaddf8132b47c0bb1a28e9bf2a621d\",\n  \"script\" : null,\n  \"groupId\" : \"68a0790592b7423a846235e4d249e7ff\",\n  \"name\" : \"获取收藏或错题列表\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691151768902,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"favorErrPageQuestion/{type}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ {\n    \"name\" : \"page\",\n    \"value\" : \"1\",\n    \"description\" : null,\n    \"required\" : false,\n    \"dataType\" : \"Integer\",\n    \"type\" : null,\n    \"defaultValue\" : \"1\",\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"size\",\n    \"value\" : \"10\",\n    \"description\" : null,\n    \"required\" : false,\n    \"dataType\" : \"Integer\",\n    \"type\" : null,\n    \"defaultValue\" : \"10\",\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"fType\",\n    \"value\" : null,\n    \"description\" : \"空字符为全部,历年真题real,学习精选study,全真模拟simulate\",\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"chapterId1\",\n    \"value\" : null,\n    \"description\" : \"章ID可空\",\n    \"required\" : false,\n    \"dataType\" : \"Long\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"chapterId2\",\n    \"value\" : null,\n    \"description\" : \"节ID可空\",\n    \"required\" : false,\n    \"dataType\" : \"Long\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"qType\",\n    \"value\" : \"radio\",\n    \"description\" : null,\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"listType\",\n    \"value\" : \"group\",\n    \"description\" : \"list/group\",\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : \"list\",\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"type\",\n    \"value\" : \"err\",\n    \"description\" : \"favor/error\",\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": {\\n        \\\"total\\\": 2,\\n        \\\"list\\\": [{\\n            \\\"type\\\": \\\"radio\\\",\\n            \\\"title\\\": \\\"单选题\\\",\\n            \\\"children\\\": [{\\n                \\\"updateTime\\\": \\\"2023-07-30\\\",\\n                \\\"choiseIndex\\\": \\\"D\\\",\\n                \\\"errNum\\\": 1,\\n                \\\"content\\\": \\\"下列各项纠纷，可以提请仲裁的有（   ）。\\\",\\n                \\\"options\\\": null,\\n                \\\"type\\\": \\\"radio\\\",\\n                \\\"answer\\\": \\\"B\\\",\\n                \\\"analysis\\\": \\\"平等主体的公民、法人和其他组织之间发生的合同纠纷和其他财产权益纠纷，可以仲裁；婚姻、收养、监护、扶养、继承纠纷（与人身关系有关）和行政争议（不平等主体）不适用仲裁。\\\",\\n                \\\"option\\\": [{\\n                    \\\"key\\\": \\\"A\\\",\\n                    \\\"remark\\\": \\\"婚姻纠纷\\\"\\n                }, {\\n                    \\\"key\\\": \\\"B\\\",\\n                    \\\"remark\\\": \\\"财产权益纠纷\\\"\\n                }, {\\n                    \\\"key\\\": \\\"C\\\",\\n                    \\\"remark\\\": \\\"关于继承的纠纷\\\"\\n                }, {\\n                    \\\"key\\\": \\\"D\\\",\\n                    \\\"remark\\\": \\\"关于收养的纠纷\\\"\\n                }]\\n            }, {\\n                \\\"updateTime\\\": \\\"2023-07-30\\\",\\n                \\\"choiseIndex\\\": \\\"C\\\",\\n                \\\"errNum\\\": 1,\\n                \\\"content\\\": \\\"下列刑事责任形式中，不属于主刑的有（   ）。\\\",\\n                \\\"options\\\": null,\\n                \\\"type\\\": \\\"radio\\\",\\n                \\\"answer\\\": \\\"C\\\",\\n                \\\"analysis\\\": \\\"主刑包括：管制；拘役；有期徒刑；无期徒刑；死刑。\\\",\\n                \\\"option\\\": [{\\n                    \\\"key\\\": \\\"A\\\",\\n                    \\\"remark\\\": \\\"无期徒刑\\\"\\n                }, {\\n                    \\\"key\\\": \\\"B\\\",\\n                    \\\"remark\\\": \\\"拘役\\\"\\n                }, {\\n                    \\\"key\\\": \\\"C\\\",\\n                    \\\"remark\\\": \\\"驱逐出境\\\"\\n                }, {\\n                    \\\"key\\\": \\\"D\\\",\\n                    \\\"remark\\\": \\\"管制\\\"\\n                }]\\n            }]\\n        }, {\\n            \\\"type\\\": \\\"multiple\\\",\\n            \\\"title\\\": \\\"多选题\\\",\\n            \\\"children\\\": []\\n        }, {\\n            \\\"type\\\": \\\"indefinite\\\",\\n            \\\"title\\\": \\\"不定项\\\",\\n            \\\"children\\\": []\\n        }, {\\n            \\\"type\\\": \\\"judge\\\",\\n            \\\"title\\\": \\\"判断题\\\",\\n            \\\"children\\\": []\\n        }, {\\n            \\\"type\\\": \\\"subjective\\\",\\n            \\\"title\\\": \\\"主观题\\\",\\n            \\\"children\\\": []\\n        }]\\n    },\\n    \\\"timestamp\\\": 1691151710032,\\n    \\\"executeTime\\\": 72\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\nimport org.ssssssss.example.utils.ThreadLocalUtil\n\n// chapterId1 chapterId2 可空\n// ftype 空字符为全部,历年真题real,学习精选study,全真模拟simulate\n// subjectId\n// qtype 题类型\n\nvar loginUser = ThreadLocalUtil.getLoginUser();\nvar memberId = loginUser.getId();\n\n// query total\nvar total = db.selectInt(\"\"\"\n    SELECT\n        count(1)\n    FROM\n        (SELECT\n            *\n        FROM\n            edu_question_favor\n        WHERE\n            member_id = #{memberId}\n            <if test=\"subjectId\"> and subject_id=#{subjectId}</if>\n            <if test=\"chapterId1\"> and chapter_id1=#{chapterId1}</if>\n            <if test=\"chapterId2\"> and chapter_id2=#{chapterId2}</if>\n            and type = #{type}\n            ) a\n        INNER JOIN edu_question_test b on a.test_id = b.id \n        <if test=\"qType\"> and b.type=#{qType} </if>\n        <if test=\"fType\"> and b.from_type=#{fType}</if>\n\"\"\");\n\n// query list\nvar queList = [];\nif(total > 0) {\n    var startNum = (page - 1) * size; \n    queList = db.select(\"\"\"\n    SELECT\n        DATE_FORMAT(a.update_time,\'%Y-%m-%d\') update_time, a.err_answer choise_index, a.err_num, b.content,b.options,b.type\n        <if test=\"listType == \'group\'\">\n            ,b.answer,b.analysis\n        </if>\n        \n    FROM\n        (SELECT\n            *\n        FROM\n            edu_question_favor\n        WHERE\n            member_id = #{memberId}\n            <if test=\"subjectId\"> and subject_id = #{subjectId}</if>\n            <if test=\"chapterId1\"> and chapter_id1=#{chapterId1}</if>\n            <if test=\"chapterId2\"> and chapter_id2=#{chapterId2}</if>\n            and type = #{type}\n            ) a\n        INNER JOIN edu_question_test b on a.test_id = b.id \n        <if test=\"qType\"> and b.type = #{qType} </if>\n\n        LIMIT #{startNum}, #{size}\n    \"\"\");\n\n    queList.forEach(que=>{\n        if(que.options) {\n            que.option = que.options::json;\n            que.options = null;\n        }\n    });\n}\n\nvar resList = queList;\nif(listType == \'group\') {\n    var questionTypeArr = [ // 前端显示顺序\n        {type: \'radio\', title:\'单选题\'},\n        {type: \'multiple\', title:\'多选题\'},\n        {type: \'indefinite\', title:\'不定项\'},\n        {type: \'judge\', title:\'判断题\'},\n        {type: \'subjective\', title:\'主观题\'}\n    ];\n\n    var retArr = [];\n    questionTypeArr.forEach((qType) => {\n        qType.children = queList.filter((item) => item.type == qType.type)\n        if(qType.children.length > 0) {\n            retArr.push(qType);\n        }\n    })\n    resList = retArr;\n}\n\n\nvar pageData = {\n    total,\n    list: resList\n}\n\nreturn pageData'),
    ('/magic-api/api/试卷试题/获取试卷-历年真题-全真模拟.ms','{\n  \"properties\" : { },\n  \"id\" : \"b96eff96c64c4d3bb7b4e5b0d4f73625\",\n  \"script\" : null,\n  \"groupId\" : \"68a0790592b7423a846235e4d249e7ff\",\n  \"name\" : \"获取试卷-历年真题-全真模拟\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691331877344,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"fetchPaperList/{subjectId}/{type}\",\n  \"method\" : \"GET\",\n  \"parameters\" : [ {\n    \"name\" : \"stuId\",\n    \"value\" : null,\n    \"description\" : \"套题ID，学习精选使用\",\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"options\" : [ ],\n  \"requestBody\" : \"\",\n  \"headers\" : [ ],\n  \"paths\" : [ {\n    \"name\" : \"subjectId\",\n    \"value\" : \"6\",\n    \"description\" : null,\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"type\",\n    \"value\" : \"study\",\n    \"description\" : \"历年真题real,学习精选study,全真模拟simulate\",\n    \"required\" : true,\n    \"dataType\" : \"String\",\n    \"type\" : null,\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ],\n  \"responseBody\" : \"{\\n    \\\"code\\\": 1,\\n    \\\"message\\\": \\\"success\\\",\\n    \\\"data\\\": [{\\n        \\\"id\\\": 1,\\n        \\\"title\\\": \\\"初级会计实务01\\\",\\n        \\\"difficulty\\\": 5,\\n        \\\"studyNum\\\": 1,\\n        \\\"pertainTime\\\": \\\"2023-05-01\\\"\\n    }, {\\n        \\\"id\\\": 2,\\n        \\\"title\\\": \\\"初级会计实务02\\\",\\n        \\\"difficulty\\\": 5,\\n        \\\"studyNum\\\": 1,\\n        \\\"pertainTime\\\": \\\"2023-05-02\\\"\\n    }],\\n    \\\"timestamp\\\": 1691224181899,\\n    \\\"executeTime\\\": 69\\n}\",\n  \"description\" : null,\n  \"requestBodyDefinition\" : null,\n  \"responseBodyDefinition\" : null\n}\r\n================================\r\nimport org.ssssssss.example.utils.ThreadLocalUtil\n\n// subjectId 科目ID\n// type 历年真题real,学习精选study,全真模拟simulate\n// stuId 学习精选\n\n// 为学习精选时:显示当前登录用户已购买的学习精选试题列表\nvar loginUser = ThreadLocalUtil.getLoginUser();\nvar memberId = loginUser.getId();\n\n/**\n * 返回数据\n * 年份: 难度: 学习次数:\n */\nvar list = db.select(\"\"\"\nSELECT\n	id, title, difficulty, study_num, pertain_time\nFROM\n	edu_question_paper\nWHERE 1 = 1\n    <if test=\"subjectId\">\n    and subject_id = #{subjectId}\n    </if>\n    <if test=\"type == \'study\'\">\n    and FIND_IN_SET(id, \n        (SELECT GROUP_CONCAT(paper_ids, \',\') ids FROM edu_question_paper_package\n            WHERE subject_id = #{subjectId}\n            and id in\n            (SELECT type_val FROM edu_order_item \n            WHERE \n                order_id in(SELECT id FROM edu_order WHERE member_id = #{memberId}) \n                and product_type = \'study\'\n            )\n        )\n    );\n    </if>\n    <elseif test=\"type\">\n    and type = #{type}\n    </elseif>\n\"\"\");\n\n\nreturn list'),
    ('/magic-api/datasource/','this is directory'),
    ('/magic-api/function/','this is directory'),
    ('/magic-api/function/微信小程序/','this is directory'),
    ('/magic-api/function/微信小程序/group.json','{\n  \"properties\" : { },\n  \"id\" : \"4445e07383504cdb8bca730d1364e5c7\",\n  \"name\" : \"微信小程序\",\n  \"type\" : \"function\",\n  \"parentId\" : \"0\",\n  \"path\" : \"miniprogram\",\n  \"createTime\" : 1683379840336,\n  \"updateTime\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"paths\" : [ ],\n  \"options\" : [ ]\n}'),
    ('/magic-api/function/微信小程序/微信登录.ms','{\n  \"properties\" : { },\n  \"id\" : \"d549b999b6e5415f95397c903cb95141\",\n  \"script\" : null,\n  \"groupId\" : \"4445e07383504cdb8bca730d1364e5c7\",\n  \"name\" : \"微信登录\",\n  \"createTime\" : null,\n  \"updateTime\" : 1683379968662,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"getService\",\n  \"description\" : null,\n  \"returnType\" : null,\n  \"mappingPath\" : null,\n  \"parameters\" : [ ]\n}\r\n================================\r\nimport weapp;\n\nvar appId = \"小程序AppID\";\nvar secret = \"小程序SecretKey\";\nvar token = \"\";\nvar aesKey = \"\";\nvar service = weapp.getMaService(appId,secret,token,aesKey);\nreturn service'),
    ('/magic-api/function/考试试卷/','this is directory'),
    ('/magic-api/function/考试试卷/group.json','{\n  \"properties\" : { },\n  \"id\" : \"50fb9d41fab7462884e712d38e3d3dbc\",\n  \"name\" : \"考试试卷\",\n  \"type\" : \"function\",\n  \"parentId\" : \"0\",\n  \"path\" : \"paper\",\n  \"createTime\" : 1691502994574,\n  \"updateTime\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"paths\" : [ ],\n  \"options\" : [ ]\n}'),
    ('/magic-api/function/考试试卷/创建试卷.ms','{\n  \"properties\" : { },\n  \"id\" : \"39018506ab6f4cc4ab4f31f3c4d886bf\",\n  \"script\" : null,\n  \"groupId\" : \"50fb9d41fab7462884e712d38e3d3dbc\",\n  \"name\" : \"创建试卷\",\n  \"createTime\" : null,\n  \"updateTime\" : 1691893275553,\n  \"lock\" : null,\n  \"createBy\" : null,\n  \"updateBy\" : null,\n  \"path\" : \"createPaper\",\n  \"description\" : null,\n  \"returnType\" : null,\n  \"mappingPath\" : null,\n  \"parameters\" : [ {\n    \"name\" : \"type\",\n    \"value\" : null,\n    \"description\" : \"mind/daily 智能模考或每日一练使用\",\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : \"java.lang.String\",\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"num\",\n    \"value\" : null,\n    \"description\" : \"试题总数\",\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : \"java.lang.Number\",\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"subjectId\",\n    \"value\" : null,\n    \"description\" : \"课程ID\",\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : \"java.lang.Number\",\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"cIds\",\n    \"value\" : null,\n    \"description\" : \"章节ID，每日一练传空\",\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : \"java.lang.String\",\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  }, {\n    \"name\" : \"makeType\",\n    \"value\" : null,\n    \"description\" : \"组卷类型\",\n    \"required\" : false,\n    \"dataType\" : \"String\",\n    \"type\" : \"java.lang.String\",\n    \"defaultValue\" : null,\n    \"validateType\" : null,\n    \"error\" : null,\n    \"expression\" : null,\n    \"children\" : null\n  } ]\n}\r\n================================\r\nimport org.ssssssss.example.utils.ThreadLocalUtil\nimport log;\nvar loginUser = ThreadLocalUtil.getLoginUser(); \nvar memberId = loginUser.id;\n\n\nvar radioPercent = 0.3;\nvar multiplePercent = 0.3;\nvar indefinitePercent = 0.2;\nvar judgePercent = 0.13;\nvar subjectivePercent = 0.07;\n\n/**\n * 获取不同配置\n */\nif(type == \'mind\') {\n    // 智能模考\n\n} else if(type == \'daily\') {\n/**\n * 获取每日一练配置\n */\n    num = 10; // 需要读取配置\n}\n\nvar radio = Math.round(radioPercent * num);\nvar multiple = Math.round(multiplePercent * num);\nvar indefinite = Math.round(indefinitePercent * num);\nvar judge = Math.round(judgePercent * num);\nvar subjective = Math.round(subjectivePercent * num);\n\nvar quesNumDic = {radio, multiple, indefinite, judge, subjective};\n\n\n/**\n * 组题类型不同，选题方式不一样 makeType random/ err\n */\nvar quesIds = [];\nquesNumDic.forEach((key, val) =>{\n    log.info(`${key} ${val}`);\n    var ids = db.select(\"\"\"\n        select group_concat(id) str from\n        (select id from edu_question_test where subject_id = #{subjectId} and type=#{key}\n        <if test=\"cIds\">\n        and (find_in_set(chapter_id1, #{cIds}) or find_in_set(chapter_id2, #{cIds}))\n        </if>\n        order by RAND() limit #{val}) a\n        \"\"\");\n        if(ids[0].str) {\n            quesIds.add(ids[0].str);        \n        }\n})\n\nvar idstr = quesIds.join(\',\');\n\n// 创建 试卷\n\n\n// 计算和随机题目比例数量 --******** type sql 有空题\nvar paperId = db.selectValue(\"\"\"\n    select a.id from edu_question_paper a \n    where a.type=#{type} \n        and a.member_id=#{memberId}\n        and subject_id = #{subjectId}\n    <if test=\"type == \'mind\'\">\n        and exists (select b.id from edu_exam b where b.paper_id = a.id \n            \n            and b.paper_time is null\n        )\n    </if>\n\"\"\");\n\nvar paperNotExit = ! paperId;\nif(paperNotExit) \n{\n    var year = date_format(new Date(), \'yyyy\');\n    var subObj = db.selectOne(\"select title from edu_subject_mojor where id= #{subjectId}\")\n    \n    // 有章节时，使用章节的名字\n    var title = `${year}会计专业技术《${subObj.title}》资格考试`;\n\n    paperId = db.table(\"edu_question_paper\").insert({\n        subject_id: subjectId,\n        member_id: memberId,\n        title: title,\n        type: type,\n        make_type: makeType,\n        create_time: new Date()\n    });\n}\n\n\nif(paperNotExit || type == \'daily\') {\n    // daily调用前删除试题关联； 智能模考需要重新建立关系\n    var tx = db.transaction();  //开启事务\n    var idArr = idstr.split(\',\')\n    try{\n        for(qId in idArr) {\n            db.table(\'edu_question_paper_test\').insert({\n            paper_id: paperId,\n            test_id: qId,\n            create_time: new Date()\n            });\n        }\n        tx.commit();    // 提交事务\n    }catch(e){\n        tx.rollback();  // 回滚事务\n        return false;\n    }\n}\nreturn true;'),
    ('/magic-api/task/','this is directory');

/*!40000 ALTER TABLE `magic_api_file` ENABLE KEYS */;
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
    (100,0,'0','若依科技',0,'若依','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
    (101,100,'0,100','深圳总公司',1,'若依','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
    (102,100,'0,100','长沙分公司',2,'若依','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
    (103,101,'0,100,101','研发部门',1,'若依','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
    (104,101,'0,100,101','市场部门',2,'若依','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
    (105,101,'0,100,101','测试部门',3,'若依','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
    (106,101,'0,100,101','财务部门',4,'若依','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
    (107,101,'0,100,101','运维部门',5,'若依','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
    (108,102,'0,100,102','市场部门',1,'若依','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL),
    (109,102,'0,100,102','财务部门',2,'若依','15888888888','ry@qq.com','0','0','admin','2023-04-23 12:07:11','',NULL);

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
    (4,'若依官网',0,4,'http://ruoyi.vip',NULL,'',0,0,'M','1','0','','guide','admin','2023-04-23 12:07:11','admin','2023-04-23 12:15:23','若依官网地址'),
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
    (1060,'生成代码',116,6,'#','','',1,0,'F','0','0','tool:gen:code','#','admin','2023-04-23 12:07:11','',NULL,'');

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
    (1,'温馨提醒：2018-07-01 若依新版本发布啦','2','新版本内容','0','admin','2023-04-23 12:07:11','',NULL,'管理员'),
    (2,'维护通知：2018-07-01 若依系统凌晨维护','1','维护内容','0','admin','2023-04-23 12:07:11','',NULL,'管理员');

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
    (4,'user','普通员工',4,'0','admin','2023-04-23 12:07:11','',NULL,'');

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
    (2,'普通角色','common',2,'2',1,1,'0','0','admin','2023-04-23 12:07:11','',NULL,'普通角色');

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
    (2,1060);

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
                            PRIMARY KEY (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户信息表';

LOCK TABLES `sys_user` WRITE;
/*!40000 ALTER TABLE `sys_user` DISABLE KEYS */;

INSERT INTO `sys_user` (`user_id`, `dept_id`, `user_name`, `nick_name`, `user_type`, `email`, `phonenumber`, `sex`, `avatar`, `password`, `status`, `del_flag`, `login_ip`, `login_date`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
    (1,103,'admin','超级管理员','00','super-admin@163.com','13800001111','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','127.0.0.1','2023-08-14 21:50:19','admin','2023-04-23 12:07:11','','2023-08-14 21:50:18','管理员'),
    (2,105,'ry','若依','00','ry@qq.com','15666666666','1','','$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2','0','0','127.0.0.1','2023-04-23 12:07:11','admin','2023-04-23 12:07:11','',NULL,'测试员');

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
    (2,2);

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
    (2,2);

/*!40000 ALTER TABLE `sys_user_role` ENABLE KEYS */;
UNLOCK TABLES;


# Dump of table wk_work
# ------------------------------------------------------------

DROP TABLE IF EXISTS `wk_work`;

CREATE TABLE `wk_work` (
                           `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
                           `title` int(11) DEFAULT NULL COMMENT '工作标题',
                           `desc_content` int(11) DEFAULT NULL COMMENT '工作内容详细',
                           `type` int(11) DEFAULT NULL COMMENT '工作类型::1=大件网格件,2=分拣桶站,3=绿化,4=保洁,5=垃圾分类',
                           `term` int(11) DEFAULT NULL COMMENT '周期::1=一次性,2=工作日,3=自定义',
                           `time` varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工作时间::如8:00～9:00',
                           `time_range` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '时间范围::有效时间区间',
                           `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
                           `status` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '帐号状态::0=正常,1=停用',
                           `del_flag` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '删除标志::0=代表存在,2=代表删除',
                           `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
                           `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                           `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
                           `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                           PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='工作内容';



# Dump of table wk_work_alarm
# ------------------------------------------------------------

DROP TABLE IF EXISTS `wk_work_alarm`;

CREATE TABLE `wk_work_alarm` (
                                 `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
                                 `work_id` int(11) DEFAULT NULL COMMENT '工作ID',
                                 `work_task_id` int(11) DEFAULT NULL COMMENT '任务ID',
                                 `content` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '告警内容',
                                 `status` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '帐号状态::0=正常,1=停用',
                                 `del_flag` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '删除标志::0=代表存在,2=代表删除',
                                 `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
                                 `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                 `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
                                 `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                 `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
                                 PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='工作告警';



# Dump of table wk_work_norm
# ------------------------------------------------------------

DROP TABLE IF EXISTS `wk_work_norm`;

CREATE TABLE `wk_work_norm` (
                                `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
                                `work_id` int(11) DEFAULT NULL COMMENT '工作ID',
                                `type` int(11) DEFAULT NULL COMMENT '指标类型::1=进出围栏,2=上传照片和定位',
                                `type_obj` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '指标对象::围栏ID，或其他值',
                                `status` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '帐号状态::0=正常,1=停用',
                                `del_flag` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '删除标志::0=代表存在,2=代表删除',
                                `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
                                `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
                                `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
                                PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='工作指标';



# Dump of table wk_work_task
# ------------------------------------------------------------

DROP TABLE IF EXISTS `wk_work_task`;

CREATE TABLE `wk_work_task` (
                                `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
                                `title` int(11) DEFAULT NULL COMMENT '任务标题',
                                `work_id` int(11) DEFAULT NULL COMMENT '任务ID',
                                `user_id` int(11) DEFAULT NULL COMMENT '员工ID',
                                `score` varchar(11) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '评分',
                                `state` int(11) DEFAULT NULL COMMENT '任务状态::1=未开始,2=工作中,3=已完成,4=未完成',
                                `status` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '帐号状态::0=正常,1=停用',
                                `del_flag` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '删除标志::0=代表存在,2=代表删除',
                                `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
                                `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
                                `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
                                PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='工作任务';



# Dump of table wk_work_task_norm
# ------------------------------------------------------------

DROP TABLE IF EXISTS `wk_work_task_norm`;

CREATE TABLE `wk_work_task_norm` (
                                     `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
                                     `work_task_id` int(11) DEFAULT NULL COMMENT '任务ID',
                                     `type` int(11) DEFAULT NULL COMMENT '指标类型::1=进出围栏,2=上传照片和定位',
                                     `type_obj` int(11) DEFAULT NULL COMMENT '指标对象::围栏ID，或其他值',
                                     `type_value` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '指标结果',
                                     `status` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '帐号状态::0=正常,1=停用',
                                     `del_flag` char(1) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '删除标志::0=代表存在,2=代表删除',
                                     `create_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
                                     `create_time` datetime DEFAULT NULL COMMENT '创建时间',
                                     `update_by` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
                                     `update_time` datetime DEFAULT NULL COMMENT '更新时间',
                                     `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
                                     PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='任务指标结果';



# Dump of table wk_work_users
# ------------------------------------------------------------

DROP TABLE IF EXISTS `wk_work_users`;

CREATE TABLE `wk_work_users` (
                                 `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
                                 `user_id` int(11) DEFAULT NULL COMMENT '用户ID',
                                 `work_id` int(11) DEFAULT NULL COMMENT '工作ID',
                                 PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='工作关联人员';




/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
