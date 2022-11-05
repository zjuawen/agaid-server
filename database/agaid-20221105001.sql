/*
Navicat MySQL Data Transfer

Source Server         : localhost3306
Source Server Version : 50617
Source Host           : localhost:3306
Source Database       : agaid

Target Server Type    : MYSQL
Target Server Version : 50617
File Encoding         : 65001

Date: 2022-11-05 19:17:34
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for articles
-- ----------------------------
DROP TABLE IF EXISTS `articles`;
CREATE TABLE `articles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `description` longtext,
  `type` int(11) NOT NULL,
  `author` int(11) DEFAULT NULL,
  `customer` int(11) DEFAULT NULL,
  `professor` int(11) DEFAULT NULL,
  `view_count` int(11) DEFAULT NULL,
  `up_count` int(11) DEFAULT NULL,
  `state` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_delete` tinyint(1) DEFAULT NULL,
  `auth_content` longtext,
  `collect_count` int(11) DEFAULT NULL,
  `reply_content` longtext,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of articles
-- ----------------------------
INSERT INTO `articles` VALUES ('1', 'What\'s inside a Black Hole', 'Maybe the answer is in this article, or not...', '2', '2', '10', '2', '0', '1', '1', '2', null, '2022-07-31 02:02:21', '2022-11-03 03:13:56', '0', 'ok', null, null);
INSERT INTO `articles` VALUES ('2', 'The internet\'s Own boy', 'Follow the story of Aaron Swartz, the boy who could change the world', '1', '1', '10', null, '0', '0', '0', '2', null, '2022-07-31 02:02:21', '2022-07-31 02:02:21', '0', null, null, null);
INSERT INTO `articles` VALUES ('3', 'A bug is becoming a meme on the internet', 'How a bug on MySQL is becoming a meme on the internet', '1', '2', '10', null, '0', '0', '0', '2', null, '2022-07-31 02:02:21', '2022-07-31 02:02:21', '0', null, null, null);
INSERT INTO `articles` VALUES ('4', 'Beautiful picture', 'Description of a beautiful picture', '1', '2', '10', null, '0', '0', '0', '2', null, '2022-07-31 02:02:21', '2022-07-31 02:02:21', '0', null, null, null);
INSERT INTO `articles` VALUES ('5', 'This shrimp is awesome', 'Mantis shrimps, or stomatopods, are marine crustaceans of the order Stomatopoda. Some species have specialised calcified \"clubs\" that can strike with great power, while others have sharp forelimbs used to capture prey.', '1', '1', '10', null, '0', '0', '0', '2', null, '2022-07-31 02:02:21', '2022-07-31 02:02:21', '0', null, null, null);
INSERT INTO `articles` VALUES ('6', 'We love Pizza', 'Pizza is so delicious, specially four cheese pizza', '1', '1', '10', null, '0', '0', '0', '2', null, '2022-07-31 02:02:21', '2022-07-31 02:02:21', '0', null, null, null);
INSERT INTO `articles` VALUES ('8', '福建省平潭及闽江口水资源配置工程', '本工程是福建省重大水利基础设施工程，采用长距离顶管施工及顶管穿岩层技术，在福建水利及市政工程建设史上属首次，其穿越江河长度与技术难度均创下福建水利工程之最。', '1', '1', '10', null, '0', '0', '0', '2', null, '2022-08-22 01:40:24', '2022-08-22 02:23:37', '0', null, null, null);
INSERT INTO `articles` VALUES ('9', '福州市源脉温泉园', '源脉温泉园是福州市第一家由国有企业福州水务地热有限公司全资兴建的温泉休闲项目，是集温泉养生、康体健身、商务会议、地方特色小吃于一体的多功能文化型休闲园区，工程总造价：2389.4万元', '1', '1', '10', null, '0', '0', '0', '2', null, '2022-08-22 02:18:06', '2022-08-22 02:23:17', '0', null, null, null);
INSERT INTO `articles` VALUES ('10', '三明市尤溪污水处理厂工程', '三明市尤溪污水处理厂工程', '1', '1', '10', null, '0', '0', '2', '2', null, '2022-08-22 02:27:28', '2022-10-22 06:01:32', '0', 'cebuoetenotntoentoentoenteotnoetetasdfddsfasfsdf', null, null);
INSERT INTO `articles` VALUES ('11', '工会换届谱新篇 砥砺奋进促发展——福州城建院第四届第一次职工（会员）代表大会顺利召开', '6月22日上午，福州城建设计研究院有限公司在8楼大会议室举行第四届第一次职工（会员）代表大会，邀请水务集团工会副主席郑伯玲莅临指导，50名正式职工代表出席了本次会议。', '1', '1', '10', null, '0', '0', '1', '2', null, '2022-08-23 08:40:18', '2022-10-22 05:38:38', '0', null, null, null);
INSERT INTO `articles` VALUES ('12', 'test', '这是什么问题？', '1', '1', '10', null, '0', '0', '0', null, null, '2022-10-22 05:24:58', '2022-10-22 06:07:49', '1', null, null, null);
INSERT INTO `articles` VALUES ('13', null, '有没有人知道这只小猪为什么啥东西都不吃？', '1', null, '10', null, '0', '0', '0', null, null, '2022-11-02 02:54:13', '2022-11-02 02:54:13', '0', null, '0', null);
INSERT INTO `articles` VALUES ('14', null, '请问牛教授，我种植的苹果，每年怎么坏果这么多？有什么种植技巧吗？', '2', null, '10', '2', '0', '0', '1', null, null, '2022-11-02 02:55:48', '2022-11-05 08:25:32', '0', null, '0', '感谢提问，种植苹果的话一样要防害虫，害虫对苹果的折损率很大！同时要注意种植苹果的话一样要防害虫，害虫对苹果的折损率很大！');
INSERT INTO `articles` VALUES ('15', null, '大家有没有什么好的养猪技巧？', '1', '9', '10', null, '0', '2', '1', '9', null, '2022-11-02 03:07:20', '2022-11-03 02:54:58', '0', null, '2', null);
INSERT INTO `articles` VALUES ('16', null, 'test', '1', '9', '10', null, '0', '0', '0', null, null, '2022-11-03 03:17:40', '2022-11-03 03:17:40', '0', null, '0', null);

-- ----------------------------
-- Table structure for atnews
-- ----------------------------
DROP TABLE IF EXISTS `atnews`;
CREATE TABLE `atnews` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `description` longtext,
  `content` longtext,
  `type` int(11) DEFAULT NULL,
  `view_count` int(11) DEFAULT NULL,
  `up_count` int(11) DEFAULT NULL,
  `is_top` tinyint(1) DEFAULT NULL,
  `author` int(11) DEFAULT NULL,
  `published_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `collect_count` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of atnews
-- ----------------------------
INSERT INTO `atnews` VALUES ('1', 'reertetet', null, null, null, '1', '1', '0', null, '2022-10-31 11:16:44', '1', '1', '2022-10-21 02:21:20', '2022-11-05 10:56:06', null);
INSERT INTO `atnews` VALUES ('2', '特色特色', '是的方式防守打法', '<p><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;<span class=\"hljs-name\">el-radio-group</span> <span class=\"hljs-attr\">v-model</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"radio1\"</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;<span class=\"hljs-name\">el-radio-button</span> <span class=\"hljs-attr\">label</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"上海\"</span>&gt;</span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;/<span class=\"hljs-name\">el-radio-button</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;<span class=\"hljs-name\">el-radio-button</span> <span class=\"hljs-attr\">label</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"北京\"</span>&gt;</span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;/<span class=\"hljs-name\">el-radio-button</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;<span class=\"hljs-name\">el-radio-button</span> <span class=\"hljs-attr\">label</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"广州\"</span>&gt;</span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;/<span class=\"hljs-name\">el-radio-button</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;<span class=\"hljs-name\">el-radio-button</span> <span class=\"hljs-attr\">label</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"深圳\"</span>&gt;</span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;/<span class=\"hljs-name\">el-radio-button</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;/<span class=\"hljs-name\">el-radio-group</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;/<span class=\"hljs-name\">div</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;<span class=\"hljs-name\">div</span> <span class=\"hljs-attr\">style</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"margin-top: 20px\"</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;<span class=\"hljs-name\">el-radio-group</span> <span class=\"hljs-attr\">v-model</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"radio2\"</span> <span class=\"hljs-attr\">size</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"medium\"</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;<span class=\"hljs-name\">el-radio-button</span> <span class=\"hljs-attr\">label</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"上海\"</span> &gt;</span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;/<span class=\"hljs-name\">el-radio-button</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;<span class=\"hljs-name\">el-radio-button</span> <span class=\"hljs-attr\">label</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"北京\"</span>&gt;</span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;/<span class=\"hljs-name\">el-radio-button</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;<span class=\"hljs-name\">el-radio-button</span> <span class=\"hljs-attr\">label</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"广州\"</span>&gt;</span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;/<span class=\"hljs-name\">el-radio-button</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;<span class=\"hljs-name\">el-radio-button</span> <span class=\"hljs-attr\">label</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"深圳\"</span>&gt;</span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;/<span class=\"hljs-name\">el-radio-button</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;/<span class=\"hljs-name\">el-radio-group</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;/<span class=\"hljs-name\">div</span>&gt;</span></p>', '1', '7', '1', '0', '1', '2022-10-31 10:25:47', null, null, '2022-10-21 05:52:05', '2022-11-05 03:45:22', '1');
INSERT INTO `atnews` VALUES ('3', '测试测测测测测', '测试测测测测测', null, '2', '5', '0', '0', '1', '2022-10-31 10:37:28', null, null, '2022-10-31 10:34:52', '2022-11-05 02:59:36', null);

-- ----------------------------
-- Table structure for bulletins
-- ----------------------------
DROP TABLE IF EXISTS `bulletins`;
CREATE TABLE `bulletins` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `content` longtext,
  `published_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `type` int(11) DEFAULT NULL,
  `author` int(11) DEFAULT NULL,
  `views` int(11) DEFAULT NULL,
  `sort` int(11) DEFAULT NULL,
  `state` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of bulletins
-- ----------------------------
INSERT INTO `bulletins` VALUES ('1', '测试', '<section class=\"result-section need-collapse\" style=\"box-sizing: content-box; margin-bottom: 16px; color: #333333; font-family: Arial, \'PingFang SC\', \'Hiragino Sans GB\', STHeiti, \'Microsoft YaHei\', \'WenQuanYi Micro Hei\', sans-serif; font-size: 14px; background-color: #f9f9f9;\" data-nav-text=\"中中释义\" data-collapse-height=\"700\">\n<div id=\"cont-zdict\" class=\"details-cont-item item-zdict chinese-output\" style=\"box-sizing: content-box; margin: 0px; padding: 1px 0px 0px 8px; position: relative; overflow: hidden;\">\n<div class=\"chinese-simple\" style=\"box-sizing: content-box; margin: 0px; padding: 0px;\">\n<div class=\"chinese-item\" style=\"box-sizing: content-box; margin: 0px; padding: 15px 0px 0px; line-height: 22px;\">\n<div class=\"chinese-title\" style=\"box-sizing: content-box; margin: 0px; padding: 0px; font-variant-numeric: normal; font-variant-east-asian: normal; font-weight: bold; font-stretch: normal; line-height: 22px; font-family: arial, &Euml;&Icirc;&Igrave;&aring;;\">公告&nbsp;<span class=\"pinyin\" style=\"box-sizing: content-box; font-weight: 500; margin: 0px 0px 0px 16px;\">[gōng g&agrave;o]</span></div>\n<ul style=\"box-sizing: content-box; margin: 0px; padding: 0px; list-style: none;\">\n<li style=\"box-sizing: content-box; margin: 8px 0px 0px; padding: 0px; line-height: 22px; position: relative;\">\n<p style=\"box-sizing: content-box; margin: 0px; padding: 0px;\">(1) [proclamation]∶政府、团体对重大事件当众正式公布(如公告、布告或命令)</p>\n</li>\n<li style=\"box-sizing: content-box; margin: 8px 0px 0px; padding: 0px; line-height: 22px; position: relative;\">\n<p style=\"box-sizing: content-box; margin: 0px; padding: 0px;\">全国人民代表大会公告</p>\n</li>\n<li style=\"box-sizing: content-box; margin: 8px 0px 0px; padding: 0px; line-height: 22px; position: relative;\">\n<p style=\"box-sizing: content-box; margin: 0px; padding: 0px;\">(2) [notice]∶书面的或印刷的通告</p>\n</li>\n<li style=\"box-sizing: content-box; margin: 8px 0px 0px; padding: 0px; line-height: 22px; position: relative;\">\n<p style=\"box-sizing: content-box; margin: 0px; padding: 0px;\">所有的学会都张贴了活动的公告</p>\n</li>\n</ul>\n</div>\n</div>\n</div>\n</section>\n<section class=\"result-section need-collapse sample-section to-expand\" style=\"box-sizing: content-box; margin-bottom: 16px; color: #333333; font-family: Arial, \'PingFang SC\', \'Hiragino Sans GB\', STHeiti, \'Microsoft YaHei\', \'WenQuanYi Micro Hei\', sans-serif; font-size: 14px; background-color: #f9f9f9;\" data-nav-text=\"双语例句\" data-collapse-height=\"462.11346435546875\" data-last-collapse-status=\"to-expand\"><header class=\"section-header\" style=\"box-sizing: content-box; border-bottom: 1px solid #e7e7e7; font-size: 18px; font-weight: bold; line-height: 54px; padding-left: 8px;\">双语例句</header>\n<div id=\"cont-sample\" class=\"details-cont-item details-cont-item-tail item-sample\" style=\"box-sizing: content-box; margin: 0px; padding: 0px; overflow: hidden; position: relative; max-height: 462.113px;\">\n<div class=\"sample-wrap\" style=\"box-sizing: content-box; margin: 0px; padding: 18px 0px 0px; zoom: 1; overflow: hidden;\">\n<div class=\"sample-tagnav\" style=\"box-sizing: content-box; margin: -6px 0px 7px -3px; padding: 0px; font-size: 0px;\"><span class=\"sample-tagitem sample-all sample-current\" style=\"box-sizing: content-box; background: #4395ff !important; border: none; border-radius: 2px; color: #ffffff; cursor: pointer; display: inline-block; font-size: 13px; height: 23px; line-height: 23px; margin-left: 10px; margin-top: 6px; padding: 0px 9px;\">全部</span>&nbsp;<span class=\"sample-tagitem\" style=\"box-sizing: content-box; background-color: #ffffff; border: 1px solid #e7e7e7; border-radius: 2px; color: #666666; cursor: pointer; display: inline-block; font-size: 13px; height: 23px; line-height: 23px; margin-left: 10px; margin-top: 6px; padding: 0px 9px;\">announcement</span>&nbsp;<span class=\"sample-tagitem\" style=\"box-sizing: content-box; background-color: #ffffff; border: 1px solid #e7e7e7; border-radius: 2px; color: #666666; cursor: pointer; display: inline-block; font-size: 13px; height: 23px; line-height: 23px; margin-left: 10px; margin-top: 6px; padding: 0px 9px;\">public announcement</span>&nbsp;<span class=\"sample-tagitem\" style=\"box-sizing: content-box; background-color: #ffffff; border: 1px solid #e7e7e7; border-radius: 2px; color: #666666; cursor: pointer; display: inline-block; font-size: 13px; height: 23px; line-height: 23px; margin-left: 10px; margin-top: 6px; padding: 0px 9px;\">proclamation</span>&nbsp;<span class=\"sample-tagitem\" style=\"box-sizing: content-box; background-color: #ffffff; border: 1px solid #e7e7e7; border-radius: 2px; color: #666666; cursor: pointer; display: inline-block; font-size: 13px; height: 23px; line-height: 23px; margin-left: 10px; margin-top: 6px; padding: 0px 9px;\">notice</span></div>\n<div class=\"double-sample\" style=\"box-sizing: content-box; margin: -10px 0px 0px; padding: 0px;\">\n<ol style=\"box-sizing: content-box; margin: 0px; padding: 0px; list-style: none; overflow: hidden;\">\n<li style=\"box-sizing: content-box; margin: 16px 0px 0px; padding: 0px; zoom: 1; color: #666666; overflow: hidden;\"><label style=\"box-sizing: content-box; touch-action: manipulation; display: block; float: left; height: 18px; font-variant-numeric: normal; font-variant-east-asian: normal; font-stretch: normal; font-size: 13px; line-height: normal; font-family: arial; margin: 0px 6px 0px 8px; padding-top: 4px; width: 16px;\">1</label>\n<div style=\"box-sizing: content-box; margin: 0px; padding: 0px; zoom: 1; overflow: hidden;\">\n<p class=\"sample-source\" style=\"box-sizing: content-box; margin: 0px; padding: 0px; color: #333333; line-height: 22px;\"><span id=\"w_0\" class=\"high-light\" style=\"box-sizing: content-box; color: #f57527;\">公告</span><span id=\"w_1\" style=\"box-sizing: content-box;\">宣布</span><span id=\"w_2\" class=\"\" style=\"box-sizing: content-box;\">后</span><span id=\"w_3\" class=\"\" style=\"box-sizing: content-box;\">，</span><span id=\"w_4\" style=\"box-sizing: content-box;\">股市</span><span id=\"w_5\" style=\"box-sizing: content-box;\">大跌</span><span id=\"w_6\" class=\"\" style=\"box-sizing: content-box;\">。</span></p>\n<p class=\"sample-target\" style=\"box-sizing: content-box; margin: 0px; padding: 0px; color: #333333; line-height: 22px;\"><span id=\"w_7\" style=\"box-sizing: content-box;\">Following&nbsp;</span><span id=\"w_8\" style=\"box-sizing: content-box;\">the&nbsp;</span><span id=\"w_9\" style=\"box-sizing: content-box;\">announcement</span><span id=\"w_10\" style=\"box-sizing: content-box;\">,&nbsp;</span><span id=\"w_11\" style=\"box-sizing: content-box;\">share&nbsp;</span><span id=\"w_12\" style=\"box-sizing: content-box;\">prices&nbsp;</span><span id=\"w_13\" class=\"\" style=\"box-sizing: content-box;\">went&nbsp;</span><span id=\"w_14\" style=\"box-sizing: content-box;\">into&nbsp;</span><span id=\"w_15\" style=\"box-sizing: content-box;\">a&nbsp;</span><span id=\"w_16\" style=\"box-sizing: content-box;\">tailspin</span><span id=\"w_17\" class=\"\" style=\"box-sizing: content-box;\">.</span>&nbsp;</p>\n<p class=\"sample-resource\" style=\"box-sizing: content-box; margin: 2px 0px 0px; padding: 0px;\"><span style=\"box-sizing: content-box; color: #cccccc;\">《牛津高阶英汉双解词典》</span></p>\n</div>\n</li>\n<li style=\"box-sizing: content-box; margin: 16px 0px 0px; padding: 0px; zoom: 1; color: #666666; overflow: hidden;\"><label style=\"box-sizing: content-box; touch-action: manipulation; display: block; float: left; height: 18px; font-variant-numeric: normal; font-variant-east-asian: normal; font-stretch: normal; font-size: 13px; line-height: normal; font-family: arial; margin: 0px 6px 0px 8px; padding-top: 4px; width: 16px;\">2</label>\n<div style=\"box-sizing: content-box; margin: 0px; padding: 0px; zoom: 1; overflow: hidden;\">\n<p class=\"sample-source\" style=\"box-sizing: content-box; margin: 0px; padding: 0px; color: #333333; line-height: 22px;\"><span id=\"w_18\" style=\"box-sizing: content-box;\">这</span><span id=\"w_19\" style=\"box-sizing: content-box;\">项</span><span id=\"w_20\" class=\"high-light\" style=\"box-sizing: content-box; color: #f57527;\">公告</span><span id=\"w_21\" style=\"box-sizing: content-box;\">对</span><span id=\"w_22\" class=\"\" style=\"box-sizing: content-box;\">房屋</span><span id=\"w_23\" style=\"box-sizing: content-box;\">价格</span><span id=\"w_24\" style=\"box-sizing: content-box;\">产生</span><span id=\"w_25\" style=\"box-sizing: content-box;\">了</span><span id=\"w_26\" style=\"box-sizing: content-box;\">巨大</span><span id=\"w_27\" style=\"box-sizing: content-box;\">的</span><span id=\"w_28\" style=\"box-sizing: content-box;\">影响</span><span id=\"w_29\" style=\"box-sizing: content-box;\">。</span></p>\n<p class=\"sample-target\" style=\"box-sizing: content-box; margin: 0px; padding: 0px; color: #333333; line-height: 22px;\"><span id=\"w_30\" style=\"box-sizing: content-box;\">The&nbsp;</span><span id=\"w_31\" class=\"\" style=\"box-sizing: content-box;\">announcement&nbsp;</span><span id=\"w_32\" style=\"box-sizing: content-box;\">had&nbsp;</span><span id=\"w_33\" style=\"box-sizing: content-box;\">a&nbsp;</span><span id=\"w_34\" style=\"box-sizing: content-box;\">dramatic&nbsp;</span><span id=\"w_35\" style=\"box-sizing: content-box;\">effect&nbsp;</span><span id=\"w_36\" style=\"box-sizing: content-box;\">on&nbsp;</span><span id=\"w_37\" class=\"\" style=\"box-sizing: content-box;\">house&nbsp;</span><span id=\"w_38\" style=\"box-sizing: content-box;\">prices</span><span id=\"w_39\" style=\"box-sizing: content-box;\">.</span>&nbsp;</p>\n<p class=\"sample-resource\" style=\"box-sizing: content-box; margin: 2px 0px 0px; padding: 0px;\"><span style=\"box-sizing: content-box; color: #cccccc;\">《牛津高阶英汉双解词典》</span></p>\n</div>\n</li>\n<li style=\"box-sizing: content-box; margin: 16px 0px 0px; padding: 0px; zoom: 1; color: #666666; overflow: hidden;\"><label style=\"box-sizing: content-box; touch-action: manipulation; display: block; float: left; height: 18px; font-variant-numeric: normal; font-variant-east-asian: normal; font-stretch: normal; font-size: 13px; line-height: normal; font-family: arial; margin: 0px 6px 0px 8px; padding-top: 4px; width: 16px;\">3</label>\n<div style=\"box-sizing: content-box; margin: 0px; padding: 0px; zoom: 1; overflow: hidden;\">\n<p class=\"sample-source\" style=\"box-sizing: content-box; margin: 0px; padding: 0px; color: #333333; line-height: 22px;\"><span id=\"w_40\" class=\"high-light\" style=\"box-sizing: content-box; color: #f57527;\">公告</span><span id=\"w_41\" style=\"box-sizing: content-box;\">博得</span><span id=\"w_42\" style=\"box-sizing: content-box;\">观众</span><span id=\"w_43\" style=\"box-sizing: content-box;\">的</span><span id=\"w_44\" style=\"box-sizing: content-box;\">热烈</span><span id=\"w_45\" class=\"\" style=\"box-sizing: content-box;\">掌声</span><span id=\"w_46\" style=\"box-sizing: content-box;\">。</span></p>\n<p class=\"sample-target\" style=\"box-sizing: content-box; margin: 0px; padding: 0px; color: #333333; line-height: 22px;\"><span id=\"w_47\" style=\"box-sizing: content-box;\">The&nbsp;</span><span id=\"w_48\" style=\"box-sizing: content-box;\">announcement&nbsp;</span><span id=\"w_49\" style=\"box-sizing: content-box;\">drew&nbsp;</span><span id=\"w_50\" style=\"box-sizing: content-box;\">loud&nbsp;</span><span id=\"w_51\" class=\"\" style=\"box-sizing: content-box;\">applause&nbsp;</span><span id=\"w_52\" style=\"box-sizing: content-box;\">from&nbsp;</span><span id=\"w_53\" style=\"box-sizing: content-box;\">the&nbsp;</span><span id=\"w_54\" style=\"box-sizing: content-box;\">audience</span><span id=\"w_55\" style=\"box-sizing: content-box;\">.</span>&nbsp;</p>\n<p class=\"sample-resource\" style=\"box-sizing: content-box; margin: 2px 0px 0px; padding: 0px;\"><span style=\"box-sizing: content-box; color: #cccccc;\">《牛津高阶英汉双解词典》</span></p>\n</div>\n</li>\n<li style=\"box-sizing: content-box; margin: 16px 0px 0px; padding: 0px; zoom: 1; color: #666666; overflow: hidden;\"><label style=\"box-sizing: content-box; touch-action: manipulation; display: block; float: left; height: 18px; font-variant-numeric: normal; font-variant-east-asian: normal; font-stretch: normal; font-size: 13px; line-height: normal; font-family: arial; margin: 0px 6px 0px 8px; padding-top: 4px; width: 16px;\">4</label>\n<div style=\"box-sizing: content-box; margin: 0px; padding: 0px; zoom: 1; overflow: hidden;\">\n<p class=\"sample-source\" style=\"box-sizing: content-box; margin: 0px; padding: 0px; color: #333333; line-height: 22px;\"><span id=\"w_56\" style=\"box-sizing: content-box;\">候车</span><span id=\"w_57\" style=\"box-sizing: content-box;\">室</span><span id=\"w_58\" style=\"box-sizing: content-box;\">的</span><span id=\"w_59\" class=\"high-light\" style=\"box-sizing: content-box; color: #f57527;\">公告</span><span id=\"w_60\" style=\"box-sizing: content-box;\">牌</span><span id=\"w_61\" style=\"box-sizing: content-box;\">要求</span><span id=\"w_62\" style=\"box-sizing: content-box;\">人们</span><span id=\"w_63\" class=\"\" style=\"box-sizing: content-box;\">不要</span><span id=\"w_64\" class=\"\" style=\"box-sizing: content-box;\">吸烟</span><span id=\"w_65\" style=\"box-sizing: content-box;\">和</span><span id=\"w_66\" style=\"box-sizing: content-box;\">随地</span><span id=\"w_67\" style=\"box-sizing: content-box;\">吐痰</span><span id=\"w_68\" style=\"box-sizing: content-box;\">。</span></p>\n<p class=\"sample-target\" style=\"box-sizing: content-box; margin: 0px; padding: 0px; color: #333333; line-height: 22px;\"><span id=\"w_69\" style=\"box-sizing: content-box;\">Notices&nbsp;</span><span id=\"w_70\" style=\"box-sizing: content-box;\">in&nbsp;</span><span id=\"w_71\" style=\"box-sizing: content-box;\">the&nbsp;</span><span id=\"w_72\" style=\"box-sizing: content-box;\">waiting&nbsp;</span><span id=\"w_73\" style=\"box-sizing: content-box;\">room&nbsp;</span><span id=\"w_74\" style=\"box-sizing: content-box;\">requested&nbsp;</span><span id=\"w_75\" style=\"box-sizing: content-box;\">that&nbsp;</span><span id=\"w_76\" style=\"box-sizing: content-box;\">you&nbsp;</span><span id=\"w_77\" class=\"\" style=\"box-sizing: content-box;\">neither&nbsp;</span><span id=\"w_78\" class=\"\" style=\"box-sizing: content-box;\">smoke&nbsp;</span><span id=\"w_79\" style=\"box-sizing: content-box;\">nor&nbsp;</span><span id=\"w_80\" style=\"box-sizing: content-box;\">spit</span>&nbsp;</p>\n<p class=\"sample-resource\" style=\"box-sizing: content-box; margin: 2px 0px 0px; padding: 0px;\"><span style=\"box-sizing: content-box; color: #cccccc;\">《柯林斯高阶英汉双解学习词典》</span></p>\n</div>\n</li>\n<li style=\"box-sizing: content-box; margin: 16px 0px 0px; padding: 0px; zoom: 1; color: #666666; overflow: hidden;\"><label style=\"box-sizing: content-box; touch-action: manipulation; display: block; float: left; height: 18px; font-variant-numeric: normal; font-variant-east-asian: normal; font-stretch: normal; font-size: 13px; line-height: normal; font-family: arial; margin: 0px 6px 0px 8px; padding-top: 4px; width: 16px;\">5</label>\n<div style=\"box-sizing: content-box; margin: 0px; padding: 0px; zoom: 1; overflow: hidden;\">\n<p class=\"sample-source\" style=\"box-sizing: content-box; margin: 0px; padding: 0px; color: #333333; line-height: 22px;\"><span id=\"w_81\" style=\"box-sizing: content-box;\">在</span><span id=\"w_82\" style=\"box-sizing: content-box;\">唐宁</span><span id=\"w_83\" class=\"high-light-bg\" style=\"box-sizing: content-box; background: #4395ff; color: #ffffff;\">街</span><span id=\"w_84\" style=\"box-sizing: content-box;\">进行</span><span id=\"w_85\" style=\"box-sizing: content-box;\">了</span><span id=\"w_86\" style=\"box-sizing: content-box;\">长达</span><span id=\"w_87\" style=\"box-sizing: content-box;\">3</span><span id=\"w_88\" style=\"box-sizing: content-box;\">个</span><span id=\"w_89\" style=\"box-sizing: content-box;\">小时</span><span id=\"w_90\" style=\"box-sizing: content-box;\">的</span><span id=\"w_91\" style=\"box-sizing: content-box;\">内阁</span><span id=\"w_92\" style=\"box-sizing: content-box;\">会议</span><span id=\"w_93\" style=\"box-sizing: content-box;\">后</span><span id=\"w_94\" style=\"box-sizing: content-box;\">发布</span><span id=\"w_95\" style=\"box-sizing: content-box;\">了</span><span id=\"w_96\" style=\"box-sizing: content-box;\">这份</span><span id=\"w_97\" class=\"high-light\" style=\"box-sizing: content-box; color: #f57527;\">公告</span><span id=\"w_98\" style=\"box-sizing: content-box;\">。</span></p>\n<p class=\"sample-target\" style=\"box-sizing: content-box; margin: 0px; padding: 0px; color: #333333; line-height: 22px;\"><span id=\"w_99\" style=\"box-sizing: content-box;\">The&nbsp;</span><span id=\"w_100\" style=\"box-sizing: content-box;\">announcement&nbsp;</span><span id=\"w_101\" style=\"box-sizing: content-box;\">came&nbsp;</span><span id=\"w_102\" style=\"box-sizing: content-box;\">after&nbsp;</span><span id=\"w_103\" style=\"box-sizing: content-box;\">a&nbsp;</span><span id=\"w_104\" style=\"box-sizing: content-box;\">three-hour&nbsp;</span><span id=\"w_105\" style=\"box-sizing: content-box;\">Cabinet&nbsp;</span><span id=\"w_106\" style=\"box-sizing: content-box;\">meeting&nbsp;</span><span id=\"w_107\" style=\"box-sizing: content-box;\">in&nbsp;</span><span id=\"w_108\" style=\"box-sizing: content-box;\">Downing&nbsp;</span><span id=\"w_109\" class=\"high-light-bg\" style=\"box-sizing: content-box; background: #4395ff; color: #ffffff;\">Stre</span></p>\n</div>\n</li>\n</ol>\n</div>\n</div>\n</div>\n</section>', null, null, null, '2022-10-16 04:54:44', '2022-10-16 05:25:25', '1', '1', '0', '100', '1');
INSERT INTO `bulletins` VALUES ('2', '测试2', '<p><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;<span class=\"hljs-name\">template</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;<span class=\"hljs-name\">el-button</span> <span class=\"hljs-attr\">type</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"primary\"</span> @<span class=\"hljs-attr\">click</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"openFullScreen1\"</span> <span class=\"hljs-attr\">v-loading.fullscreen.lock</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"fullscreenLoading\"</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> 指令方式 </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;/<span class=\"hljs-name\">el-button</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;<span class=\"hljs-name\">el-button</span> <span class=\"hljs-attr\">type</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"primary\"</span> @<span class=\"hljs-attr\">click</span>=<span class=\"hljs-string\" style=\"color: #756bb1;\">\"openFullScreen2\"</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> 服务方式 </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;/<span class=\"hljs-name\">el-button</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;/<span class=\"hljs-name\">template</span>&gt;</span><span style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre; background-color: #fafafa;\"> </span><span class=\"hljs-tag\" style=\"color: #3182bd; font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\">&lt;<span class=\"hljs-name\">script</span>&gt;</span><span class=\"javascript\" style=\"font-family: Menlo, Monaco, Consolas, Courier, monospace; font-size: 12px; white-space: pre;\"> <span class=\"hljs-keyword\" style=\"color: #3182bd;\">export</span> <span class=\"hljs-keyword\" style=\"color: #3182bd;\">default</span> { data() { <span class=\"hljs-keyword\" style=\"color: #3182bd;\">return</span> { <span class=\"hljs-attr\">fullscreenLoading</span>: <span class=\"hljs-literal\" style=\"color: #31a354;\">false</span> } }, <span class=\"hljs-attr\">methods</span>: { openFullScreen1() {</span></p>', '2022-10-16 05:28:40', null, null, '2022-10-16 05:08:15', '2022-10-16 05:28:41', '1', '1', '0', '100', '1');

-- ----------------------------
-- Table structure for carousels
-- ----------------------------
DROP TABLE IF EXISTS `carousels`;
CREATE TABLE `carousels` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `type` int(11) NOT NULL,
  `desc` varchar(255) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of carousels
-- ----------------------------
INSERT INTO `carousels` VALUES ('1', '1', null, null, null, '2022-08-22 02:46:25', '2022-08-22 03:00:49');
INSERT INTO `carousels` VALUES ('2', '3', '啊啊啊啊', null, null, '2022-10-21 11:41:35', '2022-10-21 11:41:35');

-- ----------------------------
-- Table structure for carousels_components
-- ----------------------------
DROP TABLE IF EXISTS `carousels_components`;
CREATE TABLE `carousels_components` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `field` varchar(255) NOT NULL,
  `order` int(10) unsigned NOT NULL,
  `component_type` varchar(255) NOT NULL,
  `component_id` int(11) NOT NULL,
  `carousel_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `carousel_id_fk` (`carousel_id`),
  CONSTRAINT `carousel_id_fk` FOREIGN KEY (`carousel_id`) REFERENCES `carousels` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of carousels_components
-- ----------------------------
INSERT INTO `carousels_components` VALUES ('1', 'medias', '1', 'components_sections_carousels_items', '1', '1');
INSERT INTO `carousels_components` VALUES ('2', 'medias', '2', 'components_sections_carousels_items', '2', '1');
INSERT INTO `carousels_components` VALUES ('3', 'medias', '3', 'components_sections_carousels_items', '3', '1');
INSERT INTO `carousels_components` VALUES ('4', 'medias', '1', 'components_sections_carousels_items', '4', '2');

-- ----------------------------
-- Table structure for categories
-- ----------------------------
DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `parent` int(11) DEFAULT NULL,
  `type` int(11) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `sort` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of categories
-- ----------------------------
INSERT INTO `categories` VALUES ('28', '农牧业', null, '1', null, '1', null, null, '2022-10-18 12:05:34', '2022-10-18 12:39:11');
INSERT INTO `categories` VALUES ('29', '种类', '28', '1', null, '100', null, null, '2022-10-18 12:10:23', '2022-10-18 12:10:23');
INSERT INTO `categories` VALUES ('30', '投入品', '28', '1', null, '100', null, null, '2022-10-18 12:10:34', '2022-10-18 12:10:34');
INSERT INTO `categories` VALUES ('31', '水稻', '29', '1', null, '100', null, null, '2022-10-18 12:12:38', '2022-10-18 12:12:38');
INSERT INTO `categories` VALUES ('32', '薯类', '29', '1', null, '100', null, null, '2022-10-18 12:12:53', '2022-10-18 12:12:53');
INSERT INTO `categories` VALUES ('33', '油料', '29', '1', null, '100', null, null, '2022-10-18 12:14:28', '2022-10-18 12:14:28');
INSERT INTO `categories` VALUES ('34', '蔬菜', '29', '1', null, '100', null, null, '2022-10-18 12:29:07', '2022-10-18 12:29:07');
INSERT INTO `categories` VALUES ('35', '水果', '29', '1', null, '100', null, null, '2022-10-18 12:29:30', '2022-10-18 12:29:30');
INSERT INTO `categories` VALUES ('36', '茶叶', '29', '1', null, '100', null, null, '2022-10-18 12:30:37', '2022-10-18 12:30:37');
INSERT INTO `categories` VALUES ('37', '渔业', null, '1', null, '2', null, null, '2022-10-18 12:39:08', '2022-10-18 12:39:08');
INSERT INTO `categories` VALUES ('38', '林业', null, '1', null, '3', null, null, '2022-10-18 12:39:37', '2022-10-18 12:39:37');
INSERT INTO `categories` VALUES ('39', '加工营销', null, '1', null, '4', null, null, '2022-10-18 12:39:56', '2022-10-18 12:39:56');
INSERT INTO `categories` VALUES ('40', '其他', null, '1', null, '5', null, null, '2022-10-18 12:40:13', '2022-10-18 12:40:13');

-- ----------------------------
-- Table structure for chats
-- ----------------------------
DROP TABLE IF EXISTS `chats`;
CREATE TABLE `chats` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `customer` int(11) DEFAULT NULL,
  `professor` int(11) DEFAULT NULL,
  `content` longtext,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `type` int(11) DEFAULT NULL,
  `user` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of chats
-- ----------------------------
INSERT INTO `chats` VALUES ('1', '10', '2', '你好', null, null, '2022-11-03 04:20:02', '2022-11-05 04:20:02', '0', '9');
INSERT INTO `chats` VALUES ('2', '10', '2', '说点什么吧', null, null, '2022-11-03 06:40:15', '2022-11-05 04:40:15', '0', '2');
INSERT INTO `chats` VALUES ('3', '10', '2', '我也不知道说啥', null, null, '2022-11-04 04:44:55', '2022-11-05 04:44:55', '0', '9');
INSERT INTO `chats` VALUES ('4', '10', '2', '好吧', null, null, '2022-11-04 08:51:11', '2022-11-05 04:51:11', '0', '9');
INSERT INTO `chats` VALUES ('5', '10', '2', '这是什么情况啊', null, null, '2022-11-05 04:51:54', '2022-11-05 04:51:54', '0', '2');
INSERT INTO `chats` VALUES ('6', '10', '2', '天知道', null, null, '2022-11-05 04:52:00', '2022-11-05 04:52:00', '0', '9');
INSERT INTO `chats` VALUES ('7', '10', '2', '天天都下雨', null, null, '2022-11-05 04:52:06', '2022-11-05 04:52:06', '0', '9');
INSERT INTO `chats` VALUES ('8', '10', '2', '烦死人了', null, null, '2022-11-05 04:52:10', '2022-11-05 04:52:10', '0', '9');
INSERT INTO `chats` VALUES ('9', '10', '2', '也是哦', null, null, '2022-11-05 04:52:36', '2022-11-05 04:52:36', '0', '2');
INSERT INTO `chats` VALUES ('10', '10', '2', '不知道咋想的', null, null, '2022-11-05 04:52:42', '2022-11-05 04:52:42', '0', '2');
INSERT INTO `chats` VALUES ('11', '10', '2', '额', null, null, '2022-11-05 05:02:09', '2022-11-05 05:02:09', '0', '9');
INSERT INTO `chats` VALUES ('12', '10', '2', '。。。', null, null, '2022-11-05 05:02:40', '2022-11-05 05:02:40', '0', '9');
INSERT INTO `chats` VALUES ('13', '10', '2', 'http://microripples.cn:19999/public/agaid/customer/20221105/1vyrp8tder5_M2f1aac650c5eec64c5c9fe8351b07f89_05b4e299e3.jpg', null, null, '2022-11-05 05:11:26', '2022-11-05 05:11:26', '1', '9');
INSERT INTO `chats` VALUES ('14', '10', '2', 'http://microripples.cn:19999/public/agaid/customer/20221105/WF_We5jm_B_Ks7_Jfec2836c8b809a4080b395dedf2d06c8_3973d65819.jpg', null, null, '2022-11-05 05:11:34', '2022-11-05 05:11:34', '1', '2');
INSERT INTO `chats` VALUES ('15', '10', '2', 'http://microripples.cn:19999/public/agaid/customer/20221105/lm_PQ_7_K_Hm3y_Gl61cc4dd54f59a0ab1d92d658b2ecd6ce_e851963044.mp4', null, null, '2022-11-05 05:17:46', '2022-11-05 05:17:46', '2', '2');
INSERT INTO `chats` VALUES ('24', '10', '2', 'hehe', null, null, '2022-11-05 06:42:57', '2022-11-05 06:42:57', '0', '9');
INSERT INTO `chats` VALUES ('25', '10', '2', '加一下', null, null, '2022-11-05 06:58:50', '2022-11-05 06:58:50', '0', '9');
INSERT INTO `chats` VALUES ('26', '10', '2', 'http://microripples.cn:19999/public/agaid/customer/20221105/tmp_a1ac2e0e245806f389f062c8d504fb7ba3dd7ea87dc83d83_45f57fd170.jpg', null, null, '2022-11-05 07:01:37', '2022-11-05 07:01:37', '1', '9');

-- ----------------------------
-- Table structure for collects
-- ----------------------------
DROP TABLE IF EXISTS `collects`;
CREATE TABLE `collects` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `type` int(11) DEFAULT NULL,
  `target` int(11) DEFAULT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `user` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of collects
-- ----------------------------
INSERT INTO `collects` VALUES ('22', '3', '15', null, '9', null, null, '2022-11-02 10:59:21', '2022-11-02 10:59:21');
INSERT INTO `collects` VALUES ('25', '3', '15', null, '9', null, null, '2022-11-02 11:01:16', '2022-11-02 11:01:16');
INSERT INTO `collects` VALUES ('26', '3', '15', null, '9', null, null, '2022-11-02 11:03:03', '2022-11-02 11:03:03');
INSERT INTO `collects` VALUES ('27', '3', '15', null, '9', null, null, '2022-11-03 02:48:29', '2022-11-03 02:48:29');
INSERT INTO `collects` VALUES ('28', '3', '15', null, '9', null, null, '2022-11-03 02:54:55', '2022-11-03 02:54:55');
INSERT INTO `collects` VALUES ('29', '1', '15', null, '9', null, null, '2022-11-03 02:54:58', '2022-11-03 02:54:58');
INSERT INTO `collects` VALUES ('30', '3', '1', null, '9', null, null, '2022-11-03 03:13:55', '2022-11-03 03:13:55');
INSERT INTO `collects` VALUES ('32', '4', '2', null, '9', null, null, '2022-11-04 00:46:39', '2022-11-04 00:46:39');
INSERT INTO `collects` VALUES ('34', '4', '2', null, '9', null, null, '2022-11-04 00:48:29', '2022-11-04 00:48:29');
INSERT INTO `collects` VALUES ('35', '5', '2', null, '9', null, null, '2022-11-04 00:48:30', '2022-11-04 00:48:30');
INSERT INTO `collects` VALUES ('39', '2', '2', null, '9', null, null, '2022-11-04 03:52:57', '2022-11-04 03:52:57');
INSERT INTO `collects` VALUES ('40', '3', '1', null, '9', null, null, '2022-11-05 10:45:28', '2022-11-05 10:45:28');
INSERT INTO `collects` VALUES ('41', '4', '1', null, '9', null, null, '2022-11-05 10:56:06', '2022-11-05 10:56:06');

-- ----------------------------
-- Table structure for components_sections_carousels_items
-- ----------------------------
DROP TABLE IF EXISTS `components_sections_carousels_items`;
CREATE TABLE `components_sections_carousels_items` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `article` int(11) DEFAULT NULL,
  `sort` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of components_sections_carousels_items
-- ----------------------------
INSERT INTO `components_sections_carousels_items` VALUES ('1', '1', '', '10', '1');
INSERT INTO `components_sections_carousels_items` VALUES ('2', '福州市源脉', '', '9', '2');
INSERT INTO `components_sections_carousels_items` VALUES ('3', '测试', 'http://www.baidu.com', null, '3');
INSERT INTO `components_sections_carousels_items` VALUES ('4', '啊啊啊啊啊', '', null, '0');

-- ----------------------------
-- Table structure for components_shared_seos
-- ----------------------------
DROP TABLE IF EXISTS `components_shared_seos`;
CREATE TABLE `components_shared_seos` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `metaTitle` varchar(255) DEFAULT NULL,
  `metaDescription` longtext,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of components_shared_seos
-- ----------------------------
INSERT INTO `components_shared_seos` VALUES ('1', 'My personal Strapi blog', 'Discover my SEO friendly blog built with Strapi.');
INSERT INTO `components_shared_seos` VALUES ('2', 'Page', 'A blog made with Strapi');

-- ----------------------------
-- Table structure for configs
-- ----------------------------
DROP TABLE IF EXISTS `configs`;
CREATE TABLE `configs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `site_name` varchar(255) DEFAULT NULL,
  `site_address` varchar(255) DEFAULT NULL,
  `site_phone` varchar(255) DEFAULT NULL,
  `site_copyright` varchar(255) DEFAULT NULL,
  `published_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `search_keywords` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of configs
-- ----------------------------
INSERT INTO `configs` VALUES ('1', '福州城建设计研究院有限公司', '福建省福州市鼓楼区六一北路340号', '0591-87543724', 'Copyright © 2002-2022 福州城建设计研究院有限公司 All Rights Reserved <a href=\"https://beian.miit.gov.cn\" target=\"_blank\">闽ICP备05010353号-1</a>', '2022-08-22 06:09:07', null, null, '2022-08-22 06:09:07', '2022-08-22 06:36:37', '张教授:1|肥料:1|香蕉这个季节种可以吗？:1|水果树:1|毛老师|苹果梨子');

-- ----------------------------
-- Table structure for consults
-- ----------------------------
DROP TABLE IF EXISTS `consults`;
CREATE TABLE `consults` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `content` longtext,
  `parent` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `article` int(11) DEFAULT NULL,
  `customer` int(11) DEFAULT NULL,
  `reply_user` int(11) DEFAULT NULL,
  `reply_content` longtext,
  `reply_time` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `auth_content` longtext,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of consults
-- ----------------------------
INSERT INTO `consults` VALUES ('2', '这是什么品种', '0', '1', '15', '10', null, null, null, '1', '1', '2022-10-17 11:11:42', '2022-10-17 11:30:32', null);
INSERT INTO `consults` VALUES ('3', '这是什么品种', '2', '1', '15', '10', '1', '这是一种新品种', '2022-10-17 11:40:39', null, null, '2022-10-17 11:40:40', '2022-10-17 11:40:40', null);
INSERT INTO `consults` VALUES ('4', '这是什么品种', '2', '1', '15', '10', '1', '这个品种很好的', '2022-10-17 11:42:35', null, null, '2022-10-17 11:42:35', '2022-10-17 11:42:36', null);
INSERT INTO `consults` VALUES ('5', '这是什么品种', '2', '1', '15', '10', '1', '是的是的', '2022-10-17 11:44:58', null, null, '2022-10-17 11:44:58', '2022-10-17 11:44:58', null);
INSERT INTO `consults` VALUES ('6', '这是什么品种', '2', '1', '15', '10', '1', '不错不错', '2022-10-17 11:45:25', null, null, '2022-10-17 11:45:25', '2022-10-17 11:45:25', null);
INSERT INTO `consults` VALUES ('7', '这是什么品种', '2', '1', '15', '10', '1', '很好很好', '2022-10-17 11:46:17', null, null, '2022-10-17 11:46:18', '2022-10-17 11:46:18', null);
INSERT INTO `consults` VALUES ('8', '这是什么品种', '2', '1', '15', '10', '1', '很好很好11', '2022-10-17 11:46:22', null, null, '2022-10-17 11:46:23', '2022-10-17 11:46:23', null);
INSERT INTO `consults` VALUES ('9', '这是什么品种', '2', '1', '15', '10', '1', '很好很好112', '2022-10-17 11:46:24', null, null, '2022-10-17 11:46:25', '2022-10-17 11:46:25', null);
INSERT INTO `consults` VALUES ('10', '这是什么品种', '2', '1', '15', '10', '1', '很好很好112', '2022-10-17 11:46:25', null, null, '2022-10-17 11:46:25', '2022-10-17 11:46:25', null);
INSERT INTO `consults` VALUES ('11', '这是什么品种', '2', '1', '15', '10', '1', '很好很好112', '2022-10-17 11:46:25', null, null, '2022-10-17 11:46:26', '2022-10-17 11:46:26', null);
INSERT INTO `consults` VALUES ('12', '这是什么品种', '2', '1', '15', '10', '1', '很好很好112', '2022-10-17 11:46:26', null, null, '2022-10-17 11:46:26', '2022-10-17 11:46:26', null);
INSERT INTO `consults` VALUES ('13', '这是什么品种', '2', '1', '1', null, '1', '很好很好112', '2022-10-17 11:46:26', null, null, '2022-10-17 11:46:27', '2022-10-17 11:46:27', null);
INSERT INTO `consults` VALUES ('14', '这是什么品种', '2', '1', '1', null, '1', '很好很好112', '2022-10-17 11:46:27', null, null, '2022-10-17 11:46:27', '2022-10-17 11:46:27', null);
INSERT INTO `consults` VALUES ('15', '这是什么品种', '2', '1', '1', null, '1', '冲冲冲', '2022-10-17 11:49:28', null, null, '2022-10-17 11:49:28', '2022-10-17 11:49:28', null);
INSERT INTO `consults` VALUES ('16', '像咨询什么', '0', '1', null, null, null, null, null, '1', '1', '2022-10-18 10:15:31', '2022-10-18 10:23:34', 'ok');
INSERT INTO `consults` VALUES ('17', '这是个好问题', '0', '1', '15', '10', null, null, null, null, null, '2022-11-02 12:44:23', '2022-11-02 12:44:23', null);
INSERT INTO `consults` VALUES ('18', 'test', '0', '1', '15', '9', null, null, null, null, null, '2022-11-03 03:10:39', '2022-11-03 23:50:32', null);
INSERT INTO `consults` VALUES ('19', 'sssss', '0', '0', '1', '10', null, null, null, null, null, '2022-11-03 04:14:18', '2022-11-03 04:14:18', null);
INSERT INTO `consults` VALUES ('20', 'ssss', '0', '0', '15', '10', null, null, null, null, null, '2022-11-03 04:30:28', '2022-11-03 04:30:28', null);

-- ----------------------------
-- Table structure for core_store
-- ----------------------------
DROP TABLE IF EXISTS `core_store`;
CREATE TABLE `core_store` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(255) DEFAULT NULL,
  `value` longtext,
  `type` varchar(255) DEFAULT NULL,
  `environment` varchar(255) DEFAULT NULL,
  `tag` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of core_store
-- ----------------------------
INSERT INTO `core_store` VALUES ('1', 'model_def_strapi::core-store', '{\"uid\":\"strapi::core-store\",\"collectionName\":\"core_store\",\"info\":{\"name\":\"core_store\",\"description\":\"\"},\"options\":{\"timestamps\":false},\"pluginOptions\":{\"content-manager\":{\"visible\":false},\"content-type-builder\":{\"visible\":false}},\"attributes\":{\"key\":{\"type\":\"string\"},\"value\":{\"type\":\"text\"},\"type\":{\"type\":\"string\"},\"environment\":{\"type\":\"string\"},\"tag\":{\"type\":\"string\"}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('2', 'model_def_sections.carousels-item', '{\"uid\":\"sections.carousels-item\",\"collectionName\":\"components_sections_carousels_items\",\"info\":{\"name\":\"carousels-item\",\"icon\":\"list\",\"description\":\"\"},\"options\":{\"timestamps\":false},\"attributes\":{\"media\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\",\"files\",\"videos\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"title\":{\"type\":\"string\"},\"url\":{\"type\":\"string\"},\"article\":{\"model\":\"article\"},\"sort\":{\"type\":\"integer\",\"default\":0,\"required\":false}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('3', 'model_def_sections.hero', '{\"uid\":\"sections.hero\",\"collectionName\":\"components_decoration_heroes\",\"info\":{\"name\":\"Hero\",\"icon\":\"address-card\"},\"options\":{\"timestamps\":false},\"attributes\":{\"title\":{\"type\":\"string\",\"required\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('4', 'model_def_shared.seo', '{\"uid\":\"shared.seo\",\"collectionName\":\"components_shared_seos\",\"info\":{\"name\":\"Seo\",\"icon\":\"allergies\"},\"options\":{\"timestamps\":false},\"attributes\":{\"metaTitle\":{\"type\":\"string\",\"required\":true},\"metaDescription\":{\"type\":\"text\",\"required\":true},\"shareImage\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\"],\"plugin\":\"upload\",\"required\":false}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('5', 'model_def_application::activity-enter.activity-enter', '{\"uid\":\"application::activity-enter.activity-enter\",\"collectionName\":\"activity_enters\",\"kind\":\"collectionType\",\"info\":{\"name\":\"activity_enter\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"user\":{\"plugin\":\"users-permissions\",\"model\":\"user\"},\"status\":{\"type\":\"integer\"},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('6', 'model_def_application::activity.activity', '{\"uid\":\"application::activity.activity\",\"collectionName\":\"activities\",\"kind\":\"collectionType\",\"info\":{\"name\":\"activity\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"title\":{\"type\":\"string\",\"required\":true},\"description\":{\"type\":\"string\"},\"content\":{\"type\":\"richtext\"},\"thumb\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\",\"files\",\"videos\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"result\":{\"type\":\"richtext\"},\"status\":{\"type\":\"integer\",\"default\":0,\"required\":true},\"slug\":{\"type\":\"uid\"},\"author\":{\"plugin\":\"users-permissions\",\"model\":\"user\"},\"limit\":{\"type\":\"integer\"},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('7', 'model_def_application::article-collect.article-collect', '{\"uid\":\"application::article-collect.article-collect\",\"collectionName\":\"article_collects\",\"kind\":\"collectionType\",\"info\":{\"name\":\"article_collect\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"user\":{\"plugin\":\"users-permissions\",\"model\":\"user\"},\"article\":{\"model\":\"article\"},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('8', 'model_def_application::article-comment.article-comment', '{\"uid\":\"application::article-comment.article-comment\",\"collectionName\":\"comments\",\"kind\":\"collectionType\",\"info\":{\"name\":\"comment\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"article\":{\"model\":\"article\"},\"customer\":{\"model\":\"customer\"},\"content\":{\"type\":\"string\"},\"parent\":{\"type\":\"integer\"},\"status\":{\"type\":\"integer\"},\"reply_user\":{\"plugin\":\"users-permissions\",\"model\":\"user\"},\"reply_content\":{\"type\":\"text\"},\"reply_time\":{\"type\":\"datetime\"},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('9', 'model_def_application::article.article', '{\"uid\":\"application::article.article\",\"collectionName\":\"articles\",\"kind\":\"collectionType\",\"info\":{\"name\":\"article\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"populateCreatorFields\":true,\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"title\":{\"type\":\"string\",\"required\":false,\"pluginOptions\":{}},\"description\":{\"type\":\"text\",\"required\":true,\"pluginOptions\":{}},\"images\":{\"collection\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"type\":{\"pluginOptions\":{},\"type\":\"integer\",\"required\":true,\"default\":1},\"author\":{\"plugin\":\"users-permissions\",\"model\":\"user\"},\"view_count\":{\"type\":\"integer\",\"default\":0,\"required\":true},\"videos\":{\"collection\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"videos\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"state\":{\"type\":\"integer\",\"default\":0,\"required\":true},\"professor\":{\"model\":\"professor\"},\"up_count\":{\"type\":\"integer\",\"default\":0},\"is_delete\":{\"type\":\"boolean\",\"default\":false},\"auth_content\":{\"type\":\"text\"},\"collect_count\":{\"type\":\"integer\",\"default\":0},\"customer\":{\"model\":\"customer\"},\"reply_content\":{\"type\":\"text\"},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":false},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":false}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('10', 'model_def_application::carousel.carousel', '{\"uid\":\"application::carousel.carousel\",\"collectionName\":\"carousels\",\"kind\":\"collectionType\",\"info\":{\"name\":\"carousel\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"type\":{\"type\":\"integer\",\"default\":1,\"required\":true},\"desc\":{\"type\":\"string\"},\"medias\":{\"type\":\"dynamiczone\",\"components\":[\"sections.carousels-item\"]},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('11', 'model_def_application::category.category', '{\"uid\":\"application::category.category\",\"collectionName\":\"categories\",\"kind\":\"collectionType\",\"info\":{\"name\":\"category\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"name\":{\"type\":\"string\",\"required\":true,\"pluginOptions\":{}},\"parent\":{\"model\":\"category\"},\"type\":{\"type\":\"integer\",\"required\":true,\"default\":1,\"private\":true},\"slug\":{\"type\":\"string\"},\"sort\":{\"type\":\"integer\",\"default\":1},\"thumb\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('12', 'model_def_application::customer.customer', '{\"uid\":\"application::customer.customer\",\"collectionName\":\"customers\",\"kind\":\"collectionType\",\"info\":{\"name\":\"customer\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"openid\":{\"type\":\"string\"},\"nickname\":{\"type\":\"string\"},\"avatar\":{\"type\":\"string\"},\"name\":{\"type\":\"string\"},\"phone_number\":{\"type\":\"string\"},\"gender\":{\"type\":\"integer\",\"default\":0},\"province\":{\"type\":\"string\"},\"city\":{\"type\":\"string\"},\"country\":{\"type\":\"string\"},\"language\":{\"type\":\"string\"},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('13', 'model_def_application::global.global', '{\"uid\":\"application::global.global\",\"collectionName\":\"globals\",\"kind\":\"singleType\",\"info\":{\"name\":\"Global\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"]},\"attributes\":{\"favicon\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\",\"files\",\"videos\"],\"plugin\":\"upload\",\"required\":false},\"siteName\":{\"type\":\"string\",\"required\":true},\"defaultSeo\":{\"type\":\"component\",\"repeatable\":false,\"component\":\"shared.seo\",\"required\":true},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('14', 'model_def_application::home-slider.home-slider', '{\"uid\":\"application::home-slider.home-slider\",\"collectionName\":\"home_sliders\",\"kind\":\"collectionType\",\"info\":{\"name\":\"homeSlider\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"image\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\",\"files\",\"videos\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"enable\":{\"type\":\"boolean\"},\"text\":{\"type\":\"string\"},\"comment\":{\"type\":\"string\"},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('15', 'model_def_application::homepage.homepage', '{\"uid\":\"application::homepage.homepage\",\"collectionName\":\"homepages\",\"kind\":\"singleType\",\"info\":{\"name\":\"Homepage\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"]},\"attributes\":{\"seo\":{\"type\":\"component\",\"repeatable\":false,\"component\":\"shared.seo\"},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('16', 'model_def_application::school.school', '{\"uid\":\"application::school.school\",\"collectionName\":\"schools\",\"kind\":\"collectionType\",\"info\":{\"name\":\"school\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"name\":{\"type\":\"string\"},\"brief\":{\"type\":\"richtext\"},\"images\":{\"collection\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\",\"files\",\"videos\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"environment\":{\"type\":\"richtext\"},\"enable\":{\"type\":\"boolean\"},\"subjects\":{\"collection\":\"subject\",\"attribute\":\"subject\",\"column\":\"id\",\"isVirtual\":true},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('17', 'model_def_application::subject.subject', '{\"uid\":\"application::subject.subject\",\"collectionName\":\"subjects\",\"kind\":\"collectionType\",\"info\":{\"name\":\"subject\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"name\":{\"type\":\"string\"},\"brief\":{\"type\":\"richtext\"},\"enable\":{\"type\":\"boolean\"},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('18', 'model_def_application::sys-menu.sys-menu', '{\"uid\":\"application::sys-menu.sys-menu\",\"collectionName\":\"sys_menus\",\"kind\":\"collectionType\",\"info\":{\"name\":\"SysMenu\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"name\":{\"type\":\"string\"},\"url\":{\"type\":\"string\"},\"perms\":{\"type\":\"string\"},\"type\":{\"type\":\"integer\"},\"icon\":{\"type\":\"string\"},\"orderNum\":{\"type\":\"integer\"},\"editable\":{\"type\":\"integer\",\"required\":true,\"default\":1},\"parent\":{\"model\":\"sys-menu\"},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('19', 'model_def_application::sys-role.sys-role', '{\"uid\":\"application::sys-role.sys-role\",\"collectionName\":\"sys_roles\",\"kind\":\"collectionType\",\"info\":{\"name\":\"SysRole\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"roleName\":{\"type\":\"string\"},\"remark\":{\"type\":\"string\"},\"alias\":{\"type\":\"string\"},\"editable\":{\"type\":\"integer\",\"default\":1,\"required\":true},\"menus\":{\"collection\":\"sys-menu\",\"attribute\":\"sys-menu\",\"column\":\"id\",\"isVirtual\":true},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('20', 'model_def_application::writer.writer', '{\"uid\":\"application::writer.writer\",\"collectionName\":\"writers\",\"kind\":\"collectionType\",\"info\":{\"name\":\"Writer\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"]},\"attributes\":{\"name\":{\"type\":\"string\"},\"picture\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\"],\"plugin\":\"upload\",\"required\":false},\"email\":{\"type\":\"string\"},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('21', 'model_def_strapi::webhooks', '{\"uid\":\"strapi::webhooks\",\"collectionName\":\"strapi_webhooks\",\"info\":{\"name\":\"Strapi webhooks\",\"description\":\"\"},\"options\":{\"timestamps\":false},\"pluginOptions\":{\"content-manager\":{\"visible\":false},\"content-type-builder\":{\"visible\":false}},\"attributes\":{\"name\":{\"type\":\"string\"},\"url\":{\"type\":\"text\"},\"headers\":{\"type\":\"json\"},\"events\":{\"type\":\"json\"},\"enabled\":{\"type\":\"boolean\"}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('22', 'model_def_strapi::permission', '{\"uid\":\"strapi::permission\",\"collectionName\":\"strapi_permission\",\"kind\":\"collectionType\",\"info\":{\"name\":\"Permission\",\"description\":\"\"},\"options\":{\"timestamps\":[\"created_at\",\"updated_at\"]},\"pluginOptions\":{\"content-manager\":{\"visible\":false},\"content-type-builder\":{\"visible\":false}},\"attributes\":{\"action\":{\"type\":\"string\",\"minLength\":1,\"configurable\":false,\"required\":true},\"subject\":{\"type\":\"string\",\"minLength\":1,\"configurable\":false,\"required\":false},\"properties\":{\"type\":\"json\",\"configurable\":false,\"required\":false,\"default\":{}},\"conditions\":{\"type\":\"json\",\"configurable\":false,\"required\":false,\"default\":[]},\"role\":{\"configurable\":false,\"model\":\"role\",\"plugin\":\"admin\"}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('23', 'model_def_strapi::role', '{\"uid\":\"strapi::role\",\"collectionName\":\"strapi_role\",\"kind\":\"collectionType\",\"info\":{\"name\":\"Role\",\"description\":\"\"},\"options\":{\"timestamps\":[\"created_at\",\"updated_at\"]},\"pluginOptions\":{\"content-manager\":{\"visible\":false},\"content-type-builder\":{\"visible\":false}},\"attributes\":{\"name\":{\"type\":\"string\",\"minLength\":1,\"unique\":true,\"configurable\":false,\"required\":true},\"code\":{\"type\":\"string\",\"minLength\":1,\"unique\":true,\"configurable\":false,\"required\":true},\"description\":{\"type\":\"string\",\"configurable\":false},\"users\":{\"configurable\":false,\"collection\":\"user\",\"via\":\"roles\",\"plugin\":\"admin\",\"attribute\":\"user\",\"column\":\"id\",\"isVirtual\":true},\"permissions\":{\"configurable\":false,\"plugin\":\"admin\",\"collection\":\"permission\",\"via\":\"role\",\"isVirtual\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('24', 'model_def_strapi::user', '{\"uid\":\"strapi::user\",\"collectionName\":\"strapi_administrator\",\"kind\":\"collectionType\",\"info\":{\"name\":\"User\",\"description\":\"\"},\"options\":{\"timestamps\":false},\"pluginOptions\":{\"content-manager\":{\"visible\":false},\"content-type-builder\":{\"visible\":false}},\"attributes\":{\"firstname\":{\"type\":\"string\",\"unique\":false,\"minLength\":1,\"configurable\":false,\"required\":false},\"lastname\":{\"type\":\"string\",\"unique\":false,\"minLength\":1,\"configurable\":false,\"required\":false},\"username\":{\"type\":\"string\",\"unique\":false,\"configurable\":false,\"required\":false},\"email\":{\"type\":\"email\",\"minLength\":6,\"configurable\":false,\"required\":true,\"unique\":true,\"private\":true},\"password\":{\"type\":\"password\",\"minLength\":6,\"configurable\":false,\"required\":false,\"private\":true},\"resetPasswordToken\":{\"type\":\"string\",\"configurable\":false,\"private\":true},\"registrationToken\":{\"type\":\"string\",\"configurable\":false,\"private\":true},\"isActive\":{\"type\":\"boolean\",\"default\":false,\"configurable\":false,\"private\":true},\"roles\":{\"collection\":\"role\",\"collectionName\":\"strapi_users_roles\",\"via\":\"users\",\"dominant\":true,\"plugin\":\"admin\",\"configurable\":false,\"private\":true,\"attribute\":\"role\",\"column\":\"id\",\"isVirtual\":true},\"blocked\":{\"type\":\"boolean\",\"default\":false,\"configurable\":false,\"private\":true},\"preferedLanguage\":{\"type\":\"string\",\"configurable\":false,\"required\":false}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('25', 'model_def_plugins::i18n.locale', '{\"uid\":\"plugins::i18n.locale\",\"collectionName\":\"i18n_locales\",\"kind\":\"collectionType\",\"info\":{\"name\":\"locale\",\"description\":\"\"},\"options\":{\"timestamps\":[\"created_at\",\"updated_at\"]},\"pluginOptions\":{\"content-manager\":{\"visible\":false},\"content-type-builder\":{\"visible\":false}},\"attributes\":{\"name\":{\"type\":\"string\",\"min\":1,\"max\":50,\"configurable\":false},\"code\":{\"type\":\"string\",\"unique\":true,\"configurable\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('26', 'model_def_plugins::upload.file', '{\"uid\":\"plugins::upload.file\",\"collectionName\":\"upload_file\",\"kind\":\"collectionType\",\"info\":{\"name\":\"file\",\"description\":\"\"},\"options\":{\"timestamps\":[\"created_at\",\"updated_at\"]},\"pluginOptions\":{\"content-manager\":{\"visible\":false},\"content-type-builder\":{\"visible\":false}},\"attributes\":{\"name\":{\"type\":\"string\",\"configurable\":false,\"required\":true},\"alternativeText\":{\"type\":\"string\",\"configurable\":false},\"caption\":{\"type\":\"string\",\"configurable\":false},\"width\":{\"type\":\"integer\",\"configurable\":false},\"height\":{\"type\":\"integer\",\"configurable\":false},\"formats\":{\"type\":\"json\",\"configurable\":false},\"hash\":{\"type\":\"string\",\"configurable\":false,\"required\":true},\"ext\":{\"type\":\"string\",\"configurable\":false},\"mime\":{\"type\":\"string\",\"configurable\":false,\"required\":true},\"size\":{\"type\":\"decimal\",\"configurable\":false,\"required\":true},\"url\":{\"type\":\"string\",\"configurable\":false,\"required\":true},\"previewUrl\":{\"type\":\"string\",\"configurable\":false},\"provider\":{\"type\":\"string\",\"configurable\":false,\"required\":true},\"provider_metadata\":{\"type\":\"json\",\"configurable\":false},\"related\":{\"collection\":\"*\",\"filter\":\"field\",\"configurable\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('27', 'model_def_plugins::users-permissions.permission', '{\"uid\":\"plugins::users-permissions.permission\",\"collectionName\":\"users-permissions_permission\",\"kind\":\"collectionType\",\"info\":{\"name\":\"permission\",\"description\":\"\"},\"options\":{\"timestamps\":false},\"pluginOptions\":{\"content-manager\":{\"visible\":false}},\"attributes\":{\"type\":{\"type\":\"string\",\"required\":true,\"configurable\":false},\"controller\":{\"type\":\"string\",\"required\":true,\"configurable\":false},\"action\":{\"type\":\"string\",\"required\":true,\"configurable\":false},\"enabled\":{\"type\":\"boolean\",\"required\":true,\"configurable\":false},\"policy\":{\"type\":\"string\",\"configurable\":false},\"role\":{\"model\":\"role\",\"via\":\"permissions\",\"plugin\":\"users-permissions\",\"configurable\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('28', 'model_def_plugins::users-permissions.role', '{\"uid\":\"plugins::users-permissions.role\",\"collectionName\":\"users-permissions_role\",\"kind\":\"collectionType\",\"info\":{\"name\":\"role\",\"description\":\"\"},\"options\":{\"timestamps\":false},\"pluginOptions\":{\"content-manager\":{\"visible\":false}},\"attributes\":{\"name\":{\"type\":\"string\",\"minLength\":3,\"required\":true,\"configurable\":false},\"description\":{\"type\":\"string\",\"configurable\":false},\"type\":{\"type\":\"string\",\"unique\":true,\"configurable\":false},\"permissions\":{\"collection\":\"permission\",\"via\":\"role\",\"plugin\":\"users-permissions\",\"configurable\":false,\"isVirtual\":true},\"users\":{\"collection\":\"user\",\"via\":\"role\",\"configurable\":false,\"plugin\":\"users-permissions\",\"isVirtual\":true},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('29', 'model_def_plugins::users-permissions.user', '{\"uid\":\"plugins::users-permissions.user\",\"collectionName\":\"users-permissions_user\",\"kind\":\"collectionType\",\"info\":{\"name\":\"user\",\"description\":\"\"},\"options\":{\"draftAndPublish\":false,\"timestamps\":[\"created_at\",\"updated_at\"]},\"attributes\":{\"username\":{\"type\":\"string\",\"minLength\":3,\"unique\":true,\"configurable\":false,\"required\":true},\"email\":{\"type\":\"email\",\"minLength\":6,\"configurable\":false,\"required\":true},\"provider\":{\"type\":\"string\",\"configurable\":false},\"password\":{\"type\":\"password\",\"minLength\":6,\"configurable\":false,\"private\":true},\"resetPasswordToken\":{\"type\":\"string\",\"configurable\":false,\"private\":true},\"confirmationToken\":{\"type\":\"string\",\"configurable\":false,\"private\":true},\"confirmed\":{\"type\":\"boolean\",\"default\":false,\"configurable\":false},\"blocked\":{\"type\":\"boolean\",\"default\":false,\"configurable\":false},\"role\":{\"model\":\"role\",\"via\":\"users\",\"plugin\":\"users-permissions\",\"configurable\":false},\"editable\":{\"type\":\"integer\",\"required\":true,\"default\":1},\"menuRole\":{\"model\":\"sys-role\"},\"supper\":{\"type\":\"integer\",\"default\":0,\"required\":true,\"private\":true},\"customer\":{\"model\":\"customer\"},\"professor\":{\"model\":\"professor\"},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('30', 'plugin_documentation_config', '{\"restrictedAccess\":false}', 'object', '', '');
INSERT INTO `core_store` VALUES ('31', 'plugin_users-permissions_grant', '{\"email\":{\"enabled\":true,\"icon\":\"envelope\"},\"discord\":{\"enabled\":false,\"icon\":\"discord\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/discord/callback\",\"scope\":[\"identify\",\"email\"]},\"facebook\":{\"enabled\":false,\"icon\":\"facebook-square\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/facebook/callback\",\"scope\":[\"email\"]},\"google\":{\"enabled\":false,\"icon\":\"google\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/google/callback\",\"scope\":[\"email\"]},\"github\":{\"enabled\":false,\"icon\":\"github\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/github/callback\",\"scope\":[\"user\",\"user:email\"]},\"microsoft\":{\"enabled\":false,\"icon\":\"windows\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/microsoft/callback\",\"scope\":[\"user.read\"]},\"twitter\":{\"enabled\":false,\"icon\":\"twitter\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/twitter/callback\"},\"instagram\":{\"enabled\":false,\"icon\":\"instagram\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/instagram/callback\",\"scope\":[\"user_profile\"]},\"vk\":{\"enabled\":false,\"icon\":\"vk\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/vk/callback\",\"scope\":[\"email\"]},\"twitch\":{\"enabled\":false,\"icon\":\"twitch\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/twitch/callback\",\"scope\":[\"user:read:email\"]},\"linkedin\":{\"enabled\":false,\"icon\":\"linkedin\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/linkedin/callback\",\"scope\":[\"r_liteprofile\",\"r_emailaddress\"]},\"cognito\":{\"enabled\":false,\"icon\":\"aws\",\"key\":\"\",\"secret\":\"\",\"subdomain\":\"my.subdomain.com\",\"callback\":\"/auth/cognito/callback\",\"scope\":[\"email\",\"openid\",\"profile\"]},\"reddit\":{\"enabled\":false,\"icon\":\"reddit\",\"key\":\"\",\"secret\":\"\",\"state\":true,\"callback\":\"/auth/reddit/callback\",\"scope\":[\"identity\"]},\"auth0\":{\"enabled\":false,\"icon\":\"\",\"key\":\"\",\"secret\":\"\",\"subdomain\":\"my-tenant.eu\",\"callback\":\"/auth/auth0/callback\",\"scope\":[\"openid\",\"email\",\"profile\"]},\"cas\":{\"enabled\":false,\"icon\":\"book\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/cas/callback\",\"scope\":[\"openid email\"],\"subdomain\":\"my.subdomain.com/cas\"}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('32', 'plugin_upload_settings', '{\"sizeOptimization\":true,\"responsiveDimensions\":true}', 'object', 'development', '');
INSERT INTO `core_store` VALUES ('33', 'plugin_content_manager_configuration_components::sections.carousels-item', '{\"uid\":\"sections.carousels-item\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"title\",\"defaultSortBy\":\"title\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":false,\"sortable\":false}},\"media\":{\"edit\":{\"label\":\"Media\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Media\",\"searchable\":false,\"sortable\":false}},\"title\":{\"edit\":{\"label\":\"Title\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Title\",\"searchable\":true,\"sortable\":true}},\"url\":{\"edit\":{\"label\":\"Url\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Url\",\"searchable\":true,\"sortable\":true}},\"article\":{\"edit\":{\"label\":\"Article\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"title\"},\"list\":{\"label\":\"Article\",\"searchable\":true,\"sortable\":true}},\"sort\":{\"edit\":{\"label\":\"Sort\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Sort\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"media\",\"title\",\"url\"],\"edit\":[[{\"name\":\"media\",\"size\":6},{\"name\":\"title\",\"size\":6}],[{\"name\":\"url\",\"size\":6},{\"name\":\"article\",\"size\":6}],[{\"name\":\"sort\",\"size\":4}]],\"editRelations\":[]},\"isComponent\":true}', 'object', '', '');
INSERT INTO `core_store` VALUES ('34', 'plugin_content_manager_configuration_components::shared.seo', '{\"uid\":\"shared.seo\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"metaTitle\",\"defaultSortBy\":\"metaTitle\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":false,\"sortable\":false}},\"metaTitle\":{\"edit\":{\"label\":\"MetaTitle\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"MetaTitle\",\"searchable\":true,\"sortable\":true}},\"metaDescription\":{\"edit\":{\"label\":\"MetaDescription\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"MetaDescription\",\"searchable\":true,\"sortable\":true}},\"shareImage\":{\"edit\":{\"label\":\"ShareImage\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"ShareImage\",\"searchable\":false,\"sortable\":false}}},\"layouts\":{\"list\":[\"id\",\"metaTitle\",\"metaDescription\",\"shareImage\"],\"edit\":[[{\"name\":\"metaTitle\",\"size\":6},{\"name\":\"metaDescription\",\"size\":6}],[{\"name\":\"shareImage\",\"size\":6}]],\"editRelations\":[]},\"isComponent\":true}', 'object', '', '');
INSERT INTO `core_store` VALUES ('36', 'plugin_i18n_default_locale', '\"en\"', 'string', '', '');
INSERT INTO `core_store` VALUES ('37', 'plugin_users-permissions_email', '{\"reset_password\":{\"display\":\"Email.template.reset_password\",\"icon\":\"sync\",\"options\":{\"from\":{\"name\":\"Administration Panel\",\"email\":\"no-reply@strapi.io\"},\"response_email\":\"\",\"object\":\"Reset password\",\"message\":\"<p>We heard that you lost your password. Sorry about that!</p>\\n\\n<p>But don’t worry! You can use the following link to reset your password:</p>\\n<p><%= URL %>?code=<%= TOKEN %></p>\\n\\n<p>Thanks.</p>\"}},\"email_confirmation\":{\"display\":\"Email.template.email_confirmation\",\"icon\":\"check-square\",\"options\":{\"from\":{\"name\":\"Administration Panel\",\"email\":\"no-reply@strapi.io\"},\"response_email\":\"\",\"object\":\"Account confirmation\",\"message\":\"<p>Thank you for registering!</p>\\n\\n<p>You have to confirm your email address. Please click on the link below.</p>\\n\\n<p><%= URL %>?confirmation=<%= CODE %></p>\\n\\n<p>Thanks.</p>\"}}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('43', 'plugin_content_manager_configuration_content_types::application::carousel.carousel', '{\"uid\":\"application::carousel.carousel\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"desc\",\"defaultSortBy\":\"desc\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"desc\":{\"edit\":{\"label\":\"Desc\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Desc\",\"searchable\":true,\"sortable\":true}},\"medias\":{\"edit\":{\"label\":\"Medias\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Medias\",\"searchable\":false,\"sortable\":false}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"type\",\"desc\"],\"edit\":[[{\"name\":\"type\",\"size\":4},{\"name\":\"desc\",\"size\":6}],[{\"name\":\"medias\",\"size\":12}]],\"editRelations\":[]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('44', 'plugin_content_manager_configuration_content_types::application::article.article', '{\"uid\":\"application::article.article\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"title\",\"defaultSortBy\":\"title\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"title\":{\"edit\":{\"label\":\"Title\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Title\",\"searchable\":true,\"sortable\":true}},\"description\":{\"edit\":{\"label\":\"Description\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Description\",\"searchable\":true,\"sortable\":true}},\"images\":{\"edit\":{\"label\":\"Images\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Images\",\"searchable\":false,\"sortable\":false}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"author\":{\"edit\":{\"label\":\"Author\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"username\"},\"list\":{\"label\":\"Author\",\"searchable\":true,\"sortable\":true}},\"view_count\":{\"edit\":{\"label\":\"View_count\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"View_count\",\"searchable\":true,\"sortable\":true}},\"videos\":{\"edit\":{\"label\":\"Videos\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Videos\",\"searchable\":false,\"sortable\":false}},\"state\":{\"edit\":{\"label\":\"State\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"State\",\"searchable\":true,\"sortable\":true}},\"professor\":{\"edit\":{\"label\":\"Professor\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"name\"},\"list\":{\"label\":\"Professor\",\"searchable\":true,\"sortable\":true}},\"up_count\":{\"edit\":{\"label\":\"Up_count\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Up_count\",\"searchable\":true,\"sortable\":true}},\"is_delete\":{\"edit\":{\"label\":\"Is_delete\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Is_delete\",\"searchable\":true,\"sortable\":true}},\"auth_content\":{\"edit\":{\"label\":\"Auth_content\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Auth_content\",\"searchable\":true,\"sortable\":true}},\"collect_count\":{\"edit\":{\"label\":\"Collect_count\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Collect_count\",\"searchable\":true,\"sortable\":true}},\"customer\":{\"edit\":{\"label\":\"Customer\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"openid\"},\"list\":{\"label\":\"Customer\",\"searchable\":true,\"sortable\":true}},\"reply_content\":{\"edit\":{\"label\":\"Reply_content\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Reply_content\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"title\",\"description\",\"images\"],\"edit\":[[{\"name\":\"title\",\"size\":6},{\"name\":\"description\",\"size\":6}],[{\"name\":\"type\",\"size\":4}],[{\"name\":\"state\",\"size\":4}],[{\"name\":\"images\",\"size\":6},{\"name\":\"view_count\",\"size\":4}],[{\"name\":\"videos\",\"size\":6},{\"name\":\"up_count\",\"size\":4}],[{\"name\":\"is_delete\",\"size\":4},{\"name\":\"auth_content\",\"size\":6}],[{\"name\":\"collect_count\",\"size\":4},{\"name\":\"reply_content\",\"size\":6}]],\"editRelations\":[\"author\",\"professor\",\"customer\"]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('45', 'plugin_content_manager_configuration_content_types::application::category.category', '{\"uid\":\"application::category.category\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"name\",\"defaultSortBy\":\"name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"parent\":{\"edit\":{\"label\":\"Parent\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"name\"},\"list\":{\"label\":\"Parent\",\"searchable\":true,\"sortable\":true}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"slug\":{\"edit\":{\"label\":\"Slug\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Slug\",\"searchable\":true,\"sortable\":true}},\"sort\":{\"edit\":{\"label\":\"Sort\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Sort\",\"searchable\":true,\"sortable\":true}},\"thumb\":{\"edit\":{\"label\":\"Thumb\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Thumb\",\"searchable\":false,\"sortable\":false}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"name\",\"parent\",\"type\"],\"edit\":[[{\"name\":\"name\",\"size\":6},{\"name\":\"type\",\"size\":4}],[{\"name\":\"slug\",\"size\":6},{\"name\":\"sort\",\"size\":4}],[{\"name\":\"thumb\",\"size\":6}]],\"editRelations\":[\"parent\"]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('49', 'plugin_content_manager_configuration_content_types::application::sys-menu.sys-menu', '{\"uid\":\"application::sys-menu.sys-menu\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"name\",\"defaultSortBy\":\"name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"url\":{\"edit\":{\"label\":\"Url\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Url\",\"searchable\":true,\"sortable\":true}},\"perms\":{\"edit\":{\"label\":\"Perms\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Perms\",\"searchable\":true,\"sortable\":true}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"icon\":{\"edit\":{\"label\":\"Icon\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Icon\",\"searchable\":true,\"sortable\":true}},\"orderNum\":{\"edit\":{\"label\":\"OrderNum\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"OrderNum\",\"searchable\":true,\"sortable\":true}},\"editable\":{\"edit\":{\"label\":\"Editable\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Editable\",\"searchable\":true,\"sortable\":true}},\"parent\":{\"edit\":{\"label\":\"Parent\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"name\"},\"list\":{\"label\":\"Parent\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"name\",\"url\",\"perms\"],\"editRelations\":[\"parent\"],\"edit\":[[{\"name\":\"name\",\"size\":6},{\"name\":\"url\",\"size\":6}],[{\"name\":\"perms\",\"size\":6},{\"name\":\"type\",\"size\":4}],[{\"name\":\"icon\",\"size\":6},{\"name\":\"orderNum\",\"size\":4}],[{\"name\":\"editable\",\"size\":4}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('52', 'plugin_content_manager_configuration_content_types::application::sys-role.sys-role', '{\"uid\":\"application::sys-role.sys-role\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"roleName\",\"defaultSortBy\":\"roleName\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"roleName\":{\"edit\":{\"label\":\"RoleName\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"RoleName\",\"searchable\":true,\"sortable\":true}},\"remark\":{\"edit\":{\"label\":\"Remark\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Remark\",\"searchable\":true,\"sortable\":true}},\"alias\":{\"edit\":{\"label\":\"Alias\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Alias\",\"searchable\":true,\"sortable\":true}},\"editable\":{\"edit\":{\"label\":\"Editable\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Editable\",\"searchable\":true,\"sortable\":true}},\"menus\":{\"edit\":{\"label\":\"Menus\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"name\"},\"list\":{\"label\":\"Menus\",\"searchable\":false,\"sortable\":false}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"roleName\",\"remark\",\"alias\"],\"editRelations\":[\"menus\"],\"edit\":[[{\"name\":\"roleName\",\"size\":6},{\"name\":\"remark\",\"size\":6}],[{\"name\":\"alias\",\"size\":6},{\"name\":\"editable\",\"size\":4}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('53', 'plugin_content_manager_configuration_content_types::application::writer.writer', '{\"uid\":\"application::writer.writer\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"name\",\"defaultSortBy\":\"name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"picture\":{\"edit\":{\"label\":\"Picture\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Picture\",\"searchable\":false,\"sortable\":false}},\"email\":{\"edit\":{\"label\":\"Email\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Email\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"name\",\"picture\",\"email\"],\"editRelations\":[],\"edit\":[[{\"name\":\"name\",\"size\":6},{\"name\":\"picture\",\"size\":6}],[{\"name\":\"email\",\"size\":6}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('54', 'plugin_content_manager_configuration_content_types::strapi::permission', '{\"uid\":\"strapi::permission\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"action\",\"defaultSortBy\":\"action\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"action\":{\"edit\":{\"label\":\"Action\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Action\",\"searchable\":true,\"sortable\":true}},\"subject\":{\"edit\":{\"label\":\"Subject\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Subject\",\"searchable\":true,\"sortable\":true}},\"properties\":{\"edit\":{\"label\":\"Properties\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Properties\",\"searchable\":false,\"sortable\":false}},\"conditions\":{\"edit\":{\"label\":\"Conditions\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Conditions\",\"searchable\":false,\"sortable\":false}},\"role\":{\"edit\":{\"label\":\"Role\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"name\"},\"list\":{\"label\":\"Role\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"action\",\"subject\",\"role\"],\"editRelations\":[\"role\"],\"edit\":[[{\"name\":\"action\",\"size\":6},{\"name\":\"subject\",\"size\":6}],[{\"name\":\"properties\",\"size\":12}],[{\"name\":\"conditions\",\"size\":12}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('55', 'plugin_content_manager_configuration_content_types::strapi::role', '{\"uid\":\"strapi::role\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"name\",\"defaultSortBy\":\"name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"code\":{\"edit\":{\"label\":\"Code\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Code\",\"searchable\":true,\"sortable\":true}},\"description\":{\"edit\":{\"label\":\"Description\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Description\",\"searchable\":true,\"sortable\":true}},\"users\":{\"edit\":{\"label\":\"Users\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"firstname\"},\"list\":{\"label\":\"Users\",\"searchable\":false,\"sortable\":false}},\"permissions\":{\"edit\":{\"label\":\"Permissions\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"action\"},\"list\":{\"label\":\"Permissions\",\"searchable\":false,\"sortable\":false}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"name\",\"code\",\"description\"],\"editRelations\":[\"users\",\"permissions\"],\"edit\":[[{\"name\":\"name\",\"size\":6},{\"name\":\"code\",\"size\":6}],[{\"name\":\"description\",\"size\":6}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('56', 'plugin_content_manager_configuration_content_types::strapi::user', '{\"uid\":\"strapi::user\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"firstname\",\"defaultSortBy\":\"firstname\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"firstname\":{\"edit\":{\"label\":\"Firstname\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Firstname\",\"searchable\":true,\"sortable\":true}},\"lastname\":{\"edit\":{\"label\":\"Lastname\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Lastname\",\"searchable\":true,\"sortable\":true}},\"username\":{\"edit\":{\"label\":\"Username\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Username\",\"searchable\":true,\"sortable\":true}},\"email\":{\"edit\":{\"label\":\"Email\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Email\",\"searchable\":true,\"sortable\":true}},\"password\":{\"edit\":{\"label\":\"Password\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Password\",\"searchable\":true,\"sortable\":true}},\"resetPasswordToken\":{\"edit\":{\"label\":\"ResetPasswordToken\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"ResetPasswordToken\",\"searchable\":true,\"sortable\":true}},\"registrationToken\":{\"edit\":{\"label\":\"RegistrationToken\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"RegistrationToken\",\"searchable\":true,\"sortable\":true}},\"isActive\":{\"edit\":{\"label\":\"IsActive\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"IsActive\",\"searchable\":true,\"sortable\":true}},\"roles\":{\"edit\":{\"label\":\"Roles\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"name\"},\"list\":{\"label\":\"Roles\",\"searchable\":false,\"sortable\":false}},\"blocked\":{\"edit\":{\"label\":\"Blocked\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Blocked\",\"searchable\":true,\"sortable\":true}},\"preferedLanguage\":{\"edit\":{\"label\":\"PreferedLanguage\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"PreferedLanguage\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"firstname\",\"lastname\",\"username\"],\"editRelations\":[\"roles\"],\"edit\":[[{\"name\":\"firstname\",\"size\":6},{\"name\":\"lastname\",\"size\":6}],[{\"name\":\"username\",\"size\":6},{\"name\":\"email\",\"size\":6}],[{\"name\":\"password\",\"size\":6},{\"name\":\"resetPasswordToken\",\"size\":6}],[{\"name\":\"registrationToken\",\"size\":6},{\"name\":\"isActive\",\"size\":4}],[{\"name\":\"blocked\",\"size\":4},{\"name\":\"preferedLanguage\",\"size\":6}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('57', 'plugin_content_manager_configuration_content_types::plugins::i18n.locale', '{\"uid\":\"plugins::i18n.locale\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"name\",\"defaultSortBy\":\"name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"code\":{\"edit\":{\"label\":\"Code\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Code\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"name\",\"code\",\"created_at\"],\"editRelations\":[],\"edit\":[[{\"name\":\"name\",\"size\":6},{\"name\":\"code\",\"size\":6}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('58', 'plugin_content_manager_configuration_content_types::plugins::upload.file', '{\"uid\":\"plugins::upload.file\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"name\",\"defaultSortBy\":\"name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"alternativeText\":{\"edit\":{\"label\":\"AlternativeText\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"AlternativeText\",\"searchable\":true,\"sortable\":true}},\"caption\":{\"edit\":{\"label\":\"Caption\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Caption\",\"searchable\":true,\"sortable\":true}},\"width\":{\"edit\":{\"label\":\"Width\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Width\",\"searchable\":true,\"sortable\":true}},\"height\":{\"edit\":{\"label\":\"Height\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Height\",\"searchable\":true,\"sortable\":true}},\"formats\":{\"edit\":{\"label\":\"Formats\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Formats\",\"searchable\":false,\"sortable\":false}},\"hash\":{\"edit\":{\"label\":\"Hash\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Hash\",\"searchable\":true,\"sortable\":true}},\"ext\":{\"edit\":{\"label\":\"Ext\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Ext\",\"searchable\":true,\"sortable\":true}},\"mime\":{\"edit\":{\"label\":\"Mime\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Mime\",\"searchable\":true,\"sortable\":true}},\"size\":{\"edit\":{\"label\":\"Size\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Size\",\"searchable\":true,\"sortable\":true}},\"url\":{\"edit\":{\"label\":\"Url\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Url\",\"searchable\":true,\"sortable\":true}},\"previewUrl\":{\"edit\":{\"label\":\"PreviewUrl\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"PreviewUrl\",\"searchable\":true,\"sortable\":true}},\"provider\":{\"edit\":{\"label\":\"Provider\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Provider\",\"searchable\":true,\"sortable\":true}},\"provider_metadata\":{\"edit\":{\"label\":\"Provider_metadata\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Provider_metadata\",\"searchable\":false,\"sortable\":false}},\"related\":{\"edit\":{\"label\":\"Related\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Related\",\"searchable\":false,\"sortable\":false}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"name\",\"alternativeText\",\"caption\"],\"editRelations\":[\"related\"],\"edit\":[[{\"name\":\"name\",\"size\":6},{\"name\":\"alternativeText\",\"size\":6}],[{\"name\":\"caption\",\"size\":6},{\"name\":\"width\",\"size\":4}],[{\"name\":\"height\",\"size\":4}],[{\"name\":\"formats\",\"size\":12}],[{\"name\":\"hash\",\"size\":6},{\"name\":\"ext\",\"size\":6}],[{\"name\":\"mime\",\"size\":6},{\"name\":\"size\",\"size\":4}],[{\"name\":\"url\",\"size\":6},{\"name\":\"previewUrl\",\"size\":6}],[{\"name\":\"provider\",\"size\":6}],[{\"name\":\"provider_metadata\",\"size\":12}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('59', 'plugin_content_manager_configuration_content_types::plugins::users-permissions.permission', '{\"uid\":\"plugins::users-permissions.permission\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"type\",\"defaultSortBy\":\"type\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"controller\":{\"edit\":{\"label\":\"Controller\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Controller\",\"searchable\":true,\"sortable\":true}},\"action\":{\"edit\":{\"label\":\"Action\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Action\",\"searchable\":true,\"sortable\":true}},\"enabled\":{\"edit\":{\"label\":\"Enabled\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Enabled\",\"searchable\":true,\"sortable\":true}},\"policy\":{\"edit\":{\"label\":\"Policy\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Policy\",\"searchable\":true,\"sortable\":true}},\"role\":{\"edit\":{\"label\":\"Role\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"name\"},\"list\":{\"label\":\"Role\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"type\",\"controller\",\"action\"],\"editRelations\":[\"role\"],\"edit\":[[{\"name\":\"type\",\"size\":6},{\"name\":\"controller\",\"size\":6}],[{\"name\":\"action\",\"size\":6},{\"name\":\"enabled\",\"size\":4}],[{\"name\":\"policy\",\"size\":6}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('60', 'plugin_content_manager_configuration_content_types::plugins::users-permissions.role', '{\"uid\":\"plugins::users-permissions.role\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"name\",\"defaultSortBy\":\"name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"description\":{\"edit\":{\"label\":\"Description\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Description\",\"searchable\":true,\"sortable\":true}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"permissions\":{\"edit\":{\"label\":\"Permissions\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"type\"},\"list\":{\"label\":\"Permissions\",\"searchable\":false,\"sortable\":false}},\"users\":{\"edit\":{\"label\":\"Users\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"username\"},\"list\":{\"label\":\"Users\",\"searchable\":false,\"sortable\":false}}},\"layouts\":{\"list\":[\"id\",\"name\",\"description\",\"type\"],\"editRelations\":[\"permissions\",\"users\"],\"edit\":[[{\"name\":\"name\",\"size\":6},{\"name\":\"description\",\"size\":6}],[{\"name\":\"type\",\"size\":6}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('61', 'plugin_content_manager_configuration_content_types::plugins::users-permissions.user', '{\"uid\":\"plugins::users-permissions.user\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"username\",\"defaultSortBy\":\"username\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"username\":{\"edit\":{\"label\":\"Username\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Username\",\"searchable\":true,\"sortable\":true}},\"email\":{\"edit\":{\"label\":\"Email\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Email\",\"searchable\":true,\"sortable\":true}},\"provider\":{\"edit\":{\"label\":\"Provider\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Provider\",\"searchable\":true,\"sortable\":true}},\"password\":{\"edit\":{\"label\":\"Password\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Password\",\"searchable\":true,\"sortable\":true}},\"resetPasswordToken\":{\"edit\":{\"label\":\"ResetPasswordToken\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"ResetPasswordToken\",\"searchable\":true,\"sortable\":true}},\"confirmationToken\":{\"edit\":{\"label\":\"ConfirmationToken\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"ConfirmationToken\",\"searchable\":true,\"sortable\":true}},\"confirmed\":{\"edit\":{\"label\":\"Confirmed\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Confirmed\",\"searchable\":true,\"sortable\":true}},\"blocked\":{\"edit\":{\"label\":\"Blocked\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Blocked\",\"searchable\":true,\"sortable\":true}},\"role\":{\"edit\":{\"label\":\"Role\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"name\"},\"list\":{\"label\":\"Role\",\"searchable\":true,\"sortable\":true}},\"editable\":{\"edit\":{\"label\":\"Editable\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Editable\",\"searchable\":true,\"sortable\":true}},\"menuRole\":{\"edit\":{\"label\":\"MenuRole\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"roleName\"},\"list\":{\"label\":\"MenuRole\",\"searchable\":true,\"sortable\":true}},\"supper\":{\"edit\":{\"label\":\"Supper\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Supper\",\"searchable\":true,\"sortable\":true}},\"customer\":{\"edit\":{\"label\":\"Customer\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"openid\"},\"list\":{\"label\":\"Customer\",\"searchable\":true,\"sortable\":true}},\"professor\":{\"edit\":{\"label\":\"Professor\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"name\"},\"list\":{\"label\":\"Professor\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"username\",\"email\",\"confirmed\"],\"edit\":[[{\"name\":\"username\",\"size\":6},{\"name\":\"email\",\"size\":6}],[{\"name\":\"password\",\"size\":6},{\"name\":\"confirmed\",\"size\":4}],[{\"name\":\"blocked\",\"size\":4},{\"name\":\"editable\",\"size\":4},{\"name\":\"supper\",\"size\":4}]],\"editRelations\":[\"role\",\"menuRole\",\"customer\",\"professor\"]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('62', 'plugin_users-permissions_advanced', '{\"unique_email\":true,\"allow_register\":true,\"email_confirmation\":false,\"email_reset_password\":null,\"email_confirmation_redirection\":null,\"default_role\":\"authenticated\"}', 'object', '', '');
INSERT INTO `core_store` VALUES ('63', 'type_setup_initHasRun', 'true', 'boolean', 'development', '');
INSERT INTO `core_store` VALUES ('64', 'core_admin_auth', '{\"providers\":{\"autoRegister\":false,\"defaultRole\":null}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('65', 'model_def_application::about.about', '{\"uid\":\"application::about.about\",\"collectionName\":\"abouts\",\"kind\":\"singleType\",\"info\":{\"name\":\"about\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"company\":{\"type\":\"richtext\"},\"organization\":{\"type\":\"richtext\"},\"qualification\":{\"type\":\"component\",\"repeatable\":true,\"component\":\"sections.qualification\"},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('67', 'model_def_sections.qualification', '{\"uid\":\"sections.qualification\",\"collectionName\":\"components_sections_qualifications\",\"info\":{\"name\":\"qualification\",\"icon\":\"layer-group\",\"description\":\"\"},\"options\":{\"timestamps\":false},\"attributes\":{\"thumb\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\",\"files\",\"videos\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"name\":{\"type\":\"string\"},\"sort\":{\"type\":\"integer\",\"default\":1}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('69', 'model_def_sections.company', '{\"uid\":\"sections.company\",\"collectionName\":\"components_sections_companies\",\"info\":{\"name\":\"company\",\"icon\":\"fax\",\"description\":\"\"},\"options\":{\"timestamps\":false},\"attributes\":{\"name\":{\"type\":\"string\"},\"address\":{\"type\":\"string\"},\"phone\":{\"type\":\"string\"},\"lng\":{\"type\":\"string\"},\"lat\":{\"type\":\"string\"},\"sort\":{\"type\":\"integer\"},\"province\":{\"type\":\"string\"}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('70', 'model_def_application::contact.contact', '{\"uid\":\"application::contact.contact\",\"collectionName\":\"contacts\",\"kind\":\"singleType\",\"info\":{\"name\":\"contact\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"company\":{\"type\":\"component\",\"repeatable\":true,\"component\":\"sections.company\"},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('73', 'model_def_application::dict.dict', '{\"uid\":\"application::dict.dict\",\"collectionName\":\"dicts\",\"kind\":\"collectionType\",\"info\":{\"name\":\"dict\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"name\":{\"type\":\"string\"},\"type\":{\"type\":\"string\"},\"code\":{\"type\":\"string\"},\"value\":{\"type\":\"string\"},\"order_num\":{\"type\":\"string\"},\"remark\":{\"type\":\"string\"},\"del_flag\":{\"type\":\"boolean\",\"default\":false,\"required\":true},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('74', 'plugin_content_manager_configuration_content_types::application::dict.dict', '{\"uid\":\"application::dict.dict\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"name\",\"defaultSortBy\":\"name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"code\":{\"edit\":{\"label\":\"Code\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Code\",\"searchable\":true,\"sortable\":true}},\"value\":{\"edit\":{\"label\":\"Value\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Value\",\"searchable\":true,\"sortable\":true}},\"order_num\":{\"edit\":{\"label\":\"Order_num\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Order_num\",\"searchable\":true,\"sortable\":true}},\"remark\":{\"edit\":{\"label\":\"Remark\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Remark\",\"searchable\":true,\"sortable\":true}},\"del_flag\":{\"edit\":{\"label\":\"Del_flag\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Del_flag\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"name\",\"type\",\"code\"],\"editRelations\":[],\"edit\":[[{\"name\":\"name\",\"size\":6},{\"name\":\"type\",\"size\":6}],[{\"name\":\"code\",\"size\":6},{\"name\":\"value\",\"size\":6}],[{\"name\":\"order_num\",\"size\":6},{\"name\":\"remark\",\"size\":6}],[{\"name\":\"del_flag\",\"size\":4}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('75', 'model_def_application::config.config', '{\"uid\":\"application::config.config\",\"collectionName\":\"configs\",\"kind\":\"singleType\",\"info\":{\"name\":\"Config\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"site_logo\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\",\"files\",\"videos\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"search_keywords\":{\"type\":\"string\"},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('76', 'plugin_content_manager_configuration_content_types::application::config.config', '{\"uid\":\"application::config.config\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"search_keywords\",\"defaultSortBy\":\"search_keywords\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"site_logo\":{\"edit\":{\"label\":\"Site_logo\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Site_logo\",\"searchable\":false,\"sortable\":false}},\"search_keywords\":{\"edit\":{\"label\":\"Search_keywords\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Search_keywords\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"search_keywords\"],\"edit\":[[{\"name\":\"site_logo\",\"size\":6},{\"name\":\"search_keywords\",\"size\":6}]],\"editRelations\":[]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('77', 'model_def_sections.links', '{\"uid\":\"sections.links\",\"collectionName\":\"components_sections_links\",\"info\":{\"name\":\"links\",\"icon\":\"info-circle\"},\"options\":{\"timestamps\":false},\"attributes\":{\"title\":{\"type\":\"string\"},\"url\":{\"type\":\"string\"}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('79', 'plugin_content_manager_configuration_content_types::application::customer.customer', '{\"uid\":\"application::customer.customer\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"openid\",\"defaultSortBy\":\"openid\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"openid\":{\"edit\":{\"label\":\"Openid\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Openid\",\"searchable\":true,\"sortable\":true}},\"nickname\":{\"edit\":{\"label\":\"Nickname\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Nickname\",\"searchable\":true,\"sortable\":true}},\"avatar\":{\"edit\":{\"label\":\"Avatar\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Avatar\",\"searchable\":true,\"sortable\":true}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"phone_number\":{\"edit\":{\"label\":\"Phone_number\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Phone_number\",\"searchable\":true,\"sortable\":true}},\"gender\":{\"edit\":{\"label\":\"Gender\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Gender\",\"searchable\":true,\"sortable\":true}},\"province\":{\"edit\":{\"label\":\"Province\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Province\",\"searchable\":true,\"sortable\":true}},\"city\":{\"edit\":{\"label\":\"City\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"City\",\"searchable\":true,\"sortable\":true}},\"country\":{\"edit\":{\"label\":\"Country\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Country\",\"searchable\":true,\"sortable\":true}},\"language\":{\"edit\":{\"label\":\"Language\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Language\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"openid\",\"nickname\",\"avatar\"],\"edit\":[[{\"name\":\"openid\",\"size\":6},{\"name\":\"nickname\",\"size\":6}],[{\"name\":\"name\",\"size\":6}],[{\"name\":\"phone_number\",\"size\":6},{\"name\":\"avatar\",\"size\":6}],[{\"name\":\"gender\",\"size\":4},{\"name\":\"province\",\"size\":6}],[{\"name\":\"city\",\"size\":6},{\"name\":\"country\",\"size\":6}],[{\"name\":\"language\",\"size\":6}]],\"editRelations\":[]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('81', 'model_def_application::professor.professor', '{\"uid\":\"application::professor.professor\",\"collectionName\":\"professors\",\"kind\":\"collectionType\",\"info\":{\"name\":\"professor\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"name\":{\"type\":\"string\"},\"description\":{\"type\":\"string\"},\"content\":{\"type\":\"richtext\"},\"image\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\",\"files\",\"videos\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"author\":{\"plugin\":\"users-permissions\",\"model\":\"user\"},\"sort\":{\"type\":\"integer\",\"default\":100},\"state\":{\"type\":\"integer\",\"default\":1},\"area\":{\"type\":\"text\"},\"phone\":{\"type\":\"string\"},\"collect_count\":{\"type\":\"integer\",\"default\":0},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('82', 'plugin_content_manager_configuration_content_types::application::professor.professor', '{\"uid\":\"application::professor.professor\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"name\",\"defaultSortBy\":\"name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"description\":{\"edit\":{\"label\":\"Description\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Description\",\"searchable\":true,\"sortable\":true}},\"content\":{\"edit\":{\"label\":\"Content\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Content\",\"searchable\":false,\"sortable\":false}},\"image\":{\"edit\":{\"label\":\"Image\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Image\",\"searchable\":false,\"sortable\":false}},\"author\":{\"edit\":{\"label\":\"Author\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"username\"},\"list\":{\"label\":\"Author\",\"searchable\":true,\"sortable\":true}},\"sort\":{\"edit\":{\"label\":\"Sort\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Sort\",\"searchable\":true,\"sortable\":true}},\"state\":{\"edit\":{\"label\":\"State\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"State\",\"searchable\":true,\"sortable\":true}},\"area\":{\"edit\":{\"label\":\"Area\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Area\",\"searchable\":true,\"sortable\":true}},\"phone\":{\"edit\":{\"label\":\"Phone\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Phone\",\"searchable\":true,\"sortable\":true}},\"collect_count\":{\"edit\":{\"label\":\"Collect_count\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Collect_count\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"name\",\"created_at\",\"updated_at\"],\"edit\":[[{\"name\":\"name\",\"size\":6},{\"name\":\"description\",\"size\":6}],[{\"name\":\"content\",\"size\":12}],[{\"name\":\"image\",\"size\":6},{\"name\":\"sort\",\"size\":4}],[{\"name\":\"state\",\"size\":4},{\"name\":\"area\",\"size\":6}],[{\"name\":\"phone\",\"size\":6},{\"name\":\"collect_count\",\"size\":4}]],\"editRelations\":[\"author\"]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('83', 'model_def_application::bulletin.bulletin', '{\"uid\":\"application::bulletin.bulletin\",\"collectionName\":\"bulletins\",\"kind\":\"collectionType\",\"info\":{\"name\":\"bulletin\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"title\":{\"type\":\"string\"},\"content\":{\"type\":\"richtext\"},\"image\":{\"collection\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\",\"files\",\"videos\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"type\":{\"type\":\"integer\",\"default\":1},\"author\":{\"plugin\":\"users-permissions\",\"model\":\"user\"},\"views\":{\"type\":\"integer\",\"default\":0},\"sort\":{\"type\":\"integer\",\"default\":100},\"state\":{\"type\":\"integer\",\"default\":1},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('84', 'plugin_content_manager_configuration_content_types::application::bulletin.bulletin', '{\"uid\":\"application::bulletin.bulletin\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"title\",\"defaultSortBy\":\"title\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"title\":{\"edit\":{\"label\":\"Title\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Title\",\"searchable\":true,\"sortable\":true}},\"content\":{\"edit\":{\"label\":\"Content\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Content\",\"searchable\":false,\"sortable\":false}},\"image\":{\"edit\":{\"label\":\"Image\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Image\",\"searchable\":false,\"sortable\":false}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"author\":{\"edit\":{\"label\":\"Author\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"username\"},\"list\":{\"label\":\"Author\",\"searchable\":true,\"sortable\":true}},\"views\":{\"edit\":{\"label\":\"Views\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Views\",\"searchable\":true,\"sortable\":true}},\"sort\":{\"edit\":{\"label\":\"Sort\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Sort\",\"searchable\":true,\"sortable\":true}},\"state\":{\"edit\":{\"label\":\"State\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"State\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"title\",\"image\",\"created_at\"],\"edit\":[[{\"name\":\"title\",\"size\":6}],[{\"name\":\"content\",\"size\":12}],[{\"name\":\"image\",\"size\":6},{\"name\":\"type\",\"size\":4}],[{\"name\":\"views\",\"size\":4},{\"name\":\"sort\",\"size\":4},{\"name\":\"state\",\"size\":4}]],\"editRelations\":[\"author\"]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('85', 'model_def_application::tags.tags', '{\"uid\":\"application::tags.tags\",\"collectionName\":\"tags\",\"kind\":\"collectionType\",\"info\":{\"name\":\"tags\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"name\":{\"type\":\"string\"},\"type\":{\"type\":\"string\"},\"value\":{\"type\":\"string\"},\"sort\":{\"type\":\"integer\",\"default\":100},\"remark\":{\"type\":\"string\"},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('86', 'plugin_content_manager_configuration_content_types::application::tags.tags', '{\"uid\":\"application::tags.tags\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"name\",\"defaultSortBy\":\"name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"value\":{\"edit\":{\"label\":\"Value\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Value\",\"searchable\":true,\"sortable\":true}},\"sort\":{\"edit\":{\"label\":\"Sort\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Sort\",\"searchable\":true,\"sortable\":true}},\"remark\":{\"edit\":{\"label\":\"Remark\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Remark\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"name\",\"type\",\"value\"],\"editRelations\":[],\"edit\":[[{\"name\":\"name\",\"size\":6},{\"name\":\"type\",\"size\":6}],[{\"name\":\"value\",\"size\":6},{\"name\":\"sort\",\"size\":4}],[{\"name\":\"remark\",\"size\":6}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('87', 'model_def_application::consult.consult', '{\"uid\":\"application::consult.consult\",\"collectionName\":\"consults\",\"kind\":\"collectionType\",\"info\":{\"name\":\"consult\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"content\":{\"type\":\"text\"},\"parent\":{\"type\":\"integer\",\"default\":0},\"status\":{\"type\":\"integer\",\"default\":0},\"article\":{\"model\":\"article\"},\"customer\":{\"model\":\"customer\"},\"reply_user\":{\"plugin\":\"users-permissions\",\"model\":\"user\"},\"reply_content\":{\"type\":\"text\"},\"reply_time\":{\"type\":\"datetime\"},\"auth_content\":{\"type\":\"text\"},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('88', 'plugin_content_manager_configuration_content_types::application::consult.consult', '{\"uid\":\"application::consult.consult\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"id\",\"defaultSortBy\":\"id\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"content\":{\"edit\":{\"label\":\"Content\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Content\",\"searchable\":true,\"sortable\":true}},\"parent\":{\"edit\":{\"label\":\"Parent\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Parent\",\"searchable\":true,\"sortable\":true}},\"status\":{\"edit\":{\"label\":\"Status\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Status\",\"searchable\":true,\"sortable\":true}},\"article\":{\"edit\":{\"label\":\"Article\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"title\"},\"list\":{\"label\":\"Article\",\"searchable\":true,\"sortable\":true}},\"customer\":{\"edit\":{\"label\":\"Customer\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"openid\"},\"list\":{\"label\":\"Customer\",\"searchable\":true,\"sortable\":true}},\"reply_user\":{\"edit\":{\"label\":\"Reply_user\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"username\"},\"list\":{\"label\":\"Reply_user\",\"searchable\":true,\"sortable\":true}},\"reply_content\":{\"edit\":{\"label\":\"Reply_content\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Reply_content\",\"searchable\":true,\"sortable\":true}},\"reply_time\":{\"edit\":{\"label\":\"Reply_time\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Reply_time\",\"searchable\":true,\"sortable\":true}},\"auth_content\":{\"edit\":{\"label\":\"Auth_content\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Auth_content\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"content\",\"parent\",\"status\"],\"edit\":[[{\"name\":\"content\",\"size\":6},{\"name\":\"parent\",\"size\":4}],[{\"name\":\"status\",\"size\":4},{\"name\":\"reply_content\",\"size\":6}],[{\"name\":\"reply_time\",\"size\":6},{\"name\":\"auth_content\",\"size\":6}]],\"editRelations\":[\"article\",\"customer\",\"reply_user\"]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('89', 'model_def_application::ag-news.ag-news', '{\"uid\":\"application::ag-news.ag-news\",\"collectionName\":\"ag_news\",\"kind\":\"collectionType\",\"info\":{\"name\":\"atnews\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"title\":{\"type\":\"string\"},\"description\":{\"type\":\"text\"},\"content\":{\"type\":\"richtext\"},\"images\":{\"collection\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"video\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"videos\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"type\":{\"type\":\"integer\"},\"views_count\":{\"type\":\"integer\"},\"up_count\":{\"type\":\"integer\"},\"is_top\":{\"type\":\"boolean\",\"default\":false},\"author\":{\"plugin\":\"users-permissions\",\"model\":\"user\"},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('91', 'model_def_application::atnews.atnews', '{\"uid\":\"application::atnews.atnews\",\"collectionName\":\"atnews\",\"kind\":\"collectionType\",\"info\":{\"name\":\"atnews\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"title\":{\"type\":\"string\"},\"description\":{\"type\":\"text\"},\"content\":{\"type\":\"richtext\"},\"image\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"video\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"videos\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"type\":{\"type\":\"integer\",\"default\":1},\"view_count\":{\"type\":\"integer\",\"default\":0},\"up_count\":{\"type\":\"integer\",\"default\":0},\"is_top\":{\"type\":\"boolean\",\"default\":false},\"author\":{\"plugin\":\"users-permissions\",\"model\":\"user\"},\"collect_count\":{\"type\":\"integer\",\"default\":0},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('92', 'plugin_content_manager_configuration_content_types::application::atnews.atnews', '{\"uid\":\"application::atnews.atnews\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"title\",\"defaultSortBy\":\"title\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"title\":{\"edit\":{\"label\":\"Title\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Title\",\"searchable\":true,\"sortable\":true}},\"description\":{\"edit\":{\"label\":\"Description\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Description\",\"searchable\":true,\"sortable\":true}},\"content\":{\"edit\":{\"label\":\"Content\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Content\",\"searchable\":false,\"sortable\":false}},\"image\":{\"edit\":{\"label\":\"Image\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Image\",\"searchable\":false,\"sortable\":false}},\"video\":{\"edit\":{\"label\":\"Video\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Video\",\"searchable\":false,\"sortable\":false}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"view_count\":{\"edit\":{\"label\":\"View_count\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"View_count\",\"searchable\":true,\"sortable\":true}},\"up_count\":{\"edit\":{\"label\":\"Up_count\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Up_count\",\"searchable\":true,\"sortable\":true}},\"is_top\":{\"edit\":{\"label\":\"Is_top\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Is_top\",\"searchable\":true,\"sortable\":true}},\"author\":{\"edit\":{\"label\":\"Author\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"username\"},\"list\":{\"label\":\"Author\",\"searchable\":true,\"sortable\":true}},\"collect_count\":{\"edit\":{\"label\":\"Collect_count\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Collect_count\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"title\",\"description\",\"image\"],\"edit\":[[{\"name\":\"title\",\"size\":6},{\"name\":\"description\",\"size\":6}],[{\"name\":\"content\",\"size\":12}],[{\"name\":\"video\",\"size\":6}],[{\"name\":\"type\",\"size\":4},{\"name\":\"view_count\",\"size\":4},{\"name\":\"up_count\",\"size\":4}],[{\"name\":\"is_top\",\"size\":4},{\"name\":\"image\",\"size\":6}],[{\"name\":\"collect_count\",\"size\":4}]],\"editRelations\":[\"author\"]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('93', 'model_def_application::collect.collect', '{\"uid\":\"application::collect.collect\",\"collectionName\":\"collects\",\"kind\":\"collectionType\",\"info\":{\"name\":\"collect\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"type\":{\"type\":\"integer\"},\"target\":{\"type\":\"integer\"},\"remark\":{\"type\":\"string\"},\"user\":{\"plugin\":\"users-permissions\",\"model\":\"user\"},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('94', 'plugin_content_manager_configuration_content_types::application::collect.collect', '{\"uid\":\"application::collect.collect\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"remark\",\"defaultSortBy\":\"remark\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"target\":{\"edit\":{\"label\":\"Target\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Target\",\"searchable\":true,\"sortable\":true}},\"remark\":{\"edit\":{\"label\":\"Remark\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Remark\",\"searchable\":true,\"sortable\":true}},\"user\":{\"edit\":{\"label\":\"User\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"username\"},\"list\":{\"label\":\"User\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"type\",\"target\",\"remark\"],\"editRelations\":[\"user\"],\"edit\":[[{\"name\":\"type\",\"size\":4},{\"name\":\"target\",\"size\":4}],[{\"name\":\"remark\",\"size\":6}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('95', 'model_def_application::chat.chat', '{\"uid\":\"application::chat.chat\",\"collectionName\":\"chats\",\"kind\":\"collectionType\",\"info\":{\"name\":\"chat\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"customer\":{\"model\":\"customer\"},\"professor\":{\"model\":\"professor\"},\"content\":{\"type\":\"text\"},\"type\":{\"type\":\"integer\",\"default\":0},\"user\":{\"plugin\":\"users-permissions\",\"model\":\"user\"},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('96', 'plugin_content_manager_configuration_content_types::application::chat.chat', '{\"uid\":\"application::chat.chat\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"id\",\"defaultSortBy\":\"id\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"customer\":{\"edit\":{\"label\":\"Customer\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"openid\"},\"list\":{\"label\":\"Customer\",\"searchable\":true,\"sortable\":true}},\"professor\":{\"edit\":{\"label\":\"Professor\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"name\"},\"list\":{\"label\":\"Professor\",\"searchable\":true,\"sortable\":true}},\"content\":{\"edit\":{\"label\":\"Content\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Content\",\"searchable\":true,\"sortable\":true}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"user\":{\"edit\":{\"label\":\"User\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"username\"},\"list\":{\"label\":\"User\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"customer\",\"professor\",\"content\"],\"edit\":[[{\"name\":\"content\",\"size\":6},{\"name\":\"type\",\"size\":4}]],\"editRelations\":[\"customer\",\"professor\",\"user\"]}}', 'object', '', '');

-- ----------------------------
-- Table structure for customers
-- ----------------------------
DROP TABLE IF EXISTS `customers`;
CREATE TABLE `customers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `openid` varchar(255) DEFAULT NULL,
  `nickname` varchar(255) DEFAULT NULL,
  `gender` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `phone_number` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `province` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `language` varchar(255) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of customers
-- ----------------------------
INSERT INTO `customers` VALUES ('10', 'oXHC20y7qD4T882Lz1ih59cYVH9o', '...', '0', '张三', '15980187015', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTJzr0u88RFZSTLAgVpzBozS3QdoyRlQzkdZsQzic0oCoLDaY11cZ3JBMlsaCBk5SpV7ygibuoD3cNoA/132', '', '', '', 'zh_CN', null, '2022-10-24 13:15:03', null, '2022-11-05 11:13:25');

-- ----------------------------
-- Table structure for dicts
-- ----------------------------
DROP TABLE IF EXISTS `dicts`;
CREATE TABLE `dicts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `code` varchar(255) DEFAULT NULL,
  `value` varchar(255) DEFAULT NULL,
  `order_num` varchar(255) DEFAULT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `del_flag` tinyint(1) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of dicts
-- ----------------------------
INSERT INTO `dicts` VALUES ('1', '审核状态', 'auth_status', '0', '待审核', '1', null, '0', '1', '1', '2022-08-02 03:16:23', '2022-08-02 03:16:23');
INSERT INTO `dicts` VALUES ('2', '审核状态', 'auth_status', '1', '已通过', '2', null, '0', '1', '1', '2022-08-02 11:16:47', '2022-08-02 11:16:47');
INSERT INTO `dicts` VALUES ('3', '审核状态', 'auth_status', '2', '未通过', '3', null, '0', '1', '1', '2022-10-17 18:36:19', '2022-10-17 18:36:19');
INSERT INTO `dicts` VALUES ('5', '删除状态', 'del_status', '0', '正常', '1', '', '0', '1', '1', '2022-08-02 03:16:23', '2022-08-02 03:16:23');
INSERT INTO `dicts` VALUES ('6', '删除状态', 'del_status', '1', '已删除', '2', '', '0', '1', '1', '2022-08-02 03:16:23', '2022-08-02 03:16:23');
INSERT INTO `dicts` VALUES ('10', '资讯类型', 'news_type', '1', '图文', '1', null, '0', '1', '1', '2022-10-21 09:55:46', '2022-10-21 09:55:46');
INSERT INTO `dicts` VALUES ('11', '资讯类型', 'news_type', '2', '视频', '2', null, '0', '1', '1', '2022-10-21 09:56:04', '2022-10-21 09:56:04');
INSERT INTO `dicts` VALUES ('20', '轮播类型', 'carousel_type', '1', '资讯', '1', null, '0', '1', '1', '2022-10-21 19:16:40', '2022-10-21 19:16:40');
INSERT INTO `dicts` VALUES ('21', '轮播类型', 'carousel_type', '2', '专家', '2', '', '0', '1', '1', '2022-10-21 19:16:40', '2022-10-21 19:16:40');
INSERT INTO `dicts` VALUES ('22', '轮播类型', 'carousel_type', '3', '贴吧', '3', '', '0', '1', '1', '2022-10-21 19:16:40', '2022-10-21 19:16:40');
INSERT INTO `dicts` VALUES ('30', '贴吧帖子类型', 'article_type', '1', '用户提问', '1', '', '0', '1', '1', '2022-10-21 19:16:40', '2022-10-21 19:16:40');
INSERT INTO `dicts` VALUES ('31', '贴吧文帖子类型', 'article_type', '2', '问专家', '2', '', '0', '1', '1', '2022-10-21 19:16:40', '2022-10-21 19:16:40');
INSERT INTO `dicts` VALUES ('40', '集合类型', 'collect_type', '1', '贴吧收藏', '1', '', '0', '1', '1', '2022-10-21 19:16:40', '2022-10-21 19:16:40');
INSERT INTO `dicts` VALUES ('41', '集合类型', 'collect_type', '2', '关注专家', '2', '', '0', '1', '1', '2022-10-21 19:16:40', '2022-10-21 19:16:40');
INSERT INTO `dicts` VALUES ('42', '集合类型', 'collect_type', '3', '贴吧点赞', '3', '', '0', '1', '1', '2022-10-21 19:16:40', '2022-10-21 19:16:40');
INSERT INTO `dicts` VALUES ('43', '集合类型', 'collect_type', '4', '资讯点赞', '4', '', '0', '1', '1', '2022-10-21 19:16:40', '2022-10-21 19:16:40');
INSERT INTO `dicts` VALUES ('44', '集合类型', 'collect_type', '5', '资讯收藏', '5', '', '0', '1', '1', '2022-10-21 19:16:40', '2022-10-21 19:16:40');

-- ----------------------------
-- Table structure for globals
-- ----------------------------
DROP TABLE IF EXISTS `globals`;
CREATE TABLE `globals` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `siteName` varchar(255) NOT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of globals
-- ----------------------------
INSERT INTO `globals` VALUES ('1', 'Strapi Blog', null, null, '2022-07-31 02:02:22', '2022-07-31 02:02:22');

-- ----------------------------
-- Table structure for globals_components
-- ----------------------------
DROP TABLE IF EXISTS `globals_components`;
CREATE TABLE `globals_components` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `field` varchar(255) NOT NULL,
  `order` int(10) unsigned NOT NULL,
  `component_type` varchar(255) NOT NULL,
  `component_id` int(11) NOT NULL,
  `global_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `global_id_fk` (`global_id`),
  CONSTRAINT `global_id_fk` FOREIGN KEY (`global_id`) REFERENCES `globals` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of globals_components
-- ----------------------------
INSERT INTO `globals_components` VALUES ('1', 'defaultSeo', '1', 'components_shared_seos', '2', '1');

-- ----------------------------
-- Table structure for i18n_locales
-- ----------------------------
DROP TABLE IF EXISTS `i18n_locales`;
CREATE TABLE `i18n_locales` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `code` varchar(255) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `i18n_locales_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of i18n_locales
-- ----------------------------
INSERT INTO `i18n_locales` VALUES ('1', 'English (en)', 'en', null, null, '2022-07-31 02:02:12', '2022-07-31 02:02:12');

-- ----------------------------
-- Table structure for professors
-- ----------------------------
DROP TABLE IF EXISTS `professors`;
CREATE TABLE `professors` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `conetnt` longtext,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `user` int(11) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `content` longtext,
  `author` int(11) DEFAULT NULL,
  `sort` int(11) DEFAULT NULL,
  `state` int(11) DEFAULT NULL,
  `area` longtext,
  `phone` varchar(255) DEFAULT NULL,
  `collect_count` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of professors
-- ----------------------------
INSERT INTO `professors` VALUES ('2', '牛专家', null, null, null, '2022-10-16 06:22:55', '2022-11-04 03:52:57', null, '4234234234', '<p class=\"contentFont\" style=\"padding: 0px 17px; margin: 0.27rem auto -0.133rem; text-size-adjust: 100%; text-align: justify; font-size: 0.19rem; line-height: 0.323rem; top: -0.0665rem; width: 739.992px; box-sizing: border-box; position: relative; font-family: -apple-system-font, \'Helvetica Neue\', \'PingFang SC\', \'Hiragino Sans GB\', \'Microsoft YaHei\', sans-serif; background-color: #ffffff;\">&nbsp;</p>\n<p class=\"contentFont\" style=\"padding: 0px 17px; margin: 0.27rem auto -0.133rem; text-size-adjust: 100%; text-align: justify; font-size: 0.19rem; line-height: 0.323rem; top: -0.0665rem; width: 739.992px; box-sizing: border-box; position: relative; font-family: -apple-system-font, \'Helvetica Neue\', \'PingFang SC\', \'Hiragino Sans GB\', \'Microsoft YaHei\', sans-serif; background-color: #ffffff;\">10月16日上午10时，中国共产党第二十次全国代表大会在北京人民大会堂开幕。根据日程安排，党的二十大于10月16日上午开幕，10月22日上午闭幕。</p>\n<p class=\"contentFont\" style=\"padding: 0px 17px; margin: 0.36rem auto -0.133rem; text-size-adjust: 100%; text-align: justify; font-size: 0.19rem; line-height: 0.323rem; top: -0.0665rem; width: 739.992px; box-sizing: border-box; position: relative; font-family: -apple-system-font, \'Helvetica Neue\', \'PingFang SC\', \'Hiragino Sans GB\', \'Microsoft YaHei\', sans-serif; background-color: #ffffff;\">&nbsp;</p>\n<p class=\"contentFont\" style=\"padding: 0px 17px; margin: 0.36rem auto -0.133rem; text-size-adjust: 100%; text-align: justify; font-size: 0.19rem; line-height: 0.323rem; top: -0.0665rem; width: 739.992px; box-sizing: border-box; position: relative; font-family: -apple-system-font, \'Helvetica Neue\', \'PingFang SC\', \'Hiragino Sans GB\', \'Microsoft YaHei\', sans-serif; background-color: #ffffff;\"><span style=\"padding: 0px; margin: 0px; font-weight: 600;\">直播信号：央视新闻</span></p>\n<p class=\"contentFont\" style=\"padding: 0px 17px; margin: 0.36rem auto -0.133rem; text-size-adjust: 100%; text-align: justify; font-size: 0.19rem; line-height: 0.323rem; top: -0.0665rem; width: 739.992px; box-sizing: border-box; position: relative; font-family: -apple-system-font, \'Helvetica Neue\', \'PingFang SC\', \'Hiragino Sans GB\', \'Microsoft YaHei\', sans-serif; background-color: #ffffff;\">&nbsp;</p>\n<p class=\"contentFont\" style=\"padding: 0px 17px; margin: 0.36rem auto -0.133rem; text-size-adjust: 100%; text-align: justify; font-size: 0.19rem; line-height: 0.323rem; top: -0.0665rem; width: 739.992px; box-sizing: border-box; position: relative; font-family: -apple-system-font, \'Helvetica Neue\', \'PingFang SC\', \'Hiragino Sans GB\', \'Microsoft YaHei\', sans-serif; background-color: #ffffff;\">&nbsp;</p>\n<p class=\"contentFont\" style=\"padding: 0px 17px; margin: 0.36rem auto -0.133rem; text-size-adjust: 100%; text-align: justify; font-size: 0.19rem; line-height: 0.323rem; top: -0.0665rem; width: 739.992px; box-sizing: border-box; position: relative; font-family: -apple-system-font, \'Helvetica Neue\', \'PingFang SC\', \'Hiragino Sans GB\', \'Microsoft YaHei\', sans-serif; background-color: #ffffff;\">导播：黄璐、柳彦</p>\n<p class=\"contentFont\" style=\"padding: 0px 17px; margin: 0.36rem auto -0.133rem; text-size-adjust: 100%; text-align: justify; font-size: 0.19rem; line-height: 0.323rem; top: -0.0665rem; width: 739.992px; box-sizing: border-box; position: relative; font-family: -apple-system-font, \'Helvetica Neue\', \'PingFang SC\', \'Hiragino Sans GB\', \'Microsoft YaHei\', sans-serif; background-color: #ffffff;\">&nbsp;</p>\n<p class=\"contentFont\" style=\"padding: 0px 17px; margin: 0.36rem auto -0.133rem; text-size-adjust: 100%; text-align: justify; font-size: 0.19rem; line-height: 0.323rem; top: -0.0665rem; width: 739.992px; box-sizing: border-box; position: relative; font-family: -apple-system-font, \'Helvetica Neue\', \'PingFang SC\', \'Hiragino Sans GB\', \'Microsoft YaHei\', sans-serif; background-color: #ffffff;\">编辑：赵昀、忻勤、顾亚敏</p>', '1', '100', '1', '福州市鼓楼区', '15829284756', '1');

-- ----------------------------
-- Table structure for strapi_administrator
-- ----------------------------
DROP TABLE IF EXISTS `strapi_administrator`;
CREATE TABLE `strapi_administrator` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `firstname` varchar(255) DEFAULT NULL,
  `lastname` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `resetPasswordToken` varchar(255) DEFAULT NULL,
  `registrationToken` varchar(255) DEFAULT NULL,
  `isActive` tinyint(1) DEFAULT NULL,
  `blocked` tinyint(1) DEFAULT NULL,
  `preferedLanguage` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `strapi_administrator_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of strapi_administrator
-- ----------------------------
INSERT INTO `strapi_administrator` VALUES ('1', 'huixiang', 'jiang', null, 'jhx@microripples.com', '$2a$10$SloV11F.k3f6z7eOlRdQk.F7/TBbcFHyJEWHWDZk0Rygrs/QoMTtW', '38b7bdaf68b6c73bd1cd6adbd0270b32448ffafe', null, '1', null, null);

-- ----------------------------
-- Table structure for strapi_permission
-- ----------------------------
DROP TABLE IF EXISTS `strapi_permission`;
CREATE TABLE `strapi_permission` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `action` varchar(255) NOT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `properties` longtext,
  `conditions` longtext,
  `role` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5781 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of strapi_permission
-- ----------------------------
INSERT INTO `strapi_permission` VALUES ('5', 'plugins::content-manager.explorer.create', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"type\",\"author\",\"state\",\"view_count\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-10-22 02:27:32');
INSERT INTO `strapi_permission` VALUES ('6', 'plugins::content-manager.explorer.create', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"medias\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-10-21 11:14:22');
INSERT INTO `strapi_permission` VALUES ('7', 'plugins::content-manager.explorer.create', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('14', 'plugins::content-manager.explorer.create', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('15', 'plugins::content-manager.explorer.create', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('16', 'plugins::content-manager.explorer.create', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('21', 'plugins::content-manager.explorer.read', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"type\",\"author\",\"state\",\"view_count\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-10-22 02:27:32');
INSERT INTO `strapi_permission` VALUES ('22', 'plugins::content-manager.explorer.read', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"medias\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-10-21 11:14:22');
INSERT INTO `strapi_permission` VALUES ('23', 'plugins::content-manager.explorer.read', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('30', 'plugins::content-manager.explorer.read', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('31', 'plugins::content-manager.explorer.read', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('32', 'plugins::content-manager.explorer.read', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('37', 'plugins::content-manager.explorer.update', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('38', 'plugins::content-manager.explorer.update', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"type\",\"author\",\"state\",\"view_count\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-10-22 02:27:32');
INSERT INTO `strapi_permission` VALUES ('39', 'plugins::content-manager.explorer.update', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"medias\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-10-21 11:14:22');
INSERT INTO `strapi_permission` VALUES ('46', 'plugins::content-manager.explorer.update', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('47', 'plugins::content-manager.explorer.update', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('48', 'plugins::content-manager.explorer.update', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('53', 'plugins::content-manager.explorer.delete', 'application::article.article', '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('54', 'plugins::content-manager.explorer.delete', 'application::carousel.carousel', '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('55', 'plugins::content-manager.explorer.delete', 'application::category.category', '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('62', 'plugins::content-manager.explorer.delete', 'application::sys-menu.sys-menu', '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('63', 'plugins::content-manager.explorer.delete', 'application::sys-role.sys-role', '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('65', 'plugins::content-manager.explorer.delete', 'application::writer.writer', '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('70', 'plugins::upload.read', null, '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('71', 'plugins::upload.assets.create', null, '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('72', 'plugins::upload.assets.update', null, '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('73', 'plugins::upload.assets.download', null, '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('74', 'plugins::upload.assets.copy-link', null, '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('79', 'plugins::content-manager.explorer.create', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"type\",\"author\",\"state\",\"view_count\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-10-22 02:27:32');
INSERT INTO `strapi_permission` VALUES ('80', 'plugins::content-manager.explorer.create', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"medias\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-10-21 11:14:22');
INSERT INTO `strapi_permission` VALUES ('81', 'plugins::content-manager.explorer.create', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('88', 'plugins::content-manager.explorer.create', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('89', 'plugins::content-manager.explorer.create', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('90', 'plugins::content-manager.explorer.create', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('95', 'plugins::content-manager.explorer.read', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"type\",\"author\",\"state\",\"view_count\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-10-22 02:27:32');
INSERT INTO `strapi_permission` VALUES ('96', 'plugins::content-manager.explorer.read', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('97', 'plugins::content-manager.explorer.read', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"medias\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-10-21 11:14:22');
INSERT INTO `strapi_permission` VALUES ('104', 'plugins::content-manager.explorer.read', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('105', 'plugins::content-manager.explorer.read', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('106', 'plugins::content-manager.explorer.read', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('111', 'plugins::content-manager.explorer.update', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"type\",\"author\",\"state\",\"view_count\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-10-22 02:27:32');
INSERT INTO `strapi_permission` VALUES ('112', 'plugins::content-manager.explorer.update', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"medias\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-10-21 11:14:22');
INSERT INTO `strapi_permission` VALUES ('113', 'plugins::content-manager.explorer.update', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('120', 'plugins::content-manager.explorer.update', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('121', 'plugins::content-manager.explorer.update', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('122', 'plugins::content-manager.explorer.update', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('127', 'plugins::content-manager.explorer.delete', 'application::article.article', '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('128', 'plugins::content-manager.explorer.delete', 'application::carousel.carousel', '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('129', 'plugins::content-manager.explorer.delete', 'application::category.category', '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('136', 'plugins::content-manager.explorer.delete', 'application::sys-menu.sys-menu', '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('137', 'plugins::content-manager.explorer.delete', 'application::sys-role.sys-role', '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('138', 'plugins::content-manager.explorer.delete', 'application::writer.writer', '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('139', 'plugins::upload.read', null, '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('140', 'plugins::upload.assets.create', null, '{}', '[]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('141', 'plugins::upload.assets.update', null, '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('142', 'plugins::upload.assets.download', null, '{}', '[]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('143', 'plugins::upload.assets.copy-link', null, '{}', '[]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('156', 'plugins::content-manager.explorer.create', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[]', '1', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('158', 'plugins::content-manager.explorer.create', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[]', '1', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('159', 'plugins::content-manager.explorer.create', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[]', '1', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('174', 'plugins::content-manager.explorer.read', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('175', 'plugins::content-manager.explorer.read', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('176', 'plugins::content-manager.explorer.read', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('191', 'plugins::content-manager.explorer.update', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('192', 'plugins::content-manager.explorer.update', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('193', 'plugins::content-manager.explorer.update', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('217', 'plugins::content-type-builder.read', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('218', 'plugins::email.settings.read', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('219', 'plugins::documentation.read', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('220', 'plugins::documentation.settings.update', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('221', 'plugins::documentation.settings.regenerate', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('222', 'plugins::upload.read', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('223', 'plugins::upload.assets.create', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('224', 'plugins::upload.assets.update', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('225', 'plugins::upload.assets.download', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('226', 'plugins::upload.assets.copy-link', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('227', 'plugins::upload.settings.read', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('228', 'plugins::i18n.locale.create', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('229', 'plugins::i18n.locale.read', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('230', 'plugins::i18n.locale.update', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('231', 'plugins::i18n.locale.delete', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('232', 'plugins::content-manager.single-types.configure-view', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('233', 'plugins::content-manager.collection-types.configure-view', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('234', 'plugins::content-manager.components.configure-layout', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('235', 'plugins::users-permissions.roles.create', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('236', 'plugins::users-permissions.roles.read', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('237', 'plugins::users-permissions.roles.update', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('238', 'plugins::users-permissions.roles.delete', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('239', 'plugins::users-permissions.providers.read', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('240', 'plugins::users-permissions.email-templates.read', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('241', 'plugins::users-permissions.providers.update', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('242', 'plugins::users-permissions.email-templates.update', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('243', 'plugins::users-permissions.advanced-settings.read', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('244', 'plugins::users-permissions.advanced-settings.update', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('245', 'admin::marketplace.read', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('246', 'admin::marketplace.plugins.install', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('247', 'admin::webhooks.create', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('248', 'admin::marketplace.plugins.uninstall', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('249', 'admin::webhooks.read', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('250', 'admin::webhooks.update', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('251', 'admin::webhooks.delete', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('252', 'admin::users.create', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('253', 'admin::users.read', null, '{}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('254', 'admin::users.update', null, '{}', '[]', '1', '2022-07-31 02:02:26', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('255', 'admin::users.delete', null, '{}', '[]', '1', '2022-07-31 02:02:26', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('256', 'admin::roles.create', null, '{}', '[]', '1', '2022-07-31 02:02:26', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('257', 'admin::roles.read', null, '{}', '[]', '1', '2022-07-31 02:02:26', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('258', 'admin::roles.update', null, '{}', '[]', '1', '2022-07-31 02:02:26', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('259', 'admin::roles.delete', null, '{}', '[]', '1', '2022-07-31 02:02:26', '2022-07-31 02:02:26');
INSERT INTO `strapi_permission` VALUES ('640', 'plugins::content-manager.explorer.create', 'application::dict.dict', '{\"fields\":[\"name\",\"type\",\"code\",\"value\",\"order_num\",\"remark\",\"del_flag\"]}', '[]', '1', '2022-08-02 02:58:38', '2022-08-02 02:58:38');
INSERT INTO `strapi_permission` VALUES ('641', 'plugins::content-manager.explorer.read', 'application::dict.dict', '{\"fields\":[\"name\",\"type\",\"code\",\"value\",\"order_num\",\"remark\",\"del_flag\"]}', '[]', '1', '2022-08-02 02:58:38', '2022-08-02 02:58:38');
INSERT INTO `strapi_permission` VALUES ('642', 'plugins::content-manager.explorer.update', 'application::dict.dict', '{\"fields\":[\"name\",\"type\",\"code\",\"value\",\"order_num\",\"remark\",\"del_flag\"]}', '[]', '1', '2022-08-02 02:58:38', '2022-08-02 02:58:38');
INSERT INTO `strapi_permission` VALUES ('1141', 'plugins::content-manager.explorer.delete', 'application::article.article', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1142', 'plugins::content-manager.explorer.delete', 'application::carousel.carousel', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1143', 'plugins::content-manager.explorer.delete', 'application::category.category', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1144', 'plugins::content-manager.explorer.delete', 'application::config.config', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1146', 'plugins::content-manager.explorer.delete', 'application::dict.dict', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1149', 'plugins::content-manager.explorer.delete', 'application::sys-menu.sys-menu', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1150', 'plugins::content-manager.explorer.delete', 'application::sys-role.sys-role', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1151', 'plugins::content-manager.explorer.delete', 'application::writer.writer', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1152', 'plugins::content-manager.explorer.delete', 'plugins::users-permissions.user', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1155', 'plugins::content-manager.explorer.publish', 'application::config.config', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1441', 'plugins::content-manager.explorer.create', 'application::bulletin.bulletin', '{\"fields\":[\"title\",\"content\",\"image\",\"type\",\"author\",\"views\",\"sort\",\"state\"]}', '[]', '1', '2022-10-16 04:36:24', '2022-10-16 04:36:24');
INSERT INTO `strapi_permission` VALUES ('1442', 'plugins::content-manager.explorer.read', 'application::bulletin.bulletin', '{\"fields\":[\"title\",\"content\",\"image\",\"type\",\"author\",\"views\",\"sort\",\"state\"]}', '[]', '1', '2022-10-16 04:36:24', '2022-10-16 04:36:24');
INSERT INTO `strapi_permission` VALUES ('1443', 'plugins::content-manager.explorer.update', 'application::bulletin.bulletin', '{\"fields\":[\"title\",\"content\",\"image\",\"type\",\"author\",\"views\",\"sort\",\"state\"]}', '[]', '1', '2022-10-16 04:36:24', '2022-10-16 04:36:24');
INSERT INTO `strapi_permission` VALUES ('1798', 'plugins::content-manager.explorer.create', 'application::tags.tags', '{\"fields\":[\"name\",\"type\",\"value\",\"sort\",\"remark\"]}', '[]', '1', '2022-10-16 06:30:35', '2022-10-16 06:30:35');
INSERT INTO `strapi_permission` VALUES ('1799', 'plugins::content-manager.explorer.read', 'application::tags.tags', '{\"fields\":[\"name\",\"type\",\"value\",\"sort\",\"remark\"]}', '[]', '1', '2022-10-16 06:30:35', '2022-10-16 06:30:35');
INSERT INTO `strapi_permission` VALUES ('1800', 'plugins::content-manager.explorer.update', 'application::tags.tags', '{\"fields\":[\"name\",\"type\",\"value\",\"sort\",\"remark\"]}', '[]', '1', '2022-10-16 06:30:35', '2022-10-16 06:30:35');
INSERT INTO `strapi_permission` VALUES ('2261', 'plugins::content-manager.explorer.create', 'application::consult.consult', '{\"fields\":[\"content\",\"parent\",\"status\",\"article\",\"customer\",\"reply_user\",\"reply_content\",\"reply_time\",\"auth_content\"]}', '[]', '1', '2022-10-17 10:42:50', '2022-10-17 10:42:50');
INSERT INTO `strapi_permission` VALUES ('2262', 'plugins::content-manager.explorer.read', 'application::consult.consult', '{\"fields\":[\"content\",\"parent\",\"status\",\"article\",\"customer\",\"reply_user\",\"reply_content\",\"reply_time\",\"auth_content\"]}', '[]', '1', '2022-10-17 10:42:50', '2022-10-17 10:42:50');
INSERT INTO `strapi_permission` VALUES ('2263', 'plugins::content-manager.explorer.update', 'application::consult.consult', '{\"fields\":[\"content\",\"parent\",\"status\",\"article\",\"customer\",\"reply_user\",\"reply_content\",\"reply_time\",\"auth_content\"]}', '[]', '1', '2022-10-17 10:42:50', '2022-10-17 10:42:50');
INSERT INTO `strapi_permission` VALUES ('2319', 'plugins::content-manager.explorer.create', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\",\"thumb\"]}', '[]', '1', '2022-10-18 10:56:43', '2022-10-18 10:56:43');
INSERT INTO `strapi_permission` VALUES ('2320', 'plugins::content-manager.explorer.read', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\",\"thumb\"]}', '[]', '1', '2022-10-18 10:56:43', '2022-10-18 10:56:43');
INSERT INTO `strapi_permission` VALUES ('2321', 'plugins::content-manager.explorer.update', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\",\"thumb\"]}', '[]', '1', '2022-10-18 10:56:43', '2022-10-18 10:56:43');
INSERT INTO `strapi_permission` VALUES ('2602', 'plugins::content-manager.explorer.read', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"medias\"]}', '[]', '1', '2022-10-21 11:14:21', '2022-10-21 11:14:21');
INSERT INTO `strapi_permission` VALUES ('2603', 'plugins::content-manager.explorer.create', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"medias\"]}', '[]', '1', '2022-10-21 11:14:21', '2022-10-21 11:14:21');
INSERT INTO `strapi_permission` VALUES ('2604', 'plugins::content-manager.explorer.update', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"medias\"]}', '[]', '1', '2022-10-21 11:14:21', '2022-10-21 11:14:21');
INSERT INTO `strapi_permission` VALUES ('3253', 'plugins::content-manager.explorer.create', 'application::customer.customer', '{\"fields\":[\"openid\",\"nickname\",\"avatar\",\"name\",\"phone_number\",\"gender\",\"province\",\"city\",\"country\",\"language\"]}', '[]', '1', '2022-10-24 07:08:35', '2022-10-24 07:08:35');
INSERT INTO `strapi_permission` VALUES ('3254', 'plugins::content-manager.explorer.read', 'application::customer.customer', '{\"fields\":[\"openid\",\"nickname\",\"avatar\",\"name\",\"phone_number\",\"gender\",\"province\",\"city\",\"country\",\"language\"]}', '[]', '1', '2022-10-24 07:08:35', '2022-10-24 07:08:35');
INSERT INTO `strapi_permission` VALUES ('3255', 'plugins::content-manager.explorer.update', 'application::customer.customer', '{\"fields\":[\"openid\",\"nickname\",\"avatar\",\"name\",\"phone_number\",\"gender\",\"province\",\"city\",\"country\",\"language\"]}', '[]', '1', '2022-10-24 07:08:35', '2022-10-24 07:08:35');
INSERT INTO `strapi_permission` VALUES ('3292', 'plugins::content-manager.explorer.create', 'plugins::users-permissions.user', '{\"fields\":[\"username\",\"email\",\"provider\",\"password\",\"resetPasswordToken\",\"confirmationToken\",\"confirmed\",\"blocked\",\"role\",\"editable\",\"menuRole\",\"supper\",\"customer\",\"professor\"]}', '[]', '1', '2022-10-24 07:12:54', '2022-10-24 07:12:54');
INSERT INTO `strapi_permission` VALUES ('3293', 'plugins::content-manager.explorer.read', 'plugins::users-permissions.user', '{\"fields\":[\"username\",\"email\",\"provider\",\"password\",\"resetPasswordToken\",\"confirmationToken\",\"confirmed\",\"blocked\",\"role\",\"editable\",\"menuRole\",\"supper\",\"customer\",\"professor\"]}', '[]', '1', '2022-10-24 07:12:54', '2022-10-24 07:12:54');
INSERT INTO `strapi_permission` VALUES ('3294', 'plugins::content-manager.explorer.update', 'plugins::users-permissions.user', '{\"fields\":[\"username\",\"email\",\"provider\",\"password\",\"resetPasswordToken\",\"confirmationToken\",\"confirmed\",\"blocked\",\"role\",\"editable\",\"menuRole\",\"supper\",\"customer\",\"professor\"]}', '[]', '1', '2022-10-24 07:12:54', '2022-10-24 07:12:54');
INSERT INTO `strapi_permission` VALUES ('4645', 'plugins::content-manager.explorer.create', 'application::collect.collect', '{\"fields\":[\"type\",\"target\",\"remark\",\"user\"]}', '[]', '1', '2022-11-01 02:28:27', '2022-11-01 02:28:27');
INSERT INTO `strapi_permission` VALUES ('4646', 'plugins::content-manager.explorer.read', 'application::collect.collect', '{\"fields\":[\"type\",\"target\",\"remark\",\"user\"]}', '[]', '1', '2022-11-01 02:28:27', '2022-11-01 02:28:27');
INSERT INTO `strapi_permission` VALUES ('4647', 'plugins::content-manager.explorer.update', 'application::collect.collect', '{\"fields\":[\"type\",\"target\",\"remark\",\"user\"]}', '[]', '1', '2022-11-01 02:28:27', '2022-11-01 02:28:27');
INSERT INTO `strapi_permission` VALUES ('5012', 'plugins::content-manager.explorer.create', 'application::atnews.atnews', '{\"fields\":[\"title\",\"description\",\"content\",\"image\",\"video\",\"type\",\"view_count\",\"up_count\",\"is_top\",\"author\",\"collect_count\"]}', '[]', '1', '2022-11-04 00:44:46', '2022-11-04 00:44:46');
INSERT INTO `strapi_permission` VALUES ('5013', 'plugins::content-manager.explorer.read', 'application::atnews.atnews', '{\"fields\":[\"title\",\"description\",\"content\",\"image\",\"video\",\"type\",\"view_count\",\"up_count\",\"is_top\",\"author\",\"collect_count\"]}', '[]', '1', '2022-11-04 00:44:46', '2022-11-04 00:44:46');
INSERT INTO `strapi_permission` VALUES ('5014', 'plugins::content-manager.explorer.update', 'application::atnews.atnews', '{\"fields\":[\"title\",\"description\",\"content\",\"image\",\"video\",\"type\",\"view_count\",\"up_count\",\"is_top\",\"author\",\"collect_count\"]}', '[]', '1', '2022-11-04 00:44:46', '2022-11-04 00:44:46');
INSERT INTO `strapi_permission` VALUES ('5053', 'plugins::content-manager.explorer.create', 'application::professor.professor', '{\"fields\":[\"name\",\"description\",\"content\",\"image\",\"author\",\"sort\",\"state\",\"area\",\"phone\",\"collect_count\"]}', '[]', '1', '2022-11-04 01:32:52', '2022-11-04 01:32:52');
INSERT INTO `strapi_permission` VALUES ('5054', 'plugins::content-manager.explorer.read', 'application::professor.professor', '{\"fields\":[\"name\",\"description\",\"content\",\"image\",\"author\",\"sort\",\"state\",\"area\",\"phone\",\"collect_count\"]}', '[]', '1', '2022-11-04 01:32:52', '2022-11-04 01:32:52');
INSERT INTO `strapi_permission` VALUES ('5055', 'plugins::content-manager.explorer.update', 'application::professor.professor', '{\"fields\":[\"name\",\"description\",\"content\",\"image\",\"author\",\"sort\",\"state\",\"area\",\"phone\",\"collect_count\"]}', '[]', '1', '2022-11-04 01:32:52', '2022-11-04 01:32:52');
INSERT INTO `strapi_permission` VALUES ('5692', 'plugins::content-manager.explorer.create', 'application::chat.chat', '{\"fields\":[\"customer\",\"professor\",\"content\",\"type\",\"user\"]}', '[]', '1', '2022-11-05 04:06:45', '2022-11-05 04:06:45');
INSERT INTO `strapi_permission` VALUES ('5693', 'plugins::content-manager.explorer.read', 'application::chat.chat', '{\"fields\":[\"customer\",\"professor\",\"content\",\"type\",\"user\"]}', '[]', '1', '2022-11-05 04:06:45', '2022-11-05 04:06:45');
INSERT INTO `strapi_permission` VALUES ('5694', 'plugins::content-manager.explorer.update', 'application::chat.chat', '{\"fields\":[\"customer\",\"professor\",\"content\",\"type\",\"user\"]}', '[]', '1', '2022-11-05 04:06:45', '2022-11-05 04:06:45');
INSERT INTO `strapi_permission` VALUES ('5715', 'plugins::content-manager.explorer.create', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"images\",\"type\",\"author\",\"view_count\",\"videos\",\"state\",\"professor\",\"up_count\",\"is_delete\",\"auth_content\",\"collect_count\",\"customer\",\"reply_content\"]}', '[]', '1', '2022-11-05 07:46:21', '2022-11-05 07:46:21');
INSERT INTO `strapi_permission` VALUES ('5716', 'plugins::content-manager.explorer.read', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"images\",\"type\",\"author\",\"view_count\",\"videos\",\"state\",\"professor\",\"up_count\",\"is_delete\",\"auth_content\",\"collect_count\",\"customer\",\"reply_content\"]}', '[]', '1', '2022-11-05 07:46:21', '2022-11-05 07:46:21');
INSERT INTO `strapi_permission` VALUES ('5717', 'plugins::content-manager.explorer.update', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"images\",\"type\",\"author\",\"view_count\",\"videos\",\"state\",\"professor\",\"up_count\",\"is_delete\",\"auth_content\",\"collect_count\",\"customer\",\"reply_content\"]}', '[]', '1', '2022-11-05 07:46:21', '2022-11-05 07:46:21');
INSERT INTO `strapi_permission` VALUES ('5738', 'plugins::content-manager.explorer.create', 'application::config.config', '{\"fields\":[\"site_logo\",\"search_keywords\"]}', '[]', '1', '2022-11-05 09:28:19', '2022-11-05 09:28:19');
INSERT INTO `strapi_permission` VALUES ('5739', 'plugins::content-manager.explorer.read', 'application::config.config', '{\"fields\":[\"site_logo\",\"search_keywords\"]}', '[]', '1', '2022-11-05 09:28:19', '2022-11-05 09:28:19');
INSERT INTO `strapi_permission` VALUES ('5740', 'plugins::content-manager.explorer.update', 'application::config.config', '{\"fields\":[\"site_logo\",\"search_keywords\"]}', '[]', '1', '2022-11-05 09:28:19', '2022-11-05 09:28:19');
INSERT INTO `strapi_permission` VALUES ('5761', 'plugins::content-manager.explorer.delete', 'application::article.article', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5762', 'plugins::content-manager.explorer.delete', 'application::atnews.atnews', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5763', 'plugins::content-manager.explorer.delete', 'application::bulletin.bulletin', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5764', 'plugins::content-manager.explorer.delete', 'application::category.category', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5765', 'plugins::content-manager.explorer.delete', 'application::carousel.carousel', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5766', 'plugins::content-manager.explorer.delete', 'application::chat.chat', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5767', 'plugins::content-manager.explorer.delete', 'application::collect.collect', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5768', 'plugins::content-manager.explorer.delete', 'application::config.config', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5769', 'plugins::content-manager.explorer.delete', 'application::consult.consult', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5770', 'plugins::content-manager.explorer.delete', 'application::customer.customer', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5771', 'plugins::content-manager.explorer.delete', 'application::dict.dict', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5772', 'plugins::content-manager.explorer.delete', 'application::professor.professor', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5773', 'plugins::content-manager.explorer.delete', 'application::sys-menu.sys-menu', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5774', 'plugins::content-manager.explorer.delete', 'application::sys-role.sys-role', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5775', 'plugins::content-manager.explorer.delete', 'application::tags.tags', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5776', 'plugins::content-manager.explorer.delete', 'application::writer.writer', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5777', 'plugins::content-manager.explorer.delete', 'plugins::users-permissions.user', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5778', 'plugins::content-manager.explorer.publish', 'application::atnews.atnews', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5779', 'plugins::content-manager.explorer.publish', 'application::bulletin.bulletin', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');
INSERT INTO `strapi_permission` VALUES ('5780', 'plugins::content-manager.explorer.publish', 'application::config.config', '{}', '[]', '1', '2022-11-05 09:31:49', '2022-11-05 09:31:49');

-- ----------------------------
-- Table structure for strapi_role
-- ----------------------------
DROP TABLE IF EXISTS `strapi_role`;
CREATE TABLE `strapi_role` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `strapi_role_name_unique` (`name`),
  UNIQUE KEY `strapi_role_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of strapi_role
-- ----------------------------
INSERT INTO `strapi_role` VALUES ('1', 'Super Admin', 'strapi-super-admin', 'Super Admins can access and manage all features and settings.', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_role` VALUES ('2', 'Editor', 'strapi-editor', 'Editors can manage and publish contents including those of other users.', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_role` VALUES ('3', 'Author', 'strapi-author', 'Authors can manage the content they have created.', '2022-07-31 02:02:22', '2022-07-31 02:02:22');

-- ----------------------------
-- Table structure for strapi_users_roles
-- ----------------------------
DROP TABLE IF EXISTS `strapi_users_roles`;
CREATE TABLE `strapi_users_roles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `role_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of strapi_users_roles
-- ----------------------------
INSERT INTO `strapi_users_roles` VALUES ('1', '1', '1');

-- ----------------------------
-- Table structure for strapi_webhooks
-- ----------------------------
DROP TABLE IF EXISTS `strapi_webhooks`;
CREATE TABLE `strapi_webhooks` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `url` longtext,
  `headers` longtext,
  `events` longtext,
  `enabled` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of strapi_webhooks
-- ----------------------------

-- ----------------------------
-- Table structure for sys_menus
-- ----------------------------
DROP TABLE IF EXISTS `sys_menus`;
CREATE TABLE `sys_menus` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `perms` varchar(255) DEFAULT NULL,
  `type` int(11) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `orderNum` int(11) DEFAULT NULL,
  `editable` int(11) NOT NULL,
  `parent` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sys_menus
-- ----------------------------
INSERT INTO `sys_menus` VALUES ('1', '系统管理', null, null, '0', 'system', '99', '0', '0', null, null, '2021-11-20 13:38:46', '2022-10-22 09:11:52');
INSERT INTO `sys_menus` VALUES ('2', '管理员列表', 'sys/user', null, '1', 'admin', '1', '0', '1', null, null, '2021-11-20 13:38:46', '2021-11-20 13:38:46');
INSERT INTO `sys_menus` VALUES ('3', '角色管理', 'sys/role', null, '1', 'role', '2', '0', '1', null, null, '2021-11-20 13:38:46', '2021-11-20 13:38:46');
INSERT INTO `sys_menus` VALUES ('4', '菜单管理', 'sys/menu', null, '1', 'menu', '3', '0', '1', null, null, '2021-11-20 13:38:47', '2021-11-20 13:38:47');
INSERT INTO `sys_menus` VALUES ('15', '查看', null, 'sys:user:list,sys:user:info', '2', null, '0', '0', '2', null, null, '2021-11-20 13:38:47', '2021-11-20 13:38:47');
INSERT INTO `sys_menus` VALUES ('16', '新增', null, 'sys:user:save,sys:role:select', '2', null, '0', '0', '2', null, null, '2021-11-20 13:38:47', '2021-11-20 13:38:47');
INSERT INTO `sys_menus` VALUES ('17', '修改', null, 'sys:user:update,sys:role:select', '2', null, '0', '0', '2', null, null, '2021-11-20 13:38:47', '2021-11-20 13:38:47');
INSERT INTO `sys_menus` VALUES ('18', '删除', null, 'sys:user:delete', '2', null, '0', '0', '2', null, null, '2021-11-20 13:38:47', '2021-11-20 13:38:47');
INSERT INTO `sys_menus` VALUES ('19', '查看', null, 'sys:role:list,sys:role:info', '2', null, '0', '0', '3', null, null, '2021-11-20 13:38:47', '2021-11-20 13:38:47');
INSERT INTO `sys_menus` VALUES ('20', '新增', null, 'sys:role:save,sys:menu:list', '2', null, '0', '0', '3', null, null, '2021-11-20 13:38:47', '2021-11-20 13:38:47');
INSERT INTO `sys_menus` VALUES ('21', '修改', null, 'sys:role:update,sys:menu:list', '2', null, '0', '0', '3', null, null, '2021-11-20 13:38:47', '2021-11-20 13:38:47');
INSERT INTO `sys_menus` VALUES ('22', '删除', null, 'sys:role:delete', '2', null, '0', '0', '3', null, null, '2021-11-20 13:38:47', '2021-11-20 13:38:47');
INSERT INTO `sys_menus` VALUES ('23', '查看', null, 'sys:menu:list,sys:menu:info', '2', null, '0', '0', '4', null, null, '2021-11-20 13:38:47', '2021-11-20 13:38:47');
INSERT INTO `sys_menus` VALUES ('24', '新增', null, 'sys:menu:save,sys:menu:select', '2', null, '0', '0', '4', null, null, '2021-11-20 13:38:47', '2021-11-20 13:38:47');
INSERT INTO `sys_menus` VALUES ('25', '修改', null, 'sys:menu:update,sys:menu:select', '2', null, '0', '0', '4', null, null, '2021-11-20 13:38:47', '2021-11-20 13:38:47');
INSERT INTO `sys_menus` VALUES ('26', '删除', null, 'sys:menu:delete', '2', null, '0', '0', '4', null, null, '2021-11-20 13:38:47', '2021-11-20 13:38:47');
INSERT INTO `sys_menus` VALUES ('30', '媒体库', 'oss/oss', 'sys:oss:all', '1', 'oss', '6', '0', '1', null, null, '2021-11-20 13:38:47', '2021-11-29 09:54:50');
INSERT INTO `sys_menus` VALUES ('31', '贴吧管理', 'article/list', null, '1', 'editor', '2', '1', '0', null, null, '2021-11-20 06:57:04', '2022-10-20 11:37:19');
INSERT INTO `sys_menus` VALUES ('34', '品种管理', 'categories/list', null, '1', 'zonghe', '2', '1', '0', null, null, '2021-11-20 07:18:35', '2022-10-18 11:17:54');
INSERT INTO `sys_menus` VALUES ('52', '小程序设置', 'sys/site', null, '1', 'config', '8', '1', '1', null, null, '2022-08-22 05:51:35', '2022-10-15 09:12:25');
INSERT INTO `sys_menus` VALUES ('53', '专家管理', 'professor/list', null, '1', 'admin', '3', '1', '0', null, null, '2022-10-15 09:06:38', '2022-10-16 06:04:50');
INSERT INTO `sys_menus` VALUES ('54', '公告管理', 'bulletin/list', null, '1', 'tixing', '3', '1', '0', null, null, '2022-10-15 09:10:23', '2022-10-18 11:17:48');
INSERT INTO `sys_menus` VALUES ('55', '咨询/评论', 'consult/list', null, '1', 'pinglun', '4', '1', '0', null, null, '2022-10-15 09:13:27', '2022-10-16 06:59:49');
INSERT INTO `sys_menus` VALUES ('56', '审核', null, 'article:auth', '2', null, '0', '1', '31', null, null, '2022-10-16 03:10:47', '2022-10-20 10:59:10');
INSERT INTO `sys_menus` VALUES ('57', '标签管理', 'tags/list', null, '1', 'shoucang', '8', '1', '0', null, null, '2022-10-16 06:26:54', '2022-10-16 06:26:54');
INSERT INTO `sys_menus` VALUES ('59', '审核', null, 'consult:auth', '2', null, '0', '1', '55', null, null, '2022-10-17 10:40:04', '2022-10-17 10:40:04');
INSERT INTO `sys_menus` VALUES ('60', '回复', null, 'consult:reply', '2', null, '0', '1', '55', null, null, '2022-10-17 10:43:14', '2022-10-17 10:43:14');
INSERT INTO `sys_menus` VALUES ('61', '资讯管理', 'news/list', null, '1', 'editor', '1', '1', '0', null, null, '2022-10-20 11:37:02', '2022-10-20 11:37:02');
INSERT INTO `sys_menus` VALUES ('62', '轮播管理', 'carousel/list', null, '1', 'menu', '7', '1', '0', null, null, '2022-10-21 11:11:53', '2022-10-21 11:11:53');
INSERT INTO `sys_menus` VALUES ('63', '用户管理', 'customer/list', null, '1', 'user', '9', '1', '0', null, null, '2022-10-22 09:11:43', '2022-10-22 09:11:43');

-- ----------------------------
-- Table structure for sys_roles
-- ----------------------------
DROP TABLE IF EXISTS `sys_roles`;
CREATE TABLE `sys_roles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `roleName` varchar(255) DEFAULT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `alias` varchar(255) DEFAULT NULL,
  `editable` int(11) NOT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sys_roles
-- ----------------------------
INSERT INTO `sys_roles` VALUES ('1', '超级管理员', '超级管理员', 'supperAdmin', '0', '1', '1', '2021-11-22 07:36:19', '2021-11-23 02:30:10');
INSERT INTO `sys_roles` VALUES ('2', '文章编辑', null, null, '1', null, null, '2022-10-16 08:07:43', '2022-10-16 08:07:43');

-- ----------------------------
-- Table structure for sys_roles__menus
-- ----------------------------
DROP TABLE IF EXISTS `sys_roles__menus`;
CREATE TABLE `sys_roles__menus` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `sys_role_id` int(11) DEFAULT NULL,
  `sys-menu_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sys_roles__menus
-- ----------------------------
INSERT INTO `sys_roles__menus` VALUES ('1', '2', '1');
INSERT INTO `sys_roles__menus` VALUES ('2', '2', '3');
INSERT INTO `sys_roles__menus` VALUES ('3', '2', '4');
INSERT INTO `sys_roles__menus` VALUES ('4', '1', '1');
INSERT INTO `sys_roles__menus` VALUES ('5', '1', '2');
INSERT INTO `sys_roles__menus` VALUES ('6', '1', '4');
INSERT INTO `sys_roles__menus` VALUES ('7', '1', '3');
INSERT INTO `sys_roles__menus` VALUES ('8', '1', '5');
INSERT INTO `sys_roles__menus` VALUES ('9', '1', '6');
INSERT INTO `sys_roles__menus` VALUES ('10', '1', '7');
INSERT INTO `sys_roles__menus` VALUES ('11', '1', '8');
INSERT INTO `sys_roles__menus` VALUES ('12', '1', '9');
INSERT INTO `sys_roles__menus` VALUES ('13', '1', '10');
INSERT INTO `sys_roles__menus` VALUES ('14', '1', '11');
INSERT INTO `sys_roles__menus` VALUES ('15', '1', '12');
INSERT INTO `sys_roles__menus` VALUES ('16', '1', '13');
INSERT INTO `sys_roles__menus` VALUES ('17', '1', '14');
INSERT INTO `sys_roles__menus` VALUES ('18', '1', '15');
INSERT INTO `sys_roles__menus` VALUES ('19', '1', '16');
INSERT INTO `sys_roles__menus` VALUES ('20', '1', '18');
INSERT INTO `sys_roles__menus` VALUES ('21', '1', '17');
INSERT INTO `sys_roles__menus` VALUES ('22', '1', '19');
INSERT INTO `sys_roles__menus` VALUES ('23', '1', '20');
INSERT INTO `sys_roles__menus` VALUES ('24', '1', '21');
INSERT INTO `sys_roles__menus` VALUES ('25', '1', '22');
INSERT INTO `sys_roles__menus` VALUES ('26', '1', '23');
INSERT INTO `sys_roles__menus` VALUES ('27', '1', '24');
INSERT INTO `sys_roles__menus` VALUES ('28', '1', '25');
INSERT INTO `sys_roles__menus` VALUES ('29', '1', '26');
INSERT INTO `sys_roles__menus` VALUES ('30', '1', '27');
INSERT INTO `sys_roles__menus` VALUES ('31', '1', '29');
INSERT INTO `sys_roles__menus` VALUES ('32', '1', '30');
INSERT INTO `sys_roles__menus` VALUES ('33', '1', '31');
INSERT INTO `sys_roles__menus` VALUES ('34', '1', '33');
INSERT INTO `sys_roles__menus` VALUES ('35', '1', '34');
INSERT INTO `sys_roles__menus` VALUES ('36', '1', '36');
INSERT INTO `sys_roles__menus` VALUES ('37', '2', '2');
INSERT INTO `sys_roles__menus` VALUES ('38', '3', '33');
INSERT INTO `sys_roles__menus` VALUES ('39', '3', '36');
INSERT INTO `sys_roles__menus` VALUES ('40', '3', '31');
INSERT INTO `sys_roles__menus` VALUES ('41', '4', '33');
INSERT INTO `sys_roles__menus` VALUES ('42', '4', '36');
INSERT INTO `sys_roles__menus` VALUES ('43', '4', '-666666');
INSERT INTO `sys_roles__menus` VALUES ('44', '4', '31');
INSERT INTO `sys_roles__menus` VALUES ('48', '5', '-666666');
INSERT INTO `sys_roles__menus` VALUES ('53', '5', '-666666');
INSERT INTO `sys_roles__menus` VALUES ('54', '2', '31');
INSERT INTO `sys_roles__menus` VALUES ('55', '2', '33');
INSERT INTO `sys_roles__menus` VALUES ('56', '2', '56');
INSERT INTO `sys_roles__menus` VALUES ('57', '2', '34');
INSERT INTO `sys_roles__menus` VALUES ('58', '2', '45');
INSERT INTO `sys_roles__menus` VALUES ('59', '2', '15');
INSERT INTO `sys_roles__menus` VALUES ('60', '2', '16');
INSERT INTO `sys_roles__menus` VALUES ('61', '2', '17');
INSERT INTO `sys_roles__menus` VALUES ('62', '2', '18');
INSERT INTO `sys_roles__menus` VALUES ('63', '2', '19');
INSERT INTO `sys_roles__menus` VALUES ('64', '2', '20');
INSERT INTO `sys_roles__menus` VALUES ('65', '2', '21');
INSERT INTO `sys_roles__menus` VALUES ('66', '2', '22');
INSERT INTO `sys_roles__menus` VALUES ('67', '2', '23');
INSERT INTO `sys_roles__menus` VALUES ('68', '2', '24');
INSERT INTO `sys_roles__menus` VALUES ('69', '2', '25');
INSERT INTO `sys_roles__menus` VALUES ('70', '2', '26');
INSERT INTO `sys_roles__menus` VALUES ('71', '2', '30');
INSERT INTO `sys_roles__menus` VALUES ('72', '2', '52');
INSERT INTO `sys_roles__menus` VALUES ('73', '2', '-666666');

-- ----------------------------
-- Table structure for tags
-- ----------------------------
DROP TABLE IF EXISTS `tags`;
CREATE TABLE `tags` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `value` varchar(255) DEFAULT NULL,
  `sort` int(11) DEFAULT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of tags
-- ----------------------------
INSERT INTO `tags` VALUES ('1', 'test', 'tags_all', 'ccssss', '100', null, null, null, '2022-10-16 06:49:16', '2022-10-16 06:55:06');
INSERT INTO `tags` VALUES ('2', '标签', 'tags_all', 'dddd', '100', null, null, null, '2022-10-16 06:57:28', '2022-10-16 06:57:28');
INSERT INTO `tags` VALUES ('3', '标签', 'tags_all', 'aaaa', '100', null, null, null, '2022-10-16 06:57:35', '2022-10-16 06:57:35');

-- ----------------------------
-- Table structure for upload_file
-- ----------------------------
DROP TABLE IF EXISTS `upload_file`;
CREATE TABLE `upload_file` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `alternativeText` varchar(255) DEFAULT NULL,
  `caption` varchar(255) DEFAULT NULL,
  `width` int(11) DEFAULT NULL,
  `height` int(11) DEFAULT NULL,
  `formats` longtext,
  `hash` varchar(255) NOT NULL,
  `ext` varchar(255) DEFAULT NULL,
  `mime` varchar(255) NOT NULL,
  `size` decimal(10,2) NOT NULL,
  `url` varchar(255) NOT NULL,
  `previewUrl` varchar(255) DEFAULT NULL,
  `provider` varchar(255) NOT NULL,
  `provider_metadata` longtext,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=106 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of upload_file
-- ----------------------------
INSERT INTO `upload_file` VALUES ('13', '1597376079.png', null, null, '1040', '745', '{\"thumbnail\":{\"name\":\"thumbnail_1597376079.png\",\"hash\":\"thumbnail_1597376079_08d3e0f6cb\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":218,\"height\":156,\"size\":61.22,\"path\":null,\"url\":\"/uploads/thumbnail_1597376079_08d3e0f6cb.png\"},\"large\":{\"name\":\"large_1597376079.png\",\"hash\":\"large_1597376079_08d3e0f6cb\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":1000,\"height\":716,\"size\":1642.27,\"path\":null,\"url\":\"/uploads/large_1597376079_08d3e0f6cb.png\"},\"medium\":{\"name\":\"medium_1597376079.png\",\"hash\":\"medium_1597376079_08d3e0f6cb\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":750,\"height\":537,\"size\":885.24,\"path\":null,\"url\":\"/uploads/medium_1597376079_08d3e0f6cb.png\"},\"small\":{\"name\":\"small_1597376079.png\",\"hash\":\"small_1597376079_08d3e0f6cb\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":500,\"height\":358,\"size\":362.07,\"path\":null,\"url\":\"/uploads/small_1597376079_08d3e0f6cb.png\"}}', '1597376079_08d3e0f6cb', '.png', 'image/png', '1786.80', '/uploads/1597376079_08d3e0f6cb.png', null, 'local', null, null, null, '2022-08-02 01:45:30', '2022-08-02 01:45:30');
INSERT INTO `upload_file` VALUES ('14', '1597376079.png', null, null, '1040', '745', '{\"thumbnail\":{\"name\":\"thumbnail_1597376079.png\",\"hash\":\"thumbnail_1597376079_8657c53792\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":218,\"height\":156,\"size\":61.22,\"path\":null,\"url\":\"/uploads/thumbnail_1597376079_8657c53792.png\"},\"large\":{\"name\":\"large_1597376079.png\",\"hash\":\"large_1597376079_8657c53792\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":1000,\"height\":716,\"size\":1642.27,\"path\":null,\"url\":\"/uploads/large_1597376079_8657c53792.png\"},\"medium\":{\"name\":\"medium_1597376079.png\",\"hash\":\"medium_1597376079_8657c53792\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":750,\"height\":537,\"size\":885.24,\"path\":null,\"url\":\"/uploads/medium_1597376079_8657c53792.png\"},\"small\":{\"name\":\"small_1597376079.png\",\"hash\":\"small_1597376079_8657c53792\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":500,\"height\":358,\"size\":362.07,\"path\":null,\"url\":\"/uploads/small_1597376079_8657c53792.png\"}}', '1597376079_8657c53792', '.png', 'image/png', '1786.80', '/uploads/1597376079_8657c53792.png', null, 'local', null, null, null, '2022-08-02 01:47:15', '2022-08-02 01:47:15');
INSERT INTO `upload_file` VALUES ('15', '1558079376.jpg', null, null, '500', '353', '{\"thumbnail\":{\"name\":\"thumbnail_1558079376.jpg\",\"hash\":\"thumbnail_1558079376_e7a2a2e58b\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":221,\"height\":156,\"size\":7.57,\"path\":null,\"url\":\"/uploads/thumbnail_1558079376_e7a2a2e58b.jpg\"}}', '1558079376_e7a2a2e58b', '.jpg', 'image/jpeg', '32.30', '/uploads/1558079376_e7a2a2e58b.jpg', null, 'local', null, null, null, '2022-08-02 02:29:07', '2022-08-02 02:29:07');
INSERT INTO `upload_file` VALUES ('16', '1628651847.jpg', null, null, '3310', '2340', '{\"thumbnail\":{\"name\":\"thumbnail_1628651847.jpg\",\"hash\":\"thumbnail_1628651847_d26a85eaa7\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":221,\"height\":156,\"size\":6.53,\"path\":null,\"url\":\"/uploads/thumbnail_1628651847_d26a85eaa7.jpg\"},\"large\":{\"name\":\"large_1628651847.jpg\",\"hash\":\"large_1628651847_d26a85eaa7\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":1000,\"height\":707,\"size\":90.14,\"path\":null,\"url\":\"/uploads/large_1628651847_d26a85eaa7.jpg\"},\"medium\":{\"name\":\"medium_1628651847.jpg\",\"hash\":\"medium_1628651847_d26a85eaa7\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":530,\"size\":51.65,\"path\":null,\"url\":\"/uploads/medium_1628651847_d26a85eaa7.jpg\"},\"small\":{\"name\":\"small_1628651847.jpg\",\"hash\":\"small_1628651847_d26a85eaa7\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":353,\"size\":25.56,\"path\":null,\"url\":\"/uploads/small_1628651847_d26a85eaa7.jpg\"}}', '1628651847_d26a85eaa7', '.jpg', 'image/jpeg', '842.63', '/uploads/1628651847_d26a85eaa7.jpg', null, 'local', null, null, null, '2022-08-02 02:29:24', '2022-08-02 02:29:24');
INSERT INTO `upload_file` VALUES ('17', '1594885857.jpg', null, null, '4964', '3520', '{\"thumbnail\":{\"name\":\"thumbnail_1594885857.jpg\",\"hash\":\"thumbnail_1594885857_d0055f1067\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":220,\"height\":156,\"size\":6.58,\"path\":null,\"url\":\"/uploads/thumbnail_1594885857_d0055f1067.jpg\"},\"large\":{\"name\":\"large_1594885857.jpg\",\"hash\":\"large_1594885857_d0055f1067\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":1000,\"height\":709,\"size\":83.82,\"path\":null,\"url\":\"/uploads/large_1594885857_d0055f1067.jpg\"},\"medium\":{\"name\":\"medium_1594885857.jpg\",\"hash\":\"medium_1594885857_d0055f1067\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":532,\"size\":51.11,\"path\":null,\"url\":\"/uploads/medium_1594885857_d0055f1067.jpg\"},\"small\":{\"name\":\"small_1594885857.jpg\",\"hash\":\"small_1594885857_d0055f1067\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":355,\"size\":23.93,\"path\":null,\"url\":\"/uploads/small_1594885857_d0055f1067.jpg\"}}', '1594885857_d0055f1067', '.jpg', 'image/jpeg', '1850.59', '/uploads/1594885857_d0055f1067.jpg', null, 'local', null, null, null, '2022-08-02 02:29:52', '2022-08-02 02:29:52');
INSERT INTO `upload_file` VALUES ('18', '1558079301.jpg', null, null, '350', '494', '{\"thumbnail\":{\"name\":\"thumbnail_1558079301.jpg\",\"hash\":\"thumbnail_1558079301_e5ca2a66e7\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":111,\"height\":156,\"size\":4.35,\"path\":null,\"url\":\"/uploads/thumbnail_1558079301_e5ca2a66e7.jpg\"}}', '1558079301_e5ca2a66e7', '.jpg', 'image/jpeg', '34.75', '/uploads/1558079301_e5ca2a66e7.jpg', null, 'local', null, null, null, '2022-08-02 02:30:12', '2022-08-02 02:30:12');
INSERT INTO `upload_file` VALUES ('19', '1561514667.png', null, null, '744', '683', '{\"thumbnail\":{\"name\":\"thumbnail_1561514667.png\",\"hash\":\"thumbnail_1561514667_6b34604246\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":170,\"height\":156,\"size\":58.46,\"path\":null,\"url\":\"/uploads/thumbnail_1561514667_6b34604246.png\"},\"small\":{\"name\":\"small_1561514667.png\",\"hash\":\"small_1561514667_6b34604246\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":500,\"height\":459,\"size\":451.48,\"path\":null,\"url\":\"/uploads/small_1561514667_6b34604246.png\"}}', '1561514667_6b34604246', '.png', 'image/png', '697.95', '/uploads/1561514667_6b34604246.png', null, 'local', null, null, null, '2022-08-22 01:40:22', '2022-08-22 01:40:22');
INSERT INTO `upload_file` VALUES ('20', '1445918075.jpg', null, null, '960', '549', '{\"thumbnail\":{\"name\":\"thumbnail_1445918075.jpg\",\"hash\":\"thumbnail_1445918075_93f3c5657f\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":245,\"height\":140,\"size\":13.43,\"path\":null,\"url\":\"/uploads/thumbnail_1445918075_93f3c5657f.jpg\"},\"medium\":{\"name\":\"medium_1445918075.jpg\",\"hash\":\"medium_1445918075_93f3c5657f\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":429,\"size\":99.06,\"path\":null,\"url\":\"/uploads/medium_1445918075_93f3c5657f.jpg\"},\"small\":{\"name\":\"small_1445918075.jpg\",\"hash\":\"small_1445918075_93f3c5657f\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":286,\"size\":49.2,\"path\":null,\"url\":\"/uploads/small_1445918075_93f3c5657f.jpg\"}}', '1445918075_93f3c5657f', '.jpg', 'image/jpeg', '146.26', '/uploads/1445918075_93f3c5657f.jpg', null, 'local', null, null, null, '2022-08-22 02:18:05', '2022-08-22 02:18:05');
INSERT INTO `upload_file` VALUES ('21', '1447873107.jpg', null, null, '960', '523', '{\"thumbnail\":{\"name\":\"thumbnail_1447873107.jpg\",\"hash\":\"thumbnail_1447873107_3bd4c3730a\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":245,\"height\":133,\"size\":10.71,\"path\":null,\"url\":\"/uploads/thumbnail_1447873107_3bd4c3730a.jpg\"},\"medium\":{\"name\":\"medium_1447873107.jpg\",\"hash\":\"medium_1447873107_3bd4c3730a\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":409,\"size\":78.14,\"path\":null,\"url\":\"/uploads/medium_1447873107_3bd4c3730a.jpg\"},\"small\":{\"name\":\"small_1447873107.jpg\",\"hash\":\"small_1447873107_3bd4c3730a\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":272,\"size\":38.25,\"path\":null,\"url\":\"/uploads/small_1447873107_3bd4c3730a.jpg\"}}', '1447873107_3bd4c3730a', '.jpg', 'image/jpeg', '117.40', '/uploads/1447873107_3bd4c3730a.jpg', null, 'local', null, null, null, '2022-08-22 02:27:26', '2022-08-22 02:27:26');
INSERT INTO `upload_file` VALUES ('22', '1445918075.jpg', null, null, '960', '549', '{\"thumbnail\":{\"name\":\"thumbnail_1445918075.jpg\",\"hash\":\"thumbnail_1445918075_2fb7f2dad5\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":245,\"height\":140,\"size\":13.43,\"path\":null,\"url\":\"/uploads/thumbnail_1445918075_2fb7f2dad5.jpg\"},\"medium\":{\"name\":\"medium_1445918075.jpg\",\"hash\":\"medium_1445918075_2fb7f2dad5\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":429,\"size\":99.06,\"path\":null,\"url\":\"/uploads/medium_1445918075_2fb7f2dad5.jpg\"},\"small\":{\"name\":\"small_1445918075.jpg\",\"hash\":\"small_1445918075_2fb7f2dad5\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":286,\"size\":49.2,\"path\":null,\"url\":\"/uploads/small_1445918075_2fb7f2dad5.jpg\"}}', '1445918075_2fb7f2dad5', '.jpg', 'image/jpeg', '146.26', '/uploads/1445918075_2fb7f2dad5.jpg', null, 'local', null, null, null, '2022-08-22 02:44:42', '2022-08-22 02:44:42');
INSERT INTO `upload_file` VALUES ('23', 'test_2.png', null, null, '1176', '916', '{\"thumbnail\":{\"name\":\"thumbnail_test_2.png\",\"hash\":\"thumbnail_test_2_d794299c8d\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":200,\"height\":156,\"size\":69.22,\"path\":null,\"url\":\"/uploads/thumbnail_test_2_d794299c8d.png\"},\"large\":{\"name\":\"large_test_2.png\",\"hash\":\"large_test_2_d794299c8d\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":1000,\"height\":779,\"size\":1308.65,\"path\":null,\"url\":\"/uploads/large_test_2_d794299c8d.png\"},\"medium\":{\"name\":\"medium_test_2.png\",\"hash\":\"medium_test_2_d794299c8d\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":750,\"height\":584,\"size\":777.57,\"path\":null,\"url\":\"/uploads/medium_test_2_d794299c8d.png\"},\"small\":{\"name\":\"small_test_2.png\",\"hash\":\"small_test_2_d794299c8d\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":500,\"height\":389,\"size\":371.06,\"path\":null,\"url\":\"/uploads/small_test_2_d794299c8d.png\"}}', 'test_2_d794299c8d', '.png', 'image/png', '1136.12', '/uploads/test_2_d794299c8d.png', null, 'local', null, null, null, '2022-08-22 03:00:44', '2022-08-22 03:00:44');
INSERT INTO `upload_file` VALUES ('24', 'logo.png', null, null, '756', '92', '{\"thumbnail\":{\"name\":\"thumbnail_logo.png\",\"hash\":\"thumbnail_logo_fa88fd247b\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":245,\"height\":30,\"size\":22.45,\"path\":null,\"url\":\"/uploads/thumbnail_logo_fa88fd247b.png\"},\"medium\":{\"name\":\"medium_logo.png\",\"hash\":\"medium_logo_fa88fd247b\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":750,\"height\":91,\"size\":156.69,\"path\":null,\"url\":\"/uploads/medium_logo_fa88fd247b.png\"},\"small\":{\"name\":\"small_logo.png\",\"hash\":\"small_logo_fa88fd247b\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":500,\"height\":61,\"size\":77.27,\"path\":null,\"url\":\"/uploads/small_logo_fa88fd247b.png\"}}', 'logo_fa88fd247b', '.png', 'image/png', '107.94', '/uploads/logo_fa88fd247b.png', null, 'local', null, null, null, '2022-08-22 06:10:58', '2022-08-22 06:10:58');
INSERT INTO `upload_file` VALUES ('25', '20220624063846_63997.png', null, null, '1193', '796', '{\"thumbnail\":{\"name\":\"thumbnail_20220624063846_63997.png\",\"hash\":\"thumbnail_20220624063846_63997_a6c1a8b8a8\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":234,\"height\":156,\"size\":91.73,\"path\":null,\"url\":\"/uploads/thumbnail_20220624063846_63997_a6c1a8b8a8.png\"},\"large\":{\"name\":\"large_20220624063846_63997.png\",\"hash\":\"large_20220624063846_63997_a6c1a8b8a8\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":1000,\"height\":667,\"size\":1223.24,\"path\":null,\"url\":\"/uploads/large_20220624063846_63997_a6c1a8b8a8.png\"},\"medium\":{\"name\":\"medium_20220624063846_63997.png\",\"hash\":\"medium_20220624063846_63997_a6c1a8b8a8\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":750,\"height\":500,\"size\":745.22,\"path\":null,\"url\":\"/uploads/medium_20220624063846_63997_a6c1a8b8a8.png\"},\"small\":{\"name\":\"small_20220624063846_63997.png\",\"hash\":\"small_20220624063846_63997_a6c1a8b8a8\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":500,\"height\":334,\"size\":364.94,\"path\":null,\"url\":\"/uploads/small_20220624063846_63997_a6c1a8b8a8.png\"}}', '20220624063846_63997_a6c1a8b8a8', '.png', 'image/png', '853.67', '/uploads/20220624063846_63997_a6c1a8b8a8.png', null, 'local', null, null, null, '2022-08-23 08:40:07', '2022-08-23 08:40:07');
INSERT INTO `upload_file` VALUES ('26', 't2.png', null, null, '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t2.png\",\"hash\":\"thumbnail_t2_67236542e2\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":7.7,\"path\":null,\"url\":\"/uploads/thumbnail_t2_67236542e2.png\"}}', 't2_67236542e2', '.png', 'image/png', '8.06', '/uploads/t2_67236542e2.png', null, 'local', null, null, null, '2022-10-16 06:20:31', '2022-10-16 06:20:31');
INSERT INTO `upload_file` VALUES ('27', 't2.png', null, null, '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t2.png\",\"hash\":\"thumbnail_t2_90de347603\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":7.7,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_t2_90de347603.png\"}}', 't2_90de347603', '.png', 'image/png', '8.06', 'http://microripples.cn:19999/public/agaid/t2_90de347603.png', null, 'minio-ce', null, null, null, '2022-10-16 07:32:17', '2022-10-16 07:32:17');
INSERT INTO `upload_file` VALUES ('28', 't1.png', null, null, '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t1.png\",\"hash\":\"thumbnail_t1_98a2b65c5e\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":6.96,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_t1_98a2b65c5e.png\"}}', 't1_98a2b65c5e', '.png', 'image/png', '6.80', 'http://microripples.cn:19999/public/agaid/t1_98a2b65c5e.png', null, 'minio-ce', null, null, null, '2022-10-18 11:48:22', '2022-10-18 11:48:22');
INSERT INTO `upload_file` VALUES ('29', 't1.png', null, null, '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t1.png\",\"hash\":\"thumbnail_t1_fefe044e4f\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":6.96,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_t1_fefe044e4f.png\"}}', 't1_fefe044e4f', '.png', 'image/png', '6.80', 'http://microripples.cn:19999/public/agaid/t1_fefe044e4f.png', null, 'minio-ce', null, null, null, '2022-10-18 11:49:45', '2022-10-18 11:49:45');
INSERT INTO `upload_file` VALUES ('30', 't1.png', null, null, '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t1.png\",\"hash\":\"thumbnail_t1_8e8676d42d\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":6.96,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_t1_8e8676d42d.png\"}}', 't1_8e8676d42d', '.png', 'image/png', '6.80', 'http://microripples.cn:19999/public/agaid/t1_8e8676d42d.png', null, 'minio-ce', null, null, null, '2022-10-18 11:56:58', '2022-10-18 11:56:58');
INSERT INTO `upload_file` VALUES ('31', 't1.png', null, null, '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t1.png\",\"hash\":\"thumbnail_t1_2fee53300c\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":6.96,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_t1_2fee53300c.png\"}}', 't1_2fee53300c', '.png', 'image/png', '6.80', 'http://microripples.cn:19999/public/agaid/t1_2fee53300c.png', null, 'minio-ce', null, null, null, '2022-10-18 12:05:33', '2022-10-18 12:05:33');
INSERT INTO `upload_file` VALUES ('32', 'empty.png', null, null, '570', '300', '{\"thumbnail\":{\"name\":\"thumbnail_empty.png\",\"hash\":\"thumbnail_empty_72c9319858\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":245,\"height\":129,\"size\":27,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_empty_72c9319858.png\"},\"small\":{\"name\":\"small_empty.png\",\"hash\":\"small_empty_72c9319858\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":500,\"height\":263,\"size\":71.4,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/small_empty_72c9319858.png\"}}', 'empty_72c9319858', '.png', 'image/png', '9.67', 'http://microripples.cn:19999/public/agaid/empty_72c9319858.png', null, 'minio-ce', null, null, null, '2022-10-18 12:12:34', '2022-10-18 12:12:34');
INSERT INTO `upload_file` VALUES ('33', 'empty.png', null, null, '570', '300', '{\"thumbnail\":{\"name\":\"thumbnail_empty.png\",\"hash\":\"thumbnail_empty_2fe8eb2377\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":245,\"height\":129,\"size\":27,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_empty_2fe8eb2377.png\"},\"small\":{\"name\":\"small_empty.png\",\"hash\":\"small_empty_2fe8eb2377\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":500,\"height\":263,\"size\":71.4,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/small_empty_2fe8eb2377.png\"}}', 'empty_2fe8eb2377', '.png', 'image/png', '9.67', 'http://microripples.cn:19999/public/agaid/empty_2fe8eb2377.png', null, 'minio-ce', null, null, null, '2022-10-18 12:12:52', '2022-10-18 12:12:52');
INSERT INTO `upload_file` VALUES ('34', 't3.png', null, null, '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t3.png\",\"hash\":\"thumbnail_t3_e7aaae20c7\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":5.13,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_t3_e7aaae20c7.png\"}}', 't3_e7aaae20c7', '.png', 'image/png', '5.21', 'http://microripples.cn:19999/public/agaid/t3_e7aaae20c7.png', null, 'minio-ce', null, null, null, '2022-10-18 12:39:34', '2022-10-18 12:39:34');
INSERT INTO `upload_file` VALUES ('35', '机票.png', null, null, '120', '120', null, '_b75c49ded5', '.png', 'image/png', '2.84', 'http://microripples.cn:19999/public/agaid/_b75c49ded5.png', null, 'minio-ce', null, null, null, '2022-10-18 12:39:53', '2022-10-18 12:39:53');
INSERT INTO `upload_file` VALUES ('36', '1709_thumb_G_1562022121425.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_1709_thumb_G_1562022121425.jpg\",\"hash\":\"thumbnail_1709_thumb_G_1562022121425_53532efdfb\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_1709_thumb_G_1562022121425_53532efdfb.jpg\"}}', '1709_thumb_G_1562022121425_53532efdfb', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/1709_thumb_G_1562022121425_53532efdfb.jpg', null, 'minio-ce', null, null, null, '2022-10-18 12:40:10', '2022-10-18 12:40:10');
INSERT INTO `upload_file` VALUES ('37', 't1.png', null, null, '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t1.png\",\"hash\":\"thumbnail_t1_d471a3aee1\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":6.96,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_t1_d471a3aee1.png\"}}', 't1_d471a3aee1', '.png', 'image/png', '6.80', 'http://microripples.cn:19999/public/agaid/t1_d471a3aee1.png', null, 'minio-ce', null, null, null, '2022-10-18 12:50:53', '2022-10-18 12:50:53');
INSERT INTO `upload_file` VALUES ('38', 'qrcode.png', null, null, '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_qrcode.png\",\"hash\":\"thumbnail_qrcode_d6abe88569\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":16.33,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_qrcode_d6abe88569.png\"}}', 'qrcode_d6abe88569', '.png', 'image/png', '3.26', 'http://microripples.cn:19999/public/agaid/qrcode_d6abe88569.png', null, 'minio-ce', null, null, null, '2022-10-21 05:52:01', '2022-10-21 05:52:01');
INSERT INTO `upload_file` VALUES ('39', 't1.png', null, null, '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t1.png\",\"hash\":\"thumbnail_t1_2123d5bb89\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":6.96,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_t1_2123d5bb89.png\"}}', 't1_2123d5bb89', '.png', 'image/png', '6.80', 'http://microripples.cn:19999/public/agaid/t1_2123d5bb89.png', null, 'minio-ce', null, null, null, '2022-10-21 05:52:04', '2022-10-21 05:52:04');
INSERT INTO `upload_file` VALUES ('40', 'thanks_4a347cf29f.png', null, null, '107', '107', null, 'thanks_4a347cf29f_3fdf514167', '.png', 'image/png', '1.83', 'http://microripples.cn:19999/public/agaid/thanks_4a347cf29f_3fdf514167.png', null, 'minio-ce', null, null, null, '2022-10-22 03:03:37', '2022-10-22 03:03:37');
INSERT INTO `upload_file` VALUES ('41', 't2.png', null, null, '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t2.png\",\"hash\":\"thumbnail_t2_8b1a95728c\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":7.7,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_t2_8b1a95728c.png\"}}', 't2_8b1a95728c', '.png', 'image/png', '8.06', 'http://microripples.cn:19999/public/agaid/t2_8b1a95728c.png', null, 'minio-ce', null, null, null, '2022-10-22 03:15:53', '2022-10-22 03:15:53');
INSERT INTO `upload_file` VALUES ('42', 't1.png', null, null, '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t1.png\",\"hash\":\"thumbnail_t1_33eb277171\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":6.96,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_t1_33eb277171.png\"}}', 't1_33eb277171', '.png', 'image/png', '6.80', 'http://microripples.cn:19999/public/agaid/t1_33eb277171.png', null, 'minio-ce', null, null, null, '2022-10-22 03:15:53', '2022-10-22 03:15:53');
INSERT INTO `upload_file` VALUES ('43', 't3.png', null, null, '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t3.png\",\"hash\":\"thumbnail_t3_62d7581f8d\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":5.13,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_t3_62d7581f8d.png\"}}', 't3_62d7581f8d', '.png', 'image/png', '5.21', 'http://microripples.cn:19999/public/agaid/t3_62d7581f8d.png', null, 'minio-ce', null, null, null, '2022-10-22 03:21:23', '2022-10-22 03:21:23');
INSERT INTO `upload_file` VALUES ('44', 'f1002ea160b496b8a0c6669cb9b33e4c.mp4', null, null, null, null, null, 'f1002ea160b496b8a0c6669cb9b33e4c_579178537d', '.mp4', 'video/mp4', '1790.87', 'http://microripples.cn:19999/public/agaid/f1002ea160b496b8a0c6669cb9b33e4c_579178537d.mp4', null, 'minio-ce', null, null, null, '2022-10-22 04:38:27', '2022-10-22 04:38:27');
INSERT INTO `upload_file` VALUES ('45', 'lnN3PcLPavYG2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_lnN3PcLPavYG2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_ln_N3_Pc_L_Pav_YG_2f1aac650c5eec64c5c9fe8351b07f89_932b3cb714\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_ln_N3_Pc_L_Pav_YG_2f1aac650c5eec64c5c9fe8351b07f89_932b3cb714.jpg\"}}', 'ln_N3_Pc_L_Pav_YG_2f1aac650c5eec64c5c9fe8351b07f89_932b3cb714', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/ln_N3_Pc_L_Pav_YG_2f1aac650c5eec64c5c9fe8351b07f89_932b3cb714.jpg', null, 'minio-ce', null, null, null, '2022-11-01 09:00:19', '2022-11-01 09:00:19');
INSERT INTO `upload_file` VALUES ('46', 'Y2K97vQRTVuC2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_Y2K97vQRTVuC2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_Y2_K97v_QRT_Vu_C2f1aac650c5eec64c5c9fe8351b07f89_cd4dd25752\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_Y2_K97v_QRT_Vu_C2f1aac650c5eec64c5c9fe8351b07f89_cd4dd25752.jpg\"}}', 'Y2_K97v_QRT_Vu_C2f1aac650c5eec64c5c9fe8351b07f89_cd4dd25752', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/Y2_K97v_QRT_Vu_C2f1aac650c5eec64c5c9fe8351b07f89_cd4dd25752.jpg', null, 'minio-ce', null, null, null, '2022-11-01 09:12:47', '2022-11-01 09:12:47');
INSERT INTO `upload_file` VALUES ('47', 'ghfqRgyI6JzC2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_ghfqRgyI6JzC2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_ghfq_Rgy_I6_Jz_C2f1aac650c5eec64c5c9fe8351b07f89_56488448da\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_ghfq_Rgy_I6_Jz_C2f1aac650c5eec64c5c9fe8351b07f89_56488448da.jpg\"}}', 'ghfq_Rgy_I6_Jz_C2f1aac650c5eec64c5c9fe8351b07f89_56488448da', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/ghfq_Rgy_I6_Jz_C2f1aac650c5eec64c5c9fe8351b07f89_56488448da.jpg', null, 'minio-ce', null, null, null, '2022-11-01 09:13:36', '2022-11-01 09:13:36');
INSERT INTO `upload_file` VALUES ('48', 'kIArTn7H3G0k2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_kIArTn7H3G0k2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_k_I_Ar_Tn7_H3_G0k2f1aac650c5eec64c5c9fe8351b07f89_847c541d89\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_k_I_Ar_Tn7_H3_G0k2f1aac650c5eec64c5c9fe8351b07f89_847c541d89.jpg\"}}', 'k_I_Ar_Tn7_H3_G0k2f1aac650c5eec64c5c9fe8351b07f89_847c541d89', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/k_I_Ar_Tn7_H3_G0k2f1aac650c5eec64c5c9fe8351b07f89_847c541d89.jpg', null, 'minio-ce', null, null, null, '2022-11-01 09:14:00', '2022-11-01 09:14:00');
INSERT INTO `upload_file` VALUES ('49', 'VWpyTDEGpngg2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_VWpyTDEGpngg2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_V_Wpy_TDE_Gpngg2f1aac650c5eec64c5c9fe8351b07f89_c592c2a611\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_V_Wpy_TDE_Gpngg2f1aac650c5eec64c5c9fe8351b07f89_c592c2a611.jpg\"}}', 'V_Wpy_TDE_Gpngg2f1aac650c5eec64c5c9fe8351b07f89_c592c2a611', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/V_Wpy_TDE_Gpngg2f1aac650c5eec64c5c9fe8351b07f89_c592c2a611.jpg', null, 'minio-ce', null, null, null, '2022-11-01 09:16:02', '2022-11-01 09:16:02');
INSERT INTO `upload_file` VALUES ('50', '6j6EODCGx7pt2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_6j6EODCGx7pt2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_6j6_EODC_Gx7pt2f1aac650c5eec64c5c9fe8351b07f89_6d7fca3bc7\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_6j6_EODC_Gx7pt2f1aac650c5eec64c5c9fe8351b07f89_6d7fca3bc7.jpg\"}}', '6j6_EODC_Gx7pt2f1aac650c5eec64c5c9fe8351b07f89_6d7fca3bc7', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/6j6_EODC_Gx7pt2f1aac650c5eec64c5c9fe8351b07f89_6d7fca3bc7.jpg', null, 'minio-ce', null, null, null, '2022-11-01 09:16:30', '2022-11-01 09:16:30');
INSERT INTO `upload_file` VALUES ('51', 'I6ECi5KcyPqa61cc4dd54f59a0ab1d92d658b2ecd6ce.mp4', null, null, null, null, null, 'I6_E_Ci5_Kcy_Pqa61cc4dd54f59a0ab1d92d658b2ecd6ce_daf6173dcc', '.mp4', 'video/mp4', '2244.80', 'http://microripples.cn:19999/public/agaid/I6_E_Ci5_Kcy_Pqa61cc4dd54f59a0ab1d92d658b2ecd6ce_daf6173dcc.mp4', null, 'minio-ce', null, null, null, '2022-11-01 09:16:37', '2022-11-01 09:16:37');
INSERT INTO `upload_file` VALUES ('52', 'pUnkhkKHcK5n61cc4dd54f59a0ab1d92d658b2ecd6ce.mp4', null, null, null, null, null, 'p_Unkhk_K_Hc_K5n61cc4dd54f59a0ab1d92d658b2ecd6ce_dfc87ff9eb', '.mp4', 'video/mp4', '2244.80', 'http://microripples.cn:19999/public/agaid/p_Unkhk_K_Hc_K5n61cc4dd54f59a0ab1d92d658b2ecd6ce_dfc87ff9eb.mp4', null, 'minio-ce', null, null, null, '2022-11-01 09:21:56', '2022-11-01 09:21:56');
INSERT INTO `upload_file` VALUES ('53', '6iuorYmAkTS93d32313fbb1bf0bced506a4382bf6c73.jpg', null, null, '971', '291', '{\"thumbnail\":{\"name\":\"thumbnail_6iuorYmAkTS93d32313fbb1bf0bced506a4382bf6c73.jpg\",\"hash\":\"thumbnail_6iuor_Ym_Ak_TS_93d32313fbb1bf0bced506a4382bf6c73_7f79a9faa7\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":245,\"height\":73,\"size\":16.37,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_6iuor_Ym_Ak_TS_93d32313fbb1bf0bced506a4382bf6c73_7f79a9faa7.jpg\"},\"medium\":{\"name\":\"medium_6iuorYmAkTS93d32313fbb1bf0bced506a4382bf6c73.jpg\",\"hash\":\"medium_6iuor_Ym_Ak_TS_93d32313fbb1bf0bced506a4382bf6c73_7f79a9faa7\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":225,\"size\":101.33,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/medium_6iuor_Ym_Ak_TS_93d32313fbb1bf0bced506a4382bf6c73_7f79a9faa7.jpg\"},\"small\":{\"name\":\"small_6iuorYmAkTS93d32313fbb1bf0bced506a4382bf6c73.jpg\",\"hash\":\"small_6iuor_Ym_Ak_TS_93d32313fbb1bf0bced506a4382bf6c73_7f79a9faa7\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":150,\"size\":50.61,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/small_6iuor_Ym_Ak_TS_93d32313fbb1bf0bced506a4382bf6c73_7f79a9faa7.jpg\"}}', '6iuor_Ym_Ak_TS_93d32313fbb1bf0bced506a4382bf6c73_7f79a9faa7', '.jpg', 'image/jpeg', '108.82', 'http://microripples.cn:19999/public/agaid/customer/6iuor_Ym_Ak_TS_93d32313fbb1bf0bced506a4382bf6c73_7f79a9faa7.jpg', null, 'minio-ce', null, null, null, '2022-11-01 09:52:06', '2022-11-01 09:52:06');
INSERT INTO `upload_file` VALUES ('54', 'O2qqa3nit54O692d51b225bd597a4aa82cd8c6a517eb.jpg', null, null, '800', '800', '{\"thumbnail\":{\"name\":\"thumbnail_O2qqa3nit54O692d51b225bd597a4aa82cd8c6a517eb.jpg\",\"hash\":\"thumbnail_O2qqa3nit54_O692d51b225bd597a4aa82cd8c6a517eb_9aedae69ba\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":3.52,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_O2qqa3nit54_O692d51b225bd597a4aa82cd8c6a517eb_9aedae69ba.jpg\"},\"medium\":{\"name\":\"medium_O2qqa3nit54O692d51b225bd597a4aa82cd8c6a517eb.jpg\",\"hash\":\"medium_O2qqa3nit54_O692d51b225bd597a4aa82cd8c6a517eb_9aedae69ba\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":750,\"size\":50.45,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/medium_O2qqa3nit54_O692d51b225bd597a4aa82cd8c6a517eb_9aedae69ba.jpg\"},\"small\":{\"name\":\"small_O2qqa3nit54O692d51b225bd597a4aa82cd8c6a517eb.jpg\",\"hash\":\"small_O2qqa3nit54_O692d51b225bd597a4aa82cd8c6a517eb_9aedae69ba\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":500,\"size\":24.92,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/small_O2qqa3nit54_O692d51b225bd597a4aa82cd8c6a517eb_9aedae69ba.jpg\"}}', 'O2qqa3nit54_O692d51b225bd597a4aa82cd8c6a517eb_9aedae69ba', '.jpg', 'image/jpeg', '57.70', 'http://microripples.cn:19999/public/agaid/customer/O2qqa3nit54_O692d51b225bd597a4aa82cd8c6a517eb_9aedae69ba.jpg', null, 'minio-ce', null, null, null, '2022-11-01 09:54:20', '2022-11-01 09:54:20');
INSERT INTO `upload_file` VALUES ('55', 'QuNLX5VPg6Zh2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_QuNLX5VPg6Zh2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_Qu_NLX_5_V_Pg6_Zh2f1aac650c5eec64c5c9fe8351b07f89_f3f36dd07e\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_Qu_NLX_5_V_Pg6_Zh2f1aac650c5eec64c5c9fe8351b07f89_f3f36dd07e.jpg\"}}', 'Qu_NLX_5_V_Pg6_Zh2f1aac650c5eec64c5c9fe8351b07f89_f3f36dd07e', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/Qu_NLX_5_V_Pg6_Zh2f1aac650c5eec64c5c9fe8351b07f89_f3f36dd07e.jpg', null, 'minio-ce', null, null, null, '2022-11-01 10:00:27', '2022-11-01 10:00:27');
INSERT INTO `upload_file` VALUES ('56', 'YRVMbHh2j2632f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_YRVMbHh2j2632f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_YRV_Mb_Hh2j2632f1aac650c5eec64c5c9fe8351b07f89_90e385720c\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_YRV_Mb_Hh2j2632f1aac650c5eec64c5c9fe8351b07f89_90e385720c.jpg\"}}', 'YRV_Mb_Hh2j2632f1aac650c5eec64c5c9fe8351b07f89_90e385720c', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/YRV_Mb_Hh2j2632f1aac650c5eec64c5c9fe8351b07f89_90e385720c.jpg', null, 'minio-ce', null, null, null, '2022-11-01 10:01:55', '2022-11-01 10:01:55');
INSERT INTO `upload_file` VALUES ('57', 'tJ29egKxQuAg2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_tJ29egKxQuAg2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_t_J29eg_Kx_Qu_Ag2f1aac650c5eec64c5c9fe8351b07f89_044c108d9a\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_t_J29eg_Kx_Qu_Ag2f1aac650c5eec64c5c9fe8351b07f89_044c108d9a.jpg\"}}', 't_J29eg_Kx_Qu_Ag2f1aac650c5eec64c5c9fe8351b07f89_044c108d9a', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/t_J29eg_Kx_Qu_Ag2f1aac650c5eec64c5c9fe8351b07f89_044c108d9a.jpg', null, 'minio-ce', null, null, null, '2022-11-01 10:18:49', '2022-11-01 10:18:49');
INSERT INTO `upload_file` VALUES ('58', 'DwyHiGl7QimE2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_DwyHiGl7QimE2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_Dwy_Hi_Gl7_Qim_E2f1aac650c5eec64c5c9fe8351b07f89_a7824abb0c\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"/uploads/thumbnail_Dwy_Hi_Gl7_Qim_E2f1aac650c5eec64c5c9fe8351b07f89_a7824abb0c.jpg\"}}', 'Dwy_Hi_Gl7_Qim_E2f1aac650c5eec64c5c9fe8351b07f89_a7824abb0c', '.jpg', 'image/jpeg', '5.75', '/uploads/Dwy_Hi_Gl7_Qim_E2f1aac650c5eec64c5c9fe8351b07f89_a7824abb0c.jpg', null, 'local', null, null, null, '2022-11-01 10:41:01', '2022-11-01 10:41:01');
INSERT INTO `upload_file` VALUES ('59', 'hInnyGle1o8c2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_hInnyGle1o8c2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_h_Inny_Gle1o8c2f1aac650c5eec64c5c9fe8351b07f89_dad9af38e4\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"/uploads/thumbnail_h_Inny_Gle1o8c2f1aac650c5eec64c5c9fe8351b07f89_dad9af38e4.jpg\"}}', 'h_Inny_Gle1o8c2f1aac650c5eec64c5c9fe8351b07f89_dad9af38e4', '.jpg', 'image/jpeg', '5.75', '/uploads/h_Inny_Gle1o8c2f1aac650c5eec64c5c9fe8351b07f89_dad9af38e4.jpg', null, 'local', null, null, null, '2022-11-01 10:43:35', '2022-11-01 10:43:35');
INSERT INTO `upload_file` VALUES ('60', '6CxyFwDPB6t42f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_6CxyFwDPB6t42f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_6_Cxy_Fw_DPB_6t42f1aac650c5eec64c5c9fe8351b07f89_e428411137\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"/uploads/thumbnail_6_Cxy_Fw_DPB_6t42f1aac650c5eec64c5c9fe8351b07f89_e428411137.jpg\"}}', '6_Cxy_Fw_DPB_6t42f1aac650c5eec64c5c9fe8351b07f89_e428411137', '.jpg', 'image/jpeg', '5.75', '/uploads/6_Cxy_Fw_DPB_6t42f1aac650c5eec64c5c9fe8351b07f89_e428411137.jpg', null, 'local', null, null, null, '2022-11-01 10:43:50', '2022-11-01 10:43:50');
INSERT INTO `upload_file` VALUES ('61', '3lmrsOXXpLS62f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_3lmrsOXXpLS62f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_3lmrs_OX_Xp_LS_62f1aac650c5eec64c5c9fe8351b07f89_cde0527621\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"/uploads/thumbnail_3lmrs_OX_Xp_LS_62f1aac650c5eec64c5c9fe8351b07f89_cde0527621.jpg\"}}', '3lmrs_OX_Xp_LS_62f1aac650c5eec64c5c9fe8351b07f89_cde0527621', '.jpg', 'image/jpeg', '5.75', '/uploads/3lmrs_OX_Xp_LS_62f1aac650c5eec64c5c9fe8351b07f89_cde0527621.jpg', null, 'local', null, null, null, '2022-11-01 10:45:18', '2022-11-01 10:45:18');
INSERT INTO `upload_file` VALUES ('62', '3eCmumfohefg2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_3eCmumfohefg2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_3e_Cmumfohefg2f1aac650c5eec64c5c9fe8351b07f89_c7741c80b8\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_3e_Cmumfohefg2f1aac650c5eec64c5c9fe8351b07f89_c7741c80b8.jpg\"}}', '3e_Cmumfohefg2f1aac650c5eec64c5c9fe8351b07f89_c7741c80b8', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/3e_Cmumfohefg2f1aac650c5eec64c5c9fe8351b07f89_c7741c80b8.jpg', null, 'minio-ce', null, null, null, '2022-11-01 11:04:49', '2022-11-01 11:04:49');
INSERT INTO `upload_file` VALUES ('63', '8DmBG5fS4KzB2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_8DmBG5fS4KzB2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_8_Dm_BG_5f_S4_Kz_B2f1aac650c5eec64c5c9fe8351b07f89_a8e3723515\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_8_Dm_BG_5f_S4_Kz_B2f1aac650c5eec64c5c9fe8351b07f89_a8e3723515.jpg\"}}', '8_Dm_BG_5f_S4_Kz_B2f1aac650c5eec64c5c9fe8351b07f89_a8e3723515', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/8_Dm_BG_5f_S4_Kz_B2f1aac650c5eec64c5c9fe8351b07f89_a8e3723515.jpg', null, 'minio-ce', null, null, null, '2022-11-01 11:05:11', '2022-11-01 11:05:11');
INSERT INTO `upload_file` VALUES ('64', 'c1Fo3hgPjPc82f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_c1Fo3hgPjPc82f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_c1_Fo3hg_Pj_Pc82f1aac650c5eec64c5c9fe8351b07f89_1a375951c2\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_c1_Fo3hg_Pj_Pc82f1aac650c5eec64c5c9fe8351b07f89_1a375951c2.jpg\"}}', 'c1_Fo3hg_Pj_Pc82f1aac650c5eec64c5c9fe8351b07f89_1a375951c2', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/c1_Fo3hg_Pj_Pc82f1aac650c5eec64c5c9fe8351b07f89_1a375951c2.jpg', null, 'minio-ce', null, null, null, '2022-11-01 11:07:59', '2022-11-01 11:07:59');
INSERT INTO `upload_file` VALUES ('65', '3yazJABl6bdw3d32313fbb1bf0bced506a4382bf6c73.jpg', null, null, '971', '291', '{\"thumbnail\":{\"name\":\"thumbnail_3yazJABl6bdw3d32313fbb1bf0bced506a4382bf6c73.jpg\",\"hash\":\"thumbnail_3yaz_JA_Bl6bdw3d32313fbb1bf0bced506a4382bf6c73_bb5e208ebd\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":245,\"height\":73,\"size\":16.37,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_3yaz_JA_Bl6bdw3d32313fbb1bf0bced506a4382bf6c73_bb5e208ebd.jpg\"},\"medium\":{\"name\":\"medium_3yazJABl6bdw3d32313fbb1bf0bced506a4382bf6c73.jpg\",\"hash\":\"medium_3yaz_JA_Bl6bdw3d32313fbb1bf0bced506a4382bf6c73_bb5e208ebd\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":225,\"size\":101.33,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/medium_3yaz_JA_Bl6bdw3d32313fbb1bf0bced506a4382bf6c73_bb5e208ebd.jpg\"},\"small\":{\"name\":\"small_3yazJABl6bdw3d32313fbb1bf0bced506a4382bf6c73.jpg\",\"hash\":\"small_3yaz_JA_Bl6bdw3d32313fbb1bf0bced506a4382bf6c73_bb5e208ebd\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":150,\"size\":50.61,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/small_3yaz_JA_Bl6bdw3d32313fbb1bf0bced506a4382bf6c73_bb5e208ebd.jpg\"}}', '3yaz_JA_Bl6bdw3d32313fbb1bf0bced506a4382bf6c73_bb5e208ebd', '.jpg', 'image/jpeg', '108.82', 'http://microripples.cn:19999/public/agaid/customer/3yaz_JA_Bl6bdw3d32313fbb1bf0bced506a4382bf6c73_bb5e208ebd.jpg', null, 'minio-ce', null, null, null, '2022-11-01 11:08:44', '2022-11-01 11:08:44');
INSERT INTO `upload_file` VALUES ('66', 'q0ixeUmAqyChd606f88dee918de7ff0a11845ebea140.jpg', null, null, '931', '1157', '{\"thumbnail\":{\"name\":\"thumbnail_q0ixeUmAqyChd606f88dee918de7ff0a11845ebea140.jpg\",\"hash\":\"thumbnail_q0ixe_Um_Aqy_Chd606f88dee918de7ff0a11845ebea140_c5277d16d9\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":125,\"height\":156,\"size\":11.39,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_q0ixe_Um_Aqy_Chd606f88dee918de7ff0a11845ebea140_c5277d16d9.jpg\"},\"large\":{\"name\":\"large_q0ixeUmAqyChd606f88dee918de7ff0a11845ebea140.jpg\",\"hash\":\"large_q0ixe_Um_Aqy_Chd606f88dee918de7ff0a11845ebea140_c5277d16d9\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":805,\"height\":1000,\"size\":145.69,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/large_q0ixe_Um_Aqy_Chd606f88dee918de7ff0a11845ebea140_c5277d16d9.jpg\"},\"medium\":{\"name\":\"medium_q0ixeUmAqyChd606f88dee918de7ff0a11845ebea140.jpg\",\"hash\":\"medium_q0ixe_Um_Aqy_Chd606f88dee918de7ff0a11845ebea140_c5277d16d9\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":604,\"height\":750,\"size\":95.07,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/medium_q0ixe_Um_Aqy_Chd606f88dee918de7ff0a11845ebea140_c5277d16d9.jpg\"},\"small\":{\"name\":\"small_q0ixeUmAqyChd606f88dee918de7ff0a11845ebea140.jpg\",\"hash\":\"small_q0ixe_Um_Aqy_Chd606f88dee918de7ff0a11845ebea140_c5277d16d9\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":402,\"height\":500,\"size\":53.59,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/small_q0ixe_Um_Aqy_Chd606f88dee918de7ff0a11845ebea140_c5277d16d9.jpg\"}}', 'q0ixe_Um_Aqy_Chd606f88dee918de7ff0a11845ebea140_c5277d16d9', '.jpg', 'image/jpeg', '80.79', 'http://microripples.cn:19999/public/agaid/customer/q0ixe_Um_Aqy_Chd606f88dee918de7ff0a11845ebea140_c5277d16d9.jpg', null, 'minio-ce', null, null, null, '2022-11-01 11:24:33', '2022-11-01 11:24:33');
INSERT INTO `upload_file` VALUES ('67', 'iQE8LHrJJXok3d32313fbb1bf0bced506a4382bf6c73.jpg', null, null, '971', '291', '{\"thumbnail\":{\"name\":\"thumbnail_iQE8LHrJJXok3d32313fbb1bf0bced506a4382bf6c73.jpg\",\"hash\":\"thumbnail_i_QE_8_L_Hr_JJ_Xok3d32313fbb1bf0bced506a4382bf6c73_ad5ad2e5fa\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":245,\"height\":73,\"size\":16.37,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_i_QE_8_L_Hr_JJ_Xok3d32313fbb1bf0bced506a4382bf6c73_ad5ad2e5fa.jpg\"},\"medium\":{\"name\":\"medium_iQE8LHrJJXok3d32313fbb1bf0bced506a4382bf6c73.jpg\",\"hash\":\"medium_i_QE_8_L_Hr_JJ_Xok3d32313fbb1bf0bced506a4382bf6c73_ad5ad2e5fa\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":225,\"size\":101.33,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/medium_i_QE_8_L_Hr_JJ_Xok3d32313fbb1bf0bced506a4382bf6c73_ad5ad2e5fa.jpg\"},\"small\":{\"name\":\"small_iQE8LHrJJXok3d32313fbb1bf0bced506a4382bf6c73.jpg\",\"hash\":\"small_i_QE_8_L_Hr_JJ_Xok3d32313fbb1bf0bced506a4382bf6c73_ad5ad2e5fa\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":150,\"size\":50.61,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/small_i_QE_8_L_Hr_JJ_Xok3d32313fbb1bf0bced506a4382bf6c73_ad5ad2e5fa.jpg\"}}', 'i_QE_8_L_Hr_JJ_Xok3d32313fbb1bf0bced506a4382bf6c73_ad5ad2e5fa', '.jpg', 'image/jpeg', '108.82', 'http://microripples.cn:19999/public/agaid/customer/i_QE_8_L_Hr_JJ_Xok3d32313fbb1bf0bced506a4382bf6c73_ad5ad2e5fa.jpg', null, 'minio-ce', null, null, null, '2022-11-01 11:26:43', '2022-11-01 11:26:43');
INSERT INTO `upload_file` VALUES ('68', 'S1v1wwstWGCH1011be7761719ac4642bc3436d499e77.png', null, null, '269', '79', '{\"thumbnail\":{\"name\":\"thumbnail_S1v1wwstWGCH1011be7761719ac4642bc3436d499e77.png\",\"hash\":\"thumbnail_S1v1wwst_WGCH_1011be7761719ac4642bc3436d499e77_ff6545f37b\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":245,\"height\":72,\"size\":12.43,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_S1v1wwst_WGCH_1011be7761719ac4642bc3436d499e77_ff6545f37b.png\"}}', 'S1v1wwst_WGCH_1011be7761719ac4642bc3436d499e77_ff6545f37b', '.png', 'image/png', '5.44', 'http://microripples.cn:19999/public/agaid/customer/S1v1wwst_WGCH_1011be7761719ac4642bc3436d499e77_ff6545f37b.png', null, 'minio-ce', null, null, null, '2022-11-01 11:32:37', '2022-11-01 11:32:37');
INSERT INTO `upload_file` VALUES ('69', 'eYG5wKWlNfbU2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_eYG5wKWlNfbU2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_e_YG_5w_K_Wl_Nfb_U2f1aac650c5eec64c5c9fe8351b07f89_fc259ff30f\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_e_YG_5w_K_Wl_Nfb_U2f1aac650c5eec64c5c9fe8351b07f89_fc259ff30f.jpg\"}}', 'e_YG_5w_K_Wl_Nfb_U2f1aac650c5eec64c5c9fe8351b07f89_fc259ff30f', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/e_YG_5w_K_Wl_Nfb_U2f1aac650c5eec64c5c9fe8351b07f89_fc259ff30f.jpg', null, 'minio-ce', null, null, null, '2022-11-01 11:33:05', '2022-11-01 11:33:05');
INSERT INTO `upload_file` VALUES ('70', 'FWNPr8OhDUB12f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_FWNPr8OhDUB12f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_FWN_Pr8_Oh_DUB_12f1aac650c5eec64c5c9fe8351b07f89_794ac3ec7b\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_FWN_Pr8_Oh_DUB_12f1aac650c5eec64c5c9fe8351b07f89_794ac3ec7b.jpg\"}}', 'FWN_Pr8_Oh_DUB_12f1aac650c5eec64c5c9fe8351b07f89_794ac3ec7b', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/FWN_Pr8_Oh_DUB_12f1aac650c5eec64c5c9fe8351b07f89_794ac3ec7b.jpg', null, 'minio-ce', null, null, null, '2022-11-01 11:34:48', '2022-11-01 11:34:48');
INSERT INTO `upload_file` VALUES ('71', 'eGG0MxYv4cub2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_eGG0MxYv4cub2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_e_GG_0_Mx_Yv4cub2f1aac650c5eec64c5c9fe8351b07f89_428456dc49\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_e_GG_0_Mx_Yv4cub2f1aac650c5eec64c5c9fe8351b07f89_428456dc49.jpg\"}}', 'e_GG_0_Mx_Yv4cub2f1aac650c5eec64c5c9fe8351b07f89_428456dc49', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/e_GG_0_Mx_Yv4cub2f1aac650c5eec64c5c9fe8351b07f89_428456dc49.jpg', null, 'minio-ce', null, null, null, '2022-11-01 11:35:49', '2022-11-01 11:35:49');
INSERT INTO `upload_file` VALUES ('72', 'jjROPp3R1ULh2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_jjROPp3R1ULh2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_jj_RO_Pp3_R1_U_Lh2f1aac650c5eec64c5c9fe8351b07f89_9afcc92ff7\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_jj_RO_Pp3_R1_U_Lh2f1aac650c5eec64c5c9fe8351b07f89_9afcc92ff7.jpg\"}}', 'jj_RO_Pp3_R1_U_Lh2f1aac650c5eec64c5c9fe8351b07f89_9afcc92ff7', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/jj_RO_Pp3_R1_U_Lh2f1aac650c5eec64c5c9fe8351b07f89_9afcc92ff7.jpg', null, 'minio-ce', null, null, null, '2022-11-01 11:36:38', '2022-11-01 11:36:38');
INSERT INTO `upload_file` VALUES ('73', 'OIobrilDpmEe2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_OIobrilDpmEe2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_O_Iobril_Dpm_Ee2f1aac650c5eec64c5c9fe8351b07f89_b7acfce82a\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_O_Iobril_Dpm_Ee2f1aac650c5eec64c5c9fe8351b07f89_b7acfce82a.jpg\"}}', 'O_Iobril_Dpm_Ee2f1aac650c5eec64c5c9fe8351b07f89_b7acfce82a', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/O_Iobril_Dpm_Ee2f1aac650c5eec64c5c9fe8351b07f89_b7acfce82a.jpg', null, 'minio-ce', null, null, null, '2022-11-01 11:41:06', '2022-11-01 11:41:06');
INSERT INTO `upload_file` VALUES ('74', '6BH6HLu7Cag22f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_6BH6HLu7Cag22f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_6_BH_6_H_Lu7_Cag22f1aac650c5eec64c5c9fe8351b07f89_8e82d061e4\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_6_BH_6_H_Lu7_Cag22f1aac650c5eec64c5c9fe8351b07f89_8e82d061e4.jpg\"}}', '6_BH_6_H_Lu7_Cag22f1aac650c5eec64c5c9fe8351b07f89_8e82d061e4', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/6_BH_6_H_Lu7_Cag22f1aac650c5eec64c5c9fe8351b07f89_8e82d061e4.jpg', null, 'minio-ce', null, null, null, '2022-11-01 11:44:07', '2022-11-01 11:44:07');
INSERT INTO `upload_file` VALUES ('75', '80LWt3EDT3KV2f1aac650c5eec64c5c9fe8351b07f89.jpg', null, null, '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_80LWt3EDT3KV2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_80_L_Wt3_EDT_3_KV_2f1aac650c5eec64c5c9fe8351b07f89_95ce2fa44d\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_80_L_Wt3_EDT_3_KV_2f1aac650c5eec64c5c9fe8351b07f89_95ce2fa44d.jpg\"}}', '80_L_Wt3_EDT_3_KV_2f1aac650c5eec64c5c9fe8351b07f89_95ce2fa44d', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/80_L_Wt3_EDT_3_KV_2f1aac650c5eec64c5c9fe8351b07f89_95ce2fa44d.jpg', null, 'minio-ce', null, null, null, '2022-11-01 11:46:56', '2022-11-01 11:46:56');
INSERT INTO `upload_file` VALUES ('76', 'RGuZ9i6WX8Wr2f1aac650c5eec64c5c9fe8351b07f89.jpg', 'wechat', 'wechat', '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_RGuZ9i6WX8Wr2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_R_Gu_Z9i6_WX_8_Wr2f1aac650c5eec64c5c9fe8351b07f89_2a9e0dede7\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/thumbnail_R_Gu_Z9i6_WX_8_Wr2f1aac650c5eec64c5c9fe8351b07f89_2a9e0dede7.jpg\"}}', 'R_Gu_Z9i6_WX_8_Wr2f1aac650c5eec64c5c9fe8351b07f89_2a9e0dede7', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/R_Gu_Z9i6_WX_8_Wr2f1aac650c5eec64c5c9fe8351b07f89_2a9e0dede7.jpg', null, 'minio-ce', null, null, null, '2022-11-01 11:52:50', '2022-11-01 11:52:50');
INSERT INTO `upload_file` VALUES ('77', '1644489138(1).jpg', null, null, '931', '1157', '{\"thumbnail\":{\"name\":\"thumbnail_1644489138(1).jpg\",\"hash\":\"thumbnail_1644489138_1_1a505a892e\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":125,\"height\":156,\"size\":11.39,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_1644489138_1_1a505a892e.jpg\"},\"large\":{\"name\":\"large_1644489138(1).jpg\",\"hash\":\"large_1644489138_1_1a505a892e\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":805,\"height\":1000,\"size\":145.69,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/large_1644489138_1_1a505a892e.jpg\"},\"medium\":{\"name\":\"medium_1644489138(1).jpg\",\"hash\":\"medium_1644489138_1_1a505a892e\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":604,\"height\":750,\"size\":95.07,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/medium_1644489138_1_1a505a892e.jpg\"},\"small\":{\"name\":\"small_1644489138(1).jpg\",\"hash\":\"small_1644489138_1_1a505a892e\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":402,\"height\":500,\"size\":53.59,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/small_1644489138_1_1a505a892e.jpg\"}}', '1644489138_1_1a505a892e', '.jpg', 'image/jpeg', '80.79', 'http://microripples.cn:19999/public/agaid/1644489138_1_1a505a892e.jpg', null, 'minio-ce', null, null, null, '2022-11-01 12:05:41', '2022-11-01 12:05:41');
INSERT INTO `upload_file` VALUES ('78', '20201229141519.jpg', null, null, '3572', '2026', '{\"thumbnail\":{\"name\":\"thumbnail_20201229141519.jpg\",\"hash\":\"thumbnail_20201229141519_115ebba1f2\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":245,\"height\":139,\"size\":4.82,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_20201229141519_115ebba1f2.jpg\"},\"large\":{\"name\":\"large_20201229141519.jpg\",\"hash\":\"large_20201229141519_115ebba1f2\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":1000,\"height\":567,\"size\":90.69,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/large_20201229141519_115ebba1f2.jpg\"},\"medium\":{\"name\":\"medium_20201229141519.jpg\",\"hash\":\"medium_20201229141519_115ebba1f2\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":425,\"size\":50.06,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/medium_20201229141519_115ebba1f2.jpg\"},\"small\":{\"name\":\"small_20201229141519.jpg\",\"hash\":\"small_20201229141519_115ebba1f2\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":284,\"size\":21.7,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/small_20201229141519_115ebba1f2.jpg\"}}', '20201229141519_115ebba1f2', '.jpg', 'image/jpeg', '766.64', 'http://microripples.cn:19999/public/agaid/20201229141519_115ebba1f2.jpg', null, 'minio-ce', null, null, null, '2022-11-01 12:06:23', '2022-11-01 12:06:23');
INSERT INTO `upload_file` VALUES ('79', '1618813873(1).jpg', null, null, '971', '291', '{\"thumbnail\":{\"name\":\"thumbnail_1618813873(1).jpg\",\"hash\":\"thumbnail_1618813873_1_017dd78814\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":245,\"height\":73,\"size\":16.37,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_1618813873_1_017dd78814.jpg\"},\"medium\":{\"name\":\"medium_1618813873(1).jpg\",\"hash\":\"medium_1618813873_1_017dd78814\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":225,\"size\":101.33,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/medium_1618813873_1_017dd78814.jpg\"},\"small\":{\"name\":\"small_1618813873(1).jpg\",\"hash\":\"small_1618813873_1_017dd78814\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":150,\"size\":50.61,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/small_1618813873_1_017dd78814.jpg\"}}', '1618813873_1_017dd78814', '.jpg', 'image/jpeg', '108.82', 'http://microripples.cn:19999/public/agaid/1618813873_1_017dd78814.jpg', null, 'minio-ce', null, null, null, '2022-11-01 12:13:45', '2022-11-01 12:13:45');
INSERT INTO `upload_file` VALUES ('80', '1618813873(1).jpg', null, null, '971', '291', '{\"thumbnail\":{\"name\":\"thumbnail_1618813873(1).jpg\",\"hash\":\"thumbnail_1618813873_1_c8385b9af6\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":245,\"height\":73,\"size\":16.37,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_1618813873_1_c8385b9af6.jpg\"},\"medium\":{\"name\":\"medium_1618813873(1).jpg\",\"hash\":\"medium_1618813873_1_c8385b9af6\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":225,\"size\":101.33,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/medium_1618813873_1_c8385b9af6.jpg\"},\"small\":{\"name\":\"small_1618813873(1).jpg\",\"hash\":\"small_1618813873_1_c8385b9af6\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":150,\"size\":50.61,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/small_1618813873_1_c8385b9af6.jpg\"}}', '1618813873_1_c8385b9af6', '.jpg', 'image/jpeg', '108.82', 'http://microripples.cn:19999/public/agaid/1618813873_1_c8385b9af6.jpg', null, 'minio-ce', null, null, null, '2022-11-01 12:14:01', '2022-11-01 12:14:01');
INSERT INTO `upload_file` VALUES ('81', 'dir-marker.png', 'webadmin', 'webadmin', '269', '79', '{\"thumbnail\":{\"name\":\"thumbnail_dir-marker.png\",\"hash\":\"thumbnail_dir_marker_1bbc7643b4\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":245,\"height\":72,\"size\":12.43,\"path\":\"webadmin\",\"url\":\"http://microripples.cn:19999/public/agaid/webadmin/thumbnail_dir_marker_1bbc7643b4.png\"}}', 'dir_marker_1bbc7643b4', '.png', 'image/png', '5.44', 'http://microripples.cn:19999/public/agaid/webadmin/dir_marker_1bbc7643b4.png', null, 'minio-ce', null, null, null, '2022-11-01 12:16:45', '2022-11-01 12:16:45');
INSERT INTO `upload_file` VALUES ('82', 't1.png', null, null, '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t1.png\",\"hash\":\"thumbnail_t1_18d01e01da\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":6.96,\"path\":null,\"url\":\"http://microripples.cn:19999/public/agaid/thumbnail_t1_18d01e01da.png\"}}', 't1_18d01e01da', '.png', 'image/png', '6.80', 'http://microripples.cn:19999/public/agaid/t1_18d01e01da.png', null, 'minio-ce', null, null, null, '2022-11-01 12:19:56', '2022-11-01 12:19:56');
INSERT INTO `upload_file` VALUES ('83', 't1.png', 'webadmin', 'webadmin', '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t1.png\",\"hash\":\"thumbnail_t1_caad3c9ade\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":6.96,\"path\":\"webadmin/2022-11-01 20:20:39\",\"url\":\"http://microripples.cn:19999/public/agaid/webadmin/2022-11-01 20:20:39/thumbnail_t1_caad3c9ade.png\"}}', 't1_caad3c9ade', '.png', 'image/png', '6.80', 'http://microripples.cn:19999/public/agaid/webadmin/2022-11-01 20:20:39/t1_caad3c9ade.png', null, 'minio-ce', null, null, null, '2022-11-01 12:20:44', '2022-11-01 12:20:44');
INSERT INTO `upload_file` VALUES ('84', 't3.png', 'webadmin', 'webadmin', '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t3.png\",\"hash\":\"thumbnail_t3_6a3a4c4e6e\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":5.13,\"path\":\"webadmin/20221101\",\"url\":\"http://microripples.cn:19999/public/agaid/webadmin/20221101/thumbnail_t3_6a3a4c4e6e.png\"}}', 't3_6a3a4c4e6e', '.png', 'image/png', '5.21', 'http://microripples.cn:19999/public/agaid/webadmin/20221101/t3_6a3a4c4e6e.png', null, 'minio-ce', null, null, null, '2022-11-01 12:21:19', '2022-11-01 12:21:19');
INSERT INTO `upload_file` VALUES ('85', 't2.png', 'webadmin', 'webadmin', '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t2.png\",\"hash\":\"thumbnail_t2_48484e9d70\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":7.7,\"path\":\"webadmin/20221101\",\"url\":\"http://microripples.cn:19999/public/agaid/webadmin/20221101/thumbnail_t2_48484e9d70.png\"}}', 't2_48484e9d70', '.png', 'image/png', '8.06', 'http://microripples.cn:19999/public/agaid/webadmin/20221101/t2_48484e9d70.png', null, 'minio-ce', null, null, null, '2022-11-01 12:27:22', '2022-11-01 12:27:22');
INSERT INTO `upload_file` VALUES ('86', 't1.png', 'webadmin', 'webadmin', '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_t1.png\",\"hash\":\"thumbnail_t1_bb086d9694\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":6.96,\"path\":\"webadmin/20221101\",\"url\":\"http://microripples.cn:19999/public/agaid/webadmin/20221101/thumbnail_t1_bb086d9694.png\"}}', 't1_bb086d9694', '.png', 'image/png', '6.80', 'http://microripples.cn:19999/public/agaid/webadmin/20221101/t1_bb086d9694.png', null, 'minio-ce', null, null, null, '2022-11-01 12:29:28', '2022-11-01 12:29:28');
INSERT INTO `upload_file` VALUES ('87', '8ssiOSLJPdrP3982616db945eab2eccb9c91149500da.png', 'wechat', 'wechat', '194', '194', '{\"thumbnail\":{\"name\":\"thumbnail_8ssiOSLJPdrP3982616db945eab2eccb9c91149500da.png\",\"hash\":\"thumbnail_8ssi_OSLJ_Pdr_P3982616db945eab2eccb9c91149500da_78c7b180c8\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":20.05,\"path\":\"customer/20221101\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221101/thumbnail_8ssi_OSLJ_Pdr_P3982616db945eab2eccb9c91149500da_78c7b180c8.png\"}}', '8ssi_OSLJ_Pdr_P3982616db945eab2eccb9c91149500da_78c7b180c8', '.png', 'image/png', '11.18', 'http://microripples.cn:19999/public/agaid/customer/20221101/8ssi_OSLJ_Pdr_P3982616db945eab2eccb9c91149500da_78c7b180c8.png', null, 'minio-ce', null, null, null, '2022-11-01 12:37:03', '2022-11-01 12:37:03');
INSERT INTO `upload_file` VALUES ('88', 'm1JCgzGSoE85b3fc7257cc9027db0349c4a10f2a6967.jpg', 'wechat', 'wechat', '3572', '2026', '{\"thumbnail\":{\"name\":\"thumbnail_m1JCgzGSoE85b3fc7257cc9027db0349c4a10f2a6967.jpg\",\"hash\":\"thumbnail_m1_J_Cgz_G_So_E85b3fc7257cc9027db0349c4a10f2a6967_b35e48013b\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":245,\"height\":139,\"size\":4.82,\"path\":\"customer/20221101\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221101/thumbnail_m1_J_Cgz_G_So_E85b3fc7257cc9027db0349c4a10f2a6967_b35e48013b.jpg\"},\"large\":{\"name\":\"large_m1JCgzGSoE85b3fc7257cc9027db0349c4a10f2a6967.jpg\",\"hash\":\"large_m1_J_Cgz_G_So_E85b3fc7257cc9027db0349c4a10f2a6967_b35e48013b\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":1000,\"height\":567,\"size\":90.69,\"path\":\"customer/20221101\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221101/large_m1_J_Cgz_G_So_E85b3fc7257cc9027db0349c4a10f2a6967_b35e48013b.jpg\"},\"medium\":{\"name\":\"medium_m1JCgzGSoE85b3fc7257cc9027db0349c4a10f2a6967.jpg\",\"hash\":\"medium_m1_J_Cgz_G_So_E85b3fc7257cc9027db0349c4a10f2a6967_b35e48013b\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":425,\"size\":50.06,\"path\":\"customer/20221101\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221101/medium_m1_J_Cgz_G_So_E85b3fc7257cc9027db0349c4a10f2a6967_b35e48013b.jpg\"},\"small\":{\"name\":\"small_m1JCgzGSoE85b3fc7257cc9027db0349c4a10f2a6967.jpg\",\"hash\":\"small_m1_J_Cgz_G_So_E85b3fc7257cc9027db0349c4a10f2a6967_b35e48013b\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":284,\"size\":21.7,\"path\":\"customer/20221101\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221101/small_m1_J_Cgz_G_So_E85b3fc7257cc9027db0349c4a10f2a6967_b35e48013b.jpg\"}}', 'm1_J_Cgz_G_So_E85b3fc7257cc9027db0349c4a10f2a6967_b35e48013b', '.jpg', 'image/jpeg', '766.64', 'http://microripples.cn:19999/public/agaid/customer/20221101/m1_J_Cgz_G_So_E85b3fc7257cc9027db0349c4a10f2a6967_b35e48013b.jpg', null, 'minio-ce', null, null, null, '2022-11-01 12:39:19', '2022-11-01 12:39:19');
INSERT INTO `upload_file` VALUES ('89', 'yVO9g3xyQFTzb3fc7257cc9027db0349c4a10f2a6967.jpg', 'wechat', 'wechat', '3572', '2026', '{\"thumbnail\":{\"name\":\"thumbnail_yVO9g3xyQFTzb3fc7257cc9027db0349c4a10f2a6967.jpg\",\"hash\":\"thumbnail_y_VO_9g3xy_QF_Tzb3fc7257cc9027db0349c4a10f2a6967_51d11ee752\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":245,\"height\":139,\"size\":4.82,\"path\":\"customer/20221101\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221101/thumbnail_y_VO_9g3xy_QF_Tzb3fc7257cc9027db0349c4a10f2a6967_51d11ee752.jpg\"},\"large\":{\"name\":\"large_yVO9g3xyQFTzb3fc7257cc9027db0349c4a10f2a6967.jpg\",\"hash\":\"large_y_VO_9g3xy_QF_Tzb3fc7257cc9027db0349c4a10f2a6967_51d11ee752\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":1000,\"height\":567,\"size\":90.69,\"path\":\"customer/20221101\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221101/large_y_VO_9g3xy_QF_Tzb3fc7257cc9027db0349c4a10f2a6967_51d11ee752.jpg\"},\"medium\":{\"name\":\"medium_yVO9g3xyQFTzb3fc7257cc9027db0349c4a10f2a6967.jpg\",\"hash\":\"medium_y_VO_9g3xy_QF_Tzb3fc7257cc9027db0349c4a10f2a6967_51d11ee752\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":425,\"size\":50.06,\"path\":\"customer/20221101\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221101/medium_y_VO_9g3xy_QF_Tzb3fc7257cc9027db0349c4a10f2a6967_51d11ee752.jpg\"},\"small\":{\"name\":\"small_yVO9g3xyQFTzb3fc7257cc9027db0349c4a10f2a6967.jpg\",\"hash\":\"small_y_VO_9g3xy_QF_Tzb3fc7257cc9027db0349c4a10f2a6967_51d11ee752\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":284,\"size\":21.7,\"path\":\"customer/20221101\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221101/small_y_VO_9g3xy_QF_Tzb3fc7257cc9027db0349c4a10f2a6967_51d11ee752.jpg\"}}', 'y_VO_9g3xy_QF_Tzb3fc7257cc9027db0349c4a10f2a6967_51d11ee752', '.jpg', 'image/jpeg', '766.64', 'http://microripples.cn:19999/public/agaid/customer/20221101/y_VO_9g3xy_QF_Tzb3fc7257cc9027db0349c4a10f2a6967_51d11ee752.jpg', null, 'minio-ce', null, null, null, '2022-11-01 12:45:51', '2022-11-01 12:45:51');
INSERT INTO `upload_file` VALUES ('90', 'tTcWYcNBFOzi61cc4dd54f59a0ab1d92d658b2ecd6ce.mp4', 'wechat', 'wechat', null, null, null, 't_Tc_W_Yc_NBF_Ozi61cc4dd54f59a0ab1d92d658b2ecd6ce_931e4a10fd', '.mp4', 'video/mp4', '2244.80', 'http://microripples.cn:19999/public/agaid/customer/20221101/t_Tc_W_Yc_NBF_Ozi61cc4dd54f59a0ab1d92d658b2ecd6ce_931e4a10fd.mp4', null, 'minio-ce', null, null, null, '2022-11-01 12:45:58', '2022-11-01 12:45:58');
INSERT INTO `upload_file` VALUES ('91', 'TzLzrcE01riO61cc4dd54f59a0ab1d92d658b2ecd6ce.mp4', 'wechat', 'wechat', null, null, null, 'Tz_Lzrc_E01ri_O61cc4dd54f59a0ab1d92d658b2ecd6ce_8857b6b8e1', '.mp4', 'video/mp4', '2244.80', 'http://microripples.cn:19999/public/agaid/customer/20221101/Tz_Lzrc_E01ri_O61cc4dd54f59a0ab1d92d658b2ecd6ce_8857b6b8e1.mp4', null, 'minio-ce', null, null, null, '2022-11-01 12:47:14', '2022-11-01 12:47:14');
INSERT INTO `upload_file` VALUES ('92', 'X0FFRNDNnZKH474cc1aaab86012ffb7cde70044e5dc3.mp4', 'wechat', 'wechat', null, null, null, 'X0_FFRND_Nn_ZKH_474cc1aaab86012ffb7cde70044e5dc3_03291db66c', '.mp4', 'video/mp4', '1790.87', 'http://microripples.cn:19999/public/agaid/customer/20221101/X0_FFRND_Nn_ZKH_474cc1aaab86012ffb7cde70044e5dc3_03291db66c.mp4', null, 'minio-ce', null, null, null, '2022-11-01 12:47:50', '2022-11-01 12:47:50');
INSERT INTO `upload_file` VALUES ('93', 'tmp_ce0333bfe36fd13dbb909a5a5ec0a0a56296f2ba48172ff5.mp4', 'wechat', 'wechat', null, null, null, 'tmp_ce0333bfe36fd13dbb909a5a5ec0a0a56296f2ba48172ff5_1e5d622bd8', '.mp4', 'video/mp4', '191.05', 'http://microripples.cn:19999/public/agaid/customer/20221101/tmp_ce0333bfe36fd13dbb909a5a5ec0a0a56296f2ba48172ff5_1e5d622bd8.mp4', null, 'minio-ce', null, null, null, '2022-11-01 12:50:27', '2022-11-01 12:50:27');
INSERT INTO `upload_file` VALUES ('94', 'tmp_8453894f360cd43c9362ac7930a54fad985af7dc6227e259.mp4', 'wechat', 'wechat', null, null, null, 'tmp_8453894f360cd43c9362ac7930a54fad985af7dc6227e259_2118e54561', '.mp4', 'video/mp4', '188.37', 'http://microripples.cn:19999/public/agaid/customer/20221101/tmp_8453894f360cd43c9362ac7930a54fad985af7dc6227e259_2118e54561.mp4', null, 'minio-ce', null, null, null, '2022-11-01 12:51:26', '2022-11-01 12:51:26');
INSERT INTO `upload_file` VALUES ('95', 'tmp_a22d7a5c2f59475cce576108e6fcdc81088144137534e3af.mp4', 'wechat', 'wechat', null, null, null, 'tmp_a22d7a5c2f59475cce576108e6fcdc81088144137534e3af_aa6b85c1eb', '.mp4', 'video/mp4', '188.17', 'http://microripples.cn:19999/public/agaid/customer/20221101/tmp_a22d7a5c2f59475cce576108e6fcdc81088144137534e3af_aa6b85c1eb.mp4', null, 'minio-ce', null, null, null, '2022-11-01 12:51:34', '2022-11-01 12:51:34');
INSERT INTO `upload_file` VALUES ('96', '4eiTDCpSC20ya89473a818670d822070ed3c2ccba31e.png', 'wechat', 'wechat', '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_4eiTDCpSC20ya89473a818670d822070ed3c2ccba31e.png\",\"hash\":\"thumbnail_4ei_TD_Cp_SC_20ya89473a818670d822070ed3c2ccba31e_a163e20ec5\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":6.96,\"path\":\"customer/20221102\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221102/thumbnail_4ei_TD_Cp_SC_20ya89473a818670d822070ed3c2ccba31e_a163e20ec5.png\"}}', '4ei_TD_Cp_SC_20ya89473a818670d822070ed3c2ccba31e_a163e20ec5', '.png', 'image/png', '6.80', 'http://microripples.cn:19999/public/agaid/customer/20221102/4ei_TD_Cp_SC_20ya89473a818670d822070ed3c2ccba31e_a163e20ec5.png', null, 'minio-ce', null, null, null, '2022-11-02 02:53:25', '2022-11-02 02:53:25');
INSERT INTO `upload_file` VALUES ('97', 'Wt30XQ9y1jXhab7cdcb048cb4b51a054e1825c9abc77.png', 'wechat', 'wechat', '500', '500', '{\"thumbnail\":{\"name\":\"thumbnail_Wt30XQ9y1jXhab7cdcb048cb4b51a054e1825c9abc77.png\",\"hash\":\"thumbnail_Wt30_XQ_9y1j_Xhab7cdcb048cb4b51a054e1825c9abc77_d5b2a38e4a\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":5.13,\"path\":\"customer/20221102\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221102/thumbnail_Wt30_XQ_9y1j_Xhab7cdcb048cb4b51a054e1825c9abc77_d5b2a38e4a.png\"}}', 'Wt30_XQ_9y1j_Xhab7cdcb048cb4b51a054e1825c9abc77_d5b2a38e4a', '.png', 'image/png', '5.21', 'http://microripples.cn:19999/public/agaid/customer/20221102/Wt30_XQ_9y1j_Xhab7cdcb048cb4b51a054e1825c9abc77_d5b2a38e4a.png', null, 'minio-ce', null, null, null, '2022-11-02 02:53:32', '2022-11-02 02:53:32');
INSERT INTO `upload_file` VALUES ('98', 'ErxwojOiQqHU3982616db945eab2eccb9c91149500da.png', 'wechat', 'wechat', '194', '194', '{\"thumbnail\":{\"name\":\"thumbnail_ErxwojOiQqHU3982616db945eab2eccb9c91149500da.png\",\"hash\":\"thumbnail_Erxwoj_Oi_Qq_HU_3982616db945eab2eccb9c91149500da_7f43ffc07c\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":156,\"height\":156,\"size\":20.05,\"path\":\"customer/20221102\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221102/thumbnail_Erxwoj_Oi_Qq_HU_3982616db945eab2eccb9c91149500da_7f43ffc07c.png\"}}', 'Erxwoj_Oi_Qq_HU_3982616db945eab2eccb9c91149500da_7f43ffc07c', '.png', 'image/png', '11.18', 'http://microripples.cn:19999/public/agaid/customer/20221102/Erxwoj_Oi_Qq_HU_3982616db945eab2eccb9c91149500da_7f43ffc07c.png', null, 'minio-ce', null, null, null, '2022-11-02 02:55:40', '2022-11-02 02:55:40');
INSERT INTO `upload_file` VALUES ('99', 'M3liOjTl0TkN2f1aac650c5eec64c5c9fe8351b07f89.jpg', 'wechat', 'wechat', '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_M3liOjTl0TkN2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_M3li_Oj_Tl0_Tk_N2f1aac650c5eec64c5c9fe8351b07f89_ce6090ccba\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer/20221102\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221102/thumbnail_M3li_Oj_Tl0_Tk_N2f1aac650c5eec64c5c9fe8351b07f89_ce6090ccba.jpg\"}}', 'M3li_Oj_Tl0_Tk_N2f1aac650c5eec64c5c9fe8351b07f89_ce6090ccba', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/20221102/M3li_Oj_Tl0_Tk_N2f1aac650c5eec64c5c9fe8351b07f89_ce6090ccba.jpg', null, 'minio-ce', null, null, null, '2022-11-02 02:55:46', '2022-11-02 02:55:46');
INSERT INTO `upload_file` VALUES ('100', 'jAopwk4v7jG91011be7761719ac4642bc3436d499e77.png', 'wechat', 'wechat', '269', '79', '{\"thumbnail\":{\"name\":\"thumbnail_jAopwk4v7jG91011be7761719ac4642bc3436d499e77.png\",\"hash\":\"thumbnail_j_Aopwk4v7j_G91011be7761719ac4642bc3436d499e77_8fe9ee0612\",\"ext\":\".png\",\"mime\":\"image/png\",\"width\":245,\"height\":72,\"size\":12.43,\"path\":\"customer/20221102\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221102/thumbnail_j_Aopwk4v7j_G91011be7761719ac4642bc3436d499e77_8fe9ee0612.png\"}}', 'j_Aopwk4v7j_G91011be7761719ac4642bc3436d499e77_8fe9ee0612', '.png', 'image/png', '5.44', 'http://microripples.cn:19999/public/agaid/customer/20221102/j_Aopwk4v7j_G91011be7761719ac4642bc3436d499e77_8fe9ee0612.png', null, 'minio-ce', null, null, null, '2022-11-02 03:07:18', '2022-11-02 03:07:18');
INSERT INTO `upload_file` VALUES ('101', 'SiTIsEYz1E8ib3fc7257cc9027db0349c4a10f2a6967.jpg', 'wechat', 'wechat', '3572', '2026', '{\"thumbnail\":{\"name\":\"thumbnail_SiTIsEYz1E8ib3fc7257cc9027db0349c4a10f2a6967.jpg\",\"hash\":\"thumbnail_Si_T_Is_E_Yz1_E8ib3fc7257cc9027db0349c4a10f2a6967_ed40c31e97\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":245,\"height\":139,\"size\":4.82,\"path\":\"customer/20221103\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221103/thumbnail_Si_T_Is_E_Yz1_E8ib3fc7257cc9027db0349c4a10f2a6967_ed40c31e97.jpg\"},\"large\":{\"name\":\"large_SiTIsEYz1E8ib3fc7257cc9027db0349c4a10f2a6967.jpg\",\"hash\":\"large_Si_T_Is_E_Yz1_E8ib3fc7257cc9027db0349c4a10f2a6967_ed40c31e97\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":1000,\"height\":567,\"size\":90.69,\"path\":\"customer/20221103\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221103/large_Si_T_Is_E_Yz1_E8ib3fc7257cc9027db0349c4a10f2a6967_ed40c31e97.jpg\"},\"medium\":{\"name\":\"medium_SiTIsEYz1E8ib3fc7257cc9027db0349c4a10f2a6967.jpg\",\"hash\":\"medium_Si_T_Is_E_Yz1_E8ib3fc7257cc9027db0349c4a10f2a6967_ed40c31e97\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":425,\"size\":50.06,\"path\":\"customer/20221103\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221103/medium_Si_T_Is_E_Yz1_E8ib3fc7257cc9027db0349c4a10f2a6967_ed40c31e97.jpg\"},\"small\":{\"name\":\"small_SiTIsEYz1E8ib3fc7257cc9027db0349c4a10f2a6967.jpg\",\"hash\":\"small_Si_T_Is_E_Yz1_E8ib3fc7257cc9027db0349c4a10f2a6967_ed40c31e97\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":284,\"size\":21.7,\"path\":\"customer/20221103\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221103/small_Si_T_Is_E_Yz1_E8ib3fc7257cc9027db0349c4a10f2a6967_ed40c31e97.jpg\"}}', 'Si_T_Is_E_Yz1_E8ib3fc7257cc9027db0349c4a10f2a6967_ed40c31e97', '.jpg', 'image/jpeg', '766.64', 'http://microripples.cn:19999/public/agaid/customer/20221103/Si_T_Is_E_Yz1_E8ib3fc7257cc9027db0349c4a10f2a6967_ed40c31e97.jpg', null, 'minio-ce', null, null, null, '2022-11-03 03:17:37', '2022-11-03 03:17:37');
INSERT INTO `upload_file` VALUES ('102', '1vyrp8tder5M2f1aac650c5eec64c5c9fe8351b07f89.jpg', 'wechat', 'wechat', '200', '200', '{\"thumbnail\":{\"name\":\"thumbnail_1vyrp8tder5M2f1aac650c5eec64c5c9fe8351b07f89.jpg\",\"hash\":\"thumbnail_1vyrp8tder5_M2f1aac650c5eec64c5c9fe8351b07f89_05b4e299e3\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":4.22,\"path\":\"customer/20221105\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221105/thumbnail_1vyrp8tder5_M2f1aac650c5eec64c5c9fe8351b07f89_05b4e299e3.jpg\"}}', '1vyrp8tder5_M2f1aac650c5eec64c5c9fe8351b07f89_05b4e299e3', '.jpg', 'image/jpeg', '5.75', 'http://microripples.cn:19999/public/agaid/customer/20221105/1vyrp8tder5_M2f1aac650c5eec64c5c9fe8351b07f89_05b4e299e3.jpg', null, 'minio-ce', null, null, null, '2022-11-05 05:11:26', '2022-11-05 05:11:26');
INSERT INTO `upload_file` VALUES ('103', 'WFWe5jmBKs7Jfec2836c8b809a4080b395dedf2d06c8.jpg', 'wechat', 'wechat', '1080', '640', '{\"thumbnail\":{\"name\":\"thumbnail_WFWe5jmBKs7Jfec2836c8b809a4080b395dedf2d06c8.jpg\",\"hash\":\"thumbnail_WF_We5jm_B_Ks7_Jfec2836c8b809a4080b395dedf2d06c8_3973d65819\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":245,\"height\":145,\"size\":10.99,\"path\":\"customer/20221105\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221105/thumbnail_WF_We5jm_B_Ks7_Jfec2836c8b809a4080b395dedf2d06c8_3973d65819.jpg\"},\"large\":{\"name\":\"large_WFWe5jmBKs7Jfec2836c8b809a4080b395dedf2d06c8.jpg\",\"hash\":\"large_WF_We5jm_B_Ks7_Jfec2836c8b809a4080b395dedf2d06c8_3973d65819\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":1000,\"height\":593,\"size\":94.73,\"path\":\"customer/20221105\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221105/large_WF_We5jm_B_Ks7_Jfec2836c8b809a4080b395dedf2d06c8_3973d65819.jpg\"},\"medium\":{\"name\":\"medium_WFWe5jmBKs7Jfec2836c8b809a4080b395dedf2d06c8.jpg\",\"hash\":\"medium_WF_We5jm_B_Ks7_Jfec2836c8b809a4080b395dedf2d06c8_3973d65819\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":750,\"height\":444,\"size\":62.52,\"path\":\"customer/20221105\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221105/medium_WF_We5jm_B_Ks7_Jfec2836c8b809a4080b395dedf2d06c8_3973d65819.jpg\"},\"small\":{\"name\":\"small_WFWe5jmBKs7Jfec2836c8b809a4080b395dedf2d06c8.jpg\",\"hash\":\"small_WF_We5jm_B_Ks7_Jfec2836c8b809a4080b395dedf2d06c8_3973d65819\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":500,\"height\":296,\"size\":34.3,\"path\":\"customer/20221105\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221105/small_WF_We5jm_B_Ks7_Jfec2836c8b809a4080b395dedf2d06c8_3973d65819.jpg\"}}', 'WF_We5jm_B_Ks7_Jfec2836c8b809a4080b395dedf2d06c8_3973d65819', '.jpg', 'image/jpeg', '81.30', 'http://microripples.cn:19999/public/agaid/customer/20221105/WF_We5jm_B_Ks7_Jfec2836c8b809a4080b395dedf2d06c8_3973d65819.jpg', null, 'minio-ce', null, null, null, '2022-11-05 05:11:34', '2022-11-05 05:11:34');
INSERT INTO `upload_file` VALUES ('104', 'lmPQ7KHm3yGl61cc4dd54f59a0ab1d92d658b2ecd6ce.mp4', 'wechat', 'wechat', null, null, null, 'lm_PQ_7_K_Hm3y_Gl61cc4dd54f59a0ab1d92d658b2ecd6ce_e851963044', '.mp4', 'video/mp4', '2244.80', 'http://microripples.cn:19999/public/agaid/customer/20221105/lm_PQ_7_K_Hm3y_Gl61cc4dd54f59a0ab1d92d658b2ecd6ce_e851963044.mp4', null, 'minio-ce', null, null, null, '2022-11-05 05:17:46', '2022-11-05 05:17:46');
INSERT INTO `upload_file` VALUES ('105', 'tmp_a1ac2e0e245806f389f062c8d504fb7ba3dd7ea87dc83d83.jpg', 'wechat', 'wechat', '640', '642', '{\"thumbnail\":{\"name\":\"thumbnail_tmp_a1ac2e0e245806f389f062c8d504fb7ba3dd7ea87dc83d83.jpg\",\"hash\":\"thumbnail_tmp_a1ac2e0e245806f389f062c8d504fb7ba3dd7ea87dc83d83_45f57fd170\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":156,\"height\":156,\"size\":13.75,\"path\":\"customer/20221105\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221105/thumbnail_tmp_a1ac2e0e245806f389f062c8d504fb7ba3dd7ea87dc83d83_45f57fd170.jpg\"},\"small\":{\"name\":\"small_tmp_a1ac2e0e245806f389f062c8d504fb7ba3dd7ea87dc83d83.jpg\",\"hash\":\"small_tmp_a1ac2e0e245806f389f062c8d504fb7ba3dd7ea87dc83d83_45f57fd170\",\"ext\":\".jpg\",\"mime\":\"image/jpeg\",\"width\":498,\"height\":500,\"size\":42.45,\"path\":\"customer/20221105\",\"url\":\"http://microripples.cn:19999/public/agaid/customer/20221105/small_tmp_a1ac2e0e245806f389f062c8d504fb7ba3dd7ea87dc83d83_45f57fd170.jpg\"}}', 'tmp_a1ac2e0e245806f389f062c8d504fb7ba3dd7ea87dc83d83_45f57fd170', '.jpg', 'image/jpeg', '40.41', 'http://microripples.cn:19999/public/agaid/customer/20221105/tmp_a1ac2e0e245806f389f062c8d504fb7ba3dd7ea87dc83d83_45f57fd170.jpg', null, 'minio-ce', null, null, null, '2022-11-05 07:01:37', '2022-11-05 07:01:37');

-- ----------------------------
-- Table structure for upload_file_morph
-- ----------------------------
DROP TABLE IF EXISTS `upload_file_morph`;
CREATE TABLE `upload_file_morph` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `upload_file_id` int(11) DEFAULT NULL,
  `related_id` int(11) DEFAULT NULL,
  `related_type` longtext,
  `field` longtext,
  `order` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=132 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of upload_file_morph
-- ----------------------------
INSERT INTO `upload_file_morph` VALUES ('44', '20', '9', 'articles', 'image', '1');
INSERT INTO `upload_file_morph` VALUES ('45', '19', '8', 'articles', 'image', '1');
INSERT INTO `upload_file_morph` VALUES ('46', '21', '10', 'articles', 'image', '1');
INSERT INTO `upload_file_morph` VALUES ('49', '23', '3', 'components_sections_carousels_items', 'media', '1');
INSERT INTO `upload_file_morph` VALUES ('50', '21', '1', 'components_sections_carousels_items', 'media', '1');
INSERT INTO `upload_file_morph` VALUES ('51', '20', '2', 'components_sections_carousels_items', 'media', '1');
INSERT INTO `upload_file_morph` VALUES ('53', '24', '1', 'configs', 'site_logo', '1');
INSERT INTO `upload_file_morph` VALUES ('89', '14', '1', 'components_sections_qualifications', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('90', '15', '2', 'components_sections_qualifications', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('91', '16', '3', 'components_sections_qualifications', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('92', '17', '4', 'components_sections_qualifications', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('93', '18', '5', 'components_sections_qualifications', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('97', '25', '11', 'articles', 'image', '1');
INSERT INTO `upload_file_morph` VALUES ('99', '32', '31', 'categories', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('100', '33', '32', 'categories', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('101', '33', '33', 'categories', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('102', '33', '34', 'categories', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('103', '33', '35', 'categories', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('104', '33', '36', 'categories', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('105', '27', '37', 'categories', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('106', '31', '28', 'categories', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('107', '34', '38', 'categories', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('108', '35', '39', 'categories', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('109', '36', '40', 'categories', 'thumb', '1');
INSERT INTO `upload_file_morph` VALUES ('110', '35', '2', 'professors', 'image', '1');
INSERT INTO `upload_file_morph` VALUES ('111', '37', '1', 'atnews', 'image', '1');
INSERT INTO `upload_file_morph` VALUES ('112', '39', '2', 'atnews', 'image', '1');
INSERT INTO `upload_file_morph` VALUES ('113', '39', '4', 'components_sections_carousels_items', 'media', '1');
INSERT INTO `upload_file_morph` VALUES ('116', '43', '12', 'articles', 'images', '1');
INSERT INTO `upload_file_morph` VALUES ('117', '41', '12', 'articles', 'images', '2');
INSERT INTO `upload_file_morph` VALUES ('118', '42', '12', 'articles', 'images', '3');
INSERT INTO `upload_file_morph` VALUES ('119', '40', '12', 'articles', 'images', '4');
INSERT INTO `upload_file_morph` VALUES ('120', '44', '12', 'articles', 'videos', '1');
INSERT INTO `upload_file_morph` VALUES ('121', '43', '1', 'articles', 'images', '1');
INSERT INTO `upload_file_morph` VALUES ('122', '41', '1', 'articles', 'images', '2');
INSERT INTO `upload_file_morph` VALUES ('123', '42', '1', 'articles', 'images', '3');
INSERT INTO `upload_file_morph` VALUES ('124', '44', '1', 'articles', 'videos', '1');
INSERT INTO `upload_file_morph` VALUES ('125', '44', '3', 'atnews', 'video', '1');
INSERT INTO `upload_file_morph` VALUES ('126', '96', '13', 'articles', 'images', '1');
INSERT INTO `upload_file_morph` VALUES ('127', '97', '13', 'articles', 'images', '2');
INSERT INTO `upload_file_morph` VALUES ('128', '98', '14', 'articles', 'images', '1');
INSERT INTO `upload_file_morph` VALUES ('129', '99', '14', 'articles', 'images', '2');
INSERT INTO `upload_file_morph` VALUES ('130', '100', '15', 'articles', 'images', '1');
INSERT INTO `upload_file_morph` VALUES ('131', '101', '16', 'articles', 'images', '1');

-- ----------------------------
-- Table structure for users-permissions_permission
-- ----------------------------
DROP TABLE IF EXISTS `users-permissions_permission`;
CREATE TABLE `users-permissions_permission` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(255) NOT NULL,
  `controller` varchar(255) NOT NULL,
  `action` varchar(255) NOT NULL,
  `enabled` tinyint(1) NOT NULL,
  `policy` varchar(255) DEFAULT NULL,
  `role` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1017 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of users-permissions_permission
-- ----------------------------
INSERT INTO `users-permissions_permission` VALUES ('59', 'application', 'article', 'browse', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('60', 'application', 'article', 'browse', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('61', 'application', 'article', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('62', 'application', 'article', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('63', 'application', 'article', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('64', 'application', 'article', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('65', 'application', 'article', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('66', 'application', 'article', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('67', 'application', 'article', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('68', 'application', 'article', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('69', 'application', 'article', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('70', 'application', 'article', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('75', 'application', 'article', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('76', 'application', 'article', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('77', 'application', 'carousel', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('78', 'application', 'carousel', 'count', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('79', 'application', 'carousel', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('80', 'application', 'carousel', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('81', 'application', 'carousel', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('82', 'application', 'carousel', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('83', 'application', 'carousel', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('84', 'application', 'carousel', 'find', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('85', 'application', 'carousel', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('86', 'application', 'carousel', 'findone', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('87', 'application', 'carousel', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('88', 'application', 'carousel', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('89', 'application', 'category', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('90', 'application', 'category', 'count', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('91', 'application', 'category', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('92', 'application', 'category', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('93', 'application', 'category', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('94', 'application', 'category', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('95', 'application', 'category', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('96', 'application', 'category', 'find', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('97', 'application', 'category', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('98', 'application', 'category', 'findone', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('99', 'application', 'category', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('100', 'application', 'category', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('175', 'application', 'sys-menu', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('176', 'application', 'sys-menu', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('177', 'application', 'sys-menu', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('178', 'application', 'sys-menu', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('179', 'application', 'sys-menu', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('180', 'application', 'sys-menu', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('181', 'application', 'sys-menu', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('182', 'application', 'sys-menu', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('183', 'application', 'sys-menu', 'findme', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('184', 'application', 'sys-menu', 'findme', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('185', 'application', 'sys-menu', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('186', 'application', 'sys-menu', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('187', 'application', 'sys-menu', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('188', 'application', 'sys-menu', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('189', 'application', 'sys-role', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('190', 'application', 'sys-role', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('191', 'application', 'sys-role', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('192', 'application', 'sys-role', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('193', 'application', 'sys-role', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('194', 'application', 'sys-role', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('195', 'application', 'sys-role', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('196', 'application', 'sys-role', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('197', 'application', 'sys-role', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('198', 'application', 'sys-role', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('199', 'application', 'sys-role', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('200', 'application', 'sys-role', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('201', 'application', 'sys-user', 'register', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('202', 'application', 'sys-user', 'register', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('203', 'application', 'writer', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('204', 'application', 'writer', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('205', 'application', 'writer', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('206', 'application', 'writer', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('207', 'application', 'writer', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('208', 'application', 'writer', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('209', 'application', 'writer', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('210', 'application', 'writer', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('211', 'application', 'writer', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('212', 'application', 'writer', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('213', 'application', 'writer', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('214', 'application', 'writer', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('215', 'content-manager', 'collection-types', 'bulkdelete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('216', 'content-manager', 'collection-types', 'bulkdelete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('217', 'content-manager', 'collection-types', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('218', 'content-manager', 'collection-types', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('219', 'content-manager', 'collection-types', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('220', 'content-manager', 'collection-types', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('221', 'content-manager', 'collection-types', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('222', 'content-manager', 'collection-types', 'previewmanyrelations', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('223', 'content-manager', 'collection-types', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('224', 'content-manager', 'collection-types', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('225', 'content-manager', 'collection-types', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('226', 'content-manager', 'collection-types', 'previewmanyrelations', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('227', 'content-manager', 'collection-types', 'publish', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('228', 'content-manager', 'collection-types', 'publish', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('229', 'content-manager', 'collection-types', 'unpublish', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('230', 'content-manager', 'collection-types', 'unpublish', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('231', 'content-manager', 'collection-types', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('232', 'content-manager', 'collection-types', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('233', 'content-manager', 'components', 'findcomponentconfiguration', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('234', 'content-manager', 'components', 'findcomponentconfiguration', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('235', 'content-manager', 'components', 'findcomponents', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('236', 'content-manager', 'components', 'findcomponents', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('237', 'content-manager', 'components', 'updatecomponentconfiguration', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('238', 'content-manager', 'components', 'updatecomponentconfiguration', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('239', 'content-manager', 'content-types', 'findcontenttypeconfiguration', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('240', 'content-manager', 'content-types', 'findcontenttypeconfiguration', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('241', 'content-manager', 'content-types', 'findcontenttypes', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('242', 'content-manager', 'content-types', 'findcontenttypes', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('243', 'content-manager', 'content-types', 'findcontenttypessettings', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('244', 'content-manager', 'content-types', 'findcontenttypessettings', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('245', 'content-manager', 'content-types', 'updatecontenttypeconfiguration', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('246', 'content-manager', 'content-types', 'updatecontenttypeconfiguration', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('247', 'content-manager', 'relations', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('248', 'content-manager', 'relations', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('249', 'content-manager', 'single-types', 'createorupdate', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('250', 'content-manager', 'single-types', 'createorupdate', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('251', 'content-manager', 'single-types', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('252', 'content-manager', 'single-types', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('253', 'content-manager', 'single-types', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('254', 'content-manager', 'single-types', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('255', 'content-manager', 'single-types', 'publish', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('256', 'content-manager', 'single-types', 'publish', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('257', 'content-manager', 'single-types', 'unpublish', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('258', 'content-manager', 'single-types', 'unpublish', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('259', 'content-manager', 'uid', 'checkuidavailability', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('260', 'content-manager', 'uid', 'checkuidavailability', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('261', 'content-manager', 'uid', 'generateuid', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('262', 'content-type-builder', 'componentcategories', 'deletecategory', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('263', 'content-manager', 'uid', 'generateuid', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('264', 'content-type-builder', 'builder', 'getreservednames', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('265', 'content-type-builder', 'builder', 'getreservednames', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('266', 'content-type-builder', 'componentcategories', 'deletecategory', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('267', 'content-type-builder', 'componentcategories', 'editcategory', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('268', 'content-type-builder', 'componentcategories', 'editcategory', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('269', 'content-type-builder', 'components', 'createcomponent', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('270', 'content-type-builder', 'components', 'createcomponent', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('271', 'content-type-builder', 'components', 'deletecomponent', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('272', 'content-type-builder', 'components', 'deletecomponent', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('273', 'content-type-builder', 'components', 'getcomponent', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('274', 'content-type-builder', 'components', 'getcomponent', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('275', 'content-type-builder', 'components', 'getcomponents', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('276', 'content-type-builder', 'components', 'getcomponents', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('277', 'content-type-builder', 'components', 'updatecomponent', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('278', 'content-type-builder', 'components', 'updatecomponent', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('279', 'content-type-builder', 'connections', 'getconnections', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('280', 'content-type-builder', 'connections', 'getconnections', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('281', 'content-type-builder', 'contenttypes', 'createcontenttype', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('282', 'content-type-builder', 'contenttypes', 'createcontenttype', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('283', 'content-type-builder', 'contenttypes', 'deletecontenttype', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('284', 'content-type-builder', 'contenttypes', 'deletecontenttype', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('285', 'content-type-builder', 'contenttypes', 'getcontenttype', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('286', 'content-type-builder', 'contenttypes', 'getcontenttype', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('287', 'content-type-builder', 'contenttypes', 'getcontenttypes', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('288', 'content-type-builder', 'contenttypes', 'getcontenttypes', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('289', 'content-type-builder', 'contenttypes', 'updatecontenttype', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('290', 'content-type-builder', 'contenttypes', 'updatecontenttype', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('291', 'documentation', 'documentation', 'deletedoc', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('292', 'documentation', 'documentation', 'deletedoc', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('293', 'documentation', 'documentation', 'getinfos', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('294', 'documentation', 'documentation', 'getinfos', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('295', 'documentation', 'documentation', 'index', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('296', 'documentation', 'documentation', 'index', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('297', 'documentation', 'documentation', 'login', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('298', 'documentation', 'documentation', 'login', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('299', 'documentation', 'documentation', 'loginview', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('300', 'documentation', 'documentation', 'loginview', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('301', 'documentation', 'documentation', 'regeneratedoc', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('302', 'documentation', 'documentation', 'regeneratedoc', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('303', 'documentation', 'documentation', 'updatesettings', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('304', 'documentation', 'documentation', 'updatesettings', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('305', 'email', 'email', 'getsettings', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('306', 'email', 'email', 'getsettings', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('307', 'email', 'email', 'send', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('308', 'email', 'email', 'send', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('309', 'email', 'email', 'test', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('310', 'email', 'email', 'test', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('311', 'entity-relationship-chart', 'entity-relationship-chart', 'geterdata', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('312', 'entity-relationship-chart', 'entity-relationship-chart', 'geterdata', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('313', 'entity-relationship-chart', 'entity-relationship-chart', 'index', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('314', 'entity-relationship-chart', 'entity-relationship-chart', 'index', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('315', 'i18n', 'content-types', 'getnonlocalizedattributes', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('316', 'i18n', 'content-types', 'getnonlocalizedattributes', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('317', 'i18n', 'iso-locales', 'listisolocales', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('318', 'i18n', 'iso-locales', 'listisolocales', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('319', 'i18n', 'locales', 'createlocale', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('320', 'i18n', 'locales', 'createlocale', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('321', 'i18n', 'locales', 'deletelocale', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('322', 'i18n', 'locales', 'deletelocale', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('323', 'i18n', 'locales', 'listlocales', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('324', 'i18n', 'locales', 'listlocales', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('325', 'i18n', 'locales', 'updatelocale', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('326', 'i18n', 'locales', 'updatelocale', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('327', 'upload', 'upload', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('328', 'upload', 'upload', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('329', 'upload', 'upload', 'destroy', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('330', 'upload', 'upload', 'destroy', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('331', 'upload', 'upload', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('332', 'upload', 'upload', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('333', 'upload', 'upload', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('334', 'upload', 'upload', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('335', 'upload', 'upload', 'getsettings', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('336', 'upload', 'upload', 'getsettings', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('337', 'upload', 'upload', 'search', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('338', 'upload', 'upload', 'search', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('339', 'upload', 'upload', 'updatesettings', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('340', 'upload', 'upload', 'updatesettings', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('341', 'upload', 'upload', 'upload', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('342', 'upload', 'upload', 'upload', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('343', 'users-permissions', 'auth', 'callback', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('344', 'users-permissions', 'auth', 'callback', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('345', 'users-permissions', 'auth', 'connect', '1', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('346', 'users-permissions', 'auth', 'connect', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('347', 'users-permissions', 'auth', 'emailconfirmation', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('348', 'users-permissions', 'auth', 'emailconfirmation', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('349', 'users-permissions', 'auth', 'forgotpassword', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('350', 'users-permissions', 'auth', 'forgotpassword', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('351', 'users-permissions', 'auth', 'register', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('352', 'users-permissions', 'auth', 'register', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('353', 'users-permissions', 'auth', 'resetpassword', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('354', 'users-permissions', 'auth', 'resetpassword', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('355', 'users-permissions', 'auth', 'sendemailconfirmation', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('356', 'users-permissions', 'auth', 'sendemailconfirmation', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('357', 'users-permissions', 'user', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('358', 'users-permissions', 'user', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('359', 'users-permissions', 'user', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('360', 'users-permissions', 'user', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('361', 'users-permissions', 'user', 'destroy', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('362', 'users-permissions', 'user', 'destroy', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('363', 'users-permissions', 'user', 'destroyall', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('364', 'users-permissions', 'user', 'destroyall', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('365', 'users-permissions', 'user', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('366', 'users-permissions', 'user', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('367', 'users-permissions', 'user', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('368', 'users-permissions', 'user', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('369', 'users-permissions', 'user', 'me', '1', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('370', 'users-permissions', 'user', 'me', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('371', 'users-permissions', 'user', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('372', 'users-permissions', 'user', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('373', 'users-permissions', 'userspermissions', 'createrole', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('374', 'users-permissions', 'userspermissions', 'createrole', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('375', 'users-permissions', 'userspermissions', 'deleterole', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('376', 'users-permissions', 'userspermissions', 'deleterole', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('377', 'users-permissions', 'userspermissions', 'getadvancedsettings', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('378', 'users-permissions', 'userspermissions', 'getadvancedsettings', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('379', 'users-permissions', 'userspermissions', 'getemailtemplate', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('380', 'users-permissions', 'userspermissions', 'getemailtemplate', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('381', 'users-permissions', 'userspermissions', 'getpermissions', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('382', 'users-permissions', 'userspermissions', 'getpermissions', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('383', 'users-permissions', 'userspermissions', 'getpolicies', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('384', 'users-permissions', 'userspermissions', 'getpolicies', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('385', 'users-permissions', 'userspermissions', 'getproviders', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('386', 'users-permissions', 'userspermissions', 'getproviders', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('387', 'users-permissions', 'userspermissions', 'getrole', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('388', 'users-permissions', 'userspermissions', 'getrole', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('389', 'users-permissions', 'userspermissions', 'getroles', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('390', 'users-permissions', 'userspermissions', 'getroles', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('391', 'users-permissions', 'userspermissions', 'getroutes', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('392', 'users-permissions', 'userspermissions', 'getroutes', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('393', 'users-permissions', 'userspermissions', 'index', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('394', 'users-permissions', 'userspermissions', 'index', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('395', 'users-permissions', 'userspermissions', 'searchusers', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('396', 'users-permissions', 'userspermissions', 'searchusers', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('397', 'users-permissions', 'userspermissions', 'updateadvancedsettings', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('398', 'users-permissions', 'userspermissions', 'updateadvancedsettings', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('399', 'users-permissions', 'userspermissions', 'updateemailtemplate', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('400', 'users-permissions', 'userspermissions', 'updateemailtemplate', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('401', 'users-permissions', 'userspermissions', 'updateproviders', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('402', 'users-permissions', 'userspermissions', 'updateproviders', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('403', 'users-permissions', 'userspermissions', 'updaterole', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('404', 'users-permissions', 'userspermissions', 'updaterole', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('405', 'application', 'article', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('406', 'application', 'article', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('407', 'application', 'article', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('408', 'application', 'article', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('409', 'application', 'article', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('410', 'application', 'article', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('411', 'application', 'article', 'browse', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('414', 'application', 'carousel', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('415', 'application', 'carousel', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('416', 'application', 'carousel', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('417', 'application', 'carousel', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('418', 'application', 'carousel', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('419', 'application', 'carousel', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('420', 'application', 'category', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('421', 'application', 'category', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('422', 'application', 'category', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('423', 'application', 'category', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('424', 'application', 'category', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('425', 'application', 'category', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('437', 'application', 'sys-menu', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('439', 'application', 'sys-menu', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('440', 'application', 'sys-menu', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('441', 'application', 'sys-menu', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('442', 'application', 'sys-menu', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('443', 'application', 'sys-menu', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('444', 'application', 'sys-menu', 'findme', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('445', 'application', 'sys-role', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('446', 'application', 'sys-role', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('447', 'application', 'sys-role', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('448', 'application', 'sys-role', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('449', 'application', 'sys-role', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('450', 'application', 'sys-role', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('451', 'application', 'writer', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('452', 'application', 'sys-user', 'register', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('453', 'application', 'writer', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('454', 'application', 'writer', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('455', 'application', 'writer', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('456', 'application', 'writer', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('457', 'content-manager', 'collection-types', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('458', 'application', 'writer', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('459', 'content-manager', 'collection-types', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('460', 'content-manager', 'collection-types', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('461', 'content-manager', 'collection-types', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('462', 'content-manager', 'collection-types', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('463', 'content-manager', 'collection-types', 'publish', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('464', 'content-manager', 'collection-types', 'unpublish', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('465', 'content-manager', 'collection-types', 'bulkdelete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('466', 'content-manager', 'collection-types', 'previewmanyrelations', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('467', 'content-manager', 'components', 'findcomponents', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('468', 'content-manager', 'components', 'findcomponentconfiguration', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('469', 'content-manager', 'components', 'updatecomponentconfiguration', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('470', 'content-manager', 'content-types', 'findcontenttypes', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('471', 'content-manager', 'content-types', 'findcontenttypessettings', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('472', 'content-manager', 'content-types', 'findcontenttypeconfiguration', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('473', 'content-manager', 'content-types', 'updatecontenttypeconfiguration', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('474', 'content-manager', 'relations', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('475', 'content-manager', 'single-types', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('476', 'content-manager', 'single-types', 'publish', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('477', 'content-manager', 'single-types', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('478', 'content-manager', 'single-types', 'createorupdate', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('479', 'content-manager', 'single-types', 'unpublish', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('480', 'content-manager', 'uid', 'generateuid', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('481', 'content-manager', 'uid', 'checkuidavailability', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('482', 'content-type-builder', 'builder', 'getreservednames', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('483', 'content-type-builder', 'componentcategories', 'editcategory', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('484', 'content-type-builder', 'componentcategories', 'deletecategory', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('485', 'content-type-builder', 'components', 'createcomponent', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('486', 'content-type-builder', 'components', 'getcomponents', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('487', 'content-type-builder', 'components', 'getcomponent', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('488', 'content-type-builder', 'components', 'updatecomponent', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('489', 'content-type-builder', 'components', 'deletecomponent', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('490', 'content-type-builder', 'contenttypes', 'createcontenttype', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('491', 'content-type-builder', 'connections', 'getconnections', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('492', 'content-type-builder', 'contenttypes', 'getcontenttypes', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('493', 'content-type-builder', 'contenttypes', 'getcontenttype', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('494', 'content-type-builder', 'contenttypes', 'updatecontenttype', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('495', 'content-type-builder', 'contenttypes', 'deletecontenttype', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('496', 'documentation', 'documentation', 'getinfos', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('497', 'documentation', 'documentation', 'index', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('498', 'documentation', 'documentation', 'loginview', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('499', 'documentation', 'documentation', 'updatesettings', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('500', 'documentation', 'documentation', 'login', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('501', 'documentation', 'documentation', 'regeneratedoc', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('502', 'documentation', 'documentation', 'deletedoc', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('503', 'email', 'email', 'send', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('504', 'email', 'email', 'test', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('505', 'email', 'email', 'getsettings', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('506', 'entity-relationship-chart', 'entity-relationship-chart', 'index', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('507', 'entity-relationship-chart', 'entity-relationship-chart', 'geterdata', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('508', 'i18n', 'content-types', 'getnonlocalizedattributes', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('509', 'i18n', 'iso-locales', 'listisolocales', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('510', 'i18n', 'locales', 'createlocale', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('511', 'i18n', 'locales', 'updatelocale', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('512', 'i18n', 'locales', 'deletelocale', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('513', 'i18n', 'locales', 'listlocales', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('514', 'upload', 'upload', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('515', 'upload', 'upload', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('516', 'upload', 'upload', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('517', 'upload', 'upload', 'destroy', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('518', 'upload', 'upload', 'updatesettings', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('519', 'upload', 'upload', 'getsettings', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('520', 'upload', 'upload', 'upload', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('521', 'upload', 'upload', 'search', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('522', 'users-permissions', 'auth', 'callback', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('523', 'users-permissions', 'auth', 'resetpassword', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('524', 'users-permissions', 'auth', 'connect', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('525', 'users-permissions', 'auth', 'forgotpassword', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('526', 'users-permissions', 'auth', 'register', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('527', 'users-permissions', 'auth', 'emailconfirmation', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('528', 'users-permissions', 'auth', 'sendemailconfirmation', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('529', 'users-permissions', 'user', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('530', 'users-permissions', 'user', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('531', 'users-permissions', 'user', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('532', 'users-permissions', 'user', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('533', 'users-permissions', 'user', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('534', 'users-permissions', 'user', 'destroy', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('535', 'users-permissions', 'user', 'destroyall', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('536', 'users-permissions', 'user', 'me', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('537', 'users-permissions', 'userspermissions', 'createrole', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('538', 'users-permissions', 'userspermissions', 'deleterole', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('539', 'users-permissions', 'userspermissions', 'getpermissions', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('540', 'users-permissions', 'userspermissions', 'getpolicies', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('541', 'users-permissions', 'userspermissions', 'getrole', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('542', 'users-permissions', 'userspermissions', 'getroles', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('543', 'users-permissions', 'userspermissions', 'getroutes', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('544', 'users-permissions', 'userspermissions', 'index', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('545', 'users-permissions', 'userspermissions', 'searchusers', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('546', 'users-permissions', 'userspermissions', 'updaterole', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('547', 'users-permissions', 'userspermissions', 'getemailtemplate', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('548', 'users-permissions', 'userspermissions', 'updateemailtemplate', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('549', 'users-permissions', 'userspermissions', 'getadvancedsettings', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('550', 'users-permissions', 'userspermissions', 'updateadvancedsettings', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('551', 'users-permissions', 'userspermissions', 'getproviders', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('552', 'users-permissions', 'userspermissions', 'updateproviders', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('571', 'application', 'dict', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('572', 'application', 'dict', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('573', 'application', 'dict', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('574', 'application', 'dict', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('575', 'application', 'dict', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('576', 'application', 'dict', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('577', 'application', 'dict', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('578', 'application', 'dict', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('579', 'application', 'dict', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('580', 'application', 'dict', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('581', 'application', 'dict', 'findone', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('582', 'application', 'dict', 'find', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('583', 'application', 'dict', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('584', 'application', 'dict', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('585', 'application', 'dict', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('586', 'application', 'dict', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('587', 'application', 'dict', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('588', 'application', 'dict', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('589', 'application', 'config', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('590', 'application', 'config', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('591', 'application', 'config', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('592', 'application', 'config', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('593', 'application', 'config', 'find', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('594', 'application', 'config', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('595', 'application', 'config', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('596', 'application', 'config', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('597', 'application', 'config', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('598', 'application', 'customer', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('599', 'application', 'customer', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('600', 'application', 'customer', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('601', 'application', 'customer', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('602', 'application', 'customer', 'create', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('603', 'application', 'customer', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('604', 'application', 'customer', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('605', 'application', 'customer', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('606', 'application', 'customer', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('607', 'application', 'customer', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('608', 'application', 'customer', 'find', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('609', 'application', 'customer', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('610', 'application', 'customer', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('611', 'application', 'customer', 'findone', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('612', 'application', 'customer', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('613', 'application', 'customer', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('614', 'application', 'customer', 'update', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('615', 'application', 'customer', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('634', 'application', 'professor', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('635', 'application', 'professor', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('636', 'application', 'professor', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('637', 'application', 'professor', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('638', 'application', 'professor', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('639', 'application', 'professor', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('640', 'application', 'professor', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('641', 'application', 'professor', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('642', 'application', 'professor', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('643', 'application', 'professor', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('644', 'application', 'professor', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('645', 'application', 'professor', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('646', 'application', 'professor', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('647', 'application', 'professor', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('648', 'application', 'professor', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('649', 'application', 'professor', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('650', 'application', 'professor', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('651', 'application', 'professor', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('652', 'application', 'bulletin', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('653', 'application', 'bulletin', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('654', 'application', 'bulletin', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('655', 'application', 'bulletin', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('656', 'application', 'bulletin', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('657', 'application', 'bulletin', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('658', 'application', 'bulletin', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('659', 'application', 'bulletin', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('660', 'application', 'bulletin', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('661', 'application', 'bulletin', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('662', 'application', 'bulletin', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('663', 'application', 'bulletin', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('664', 'application', 'bulletin', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('665', 'application', 'bulletin', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('666', 'application', 'bulletin', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('667', 'application', 'bulletin', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('668', 'application', 'bulletin', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('669', 'application', 'bulletin', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('670', 'application', 'bulletin', 'publish', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('671', 'application', 'bulletin', 'publish', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('672', 'application', 'bulletin', 'publish', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('673', 'application', 'bulletin', 'unpublish', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('674', 'application', 'bulletin', 'unpublish', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('675', 'application', 'bulletin', 'unpublish', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('676', 'application', 'bulletin', 'browse', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('677', 'application', 'bulletin', 'browse', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('678', 'application', 'bulletin', 'browse', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('679', 'application', 'tags', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('680', 'application', 'tags', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('681', 'application', 'tags', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('682', 'application', 'tags', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('683', 'application', 'tags', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('684', 'application', 'tags', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('685', 'application', 'tags', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('686', 'application', 'tags', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('687', 'application', 'tags', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('688', 'application', 'tags', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('689', 'application', 'tags', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('690', 'application', 'tags', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('691', 'application', 'tags', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('692', 'application', 'tags', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('693', 'application', 'tags', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('694', 'application', 'tags', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('695', 'application', 'tags', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('696', 'application', 'tags', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('697', 'application', 'consult', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('698', 'application', 'consult', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('699', 'application', 'consult', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('700', 'application', 'consult', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('701', 'application', 'consult', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('702', 'application', 'consult', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('703', 'application', 'consult', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('704', 'application', 'consult', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('705', 'application', 'consult', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('706', 'application', 'consult', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('707', 'application', 'consult', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('708', 'application', 'consult', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('709', 'application', 'consult', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('710', 'application', 'consult', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('711', 'application', 'consult', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('712', 'application', 'consult', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('713', 'application', 'consult', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('714', 'application', 'consult', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('733', 'application', 'atnews', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('734', 'application', 'atnews', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('735', 'application', 'atnews', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('736', 'application', 'atnews', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('737', 'application', 'atnews', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('738', 'application', 'atnews', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('739', 'application', 'atnews', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('740', 'application', 'atnews', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('741', 'application', 'atnews', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('742', 'application', 'atnews', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('743', 'application', 'atnews', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('744', 'application', 'atnews', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('745', 'application', 'atnews', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('746', 'application', 'atnews', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('747', 'application', 'atnews', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('748', 'application', 'atnews', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('749', 'application', 'atnews', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('750', 'application', 'atnews', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('751', 'application', 'atnews', 'browse', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('752', 'application', 'atnews', 'browse', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('753', 'application', 'atnews', 'browse', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('754', 'application', 'atnews', 'doup', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('755', 'application', 'atnews', 'doup', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('756', 'application', 'atnews', 'doup', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('757', 'application', 'atnews', 'publish', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('758', 'application', 'atnews', 'publish', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('759', 'application', 'atnews', 'publish', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('760', 'application', 'atnews', 'unpublish', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('761', 'application', 'atnews', 'unpublish', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('762', 'application', 'atnews', 'unpublish', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('763', 'application', 'article', 'doup', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('764', 'application', 'article', 'doup', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('765', 'application', 'article', 'doup', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('766', 'application', 'article', 'find', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('767', 'application', 'article', 'findone', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('768', 'application', 'article', 'count', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('769', 'application', 'article', 'create', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('770', 'application', 'article', 'update', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('771', 'application', 'article', 'delete', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('772', 'application', 'article', 'browse', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('773', 'application', 'article', 'doup', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('774', 'application', 'atnews', 'find', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('775', 'application', 'atnews', 'findone', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('776', 'application', 'atnews', 'count', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('777', 'application', 'atnews', 'create', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('778', 'application', 'atnews', 'update', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('779', 'application', 'atnews', 'delete', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('780', 'application', 'atnews', 'browse', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('781', 'application', 'atnews', 'doup', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('782', 'application', 'atnews', 'publish', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('783', 'application', 'atnews', 'unpublish', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('784', 'application', 'bulletin', 'find', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('785', 'application', 'bulletin', 'findone', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('786', 'application', 'bulletin', 'count', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('787', 'application', 'bulletin', 'create', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('788', 'application', 'bulletin', 'update', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('789', 'application', 'bulletin', 'delete', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('790', 'application', 'bulletin', 'browse', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('791', 'application', 'bulletin', 'publish', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('792', 'application', 'bulletin', 'unpublish', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('793', 'application', 'carousel', 'find', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('794', 'application', 'carousel', 'findone', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('795', 'application', 'carousel', 'count', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('796', 'application', 'carousel', 'create', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('797', 'application', 'carousel', 'update', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('798', 'application', 'carousel', 'delete', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('799', 'application', 'category', 'find', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('800', 'application', 'category', 'findone', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('801', 'application', 'category', 'count', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('802', 'application', 'category', 'create', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('803', 'application', 'category', 'update', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('804', 'application', 'category', 'delete', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('805', 'application', 'config', 'find', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('806', 'application', 'config', 'update', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('807', 'application', 'config', 'delete', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('808', 'application', 'consult', 'find', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('809', 'application', 'consult', 'findone', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('810', 'application', 'consult', 'count', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('811', 'application', 'consult', 'create', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('812', 'application', 'consult', 'update', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('813', 'application', 'consult', 'delete', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('814', 'application', 'customer', 'find', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('815', 'application', 'customer', 'findone', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('816', 'application', 'customer', 'count', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('817', 'application', 'customer', 'create', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('818', 'application', 'customer', 'update', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('819', 'application', 'customer', 'delete', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('820', 'application', 'dict', 'find', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('821', 'application', 'dict', 'findone', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('822', 'application', 'dict', 'count', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('823', 'application', 'dict', 'update', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('824', 'application', 'dict', 'create', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('825', 'application', 'dict', 'delete', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('826', 'application', 'professor', 'find', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('827', 'application', 'professor', 'findone', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('828', 'application', 'professor', 'count', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('829', 'application', 'professor', 'create', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('830', 'application', 'professor', 'update', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('831', 'application', 'professor', 'delete', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('832', 'application', 'sys-menu', 'find', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('833', 'application', 'sys-menu', 'findone', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('834', 'application', 'sys-menu', 'count', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('835', 'application', 'sys-menu', 'create', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('836', 'application', 'sys-menu', 'update', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('837', 'application', 'sys-menu', 'delete', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('838', 'application', 'sys-role', 'find', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('839', 'application', 'sys-role', 'findone', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('840', 'application', 'sys-menu', 'findme', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('841', 'application', 'sys-role', 'count', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('842', 'application', 'sys-role', 'create', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('843', 'application', 'sys-role', 'update', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('844', 'application', 'sys-role', 'delete', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('845', 'application', 'sys-user', 'register', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('846', 'application', 'tags', 'find', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('847', 'application', 'tags', 'findone', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('848', 'application', 'tags', 'count', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('849', 'application', 'tags', 'create', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('850', 'application', 'tags', 'update', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('851', 'application', 'tags', 'delete', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('852', 'application', 'writer', 'find', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('853', 'application', 'writer', 'findone', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('854', 'application', 'writer', 'count', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('855', 'application', 'writer', 'create', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('856', 'application', 'writer', 'update', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('857', 'application', 'writer', 'delete', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('858', 'content-manager', 'collection-types', 'find', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('859', 'content-manager', 'collection-types', 'create', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('860', 'content-manager', 'collection-types', 'findone', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('861', 'content-manager', 'collection-types', 'update', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('862', 'content-manager', 'collection-types', 'delete', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('863', 'content-manager', 'collection-types', 'publish', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('864', 'content-manager', 'collection-types', 'unpublish', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('865', 'content-manager', 'collection-types', 'bulkdelete', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('866', 'content-manager', 'collection-types', 'previewmanyrelations', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('867', 'content-manager', 'components', 'findcomponents', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('868', 'content-manager', 'components', 'findcomponentconfiguration', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('869', 'content-manager', 'components', 'updatecomponentconfiguration', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('870', 'content-manager', 'content-types', 'findcontenttypessettings', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('871', 'content-manager', 'content-types', 'findcontenttypes', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('872', 'content-manager', 'content-types', 'findcontenttypeconfiguration', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('873', 'content-manager', 'content-types', 'updatecontenttypeconfiguration', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('874', 'content-manager', 'relations', 'find', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('875', 'content-manager', 'single-types', 'find', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('876', 'content-manager', 'single-types', 'createorupdate', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('877', 'content-manager', 'single-types', 'delete', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('878', 'content-manager', 'single-types', 'publish', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('879', 'content-manager', 'single-types', 'unpublish', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('880', 'content-manager', 'uid', 'generateuid', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('881', 'content-manager', 'uid', 'checkuidavailability', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('882', 'content-type-builder', 'builder', 'getreservednames', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('883', 'content-type-builder', 'componentcategories', 'editcategory', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('884', 'content-type-builder', 'componentcategories', 'deletecategory', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('885', 'content-type-builder', 'components', 'getcomponents', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('886', 'content-type-builder', 'components', 'getcomponent', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('887', 'content-type-builder', 'components', 'createcomponent', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('888', 'content-type-builder', 'components', 'updatecomponent', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('889', 'content-type-builder', 'components', 'deletecomponent', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('890', 'content-type-builder', 'connections', 'getconnections', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('891', 'content-type-builder', 'contenttypes', 'getcontenttypes', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('892', 'content-type-builder', 'contenttypes', 'getcontenttype', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('893', 'content-type-builder', 'contenttypes', 'createcontenttype', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('894', 'content-type-builder', 'contenttypes', 'updatecontenttype', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('895', 'content-type-builder', 'contenttypes', 'deletecontenttype', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('896', 'documentation', 'documentation', 'getinfos', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('897', 'documentation', 'documentation', 'index', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('898', 'documentation', 'documentation', 'loginview', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('899', 'documentation', 'documentation', 'login', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('900', 'documentation', 'documentation', 'regeneratedoc', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('901', 'documentation', 'documentation', 'deletedoc', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('902', 'documentation', 'documentation', 'updatesettings', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('903', 'email', 'email', 'send', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('904', 'email', 'email', 'test', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('905', 'email', 'email', 'getsettings', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('906', 'entity-relationship-chart', 'entity-relationship-chart', 'index', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('907', 'entity-relationship-chart', 'entity-relationship-chart', 'geterdata', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('908', 'i18n', 'content-types', 'getnonlocalizedattributes', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('909', 'i18n', 'iso-locales', 'listisolocales', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('910', 'i18n', 'locales', 'listlocales', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('911', 'i18n', 'locales', 'createlocale', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('912', 'i18n', 'locales', 'deletelocale', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('913', 'i18n', 'locales', 'updatelocale', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('914', 'upload', 'upload', 'find', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('915', 'upload', 'upload', 'findone', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('916', 'upload', 'upload', 'count', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('917', 'upload', 'upload', 'destroy', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('918', 'upload', 'upload', 'updatesettings', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('919', 'upload', 'upload', 'getsettings', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('920', 'upload', 'upload', 'upload', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('921', 'upload', 'upload', 'search', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('922', 'users-permissions', 'auth', 'callback', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('923', 'users-permissions', 'auth', 'resetpassword', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('924', 'users-permissions', 'auth', 'connect', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('925', 'users-permissions', 'auth', 'forgotpassword', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('926', 'users-permissions', 'auth', 'register', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('927', 'users-permissions', 'auth', 'emailconfirmation', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('928', 'users-permissions', 'auth', 'sendemailconfirmation', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('929', 'users-permissions', 'user', 'create', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('930', 'users-permissions', 'user', 'update', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('931', 'users-permissions', 'user', 'find', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('932', 'users-permissions', 'user', 'findone', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('933', 'users-permissions', 'user', 'count', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('934', 'users-permissions', 'user', 'destroy', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('935', 'users-permissions', 'user', 'destroyall', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('936', 'users-permissions', 'user', 'me', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('937', 'users-permissions', 'userspermissions', 'createrole', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('938', 'users-permissions', 'userspermissions', 'deleterole', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('939', 'users-permissions', 'userspermissions', 'getpermissions', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('940', 'users-permissions', 'userspermissions', 'getpolicies', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('941', 'users-permissions', 'userspermissions', 'getrole', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('942', 'users-permissions', 'userspermissions', 'getroles', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('943', 'users-permissions', 'userspermissions', 'getroutes', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('944', 'users-permissions', 'userspermissions', 'searchusers', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('945', 'users-permissions', 'userspermissions', 'index', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('946', 'users-permissions', 'userspermissions', 'updaterole', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('947', 'users-permissions', 'userspermissions', 'getemailtemplate', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('948', 'users-permissions', 'userspermissions', 'updateemailtemplate', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('949', 'users-permissions', 'userspermissions', 'getadvancedsettings', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('950', 'users-permissions', 'userspermissions', 'updateadvancedsettings', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('951', 'users-permissions', 'userspermissions', 'getproviders', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('952', 'users-permissions', 'userspermissions', 'updateproviders', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('953', 'application', 'customer', 'login', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('954', 'application', 'customer', 'login', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('955', 'application', 'customer', 'login', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('956', 'application', 'customer', 'login', '0', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('961', 'application', 'collect', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('962', 'application', 'collect', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('963', 'application', 'collect', 'count', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('964', 'application', 'collect', 'count', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('965', 'application', 'collect', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('966', 'application', 'collect', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('967', 'application', 'collect', 'create', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('968', 'application', 'collect', 'create', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('969', 'application', 'collect', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('970', 'application', 'collect', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('971', 'application', 'collect', 'delete', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('972', 'application', 'collect', 'delete', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('973', 'application', 'collect', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('974', 'application', 'collect', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('975', 'application', 'collect', 'find', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('976', 'application', 'collect', 'find', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('977', 'application', 'collect', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('978', 'application', 'collect', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('979', 'application', 'collect', 'findone', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('980', 'application', 'collect', 'findone', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('981', 'application', 'collect', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('982', 'application', 'collect', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('983', 'application', 'collect', 'update', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('984', 'application', 'collect', 'update', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('985', 'application', 'professor', 'findbycollect', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('986', 'application', 'professor', 'findbycollect', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('987', 'application', 'professor', 'findbycollect', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('988', 'application', 'professor', 'findbycollect', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('989', 'application', 'chat', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('990', 'application', 'chat', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('991', 'application', 'chat', 'count', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('992', 'application', 'chat', 'count', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('993', 'application', 'chat', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('994', 'application', 'chat', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('995', 'application', 'chat', 'create', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('996', 'application', 'chat', 'create', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('997', 'application', 'chat', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('998', 'application', 'chat', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('999', 'application', 'chat', 'delete', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1000', 'application', 'chat', 'delete', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1001', 'application', 'chat', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1002', 'application', 'chat', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1003', 'application', 'chat', 'find', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1004', 'application', 'chat', 'find', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1005', 'application', 'chat', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1006', 'application', 'chat', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1007', 'application', 'chat', 'findone', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1008', 'application', 'chat', 'findone', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1009', 'application', 'chat', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1010', 'application', 'chat', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1011', 'application', 'chat', 'update', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1012', 'application', 'chat', 'update', '1', '', '4', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1013', 'application', 'collect', 'findme', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1014', 'application', 'collect', 'findme', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1015', 'application', 'collect', 'findme', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('1016', 'application', 'collect', 'findme', '1', '', '4', null, null);

-- ----------------------------
-- Table structure for users-permissions_role
-- ----------------------------
DROP TABLE IF EXISTS `users-permissions_role`;
CREATE TABLE `users-permissions_role` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users-permissions_role_type_unique` (`type`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of users-permissions_role
-- ----------------------------
INSERT INTO `users-permissions_role` VALUES ('1', 'Authenticated', 'Default role given to authenticated user.', 'authenticated', null, null);
INSERT INTO `users-permissions_role` VALUES ('2', 'Public', 'Default role given to unauthenticated user.', 'public', null, null);
INSERT INTO `users-permissions_role` VALUES ('3', 'WebAdmin', 'web管理台管理员', 'webadmin', null, null);
INSERT INTO `users-permissions_role` VALUES ('4', 'Customer', 'wechat user', 'customer', null, null);

-- ----------------------------
-- Table structure for users-permissions_user
-- ----------------------------
DROP TABLE IF EXISTS `users-permissions_user`;
CREATE TABLE `users-permissions_user` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `provider` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `resetPasswordToken` varchar(255) DEFAULT NULL,
  `confirmationToken` varchar(255) DEFAULT NULL,
  `confirmed` tinyint(1) DEFAULT NULL,
  `blocked` tinyint(1) DEFAULT NULL,
  `role` int(11) DEFAULT NULL,
  `editable` int(11) NOT NULL,
  `menuRole` int(11) DEFAULT NULL,
  `supper` int(11) NOT NULL,
  `customer` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `professor` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users-permissions_user_username_unique` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of users-permissions_user
-- ----------------------------
INSERT INTO `users-permissions_user` VALUES ('1', 'admin', 'admin@test.com', 'local', '$2a$10$Rgxd71mOkX3xpcfmleJShOtdbj63rA.DyTwNVrm/Me.4bjgFhW7.O', null, null, '1', '0', '3', '1', '1', '1', null, '1', '1', '2022-07-31 02:17:13', '2022-10-16 08:01:56', null);
INSERT INTO `users-permissions_user` VALUES ('2', 'jhx', 'jhx@test.com', 'local', '$2a$10$xhVklIPt3OWoTUWI0jclMOPABkujiqrmhpKhGcSllexVvIp0U8Bue', null, null, '1', '0', '3', '1', '2', '0', null, null, null, '2022-10-16 08:04:18', '2022-10-16 08:07:49', null);
INSERT INTO `users-permissions_user` VALUES ('9', 'oXHC20y7qD4T882Lz1ih59cYVH9o', 'oXHC20y7qD4T882Lz1ih59cYVH9o@test.com', null, 'oXHC20y7qD4T882Lz1ih59cYVH9o', null, null, '1', null, '4', '1', null, '0', '10', null, null, '2022-10-24 13:15:03', '2022-10-24 13:15:03', '2');

-- ----------------------------
-- Table structure for writers
-- ----------------------------
DROP TABLE IF EXISTS `writers`;
CREATE TABLE `writers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of writers
-- ----------------------------
INSERT INTO `writers` VALUES ('1', 'David Doe', 'daviddoe@strapi.io', null, null, '2022-07-31 02:02:21', '2022-07-31 02:02:21');
INSERT INTO `writers` VALUES ('2', 'Sarah Baker', 'sarahbaker@strapi.io', null, null, '2022-07-31 02:02:21', '2022-07-31 02:02:21');
