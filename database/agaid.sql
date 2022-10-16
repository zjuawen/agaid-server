/*
Navicat MySQL Data Transfer

Source Server         : localhost3306
Source Server Version : 50617
Source Host           : localhost:3306
Source Database       : thfp

Target Server Type    : MYSQL
Target Server Version : 50617
File Encoding         : 65001

Date: 2022-10-16 11:36:51
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for abouts
-- ----------------------------
DROP TABLE IF EXISTS `abouts`;
CREATE TABLE `abouts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `company` longtext,
  `organization` longtext,
  `published_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of abouts
-- ----------------------------
INSERT INTO `abouts` VALUES ('1', '<div>\n<p>&nbsp;</p>\n<p style=\"text-align: left;\"><img style=\"float: right;\" src=\"http://www.fccdri.com:8081/up/1460707542.jpg\" width=\"419\" height=\"513\" /><span style=\"font-size: 14px; color: #34495e;\">福州城建设计研究院有限公司为国有独资企业，成立于1978年，是一家集咨询、规划、设计、测绘、勘察、监理、检测、施工和工程总承包等于一体的高新技术企业，现有员工600多名，其中，中高级职称以上专业人员200多名，注册工程师140多名。</span></p>\n<p style=\"text-align: left;\"><span style=\"font-size: 14px; color: #34495e;\">公司通过了ISO9001质量管理体系、ISO14001环境管理体系、OHSAS18001职业健康与安全管理体系认证，具有市政公用工程咨询、生态建设与环境工程咨询、市政行业（给水、排水、道路）工程设计、环境工程（水污染防治）设计、建筑工程设计、岩土工程（勘察、设计）、市政公用工程监理、房屋建筑工程监理等甲级资质；城乡规划编制、工程造价咨询、市政行业工程设计、风景园林工程设计、测绘工程、机电安装工程监理等乙级资质；水利行业工程设计、电力行业（送电、变电）工程设计、公路行业（公路）工程设计、水利工程和人防工程监理等丙级资质；环保工程、电子与智能化工程施工专业承包二级，建筑装修装饰工程专业承包二级、市政公用和建筑工程施工总承包三级，水利水电工程施工总承包三级、机电工程施工总承包三级、建筑机电安装和城市及道路照明工程专业承包三级资质等。</span></p>\n<p style=\"text-align: left;\"><span style=\"font-size: 14px; color: #34495e;\">公司以宜居环境建设（水务工程、环境工程）综合技术服务为企业核心竞争力，围绕宜居环境建设大力发展特色技术服务（特色建筑、特色街区、特色道桥、园林景观、数字城市），具有全过程、全方位的服务能力。在省内外共设立10余家分公司，业务区域遍及福建、广东、江西、江苏、上海、安徽、辽宁、吉林、湖北、贵州、四川、宁夏、甘肃、广西、浙江、内蒙古等地。近五年来，完成大中型项目1000多项，获得国家级、省部级优秀工程勘察设计奖及工程咨询奖40多项，主编参编行业技术导则、规程10多部。</span></p>\n<p style=\"text-align: left;\"><span style=\"font-size: 14px; color: #34495e;\">展望未来，公司将坚持以&ldquo;一流的宜居环境技术服务商&rdquo;为企业愿景，以&ldquo;技术领先、优质服务、以人为本、开拓创新&rdquo;为企业价值观，服务宜居环境建设，致力社会和谐发展。</span></p>\n<p style=\"text-align: right;\">&nbsp;</p>\n</div>\n<div style=\"text-align: right;\">&nbsp;</div>', '<p><img src=\"http://www.fccdri.com:8081/up/1628651337.jpg\" /></p>', '2022-08-02 01:47:28', null, null, '2022-08-02 01:47:28', '2022-08-23 02:36:46');

-- ----------------------------
-- Table structure for abouts_components
-- ----------------------------
DROP TABLE IF EXISTS `abouts_components`;
CREATE TABLE `abouts_components` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `field` varchar(255) NOT NULL,
  `order` int(10) unsigned NOT NULL,
  `component_type` varchar(255) NOT NULL,
  `component_id` int(11) NOT NULL,
  `about_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `about_id_fk` (`about_id`),
  CONSTRAINT `about_id_fk` FOREIGN KEY (`about_id`) REFERENCES `abouts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of abouts_components
-- ----------------------------
INSERT INTO `abouts_components` VALUES ('1', 'qualification', '1', 'components_sections_qualifications', '1', '1');
INSERT INTO `abouts_components` VALUES ('2', 'qualification', '2', 'components_sections_qualifications', '2', '1');
INSERT INTO `abouts_components` VALUES ('3', 'qualification', '3', 'components_sections_qualifications', '3', '1');
INSERT INTO `abouts_components` VALUES ('4', 'qualification', '4', 'components_sections_qualifications', '4', '1');
INSERT INTO `abouts_components` VALUES ('5', 'qualification', '5', 'components_sections_qualifications', '5', '1');

-- ----------------------------
-- Table structure for activities
-- ----------------------------
DROP TABLE IF EXISTS `activities`;
CREATE TABLE `activities` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `content` longtext,
  `result` longtext,
  `status` int(11) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `author` int(11) DEFAULT NULL,
  `limit` int(11) DEFAULT NULL,
  `published_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `activities_slug_unique` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of activities
-- ----------------------------

-- ----------------------------
-- Table structure for activities__customers
-- ----------------------------
DROP TABLE IF EXISTS `activities__customers`;
CREATE TABLE `activities__customers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `activity_id` int(11) DEFAULT NULL,
  `activity-enter_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of activities__customers
-- ----------------------------

-- ----------------------------
-- Table structure for activity_enters
-- ----------------------------
DROP TABLE IF EXISTS `activity_enters`;
CREATE TABLE `activity_enters` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `customer` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of activity_enters
-- ----------------------------

-- ----------------------------
-- Table structure for articles
-- ----------------------------
DROP TABLE IF EXISTS `articles`;
CREATE TABLE `articles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `description` longtext,
  `content` longtext,
  `slug` varchar(255) DEFAULT NULL,
  `type` int(11) DEFAULT NULL,
  `author` int(11) DEFAULT NULL,
  `views` int(11) DEFAULT NULL,
  `published_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_home` tinyint(1) DEFAULT NULL,
  `abbr` varchar(255) DEFAULT NULL,
  `sort` int(11) DEFAULT NULL,
  `state` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `articles_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of articles
-- ----------------------------
INSERT INTO `articles` VALUES ('1', 'What\'s inside a Black Hole', 'Maybe the answer is in this article, or not...', 'Well, we don\'t know yet...', 'what-s-inside-a-black-hole', null, '2', null, '2022-07-31 02:02:21', null, null, '2022-07-31 02:02:21', '2022-07-31 02:02:21', null, null, null, null);
INSERT INTO `articles` VALUES ('2', 'The internet\'s Own boy', 'Follow the story of Aaron Swartz, the boy who could change the world', '# The Story of Aaron Swartz\n\nAaron Hillel Swartz (November 8, 1986 – January 11, 2013) was an American computer programmer, entrepreneur, writer, political organizer, and Internet hacktivist. He was involved in the development of the web feed format RSS, the Markdown publishing format, the organization Creative Commons, and the website framework web.py, and was a co-founder of the social news site [Reddit](https://reddit.com). He was given the title of co-founder of Reddit by Y Combinator owner [Paul Graham](https://en.wikipedia.org/wiki/Paul_Graham_(programmer)) after the formation of Not a Bug, Inc. (a merger of Swartz\'s project Infogami and Redbrick Solutions, a company run by Alexis Ohanian and Steve Huffman).\n\nSwartz\'s work also focused on civic awareness and activism. He helped launch the Progressive Change Campaign Committee in 2009 to learn more about effective online activism. In 2010, he became a research fellow at Harvard University\'s Safra Research Lab on Institutional Corruption, directed by Lawrence Lessig. He founded the online group Demand Progress, known for its campaign against the Stop Online Piracy Act.\n\n\n<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/PFQGjEJ9PEc\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>\n\n\nIn 2011, Swartz was arrested by Massachusetts Institute of Technology (MIT) police on state breaking-and-entering charges, after connecting a computer to the MIT network in an unmarked and unlocked closet, and setting it to download academic journal articles systematically from JSTOR using a guest user account issued to him by MIT. Federal prosecutors later charged him with two counts of wire fraud and eleven violations of the Computer Fraud and Abuse Act,[14] carrying a cumulative maximum penalty of $1 million in fines, 35 years in prison, asset forfeiture, restitution, and supervised release.\n\nSwartz declined a plea bargain under which he would have served six months in federal prison. Two days after the prosecution rejected a counter-offer by Swartz, he was found dead in his Brooklyn apartment, where he had hanged himself.\n\nIn 2013, Swartz was inducted posthumously into the [Internet Hall of Fame](https://www.internethalloffame.org//).', 'the-internet-s-own-boy', null, '1', null, '2022-07-31 02:02:21', null, null, '2022-07-31 02:02:21', '2022-07-31 02:02:21', null, null, null, null);
INSERT INTO `articles` VALUES ('3', 'A bug is becoming a meme on the internet', 'How a bug on MySQL is becoming a meme on the internet', 'It\'s the story of a user named **Omer Barnir** who reported a bug in 2005 on the MySQL [bug report platform](https://bugs.mysql.com/)\n\nBut the thing is that Omer never got an answer. 15 years later, the bug has never been fix and people are starting to make fun out of it. We let you take a look at the conversation [here](https://bugs.mysql.com/bug.php?id=11472), it\'s pretty funny', 'a-bug-is-becoming-a-meme-on-the-internet', null, '2', null, '2022-07-31 02:02:21', null, null, '2022-07-31 02:02:21', '2022-07-31 02:02:21', null, null, null, null);
INSERT INTO `articles` VALUES ('4', 'Beautiful picture', 'Description of a beautiful picture', 'This is an empty blog post with a beautiful picture', 'beautiful-picture', null, '2', null, '2022-07-31 02:02:21', null, null, '2022-07-31 02:02:21', '2022-07-31 02:02:21', null, null, null, null);
INSERT INTO `articles` VALUES ('5', 'This shrimp is awesome', 'Mantis shrimps, or stomatopods, are marine crustaceans of the order Stomatopoda. Some species have specialised calcified \"clubs\" that can strike with great power, while others have sharp forelimbs used to capture prey.', '# Badass\n\nMantis shrimps, or stomatopods, are marine crustaceans of the order Stomatopoda. Some species have specialised calcified \"*clubs*\" that can strike with **great power**, while others have sharp forelimbs used to capture prey. They branched from other members of the class Malacostraca around 340 million years ago. Mantis shrimps typically grow to around 10 cm (3.9 in) in length. A few can reach up to 38 cm (15 in). The largest mantis shrimp ever caught had a length of 46 cm (18 in); it was caught in the Indian River near Fort Pierce, Florida, in the United States. A mantis shrimp\'s carapace (the bony, thick shell that covers crustaceans and some other species) covers only the rear part of the head and the first four segments of the thorax. Varieties range in color from shades of brown to vivid colors, with more than 450 species of mantis shrimps being known. They are among the most important predators in many shallow, tropical and subtropical marine habitats. However, despite being common, they are poorly understood, as many species spend most of their lives tucked away in burrows and holes.\n\nCalled \"sea locusts\" by ancient Assyrians, \"prawn killers\" in Australia, and now sometimes referred to as \"thumb splitters\"—because of the animal\'s ability to inflict painful gashes if handled incautiously—mantis shrimps have powerful claws that are used to attack and kill prey by spearing, stunning, or dismembering.\n\n<iframe width=\"560\" height=\"315\" src=\"https://www.youtube.com/embed/CW8NUCPLE1c\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>\n\nMantis shrimps have, like mantis, ravishing legs. But theirs are so resilient that they inspire the military to make the armor of the future. Above all, their speed and striking power are the responsibility of the superpowers. As the comic book The Oatmeal recounts, the squid\'s ravishing legs move at the speed of a bullet fired by a 22 caliber and can strike a prey in 1/3000 of a second, with a force of 1,500 Newtons. One tenth of that speed, deployed by a human arm, \"would be enough to send a baseball into orbit.\"\n\nA speed such as it boils water around ravishing legs and creates a shock wave capable of killing a prey missed by the strike.\n\nKept in an aquarium, crustaceans make carnage by dismembering and devouring crabs, shrimps, octopuses, snails and shells (whose shells they break). They would even be able to break the windows of overly fragile aquariums.', 'this-shrimp-is-awesome', null, '1', null, '2022-07-31 02:02:21', null, null, '2022-07-31 02:02:21', '2022-07-31 02:02:21', null, null, null, null);
INSERT INTO `articles` VALUES ('6', 'We love Pizza', 'Pizza is so delicious, specially four cheese pizza', 'We love pizza at Strapi, what about you?', 'we-love-pizza', null, '1', null, '2022-07-31 02:02:21', null, null, '2022-07-31 02:02:21', '2022-07-31 02:02:21', null, null, null, null);
INSERT INTO `articles` VALUES ('7', '以练筑防！我司开展突发事件信息速报演练', '为熟悉强化突发事件信息速报工作流程，提高快速反应和科学处置突发事件的能力，2022年6月10日，我司开展“突发事件信息速报演练”，公司高管，各部门、项目部负责人及相关人员参加。', '<p style=\"text-align: left;\">为熟悉强化突发事件信息速报工作流程，提高快速反应和科学处置突发事件的能力，2022年6月10日，我司开展&ldquo;突发事件信息速报演练&rdquo;，公司高管，各部门、项目部负责人及相关人员参加。</p>\n<p style=\"text-align: left;\">本次演练以桌面推演的形式，模拟台风强降雨造成山体滑坡，导致项目部周边活动房外侧围墙被埋的突发事件。参演人员按照突发事件信息速报流程、时限及要求完成演练。演练过程中各级人员分工明确、快捷迅速、环节流畅、配合紧密，达到了预期目的，为今后开展类似应急处置工作积累了宝贵经验。</p>\n<p style=\"text-align: left;\" align=\"justify\"><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"http://www.fccdri.com:8081/xjudcn.admin/attached/image/20220616/20220616074604_88438.jpg\" alt=\"\" width=\"700\" height=\"525\" /></p>\n<p style=\"text-align: left;\"><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"http://www.fccdri.com:8081/xjudcn.admin/attached/image/20220616/20220616074706_29963.jpg\" alt=\"\" width=\"700\" height=\"467\" /></p>', '67478ab6-54e8-4e4f-89fb-bb88ea19fb1f', '1', '1', '0', null, null, null, '2022-07-31 03:19:41', '2022-08-23 08:42:24', '0', null, '100', null);
INSERT INTO `articles` VALUES ('8', '福建省平潭及闽江口水资源配置工程', '本工程是福建省重大水利基础设施工程，采用长距离顶管施工及顶管穿岩层技术，在福建水利及市政工程建设史上属首次，其穿越江河长度与技术难度均创下福建水利工程之最。', '<p style=\"padding-left: 40px;\">本工程是福建省重大水利基础设施工程，采用长距离顶管施工及顶管穿岩层技术，在福建水利及市政工程建设史上属首次，其穿越江河长度与技术难度均创下福建水利工程之最。</p>\n<ul>\n<li style=\"list-style-type: none;\">\n<ul id=\"ScrollImgBox1\">\n<li style=\"list-style-type: none;\"><img src=\"http://www.fccdri.com:8081/up/1561514668.png\" alt=\"\" width=\"730\" height=\"454\" /></li>\n<li style=\"list-style-type: none;\"><img src=\"http://www.fccdri.com:8081/up/1561514675.png\" alt=\"\" width=\"716\" height=\"362\" /></li>\n<li style=\"list-style-type: none;\"><img src=\"http://www.fccdri.com:8081/up/1561514667.png\" alt=\"\" width=\"717\" height=\"658\" /></li>\n</ul>\n</li>\n</ul>', '9d1effc9-7638-4694-8b53-76780d6e1920', '1', '1', '0', '2022-08-22 01:40:32', null, null, '2022-08-22 01:40:24', '2022-08-22 02:23:37', '1', '平潭及闽江口水', '99', null);
INSERT INTO `articles` VALUES ('9', '福州市源脉温泉园', '源脉温泉园是福州市第一家由国有企业福州水务地热有限公司全资兴建的温泉休闲项目，是集温泉养生、康体健身、商务会议、地方特色小吃于一体的多功能文化型休闲园区，工程总造价：2389.4万元', '<p>源脉温泉园是福州市第一家由国有企业福州水务地热有限公司全资兴建的温泉休闲项目，是集温泉养生、康体健身、商务会议、地方特色小吃于一体的多功能文化型休闲园区，工程总造价：2389.4万元</p>\n<div>\n<ul id=\"ScrollImgBox1\">\n<li style=\"list-style-type: none;\"><img src=\"http://www.fccdri.com:8081/up/1445918267.jpg\" alt=\"\" width=\"756\" height=\"433\" /></li>\n<li style=\"list-style-type: none;\"><img src=\"http://www.fccdri.com:8081/up/1445918075.jpg\" alt=\"\" width=\"759\" height=\"434\" /></li>\n<li style=\"list-style-type: none;\"><img src=\"http://www.fccdri.com:8081/up/1445918538.jpg\" alt=\"\" width=\"762\" height=\"472\" /></li>\n</ul>\n</div>', 'e25d7852-636d-4ef9-8b68-2012fa56b4ce', '1', '1', '0', '2022-08-22 02:18:15', null, null, '2022-08-22 02:18:06', '2022-08-22 02:23:17', '0', '源脉温泉', '100', null);
INSERT INTO `articles` VALUES ('10', '三明市尤溪污水处理厂工程', '三明市尤溪污水处理厂工程', '<p><img src=\"http://www.fccdri.com:8081/up/1447873107.jpg\" width=\"844\" height=\"460\" /></p>', 'e2909574-dd97-43e8-8234-19d111a0986e', '1', '1', '0', '2022-08-22 02:27:39', null, null, '2022-08-22 02:27:28', '2022-08-22 02:27:39', '0', '尤溪污水厂', '101', null);
INSERT INTO `articles` VALUES ('11', '工会换届谱新篇 砥砺奋进促发展——福州城建院第四届第一次职工（会员）代表大会顺利召开', '6月22日上午，福州城建设计研究院有限公司在8楼大会议室举行第四届第一次职工（会员）代表大会，邀请水务集团工会副主席郑伯玲莅临指导，50名正式职工代表出席了本次会议。', '<div><span style=\"font-size: 16px;\">6月22日上午，福州城建设计研究院有限公司在8楼大会议室举行第四届第一次职工（会员）代表大会，邀请水务集团工会副主席郑伯玲莅临指导，50名正式职工代表出席了本次会议。</span></div>\n<div><span style=\"font-size: 16px;\">&nbsp; &nbsp; &nbsp; 大会在雄壮的国歌声中开幕。与会代表听取和审议了福州城建院第三届工会委员会工作报告和经费审查委员会工作报告，以无记名投票方式选举产生了第四届工会委员会和经费审查委员会、女职工委员会。</span></div>\n<div>&nbsp;</div>\n<div><span style=\"font-size: 16px;\"><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"http://www.fccdri.com:8081/xjudcn.admin/attached/image/20220624/20220624063846_63997.png\" alt=\"\" width=\"700\" height=\"467\" /></span></div>\n<div>&nbsp;</div>\n<div><span style=\"font-size: 16px;\">&nbsp; &nbsp; &nbsp; 再次当选的工会主席陈韶庭同志表示，新一届工会委员会将在上级工会和公司党委领导下，围绕公司中心工作，制定并实施工会各项计划，关心关爱职工，维护好广大职工的合法权益，开拓工作思路，以更强的素质推动公司高质量发展作出新的贡献。</span></div>\n<div>&nbsp;</div>\n<div><span style=\"font-size: 16px;\"><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"http://www.fccdri.com:8081/xjudcn.admin/attached/image/20220624/20220624063905_76887.png\" alt=\"\" width=\"700\" height=\"467\" /></span></div>\n<p>&nbsp;</p>\n<p><span style=\"font-size: 16px;\">&nbsp; &nbsp; &nbsp; 党委书记，董事长肖友淦对新当选的第四届工会委员们表示祝贺，对全体职工的支持和工会换届付出辛勤劳动的同志们表示感谢，他提了四点期望：一是坚持正确政治方向，凝聚团结上有新贡献。牢牢把握时代主题，深入推动工会改革创新，全心全意做好服务工作。二是围绕中心工作，服务发展上有新作为。紧紧围绕公司生产经营和中心工作，成为企业和职工会员的保障力量，把职工的智慧才干聚起来、用起来，推进科研创新、业务拓展、产品推广、安全生产等工作，引领敬业爱岗的好状态。三是开拓思路举措，文体活动上有新成效。引导广大职工更加深入地参与到经营管理工作中来，丰富文体生活，切实增强全体职工幸福感和使命感。四是抓住政策机遇，全面发展上有新挑战。职工代表大会是发挥桥梁纽带作用的好机会，采纳职工合理化建议，审议重要制度修订，希望与会代表们在部门内宣贯制度导向，共同促进全体职工积极响应公司的发展方向。</span></p>\n<div>&nbsp;</div>\n<div><span style=\"font-size: 16px;\"><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"http://www.fccdri.com:8081/xjudcn.admin/attached/image/20220624/20220624063927_94388.png\" alt=\"\" width=\"700\" height=\"461\" /></span></div>\n<div>&nbsp;</div>\n<div><span style=\"font-size: 16px;\">&nbsp; &nbsp; &nbsp; 水务集团领导郑伯玲同志对本次的换届选举成功表示热烈的祝贺，并提了四点建议：一是加强内部融合，希望城建院在水务系统内单位协作开展群团活动。二是增强服务意识，维护好广大职工的合法权益，做职工&ldquo;最亲近的人&rdquo;。三是相互学习促进，增强工会工作者们参与工会工作的光荣感和责任感，努力成为工会的行家里手。四是关爱职工身心健康，用好活动载体，激励职工团结奋进。</span></div>\n<div>&nbsp;</div>\n<div><span style=\"font-size: 16px;\"><img style=\"display: block; margin-left: auto; margin-right: auto;\" src=\"http://www.fccdri.com:8081/xjudcn.admin/attached/image/20220624/20220624063947_45131.png\" alt=\"\" width=\"700\" height=\"436\" /></span></div>\n<p><span style=\"font-size: 16px;\">&nbsp; &nbsp; &nbsp; 会议当天还审议通过了薪酬管理制度、职业发展管理制度、外派人员管理办法等11项涉及职工权益重要议题。</span></p>', 'abb782fe-7344-4331-8e12-82bcd5ca52ce', '1', '1', '0', '2022-08-23 08:42:54', null, null, '2022-08-23 08:40:18', '2022-08-23 08:55:40', '0', null, '100', null);

-- ----------------------------
-- Table structure for articles__categories
-- ----------------------------
DROP TABLE IF EXISTS `articles__categories`;
CREATE TABLE `articles__categories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `article_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of articles__categories
-- ----------------------------
INSERT INTO `articles__categories` VALUES ('1', '7', '10');
INSERT INTO `articles__categories` VALUES ('2', '8', '13');
INSERT INTO `articles__categories` VALUES ('3', '8', '27');
INSERT INTO `articles__categories` VALUES ('4', '9', '27');
INSERT INTO `articles__categories` VALUES ('5', '10', '27');
INSERT INTO `articles__categories` VALUES ('6', '11', '10');

-- ----------------------------
-- Table structure for article_collects
-- ----------------------------
DROP TABLE IF EXISTS `article_collects`;
CREATE TABLE `article_collects` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user` int(11) DEFAULT NULL,
  `customer` int(11) DEFAULT NULL,
  `article` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of article_collects
-- ----------------------------

-- ----------------------------
-- Table structure for article_comments
-- ----------------------------
DROP TABLE IF EXISTS `article_comments`;
CREATE TABLE `article_comments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `article` int(11) DEFAULT NULL,
  `customer` int(11) DEFAULT NULL,
  `content` varchar(255) DEFAULT NULL,
  `parent` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `user` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `published_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of article_comments
-- ----------------------------

-- ----------------------------
-- Table structure for carousels
-- ----------------------------
DROP TABLE IF EXISTS `carousels`;
CREATE TABLE `carousels` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `type` int(11) NOT NULL,
  `desc` varchar(255) DEFAULT NULL,
  `category` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of carousels
-- ----------------------------
INSERT INTO `carousels` VALUES ('1', '1', null, '27', null, null, '2022-08-22 02:46:25', '2022-08-22 03:00:49');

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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of carousels_components
-- ----------------------------
INSERT INTO `carousels_components` VALUES ('1', 'medias', '1', 'components_sections_carousels_items', '1', '1');
INSERT INTO `carousels_components` VALUES ('2', 'medias', '2', 'components_sections_carousels_items', '2', '1');
INSERT INTO `carousels_components` VALUES ('3', 'medias', '3', 'components_sections_carousels_items', '3', '1');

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
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of categories
-- ----------------------------
INSERT INTO `categories` VALUES ('6', '新闻资讯', null, '1', 'news', '1', null, null, '2022-07-31 03:03:06', '2022-07-31 05:37:20');
INSERT INTO `categories` VALUES ('7', '工程业绩', null, '1', 'project', '4', null, null, '2022-07-31 03:05:54', '2022-07-31 05:38:24');
INSERT INTO `categories` VALUES ('8', '企业文化', null, '1', 'culture', '2', null, null, '2022-07-31 03:06:54', '2022-07-31 05:37:49');
INSERT INTO `categories` VALUES ('9', '业务范围', null, '1', 'business', '3', null, null, '2022-07-31 03:08:22', '2022-07-31 05:38:16');
INSERT INTO `categories` VALUES ('10', '公司新闻', '6', '1', 'news-bulletin', '1', null, null, '2022-07-31 03:09:31', '2022-07-31 06:44:43');
INSERT INTO `categories` VALUES ('11', '党群党建', '6', '1', 'news-gang', '3', null, null, '2022-07-31 03:10:16', '2022-07-31 06:45:35');
INSERT INTO `categories` VALUES ('12', '公告', '11', '1', 'news-gang-bulletin', '1', null, null, '2022-07-31 03:12:56', '2022-07-31 03:12:56');
INSERT INTO `categories` VALUES ('13', '公告', '7', '1', 'project-bulletin', '1', null, null, '2022-07-31 03:13:38', '2022-07-31 03:13:38');
INSERT INTO `categories` VALUES ('14', '行业快讯', '6', '1', 'news-hykx', '2', null, null, '2022-07-31 06:45:03', '2022-07-31 06:45:03');
INSERT INTO `categories` VALUES ('15', '招标公告', '6', '1', 'news-zbgg', '4', null, null, '2022-07-31 06:45:58', '2022-07-31 06:45:58');
INSERT INTO `categories` VALUES ('16', '招聘公示', '6', '1', 'news-zpgs', '5', null, null, '2022-07-31 06:46:14', '2022-07-31 06:46:14');
INSERT INTO `categories` VALUES ('17', '企业文化', '8', '1', 'culture-main', '1', null, null, '2022-08-22 00:45:05', '2022-08-22 00:45:05');
INSERT INTO `categories` VALUES ('18', '公司荣誉', '8', '1', 'culture-honor', '2', null, null, '2022-08-22 00:45:43', '2022-08-22 00:45:43');
INSERT INTO `categories` VALUES ('19', '员工风采', '8', '1', 'culture-staff', '3', null, null, '2022-08-22 00:46:20', '2022-08-22 00:46:20');
INSERT INTO `categories` VALUES ('20', '工程咨询', '9', '1', 'project-gczx', '1', null, null, '2022-08-22 01:34:02', '2022-08-22 01:34:02');
INSERT INTO `categories` VALUES ('21', '工程勘测', '9', '1', 'project-gckc', '2', null, null, '2022-08-22 01:34:22', '2022-08-22 01:34:22');
INSERT INTO `categories` VALUES ('22', '工程设计', '9', '1', 'project-gcsj', '3', null, null, '2022-08-22 01:34:38', '2022-08-22 01:34:38');
INSERT INTO `categories` VALUES ('23', '工程监理', '9', '1', 'project-gcjl', '4', null, null, '2022-08-22 01:34:54', '2022-08-22 01:34:54');
INSERT INTO `categories` VALUES ('24', '工程总承包', '9', '1', 'project-gczcb', '5', null, null, '2022-08-22 01:35:16', '2022-08-22 01:35:16');
INSERT INTO `categories` VALUES ('25', '工程施工', '9', '1', 'project-gcsg', '6', null, null, '2022-08-22 01:35:33', '2022-08-22 01:35:33');
INSERT INTO `categories` VALUES ('26', '科研开发', '9', '1', 'project-kykf', '7', null, null, '2022-08-22 01:35:50', '2022-08-22 01:35:50');
INSERT INTO `categories` VALUES ('27', '首页', null, '1', 'home', '0', null, null, '2022-08-22 02:00:26', '2022-08-22 02:01:52');

-- ----------------------------
-- Table structure for components_decoration_heroes
-- ----------------------------
DROP TABLE IF EXISTS `components_decoration_heroes`;
CREATE TABLE `components_decoration_heroes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of components_decoration_heroes
-- ----------------------------
INSERT INTO `components_decoration_heroes` VALUES ('1', 'My blog');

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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of components_sections_carousels_items
-- ----------------------------
INSERT INTO `components_sections_carousels_items` VALUES ('1', '1', '', '10', '1');
INSERT INTO `components_sections_carousels_items` VALUES ('2', '福州市源脉', '', '9', '2');
INSERT INTO `components_sections_carousels_items` VALUES ('3', '测试', 'http://www.baidu.com', null, '3');

-- ----------------------------
-- Table structure for components_sections_companies
-- ----------------------------
DROP TABLE IF EXISTS `components_sections_companies`;
CREATE TABLE `components_sections_companies` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `lng` varchar(255) DEFAULT NULL,
  `lat` varchar(255) DEFAULT NULL,
  `type` int(11) DEFAULT NULL,
  `province` varchar(255) DEFAULT NULL,
  `sort` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of components_sections_companies
-- ----------------------------
INSERT INTO `components_sections_companies` VALUES ('1', '福州城建设计研究院有限公司', '福建省福州市鼓楼区六一北路340号', '0591-87553275-501', '119.322569', '26.094543', null, '11', '1');
INSERT INTO `components_sections_companies` VALUES ('11', '市政综合设计院', '厦门分部：福建省厦门市思明区金山路8号和盛大厦16楼 \n泉州分部：福建省泉州市丰泽区体育街269号1#楼西跨11楼  \n漳州分部：福建省漳州市龙文区湖滨路1号城投碧湖城市广场3幢B1405-1406室', '18030289639', '', '', null, '11', '2');
INSERT INTO `components_sections_companies` VALUES ('12', '三明分公司', '三明市梅列区乾龙新村18幢兴化大厦12层', '13906983332', '117.658316', '26.288484', null, '11', '3');
INSERT INTO `components_sections_companies` VALUES ('13', '新区分公司', '福建省福州市晋安区东泰禾广场一期SOHO 5号楼903', '13799991523', '', '', null, '11', '4');
INSERT INTO `components_sections_companies` VALUES ('14', '福清分公司', '福建省福州市仓山区金工路28号捷福创意产业园4号楼B单元', '18605085785', '', '', null, '11', '5');
INSERT INTO `components_sections_companies` VALUES ('15', '文旅分公司', '福建省福州市鼓楼区古田路华福大厦西楼13A', '18259082111', '', '', null, '11', '6');
INSERT INTO `components_sections_companies` VALUES ('16', '宁夏分公司', '宁夏省银川市金凤区国贸新天地A座16层', '15880004520', '', '', null, '12', '1');
INSERT INTO `components_sections_companies` VALUES ('17', '深圳分公司', '深圳市南山区南头街道麒麟路5号水务集团南山大楼205室', '13823726822', '', '', null, '13', '1');
INSERT INTO `components_sections_companies` VALUES ('18', '吉林分公司', '吉林省长春市净月开发区福祉大路与生态大街交汇恒丰国际B座2层', '18166866275', '', '', null, '14', '1');
INSERT INTO `components_sections_companies` VALUES ('19', '贵州分公司', '贵州省贵阳市观山湖区诚信北路黔桂金阳商务办公楼17层', '18985117400', '', '', null, '15', '1');
INSERT INTO `components_sections_companies` VALUES ('20', '江苏分公司', '江苏省苏州高新区狮山路新创大厦7楼', '13402600691', '', '', null, '16', '1');
INSERT INTO `components_sections_companies` VALUES ('21', '上海分公司', '上海市闵行区新龙路1333弄10幢508室', '15021678185', '', '', null, '17', '1');
INSERT INTO `components_sections_companies` VALUES ('22', '合肥分公司', '安徽省合肥市高新区香樟大道211 号香枫创意园综合科研楼1-802室', '13705046661', '', '', null, '18', '1');
INSERT INTO `components_sections_companies` VALUES ('23', '南京分公司', '江苏省南京市雨花台区凤展路32号A1栋1102室', '18602503935', '', '', null, '16', '2');
INSERT INTO `components_sections_companies` VALUES ('24', '成都分公司', '四川省成都市武侯区奥克斯广场C座1612号', '15881127906', '', '', null, '19', '1');

-- ----------------------------
-- Table structure for components_sections_links
-- ----------------------------
DROP TABLE IF EXISTS `components_sections_links`;
CREATE TABLE `components_sections_links` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of components_sections_links
-- ----------------------------
INSERT INTO `components_sections_links` VALUES ('3', '住建部', '');
INSERT INTO `components_sections_links` VALUES ('4', '勘测设计协会', '');

-- ----------------------------
-- Table structure for components_sections_qualifications
-- ----------------------------
DROP TABLE IF EXISTS `components_sections_qualifications`;
CREATE TABLE `components_sections_qualifications` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `sort` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of components_sections_qualifications
-- ----------------------------
INSERT INTO `components_sections_qualifications` VALUES ('1', '建筑地基基础工程检测专项资质', '0');
INSERT INTO `components_sections_qualifications` VALUES ('2', '机电安装工程监理乙级', '1');
INSERT INTO `components_sections_qualifications` VALUES ('3', '工程造价咨询乙级', '3');
INSERT INTO `components_sections_qualifications` VALUES ('4', '环保工程专业承包二级', '4');
INSERT INTO `components_sections_qualifications` VALUES ('5', '环境工程专项（水污染防治）甲级', '5');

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
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of configs
-- ----------------------------
INSERT INTO `configs` VALUES ('1', '福州城建设计研究院有限公司', '福建省福州市鼓楼区六一北路340号', '0591-87543724', 'Copyright © 2002-2022 福州城建设计研究院有限公司 All Rights Reserved <a href=\"https://beian.miit.gov.cn\" target=\"_blank\">闽ICP备05010353号-1</a>', '2022-08-22 06:09:07', null, null, '2022-08-22 06:09:07', '2022-08-22 06:36:37');

-- ----------------------------
-- Table structure for configs_components
-- ----------------------------
DROP TABLE IF EXISTS `configs_components`;
CREATE TABLE `configs_components` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `field` varchar(255) NOT NULL,
  `order` int(10) unsigned NOT NULL,
  `component_type` varchar(255) NOT NULL,
  `component_id` int(11) NOT NULL,
  `config_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `config_id_fk` (`config_id`),
  CONSTRAINT `config_id_fk` FOREIGN KEY (`config_id`) REFERENCES `configs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of configs_components
-- ----------------------------
INSERT INTO `configs_components` VALUES ('3', 'links', '1', 'components_sections_links', '3', '1');
INSERT INTO `configs_components` VALUES ('4', 'links', '2', 'components_sections_links', '4', '1');

-- ----------------------------
-- Table structure for contacts
-- ----------------------------
DROP TABLE IF EXISTS `contacts`;
CREATE TABLE `contacts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `published_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of contacts
-- ----------------------------
INSERT INTO `contacts` VALUES ('1', '2022-08-02 06:38:58', null, null, '2022-08-02 06:38:58', '2022-08-02 06:38:58');

-- ----------------------------
-- Table structure for contacts_components
-- ----------------------------
DROP TABLE IF EXISTS `contacts_components`;
CREATE TABLE `contacts_components` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `field` varchar(255) NOT NULL,
  `order` int(10) unsigned NOT NULL,
  `component_type` varchar(255) NOT NULL,
  `component_id` int(11) NOT NULL,
  `contact_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `contact_id_fk` (`contact_id`),
  CONSTRAINT `contact_id_fk` FOREIGN KEY (`contact_id`) REFERENCES `contacts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of contacts_components
-- ----------------------------
INSERT INTO `contacts_components` VALUES ('1', 'company', '1', 'components_sections_companies', '1', '1');
INSERT INTO `contacts_components` VALUES ('11', 'company', '2', 'components_sections_companies', '11', '1');
INSERT INTO `contacts_components` VALUES ('12', 'company', '3', 'components_sections_companies', '12', '1');
INSERT INTO `contacts_components` VALUES ('13', 'company', '4', 'components_sections_companies', '13', '1');
INSERT INTO `contacts_components` VALUES ('14', 'company', '5', 'components_sections_companies', '14', '1');
INSERT INTO `contacts_components` VALUES ('15', 'company', '6', 'components_sections_companies', '15', '1');
INSERT INTO `contacts_components` VALUES ('16', 'company', '7', 'components_sections_companies', '16', '1');
INSERT INTO `contacts_components` VALUES ('17', 'company', '8', 'components_sections_companies', '17', '1');
INSERT INTO `contacts_components` VALUES ('18', 'company', '9', 'components_sections_companies', '18', '1');
INSERT INTO `contacts_components` VALUES ('19', 'company', '10', 'components_sections_companies', '19', '1');
INSERT INTO `contacts_components` VALUES ('20', 'company', '11', 'components_sections_companies', '20', '1');
INSERT INTO `contacts_components` VALUES ('21', 'company', '12', 'components_sections_companies', '21', '1');
INSERT INTO `contacts_components` VALUES ('22', 'company', '13', 'components_sections_companies', '22', '1');
INSERT INTO `contacts_components` VALUES ('23', 'company', '14', 'components_sections_companies', '23', '1');
INSERT INTO `contacts_components` VALUES ('24', 'company', '15', 'components_sections_companies', '24', '1');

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
) ENGINE=InnoDB AUTO_INCREMENT=83 DEFAULT CHARSET=utf8;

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
INSERT INTO `core_store` VALUES ('8', 'model_def_application::article-comment.article-comment', '{\"uid\":\"application::article-comment.article-comment\",\"collectionName\":\"article_comments\",\"kind\":\"collectionType\",\"info\":{\"name\":\"article_comment\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"article\":{\"model\":\"article\"},\"customer\":{\"model\":\"customer\"},\"content\":{\"type\":\"string\"},\"parent\":{\"type\":\"integer\"},\"status\":{\"type\":\"integer\"},\"user\":{\"plugin\":\"users-permissions\",\"model\":\"user\"},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('9', 'model_def_application::article.article', '{\"uid\":\"application::article.article\",\"collectionName\":\"articles\",\"kind\":\"collectionType\",\"info\":{\"name\":\"article\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"title\":{\"type\":\"string\",\"required\":true,\"pluginOptions\":{}},\"description\":{\"type\":\"text\",\"required\":true,\"pluginOptions\":{}},\"content\":{\"type\":\"richtext\",\"required\":true,\"pluginOptions\":{}},\"slug\":{\"type\":\"uid\",\"targetField\":\"title\",\"required\":true},\"image\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"files\",\"images\",\"videos\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"type\":{\"pluginOptions\":{},\"type\":\"integer\",\"required\":true},\"author\":{\"plugin\":\"users-permissions\",\"model\":\"user\"},\"categories\":{\"collection\":\"category\",\"attribute\":\"category\",\"column\":\"id\",\"isVirtual\":true},\"views\":{\"type\":\"integer\",\"default\":0,\"required\":true},\"is_home\":{\"type\":\"boolean\",\"default\":false,\"required\":true},\"abbr\":{\"type\":\"string\"},\"sort\":{\"default\":100,\"type\":\"integer\"},\"video\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\",\"files\",\"videos\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"state\":{\"type\":\"integer\",\"default\":0,\"required\":true},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('10', 'model_def_application::carousel.carousel', '{\"uid\":\"application::carousel.carousel\",\"collectionName\":\"carousels\",\"kind\":\"collectionType\",\"info\":{\"name\":\"carousel\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"type\":{\"type\":\"integer\",\"default\":1,\"required\":true},\"desc\":{\"type\":\"string\"},\"category\":{\"model\":\"category\"},\"medias\":{\"type\":\"dynamiczone\",\"components\":[\"sections.carousels-item\"]},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('11', 'model_def_application::category.category', '{\"uid\":\"application::category.category\",\"collectionName\":\"categories\",\"kind\":\"collectionType\",\"info\":{\"name\":\"category\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"name\":{\"type\":\"string\",\"required\":true,\"pluginOptions\":{}},\"parent\":{\"model\":\"category\"},\"type\":{\"type\":\"integer\",\"required\":true,\"default\":1,\"private\":true},\"slug\":{\"type\":\"string\"},\"sort\":{\"type\":\"integer\",\"default\":1},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('12', 'model_def_application::customer.customer', '{\"uid\":\"application::customer.customer\",\"collectionName\":\"customers\",\"kind\":\"collectionType\",\"info\":{\"name\":\"customer\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"openid\":{\"type\":\"string\"},\"nickname\":{\"type\":\"string\"},\"profile_photo_url\":{\"type\":\"string\"},\"name\":{\"type\":\"string\"},\"phone_number\":{\"type\":\"string\"},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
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
INSERT INTO `core_store` VALUES ('29', 'model_def_plugins::users-permissions.user', '{\"uid\":\"plugins::users-permissions.user\",\"collectionName\":\"users-permissions_user\",\"kind\":\"collectionType\",\"info\":{\"name\":\"user\",\"description\":\"\"},\"options\":{\"draftAndPublish\":false,\"timestamps\":[\"created_at\",\"updated_at\"]},\"attributes\":{\"username\":{\"type\":\"string\",\"minLength\":3,\"unique\":true,\"configurable\":false,\"required\":true},\"email\":{\"type\":\"email\",\"minLength\":6,\"configurable\":false,\"required\":true},\"provider\":{\"type\":\"string\",\"configurable\":false},\"password\":{\"type\":\"password\",\"minLength\":6,\"configurable\":false,\"private\":true},\"resetPasswordToken\":{\"type\":\"string\",\"configurable\":false,\"private\":true},\"confirmationToken\":{\"type\":\"string\",\"configurable\":false,\"private\":true},\"confirmed\":{\"type\":\"boolean\",\"default\":false,\"configurable\":false},\"blocked\":{\"type\":\"boolean\",\"default\":false,\"configurable\":false},\"role\":{\"model\":\"role\",\"via\":\"users\",\"plugin\":\"users-permissions\",\"configurable\":false},\"editable\":{\"type\":\"integer\",\"required\":true,\"default\":1},\"menuRole\":{\"model\":\"sys-role\"},\"supper\":{\"type\":\"integer\",\"default\":0,\"required\":true,\"private\":true},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('30', 'plugin_documentation_config', '{\"restrictedAccess\":false}', 'object', '', '');
INSERT INTO `core_store` VALUES ('31', 'plugin_users-permissions_grant', '{\"email\":{\"enabled\":true,\"icon\":\"envelope\"},\"discord\":{\"enabled\":false,\"icon\":\"discord\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/discord/callback\",\"scope\":[\"identify\",\"email\"]},\"facebook\":{\"enabled\":false,\"icon\":\"facebook-square\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/facebook/callback\",\"scope\":[\"email\"]},\"google\":{\"enabled\":false,\"icon\":\"google\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/google/callback\",\"scope\":[\"email\"]},\"github\":{\"enabled\":false,\"icon\":\"github\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/github/callback\",\"scope\":[\"user\",\"user:email\"]},\"microsoft\":{\"enabled\":false,\"icon\":\"windows\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/microsoft/callback\",\"scope\":[\"user.read\"]},\"twitter\":{\"enabled\":false,\"icon\":\"twitter\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/twitter/callback\"},\"instagram\":{\"enabled\":false,\"icon\":\"instagram\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/instagram/callback\",\"scope\":[\"user_profile\"]},\"vk\":{\"enabled\":false,\"icon\":\"vk\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/vk/callback\",\"scope\":[\"email\"]},\"twitch\":{\"enabled\":false,\"icon\":\"twitch\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/twitch/callback\",\"scope\":[\"user:read:email\"]},\"linkedin\":{\"enabled\":false,\"icon\":\"linkedin\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/linkedin/callback\",\"scope\":[\"r_liteprofile\",\"r_emailaddress\"]},\"cognito\":{\"enabled\":false,\"icon\":\"aws\",\"key\":\"\",\"secret\":\"\",\"subdomain\":\"my.subdomain.com\",\"callback\":\"/auth/cognito/callback\",\"scope\":[\"email\",\"openid\",\"profile\"]},\"reddit\":{\"enabled\":false,\"icon\":\"reddit\",\"key\":\"\",\"secret\":\"\",\"state\":true,\"callback\":\"/auth/reddit/callback\",\"scope\":[\"identity\"]},\"auth0\":{\"enabled\":false,\"icon\":\"\",\"key\":\"\",\"secret\":\"\",\"subdomain\":\"my-tenant.eu\",\"callback\":\"/auth/auth0/callback\",\"scope\":[\"openid\",\"email\",\"profile\"]},\"cas\":{\"enabled\":false,\"icon\":\"book\",\"key\":\"\",\"secret\":\"\",\"callback\":\"/auth/cas/callback\",\"scope\":[\"openid email\"],\"subdomain\":\"my.subdomain.com/cas\"}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('32', 'plugin_upload_settings', '{\"sizeOptimization\":true,\"responsiveDimensions\":true}', 'object', 'development', '');
INSERT INTO `core_store` VALUES ('33', 'plugin_content_manager_configuration_components::sections.carousels-item', '{\"uid\":\"sections.carousels-item\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"title\",\"defaultSortBy\":\"title\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":false,\"sortable\":false}},\"media\":{\"edit\":{\"label\":\"Media\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Media\",\"searchable\":false,\"sortable\":false}},\"title\":{\"edit\":{\"label\":\"Title\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Title\",\"searchable\":true,\"sortable\":true}},\"url\":{\"edit\":{\"label\":\"Url\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Url\",\"searchable\":true,\"sortable\":true}},\"article\":{\"edit\":{\"label\":\"Article\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"title\"},\"list\":{\"label\":\"Article\",\"searchable\":true,\"sortable\":true}},\"sort\":{\"edit\":{\"label\":\"Sort\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Sort\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"media\",\"title\",\"url\"],\"edit\":[[{\"name\":\"media\",\"size\":6},{\"name\":\"title\",\"size\":6}],[{\"name\":\"url\",\"size\":6},{\"name\":\"article\",\"size\":6}],[{\"name\":\"sort\",\"size\":4}]],\"editRelations\":[]},\"isComponent\":true}', 'object', '', '');
INSERT INTO `core_store` VALUES ('34', 'plugin_content_manager_configuration_components::shared.seo', '{\"uid\":\"shared.seo\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"metaTitle\",\"defaultSortBy\":\"metaTitle\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":false,\"sortable\":false}},\"metaTitle\":{\"edit\":{\"label\":\"MetaTitle\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"MetaTitle\",\"searchable\":true,\"sortable\":true}},\"metaDescription\":{\"edit\":{\"label\":\"MetaDescription\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"MetaDescription\",\"searchable\":true,\"sortable\":true}},\"shareImage\":{\"edit\":{\"label\":\"ShareImage\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"ShareImage\",\"searchable\":false,\"sortable\":false}}},\"layouts\":{\"list\":[\"id\",\"metaTitle\",\"metaDescription\",\"shareImage\"],\"edit\":[[{\"name\":\"metaTitle\",\"size\":6},{\"name\":\"metaDescription\",\"size\":6}],[{\"name\":\"shareImage\",\"size\":6}]],\"editRelations\":[]},\"isComponent\":true}', 'object', '', '');
INSERT INTO `core_store` VALUES ('36', 'plugin_i18n_default_locale', '\"en\"', 'string', '', '');
INSERT INTO `core_store` VALUES ('37', 'plugin_users-permissions_email', '{\"reset_password\":{\"display\":\"Email.template.reset_password\",\"icon\":\"sync\",\"options\":{\"from\":{\"name\":\"Administration Panel\",\"email\":\"no-reply@strapi.io\"},\"response_email\":\"\",\"object\":\"Reset password\",\"message\":\"<p>We heard that you lost your password. Sorry about that!</p>\\n\\n<p>But don’t worry! You can use the following link to reset your password:</p>\\n<p><%= URL %>?code=<%= TOKEN %></p>\\n\\n<p>Thanks.</p>\"}},\"email_confirmation\":{\"display\":\"Email.template.email_confirmation\",\"icon\":\"check-square\",\"options\":{\"from\":{\"name\":\"Administration Panel\",\"email\":\"no-reply@strapi.io\"},\"response_email\":\"\",\"object\":\"Account confirmation\",\"message\":\"<p>Thank you for registering!</p>\\n\\n<p>You have to confirm your email address. Please click on the link below.</p>\\n\\n<p><%= URL %>?confirmation=<%= CODE %></p>\\n\\n<p>Thanks.</p>\"}}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('43', 'plugin_content_manager_configuration_content_types::application::carousel.carousel', '{\"uid\":\"application::carousel.carousel\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"desc\",\"defaultSortBy\":\"desc\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"desc\":{\"edit\":{\"label\":\"Desc\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Desc\",\"searchable\":true,\"sortable\":true}},\"category\":{\"edit\":{\"label\":\"Category\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"name\"},\"list\":{\"label\":\"Category\",\"searchable\":true,\"sortable\":true}},\"medias\":{\"edit\":{\"label\":\"Medias\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Medias\",\"searchable\":false,\"sortable\":false}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"type\",\"desc\",\"category\"],\"editRelations\":[\"category\"],\"edit\":[[{\"name\":\"type\",\"size\":4},{\"name\":\"desc\",\"size\":6}],[{\"name\":\"medias\",\"size\":12}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('44', 'plugin_content_manager_configuration_content_types::application::article.article', '{\"uid\":\"application::article.article\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"title\",\"defaultSortBy\":\"title\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"title\":{\"edit\":{\"label\":\"Title\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Title\",\"searchable\":true,\"sortable\":true}},\"description\":{\"edit\":{\"label\":\"Description\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Description\",\"searchable\":true,\"sortable\":true}},\"content\":{\"edit\":{\"label\":\"Content\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Content\",\"searchable\":false,\"sortable\":false}},\"slug\":{\"edit\":{\"label\":\"Slug\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Slug\",\"searchable\":true,\"sortable\":true}},\"image\":{\"edit\":{\"label\":\"Image\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Image\",\"searchable\":false,\"sortable\":false}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"author\":{\"edit\":{\"label\":\"Author\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"username\"},\"list\":{\"label\":\"Author\",\"searchable\":true,\"sortable\":true}},\"categories\":{\"edit\":{\"label\":\"Categories\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"name\"},\"list\":{\"label\":\"Categories\",\"searchable\":false,\"sortable\":false}},\"views\":{\"edit\":{\"label\":\"Views\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Views\",\"searchable\":true,\"sortable\":true}},\"is_home\":{\"edit\":{\"label\":\"Is_home\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Is_home\",\"searchable\":true,\"sortable\":true}},\"abbr\":{\"edit\":{\"label\":\"Abbr\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Abbr\",\"searchable\":true,\"sortable\":true}},\"sort\":{\"edit\":{\"label\":\"Sort\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Sort\",\"searchable\":true,\"sortable\":true}},\"video\":{\"edit\":{\"label\":\"Video\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Video\",\"searchable\":false,\"sortable\":false}},\"state\":{\"edit\":{\"label\":\"State\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"State\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"title\",\"description\",\"slug\"],\"edit\":[[{\"name\":\"title\",\"size\":6},{\"name\":\"description\",\"size\":6}],[{\"name\":\"content\",\"size\":12}],[{\"name\":\"slug\",\"size\":6},{\"name\":\"image\",\"size\":6}],[{\"name\":\"type\",\"size\":4},{\"name\":\"views\",\"size\":4},{\"name\":\"is_home\",\"size\":4}],[{\"name\":\"abbr\",\"size\":6},{\"name\":\"sort\",\"size\":4}],[{\"name\":\"video\",\"size\":6},{\"name\":\"state\",\"size\":4}]],\"editRelations\":[\"author\",\"categories\"]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('45', 'plugin_content_manager_configuration_content_types::application::category.category', '{\"uid\":\"application::category.category\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"name\",\"defaultSortBy\":\"name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"parent\":{\"edit\":{\"label\":\"Parent\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"name\"},\"list\":{\"label\":\"Parent\",\"searchable\":true,\"sortable\":true}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"slug\":{\"edit\":{\"label\":\"Slug\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Slug\",\"searchable\":true,\"sortable\":true}},\"sort\":{\"edit\":{\"label\":\"Sort\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Sort\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"name\",\"parent\",\"type\"],\"editRelations\":[\"parent\"],\"edit\":[[{\"name\":\"name\",\"size\":6},{\"name\":\"type\",\"size\":4}],[{\"name\":\"slug\",\"size\":6},{\"name\":\"sort\",\"size\":4}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('47', 'plugin_content_manager_configuration_content_types::application::home-slider.home-slider', '{\"uid\":\"application::home-slider.home-slider\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"text\",\"defaultSortBy\":\"text\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"image\":{\"edit\":{\"label\":\"Image\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Image\",\"searchable\":false,\"sortable\":false}},\"enable\":{\"edit\":{\"label\":\"Enable\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Enable\",\"searchable\":true,\"sortable\":true}},\"text\":{\"edit\":{\"label\":\"Text\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Text\",\"searchable\":true,\"sortable\":true}},\"comment\":{\"edit\":{\"label\":\"Comment\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Comment\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"image\",\"enable\",\"text\"],\"editRelations\":[],\"edit\":[[{\"name\":\"image\",\"size\":6},{\"name\":\"enable\",\"size\":4}],[{\"name\":\"text\",\"size\":6},{\"name\":\"comment\",\"size\":6}]]}}', 'object', '', '');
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
INSERT INTO `core_store` VALUES ('61', 'plugin_content_manager_configuration_content_types::plugins::users-permissions.user', '{\"uid\":\"plugins::users-permissions.user\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"username\",\"defaultSortBy\":\"username\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"username\":{\"edit\":{\"label\":\"Username\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Username\",\"searchable\":true,\"sortable\":true}},\"email\":{\"edit\":{\"label\":\"Email\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Email\",\"searchable\":true,\"sortable\":true}},\"provider\":{\"edit\":{\"label\":\"Provider\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Provider\",\"searchable\":true,\"sortable\":true}},\"password\":{\"edit\":{\"label\":\"Password\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Password\",\"searchable\":true,\"sortable\":true}},\"resetPasswordToken\":{\"edit\":{\"label\":\"ResetPasswordToken\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"ResetPasswordToken\",\"searchable\":true,\"sortable\":true}},\"confirmationToken\":{\"edit\":{\"label\":\"ConfirmationToken\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"ConfirmationToken\",\"searchable\":true,\"sortable\":true}},\"confirmed\":{\"edit\":{\"label\":\"Confirmed\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Confirmed\",\"searchable\":true,\"sortable\":true}},\"blocked\":{\"edit\":{\"label\":\"Blocked\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Blocked\",\"searchable\":true,\"sortable\":true}},\"role\":{\"edit\":{\"label\":\"Role\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"name\"},\"list\":{\"label\":\"Role\",\"searchable\":true,\"sortable\":true}},\"editable\":{\"edit\":{\"label\":\"Editable\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Editable\",\"searchable\":true,\"sortable\":true}},\"menuRole\":{\"edit\":{\"label\":\"MenuRole\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"roleName\"},\"list\":{\"label\":\"MenuRole\",\"searchable\":true,\"sortable\":true}},\"supper\":{\"edit\":{\"label\":\"Supper\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Supper\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"username\",\"email\",\"confirmed\"],\"edit\":[[{\"name\":\"username\",\"size\":6},{\"name\":\"email\",\"size\":6}],[{\"name\":\"password\",\"size\":6},{\"name\":\"confirmed\",\"size\":4}],[{\"name\":\"blocked\",\"size\":4},{\"name\":\"editable\",\"size\":4},{\"name\":\"supper\",\"size\":4}]],\"editRelations\":[\"role\",\"menuRole\"]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('62', 'plugin_users-permissions_advanced', '{\"unique_email\":true,\"allow_register\":true,\"email_confirmation\":false,\"email_reset_password\":null,\"email_confirmation_redirection\":null,\"default_role\":\"authenticated\"}', 'object', '', '');
INSERT INTO `core_store` VALUES ('63', 'type_setup_initHasRun', 'true', 'boolean', 'development', '');
INSERT INTO `core_store` VALUES ('64', 'core_admin_auth', '{\"providers\":{\"autoRegister\":false,\"defaultRole\":null}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('65', 'model_def_application::about.about', '{\"uid\":\"application::about.about\",\"collectionName\":\"abouts\",\"kind\":\"singleType\",\"info\":{\"name\":\"about\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"company\":{\"type\":\"richtext\"},\"organization\":{\"type\":\"richtext\"},\"qualification\":{\"type\":\"component\",\"repeatable\":true,\"component\":\"sections.qualification\"},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('66', 'plugin_content_manager_configuration_content_types::application::about.about', '{\"uid\":\"application::about.about\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"id\",\"defaultSortBy\":\"id\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"company\":{\"edit\":{\"label\":\"Company\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Company\",\"searchable\":false,\"sortable\":false}},\"organization\":{\"edit\":{\"label\":\"Organization\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Organization\",\"searchable\":false,\"sortable\":false}},\"qualification\":{\"edit\":{\"label\":\"Qualification\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Qualification\",\"searchable\":false,\"sortable\":false}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"created_at\",\"updated_at\"],\"edit\":[[{\"name\":\"company\",\"size\":12}],[{\"name\":\"organization\",\"size\":12}],[{\"name\":\"qualification\",\"size\":12}]],\"editRelations\":[]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('67', 'model_def_sections.qualification', '{\"uid\":\"sections.qualification\",\"collectionName\":\"components_sections_qualifications\",\"info\":{\"name\":\"qualification\",\"icon\":\"layer-group\",\"description\":\"\"},\"options\":{\"timestamps\":false},\"attributes\":{\"thumb\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\",\"files\",\"videos\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"name\":{\"type\":\"string\"},\"sort\":{\"type\":\"integer\",\"default\":1}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('68', 'plugin_content_manager_configuration_components::sections.qualification', '{\"uid\":\"sections.qualification\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"name\",\"defaultSortBy\":\"name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":false,\"sortable\":false}},\"thumb\":{\"edit\":{\"label\":\"Thumb\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Thumb\",\"searchable\":false,\"sortable\":false}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"sort\":{\"edit\":{\"label\":\"Sort\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Sort\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"thumb\",\"name\",\"sort\"],\"edit\":[[{\"name\":\"thumb\",\"size\":6},{\"name\":\"name\",\"size\":6}],[{\"name\":\"sort\",\"size\":4}]],\"editRelations\":[]},\"isComponent\":true}', 'object', '', '');
INSERT INTO `core_store` VALUES ('69', 'model_def_sections.company', '{\"uid\":\"sections.company\",\"collectionName\":\"components_sections_companies\",\"info\":{\"name\":\"company\",\"icon\":\"fax\",\"description\":\"\"},\"options\":{\"timestamps\":false},\"attributes\":{\"name\":{\"type\":\"string\"},\"address\":{\"type\":\"string\"},\"phone\":{\"type\":\"string\"},\"lng\":{\"type\":\"string\"},\"lat\":{\"type\":\"string\"},\"sort\":{\"type\":\"integer\"},\"province\":{\"type\":\"string\"}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('70', 'model_def_application::contact.contact', '{\"uid\":\"application::contact.contact\",\"collectionName\":\"contacts\",\"kind\":\"singleType\",\"info\":{\"name\":\"contact\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"company\":{\"type\":\"component\",\"repeatable\":true,\"component\":\"sections.company\"},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('71', 'plugin_content_manager_configuration_components::sections.company', '{\"uid\":\"sections.company\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"name\",\"defaultSortBy\":\"name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":false,\"sortable\":false}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"address\":{\"edit\":{\"label\":\"Address\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Address\",\"searchable\":true,\"sortable\":true}},\"phone\":{\"edit\":{\"label\":\"Phone\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Phone\",\"searchable\":true,\"sortable\":true}},\"lng\":{\"edit\":{\"label\":\"Lng\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Lng\",\"searchable\":true,\"sortable\":true}},\"lat\":{\"edit\":{\"label\":\"Lat\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Lat\",\"searchable\":true,\"sortable\":true}},\"sort\":{\"edit\":{\"label\":\"Sort\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Sort\",\"searchable\":true,\"sortable\":true}},\"province\":{\"edit\":{\"label\":\"Province\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Province\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"name\",\"address\",\"phone\"],\"edit\":[[{\"name\":\"name\",\"size\":6},{\"name\":\"address\",\"size\":6}],[{\"name\":\"phone\",\"size\":6},{\"name\":\"lng\",\"size\":6}],[{\"name\":\"lat\",\"size\":6},{\"name\":\"province\",\"size\":6}],[{\"name\":\"sort\",\"size\":4}]],\"editRelations\":[]},\"isComponent\":true}', 'object', '', '');
INSERT INTO `core_store` VALUES ('72', 'plugin_content_manager_configuration_content_types::application::contact.contact', '{\"uid\":\"application::contact.contact\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"id\",\"defaultSortBy\":\"id\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"company\":{\"edit\":{\"label\":\"Company\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Company\",\"searchable\":false,\"sortable\":false}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"created_at\",\"updated_at\"],\"editRelations\":[],\"edit\":[[{\"name\":\"company\",\"size\":12}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('73', 'model_def_application::dict.dict', '{\"uid\":\"application::dict.dict\",\"collectionName\":\"dicts\",\"kind\":\"collectionType\",\"info\":{\"name\":\"dict\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":false},\"pluginOptions\":{},\"attributes\":{\"name\":{\"type\":\"string\"},\"type\":{\"type\":\"string\"},\"code\":{\"type\":\"string\"},\"value\":{\"type\":\"string\"},\"order_num\":{\"type\":\"string\"},\"remark\":{\"type\":\"string\"},\"del_flag\":{\"type\":\"boolean\",\"default\":false,\"required\":true},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('74', 'plugin_content_manager_configuration_content_types::application::dict.dict', '{\"uid\":\"application::dict.dict\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"name\",\"defaultSortBy\":\"name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"type\":{\"edit\":{\"label\":\"Type\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Type\",\"searchable\":true,\"sortable\":true}},\"code\":{\"edit\":{\"label\":\"Code\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Code\",\"searchable\":true,\"sortable\":true}},\"value\":{\"edit\":{\"label\":\"Value\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Value\",\"searchable\":true,\"sortable\":true}},\"order_num\":{\"edit\":{\"label\":\"Order_num\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Order_num\",\"searchable\":true,\"sortable\":true}},\"remark\":{\"edit\":{\"label\":\"Remark\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Remark\",\"searchable\":true,\"sortable\":true}},\"del_flag\":{\"edit\":{\"label\":\"Del_flag\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Del_flag\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"name\",\"type\",\"code\"],\"editRelations\":[],\"edit\":[[{\"name\":\"name\",\"size\":6},{\"name\":\"type\",\"size\":6}],[{\"name\":\"code\",\"size\":6},{\"name\":\"value\",\"size\":6}],[{\"name\":\"order_num\",\"size\":6},{\"name\":\"remark\",\"size\":6}],[{\"name\":\"del_flag\",\"size\":4}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('75', 'model_def_application::config.config', '{\"uid\":\"application::config.config\",\"collectionName\":\"configs\",\"kind\":\"singleType\",\"info\":{\"name\":\"Config\",\"description\":\"\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"site_name\":{\"type\":\"string\"},\"site_address\":{\"type\":\"string\"},\"site_phone\":{\"type\":\"string\"},\"site_logo\":{\"model\":\"file\",\"via\":\"related\",\"allowedTypes\":[\"images\",\"files\",\"videos\"],\"plugin\":\"upload\",\"required\":false,\"pluginOptions\":{}},\"site_copyright\":{\"type\":\"string\"},\"links\":{\"type\":\"component\",\"repeatable\":true,\"component\":\"sections.links\"},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('76', 'plugin_content_manager_configuration_content_types::application::config.config', '{\"uid\":\"application::config.config\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"site_name\",\"defaultSortBy\":\"site_name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"site_name\":{\"edit\":{\"label\":\"Site_name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Site_name\",\"searchable\":true,\"sortable\":true}},\"site_address\":{\"edit\":{\"label\":\"Site_address\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Site_address\",\"searchable\":true,\"sortable\":true}},\"site_phone\":{\"edit\":{\"label\":\"Site_phone\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Site_phone\",\"searchable\":true,\"sortable\":true}},\"site_logo\":{\"edit\":{\"label\":\"Site_logo\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Site_logo\",\"searchable\":false,\"sortable\":false}},\"site_copyright\":{\"edit\":{\"label\":\"Site_copyright\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Site_copyright\",\"searchable\":true,\"sortable\":true}},\"links\":{\"edit\":{\"label\":\"Links\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Links\",\"searchable\":false,\"sortable\":false}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"site_name\",\"site_address\",\"site_phone\"],\"edit\":[[{\"name\":\"site_name\",\"size\":6},{\"name\":\"site_address\",\"size\":6}],[{\"name\":\"site_phone\",\"size\":6},{\"name\":\"site_logo\",\"size\":6}],[{\"name\":\"site_copyright\",\"size\":6}],[{\"name\":\"links\",\"size\":12}]],\"editRelations\":[]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('77', 'model_def_sections.links', '{\"uid\":\"sections.links\",\"collectionName\":\"components_sections_links\",\"info\":{\"name\":\"links\",\"icon\":\"info-circle\"},\"options\":{\"timestamps\":false},\"attributes\":{\"title\":{\"type\":\"string\"},\"url\":{\"type\":\"string\"}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('78', 'plugin_content_manager_configuration_components::sections.links', '{\"uid\":\"sections.links\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"title\",\"defaultSortBy\":\"title\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":false,\"sortable\":false}},\"title\":{\"edit\":{\"label\":\"Title\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Title\",\"searchable\":true,\"sortable\":true}},\"url\":{\"edit\":{\"label\":\"Url\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Url\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"title\",\"url\"],\"edit\":[[{\"name\":\"title\",\"size\":6},{\"name\":\"url\",\"size\":6}]],\"editRelations\":[]},\"isComponent\":true}', 'object', '', '');
INSERT INTO `core_store` VALUES ('79', 'plugin_content_manager_configuration_content_types::application::customer.customer', '{\"uid\":\"application::customer.customer\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"openid\",\"defaultSortBy\":\"openid\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"openid\":{\"edit\":{\"label\":\"Openid\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Openid\",\"searchable\":true,\"sortable\":true}},\"nickname\":{\"edit\":{\"label\":\"Nickname\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Nickname\",\"searchable\":true,\"sortable\":true}},\"profile_photo_url\":{\"edit\":{\"label\":\"Profile_photo_url\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Profile_photo_url\",\"searchable\":true,\"sortable\":true}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"phone_number\":{\"edit\":{\"label\":\"Phone_number\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Phone_number\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"openid\",\"nickname\",\"profile_photo_url\"],\"editRelations\":[],\"edit\":[[{\"name\":\"openid\",\"size\":6},{\"name\":\"nickname\",\"size\":6}],[{\"name\":\"profile_photo_url\",\"size\":6},{\"name\":\"name\",\"size\":6}],[{\"name\":\"phone_number\",\"size\":6}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('80', 'plugin_content_manager_configuration_content_types::application::article-comment.article-comment', '{\"uid\":\"application::article-comment.article-comment\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"content\",\"defaultSortBy\":\"content\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"article\":{\"edit\":{\"label\":\"Article\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"title\"},\"list\":{\"label\":\"Article\",\"searchable\":true,\"sortable\":true}},\"customer\":{\"edit\":{\"label\":\"Customer\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"openid\"},\"list\":{\"label\":\"Customer\",\"searchable\":true,\"sortable\":true}},\"content\":{\"edit\":{\"label\":\"Content\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Content\",\"searchable\":true,\"sortable\":true}},\"parent\":{\"edit\":{\"label\":\"Parent\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Parent\",\"searchable\":true,\"sortable\":true}},\"status\":{\"edit\":{\"label\":\"Status\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Status\",\"searchable\":true,\"sortable\":true}},\"user\":{\"edit\":{\"label\":\"User\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true,\"mainField\":\"username\"},\"list\":{\"label\":\"User\",\"searchable\":true,\"sortable\":true}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"article\",\"customer\",\"content\"],\"editRelations\":[\"article\",\"customer\",\"user\"],\"edit\":[[{\"name\":\"content\",\"size\":6},{\"name\":\"parent\",\"size\":4}],[{\"name\":\"status\",\"size\":4}]]}}', 'object', '', '');
INSERT INTO `core_store` VALUES ('81', 'model_def_application::professor.professor', '{\"uid\":\"application::professor.professor\",\"collectionName\":\"professors\",\"kind\":\"collectionType\",\"info\":{\"name\":\"professor\"},\"options\":{\"increments\":true,\"timestamps\":[\"created_at\",\"updated_at\"],\"draftAndPublish\":true},\"pluginOptions\":{},\"attributes\":{\"name\":{\"type\":\"string\"},\"conetnt\":{\"type\":\"richtext\"},\"published_at\":{\"type\":\"datetime\",\"configurable\":false,\"writable\":true,\"visible\":false},\"created_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true},\"updated_by\":{\"model\":\"user\",\"plugin\":\"admin\",\"configurable\":false,\"writable\":false,\"visible\":false,\"private\":true}}}', 'object', null, null);
INSERT INTO `core_store` VALUES ('82', 'plugin_content_manager_configuration_content_types::application::professor.professor', '{\"uid\":\"application::professor.professor\",\"settings\":{\"bulkable\":true,\"filterable\":true,\"searchable\":true,\"pageSize\":10,\"mainField\":\"name\",\"defaultSortBy\":\"name\",\"defaultSortOrder\":\"ASC\"},\"metadatas\":{\"id\":{\"edit\":{},\"list\":{\"label\":\"Id\",\"searchable\":true,\"sortable\":true}},\"name\":{\"edit\":{\"label\":\"Name\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Name\",\"searchable\":true,\"sortable\":true}},\"conetnt\":{\"edit\":{\"label\":\"Conetnt\",\"description\":\"\",\"placeholder\":\"\",\"visible\":true,\"editable\":true},\"list\":{\"label\":\"Conetnt\",\"searchable\":false,\"sortable\":false}},\"created_at\":{\"edit\":{\"label\":\"Created_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Created_at\",\"searchable\":true,\"sortable\":true}},\"updated_at\":{\"edit\":{\"label\":\"Updated_at\",\"description\":\"\",\"placeholder\":\"\",\"visible\":false,\"editable\":true},\"list\":{\"label\":\"Updated_at\",\"searchable\":true,\"sortable\":true}}},\"layouts\":{\"list\":[\"id\",\"name\",\"created_at\",\"updated_at\"],\"editRelations\":[],\"edit\":[[{\"name\":\"name\",\"size\":6}],[{\"name\":\"conetnt\",\"size\":12}]]}}', 'object', '', '');

-- ----------------------------
-- Table structure for customers
-- ----------------------------
DROP TABLE IF EXISTS `customers`;
CREATE TABLE `customers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `real_name` varchar(255) DEFAULT NULL,
  `gender` int(11) DEFAULT NULL,
  `birthday` varchar(255) DEFAULT NULL,
  `tel` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `school` varchar(255) DEFAULT NULL,
  `specialty` varchar(255) DEFAULT NULL,
  `nickname` varchar(255) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `openid` varchar(255) DEFAULT NULL,
  `profile_photo_url` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `phone_number` varchar(255) DEFAULT NULL,
  `published_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of customers
-- ----------------------------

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
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of dicts
-- ----------------------------
INSERT INTO `dicts` VALUES ('1', '审核状态', 'auth_status', '0', '待审核', '1', null, '0', '1', '1', '2022-08-02 03:16:23', '2022-08-02 03:16:23');
INSERT INTO `dicts` VALUES ('2', '审核状态', 'auth_status', '1', '已审核', '2', null, '0', '1', '1', '2022-08-02 11:16:47', '2022-08-02 11:16:47');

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
-- Table structure for homepages
-- ----------------------------
DROP TABLE IF EXISTS `homepages`;
CREATE TABLE `homepages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of homepages
-- ----------------------------
INSERT INTO `homepages` VALUES ('1', null, null, '2022-07-31 02:02:20', '2022-07-31 02:02:20');

-- ----------------------------
-- Table structure for homepages_components
-- ----------------------------
DROP TABLE IF EXISTS `homepages_components`;
CREATE TABLE `homepages_components` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `field` varchar(255) NOT NULL,
  `order` int(10) unsigned NOT NULL,
  `component_type` varchar(255) NOT NULL,
  `component_id` int(11) NOT NULL,
  `homepage_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `homepage_id_fk` (`homepage_id`),
  CONSTRAINT `homepage_id_fk` FOREIGN KEY (`homepage_id`) REFERENCES `homepages` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of homepages_components
-- ----------------------------
INSERT INTO `homepages_components` VALUES ('1', 'seo', '1', 'components_shared_seos', '1', '1');
INSERT INTO `homepages_components` VALUES ('2', 'hero', '1', 'components_decoration_heroes', '1', '1');

-- ----------------------------
-- Table structure for home_sliders
-- ----------------------------
DROP TABLE IF EXISTS `home_sliders`;
CREATE TABLE `home_sliders` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `enable` tinyint(1) DEFAULT NULL,
  `text` varchar(255) DEFAULT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `published_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of home_sliders
-- ----------------------------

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
  `published_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of professors
-- ----------------------------

-- ----------------------------
-- Table structure for schools
-- ----------------------------
DROP TABLE IF EXISTS `schools`;
CREATE TABLE `schools` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `brief` longtext,
  `environment` longtext,
  `enable` tinyint(1) DEFAULT NULL,
  `published_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of schools
-- ----------------------------

-- ----------------------------
-- Table structure for schools__subjects
-- ----------------------------
DROP TABLE IF EXISTS `schools__subjects`;
CREATE TABLE `schools__subjects` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `school_id` int(11) DEFAULT NULL,
  `subject_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of schools__subjects
-- ----------------------------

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
) ENGINE=InnoDB AUTO_INCREMENT=1390 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of strapi_permission
-- ----------------------------
INSERT INTO `strapi_permission` VALUES ('5', 'plugins::content-manager.explorer.create', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"content\",\"slug\",\"image\",\"type\",\"author\",\"categories\",\"views\",\"is_home\",\"state\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-10-15 09:14:51');
INSERT INTO `strapi_permission` VALUES ('6', 'plugins::content-manager.explorer.create', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"category\",\"medias\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('7', 'plugins::content-manager.explorer.create', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('10', 'plugins::content-manager.explorer.create', 'application::home-slider.home-slider', '{\"fields\":[\"image\",\"enable\",\"text\",\"comment\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('14', 'plugins::content-manager.explorer.create', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('15', 'plugins::content-manager.explorer.create', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('16', 'plugins::content-manager.explorer.create', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('21', 'plugins::content-manager.explorer.read', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"content\",\"slug\",\"image\",\"type\",\"author\",\"categories\",\"views\",\"is_home\",\"state\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-10-15 09:14:51');
INSERT INTO `strapi_permission` VALUES ('22', 'plugins::content-manager.explorer.read', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"category\",\"medias\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('23', 'plugins::content-manager.explorer.read', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('26', 'plugins::content-manager.explorer.read', 'application::home-slider.home-slider', '{\"fields\":[\"image\",\"enable\",\"text\",\"comment\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('30', 'plugins::content-manager.explorer.read', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('31', 'plugins::content-manager.explorer.read', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('32', 'plugins::content-manager.explorer.read', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('37', 'plugins::content-manager.explorer.update', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('38', 'plugins::content-manager.explorer.update', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"content\",\"slug\",\"image\",\"type\",\"author\",\"categories\",\"views\",\"is_home\",\"state\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-10-15 09:14:51');
INSERT INTO `strapi_permission` VALUES ('39', 'plugins::content-manager.explorer.update', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"category\",\"medias\"]}', '[]', '2', '2022-07-31 02:02:22', '2022-07-31 02:02:22');
INSERT INTO `strapi_permission` VALUES ('42', 'plugins::content-manager.explorer.update', 'application::home-slider.home-slider', '{\"fields\":[\"image\",\"enable\",\"text\",\"comment\"]}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('46', 'plugins::content-manager.explorer.update', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('47', 'plugins::content-manager.explorer.update', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('48', 'plugins::content-manager.explorer.update', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('53', 'plugins::content-manager.explorer.delete', 'application::article.article', '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('54', 'plugins::content-manager.explorer.delete', 'application::carousel.carousel', '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('55', 'plugins::content-manager.explorer.delete', 'application::category.category', '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('58', 'plugins::content-manager.explorer.delete', 'application::home-slider.home-slider', '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('62', 'plugins::content-manager.explorer.delete', 'application::sys-menu.sys-menu', '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('63', 'plugins::content-manager.explorer.delete', 'application::sys-role.sys-role', '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('65', 'plugins::content-manager.explorer.delete', 'application::writer.writer', '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('66', 'plugins::content-manager.explorer.publish', 'application::article.article', '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('67', 'plugins::content-manager.explorer.publish', 'application::home-slider.home-slider', '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('70', 'plugins::upload.read', null, '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('71', 'plugins::upload.assets.create', null, '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('72', 'plugins::upload.assets.update', null, '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('73', 'plugins::upload.assets.download', null, '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('74', 'plugins::upload.assets.copy-link', null, '{}', '[]', '2', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('79', 'plugins::content-manager.explorer.create', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"content\",\"slug\",\"image\",\"type\",\"author\",\"categories\",\"views\",\"is_home\",\"state\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-10-15 09:14:51');
INSERT INTO `strapi_permission` VALUES ('80', 'plugins::content-manager.explorer.create', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"category\",\"medias\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('81', 'plugins::content-manager.explorer.create', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('84', 'plugins::content-manager.explorer.create', 'application::home-slider.home-slider', '{\"fields\":[\"image\",\"enable\",\"text\",\"comment\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('88', 'plugins::content-manager.explorer.create', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('89', 'plugins::content-manager.explorer.create', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('90', 'plugins::content-manager.explorer.create', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('95', 'plugins::content-manager.explorer.read', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"content\",\"slug\",\"image\",\"type\",\"author\",\"categories\",\"views\",\"is_home\",\"state\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-10-15 09:14:51');
INSERT INTO `strapi_permission` VALUES ('96', 'plugins::content-manager.explorer.read', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('97', 'plugins::content-manager.explorer.read', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"category\",\"medias\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('100', 'plugins::content-manager.explorer.read', 'application::home-slider.home-slider', '{\"fields\":[\"image\",\"enable\",\"text\",\"comment\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('104', 'plugins::content-manager.explorer.read', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('105', 'plugins::content-manager.explorer.read', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('106', 'plugins::content-manager.explorer.read', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('111', 'plugins::content-manager.explorer.update', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"content\",\"slug\",\"image\",\"type\",\"author\",\"categories\",\"views\",\"is_home\",\"state\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-10-15 09:14:51');
INSERT INTO `strapi_permission` VALUES ('112', 'plugins::content-manager.explorer.update', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"category\",\"medias\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('113', 'plugins::content-manager.explorer.update', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('116', 'plugins::content-manager.explorer.update', 'application::home-slider.home-slider', '{\"fields\":[\"image\",\"enable\",\"text\",\"comment\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:23');
INSERT INTO `strapi_permission` VALUES ('120', 'plugins::content-manager.explorer.update', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('121', 'plugins::content-manager.explorer.update', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('122', 'plugins::content-manager.explorer.update', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:23', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('127', 'plugins::content-manager.explorer.delete', 'application::article.article', '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('128', 'plugins::content-manager.explorer.delete', 'application::carousel.carousel', '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('129', 'plugins::content-manager.explorer.delete', 'application::category.category', '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('132', 'plugins::content-manager.explorer.delete', 'application::home-slider.home-slider', '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('136', 'plugins::content-manager.explorer.delete', 'application::sys-menu.sys-menu', '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('137', 'plugins::content-manager.explorer.delete', 'application::sys-role.sys-role', '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('138', 'plugins::content-manager.explorer.delete', 'application::writer.writer', '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('139', 'plugins::upload.read', null, '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('140', 'plugins::upload.assets.create', null, '{}', '[]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('141', 'plugins::upload.assets.update', null, '{}', '[\"admin::is-creator\"]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('142', 'plugins::upload.assets.download', null, '{}', '[]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('143', 'plugins::upload.assets.copy-link', null, '{}', '[]', '3', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('149', 'plugins::content-manager.explorer.create', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"category\",\"medias\"]}', '[]', '1', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('150', 'plugins::content-manager.explorer.create', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\"]}', '[]', '1', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('153', 'plugins::content-manager.explorer.create', 'application::home-slider.home-slider', '{\"fields\":[\"image\",\"enable\",\"text\",\"comment\"]}', '[]', '1', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('156', 'plugins::content-manager.explorer.create', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[]', '1', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('158', 'plugins::content-manager.explorer.create', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[]', '1', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('159', 'plugins::content-manager.explorer.create', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[]', '1', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('166', 'plugins::content-manager.explorer.read', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"category\",\"medias\"]}', '[]', '1', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('167', 'plugins::content-manager.explorer.read', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\"]}', '[]', '1', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('170', 'plugins::content-manager.explorer.read', 'application::home-slider.home-slider', '{\"fields\":[\"image\",\"enable\",\"text\",\"comment\"]}', '[]', '1', '2022-07-31 02:02:24', '2022-07-31 02:02:24');
INSERT INTO `strapi_permission` VALUES ('174', 'plugins::content-manager.explorer.read', 'application::sys-menu.sys-menu', '{\"fields\":[\"name\",\"url\",\"perms\",\"type\",\"icon\",\"orderNum\",\"editable\",\"parent\"]}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('175', 'plugins::content-manager.explorer.read', 'application::sys-role.sys-role', '{\"fields\":[\"roleName\",\"remark\",\"alias\",\"editable\",\"menus\"]}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('176', 'plugins::content-manager.explorer.read', 'application::writer.writer', '{\"fields\":[\"name\",\"picture\",\"email\"]}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('183', 'plugins::content-manager.explorer.update', 'application::carousel.carousel', '{\"fields\":[\"type\",\"desc\",\"category\",\"medias\"]}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('184', 'plugins::content-manager.explorer.update', 'application::category.category', '{\"fields\":[\"name\",\"parent\",\"type\",\"slug\",\"sort\"]}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
INSERT INTO `strapi_permission` VALUES ('188', 'plugins::content-manager.explorer.update', 'application::home-slider.home-slider', '{\"fields\":[\"image\",\"enable\",\"text\",\"comment\"]}', '[]', '1', '2022-07-31 02:02:25', '2022-07-31 02:02:25');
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
INSERT INTO `strapi_permission` VALUES ('286', 'plugins::content-manager.explorer.create', 'plugins::users-permissions.user', '{\"fields\":[\"username\",\"email\",\"provider\",\"password\",\"resetPasswordToken\",\"confirmationToken\",\"confirmed\",\"blocked\",\"role\",\"editable\",\"menuRole\",\"supper\"]}', '[]', '1', '2022-07-31 02:05:55', '2022-07-31 02:05:55');
INSERT INTO `strapi_permission` VALUES ('290', 'plugins::content-manager.explorer.read', 'plugins::users-permissions.user', '{\"fields\":[\"username\",\"email\",\"provider\",\"password\",\"resetPasswordToken\",\"confirmationToken\",\"confirmed\",\"blocked\",\"role\",\"editable\",\"menuRole\",\"supper\"]}', '[]', '1', '2022-07-31 02:05:55', '2022-07-31 02:05:55');
INSERT INTO `strapi_permission` VALUES ('294', 'plugins::content-manager.explorer.update', 'plugins::users-permissions.user', '{\"fields\":[\"username\",\"email\",\"provider\",\"password\",\"resetPasswordToken\",\"confirmationToken\",\"confirmed\",\"blocked\",\"role\",\"editable\",\"menuRole\",\"supper\"]}', '[]', '1', '2022-07-31 02:05:55', '2022-07-31 02:05:55');
INSERT INTO `strapi_permission` VALUES ('604', 'plugins::content-manager.explorer.create', 'application::about.about', '{\"fields\":[\"company\",\"organization\",\"qualification.thumb\",\"qualification.name\",\"qualification.sort\"]}', '[]', '1', '2022-08-01 10:16:09', '2022-08-01 10:16:09');
INSERT INTO `strapi_permission` VALUES ('605', 'plugins::content-manager.explorer.read', 'application::about.about', '{\"fields\":[\"company\",\"organization\",\"qualification.thumb\",\"qualification.name\",\"qualification.sort\"]}', '[]', '1', '2022-08-01 10:16:09', '2022-08-01 10:16:09');
INSERT INTO `strapi_permission` VALUES ('606', 'plugins::content-manager.explorer.update', 'application::about.about', '{\"fields\":[\"company\",\"organization\",\"qualification.thumb\",\"qualification.name\",\"qualification.sort\"]}', '[]', '1', '2022-08-01 10:16:09', '2022-08-01 10:16:09');
INSERT INTO `strapi_permission` VALUES ('640', 'plugins::content-manager.explorer.create', 'application::dict.dict', '{\"fields\":[\"name\",\"type\",\"code\",\"value\",\"order_num\",\"remark\",\"del_flag\"]}', '[]', '1', '2022-08-02 02:58:38', '2022-08-02 02:58:38');
INSERT INTO `strapi_permission` VALUES ('641', 'plugins::content-manager.explorer.read', 'application::dict.dict', '{\"fields\":[\"name\",\"type\",\"code\",\"value\",\"order_num\",\"remark\",\"del_flag\"]}', '[]', '1', '2022-08-02 02:58:38', '2022-08-02 02:58:38');
INSERT INTO `strapi_permission` VALUES ('642', 'plugins::content-manager.explorer.update', 'application::dict.dict', '{\"fields\":[\"name\",\"type\",\"code\",\"value\",\"order_num\",\"remark\",\"del_flag\"]}', '[]', '1', '2022-08-02 02:58:38', '2022-08-02 02:58:38');
INSERT INTO `strapi_permission` VALUES ('718', 'plugins::content-manager.explorer.create', 'application::contact.contact', '{\"fields\":[\"company.name\",\"company.address\",\"company.phone\",\"company.lng\",\"company.lat\",\"company.province\",\"company.sort\"]}', '[]', '1', '2022-08-02 03:25:01', '2022-08-02 03:25:01');
INSERT INTO `strapi_permission` VALUES ('719', 'plugins::content-manager.explorer.read', 'application::contact.contact', '{\"fields\":[\"company.name\",\"company.address\",\"company.phone\",\"company.lng\",\"company.lat\",\"company.province\",\"company.sort\"]}', '[]', '1', '2022-08-02 03:25:01', '2022-08-02 03:25:01');
INSERT INTO `strapi_permission` VALUES ('720', 'plugins::content-manager.explorer.update', 'application::contact.contact', '{\"fields\":[\"company.name\",\"company.address\",\"company.phone\",\"company.lng\",\"company.lat\",\"company.province\",\"company.sort\"]}', '[]', '1', '2022-08-02 03:25:01', '2022-08-02 03:25:01');
INSERT INTO `strapi_permission` VALUES ('890', 'plugins::content-manager.explorer.create', 'application::config.config', '{\"fields\":[\"site_name\",\"site_address\",\"site_phone\",\"site_logo\",\"site_copyright\",\"links.title\",\"links.url\"]}', '[]', '1', '2022-08-22 05:50:37', '2022-08-22 05:50:37');
INSERT INTO `strapi_permission` VALUES ('891', 'plugins::content-manager.explorer.read', 'application::config.config', '{\"fields\":[\"site_name\",\"site_address\",\"site_phone\",\"site_logo\",\"site_copyright\",\"links.title\",\"links.url\"]}', '[]', '1', '2022-08-22 05:50:37', '2022-08-22 05:50:37');
INSERT INTO `strapi_permission` VALUES ('892', 'plugins::content-manager.explorer.update', 'application::config.config', '{\"fields\":[\"site_name\",\"site_address\",\"site_phone\",\"site_logo\",\"site_copyright\",\"links.title\",\"links.url\"]}', '[]', '1', '2022-08-22 05:50:37', '2022-08-22 05:50:37');
INSERT INTO `strapi_permission` VALUES ('1140', 'plugins::content-manager.explorer.delete', 'application::about.about', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1141', 'plugins::content-manager.explorer.delete', 'application::article.article', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1142', 'plugins::content-manager.explorer.delete', 'application::carousel.carousel', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1143', 'plugins::content-manager.explorer.delete', 'application::category.category', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1144', 'plugins::content-manager.explorer.delete', 'application::config.config', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1145', 'plugins::content-manager.explorer.delete', 'application::contact.contact', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1146', 'plugins::content-manager.explorer.delete', 'application::dict.dict', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1147', 'plugins::content-manager.explorer.delete', 'application::home-slider.home-slider', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1149', 'plugins::content-manager.explorer.delete', 'application::sys-menu.sys-menu', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1150', 'plugins::content-manager.explorer.delete', 'application::sys-role.sys-role', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1151', 'plugins::content-manager.explorer.delete', 'application::writer.writer', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1152', 'plugins::content-manager.explorer.delete', 'plugins::users-permissions.user', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1153', 'plugins::content-manager.explorer.publish', 'application::about.about', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1154', 'plugins::content-manager.explorer.publish', 'application::article.article', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1155', 'plugins::content-manager.explorer.publish', 'application::config.config', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1156', 'plugins::content-manager.explorer.publish', 'application::contact.contact', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1157', 'plugins::content-manager.explorer.publish', 'application::home-slider.home-slider', '{}', '[]', null, '2022-10-15 03:50:47', '2022-10-15 03:57:46');
INSERT INTO `strapi_permission` VALUES ('1235', 'plugins::content-manager.explorer.create', 'application::customer.customer', '{\"fields\":[\"openid\",\"nickname\",\"profile_photo_url\",\"name\",\"phone_number\"]}', '[]', '1', '2022-10-15 04:45:40', '2022-10-15 04:45:40');
INSERT INTO `strapi_permission` VALUES ('1236', 'plugins::content-manager.explorer.read', 'application::customer.customer', '{\"fields\":[\"openid\",\"nickname\",\"profile_photo_url\",\"name\",\"phone_number\"]}', '[]', '1', '2022-10-15 04:45:40', '2022-10-15 04:45:40');
INSERT INTO `strapi_permission` VALUES ('1239', 'plugins::content-manager.explorer.update', 'application::customer.customer', '{\"fields\":[\"openid\",\"nickname\",\"profile_photo_url\",\"name\",\"phone_number\"]}', '[]', '1', '2022-10-15 04:45:40', '2022-10-15 04:45:40');
INSERT INTO `strapi_permission` VALUES ('1259', 'plugins::content-manager.explorer.create', 'application::article-comment.article-comment', '{\"fields\":[\"article\",\"customer\",\"content\",\"parent\",\"status\",\"user\"]}', '[]', '1', '2022-10-15 04:48:31', '2022-10-15 04:48:31');
INSERT INTO `strapi_permission` VALUES ('1260', 'plugins::content-manager.explorer.read', 'application::article-comment.article-comment', '{\"fields\":[\"article\",\"customer\",\"content\",\"parent\",\"status\",\"user\"]}', '[]', '1', '2022-10-15 04:48:31', '2022-10-15 04:48:31');
INSERT INTO `strapi_permission` VALUES ('1261', 'plugins::content-manager.explorer.update', 'application::article-comment.article-comment', '{\"fields\":[\"article\",\"customer\",\"content\",\"parent\",\"status\",\"user\"]}', '[]', '1', '2022-10-15 04:48:31', '2022-10-15 04:48:31');
INSERT INTO `strapi_permission` VALUES ('1311', 'plugins::content-manager.explorer.create', 'application::professor.professor', '{\"fields\":[\"name\",\"conetnt\"]}', '[]', '1', '2022-10-15 09:03:20', '2022-10-15 09:03:20');
INSERT INTO `strapi_permission` VALUES ('1312', 'plugins::content-manager.explorer.read', 'application::professor.professor', '{\"fields\":[\"name\",\"conetnt\"]}', '[]', '1', '2022-10-15 09:03:20', '2022-10-15 09:03:20');
INSERT INTO `strapi_permission` VALUES ('1313', 'plugins::content-manager.explorer.update', 'application::professor.professor', '{\"fields\":[\"name\",\"conetnt\"]}', '[]', '1', '2022-10-15 09:03:20', '2022-10-15 09:03:20');
INSERT INTO `strapi_permission` VALUES ('1339', 'plugins::content-manager.explorer.create', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"content\",\"slug\",\"image\",\"type\",\"author\",\"categories\",\"views\",\"is_home\",\"abbr\",\"sort\",\"video\",\"state\"]}', '[]', '1', '2022-10-15 09:14:51', '2022-10-15 09:14:51');
INSERT INTO `strapi_permission` VALUES ('1340', 'plugins::content-manager.explorer.read', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"content\",\"slug\",\"image\",\"type\",\"author\",\"categories\",\"views\",\"is_home\",\"abbr\",\"sort\",\"video\",\"state\"]}', '[]', '1', '2022-10-15 09:14:51', '2022-10-15 09:14:51');
INSERT INTO `strapi_permission` VALUES ('1341', 'plugins::content-manager.explorer.update', 'application::article.article', '{\"fields\":[\"title\",\"description\",\"content\",\"slug\",\"image\",\"type\",\"author\",\"categories\",\"views\",\"is_home\",\"abbr\",\"sort\",\"video\",\"state\"]}', '[]', '1', '2022-10-15 09:14:51', '2022-10-15 09:14:51');
INSERT INTO `strapi_permission` VALUES ('1367', 'plugins::content-manager.explorer.delete', 'application::about.about', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1368', 'plugins::content-manager.explorer.delete', 'application::article-comment.article-comment', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1369', 'plugins::content-manager.explorer.delete', 'application::article.article', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1370', 'plugins::content-manager.explorer.delete', 'application::carousel.carousel', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1371', 'plugins::content-manager.explorer.delete', 'application::category.category', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1372', 'plugins::content-manager.explorer.delete', 'application::config.config', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1373', 'plugins::content-manager.explorer.delete', 'application::contact.contact', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1374', 'plugins::content-manager.explorer.delete', 'application::customer.customer', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1375', 'plugins::content-manager.explorer.delete', 'application::dict.dict', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1376', 'plugins::content-manager.explorer.delete', 'application::home-slider.home-slider', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1377', 'plugins::content-manager.explorer.delete', 'plugins::users-permissions.user', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1378', 'plugins::content-manager.explorer.publish', 'application::about.about', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1379', 'plugins::content-manager.explorer.publish', 'application::article-comment.article-comment', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1380', 'plugins::content-manager.explorer.delete', 'application::professor.professor', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1381', 'plugins::content-manager.explorer.delete', 'application::sys-menu.sys-menu', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1382', 'plugins::content-manager.explorer.delete', 'application::sys-role.sys-role', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1383', 'plugins::content-manager.explorer.delete', 'application::writer.writer', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1384', 'plugins::content-manager.explorer.publish', 'application::article.article', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1385', 'plugins::content-manager.explorer.publish', 'application::config.config', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1386', 'plugins::content-manager.explorer.publish', 'application::contact.contact', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1387', 'plugins::content-manager.explorer.publish', 'application::customer.customer', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1388', 'plugins::content-manager.explorer.publish', 'application::home-slider.home-slider', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');
INSERT INTO `strapi_permission` VALUES ('1389', 'plugins::content-manager.explorer.publish', 'application::professor.professor', '{}', '[]', '1', '2022-10-15 09:27:38', '2022-10-15 09:27:38');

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
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sys_menus
-- ----------------------------
INSERT INTO `sys_menus` VALUES ('1', '系统管理', null, null, '0', 'system', '9', '0', '0', null, null, '2021-11-20 13:38:46', '2021-11-20 05:41:55');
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
INSERT INTO `sys_menus` VALUES ('31', '文章管理', null, null, '0', 'editor', '1', '1', '0', null, null, '2021-11-20 06:57:04', '2022-07-31 02:57:00');
INSERT INTO `sys_menus` VALUES ('33', '文章列表', 'article/list', null, '1', null, '1', '1', '31', null, null, '2021-11-20 07:15:56', '2022-07-31 03:00:04');
INSERT INTO `sys_menus` VALUES ('34', '文章分类', 'article/categories', null, '1', null, '2', '1', '31', null, null, '2021-11-20 07:18:35', '2022-07-31 03:02:08');
INSERT INTO `sys_menus` VALUES ('45', '文章轮播', 'article/carousel', null, '1', null, '3', '1', '31', null, null, '2022-07-31 03:27:19', '2022-07-31 03:27:19');
INSERT INTO `sys_menus` VALUES ('52', '小程序设置', 'sys/site', null, '1', 'config', '8', '1', '1', null, null, '2022-08-22 05:51:35', '2022-10-15 09:12:25');
INSERT INTO `sys_menus` VALUES ('53', '专家管理', 'professor/index', null, '1', 'admin', '2', '1', '0', null, null, '2022-10-15 09:06:38', '2022-10-15 09:08:28');
INSERT INTO `sys_menus` VALUES ('54', '公告管理', 'bulletin/list', null, '1', 'tixing', '3', '1', '0', null, null, '2022-10-15 09:10:23', '2022-10-15 09:10:23');
INSERT INTO `sys_menus` VALUES ('55', '咨询管理', 'consult/list', null, '1', 'pinglun', '4', '1', '0', null, null, '2022-10-15 09:13:27', '2022-10-15 09:13:27');
INSERT INTO `sys_menus` VALUES ('56', '审核', null, 'article:auth', '2', null, '0', '1', '33', null, null, '2022-10-16 03:10:47', '2022-10-16 03:12:21');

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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sys_roles
-- ----------------------------
INSERT INTO `sys_roles` VALUES ('1', '超级管理员', '超级管理员', 'supperAdmin', '0', '1', '1', '2021-11-22 07:36:19', '2021-11-23 02:30:10');

-- ----------------------------
-- Table structure for sys_roles__menus
-- ----------------------------
DROP TABLE IF EXISTS `sys_roles__menus`;
CREATE TABLE `sys_roles__menus` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `sys_role_id` int(11) DEFAULT NULL,
  `sys-menu_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8;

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
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8;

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
) ENGINE=InnoDB AUTO_INCREMENT=98 DEFAULT CHARSET=utf8;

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
) ENGINE=InnoDB AUTO_INCREMENT=652 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of users-permissions_permission
-- ----------------------------
INSERT INTO `users-permissions_permission` VALUES ('59', 'application', 'article', 'browse', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('60', 'application', 'article', 'browse', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('61', 'application', 'article', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('62', 'application', 'article', 'count', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('63', 'application', 'article', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('64', 'application', 'article', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('65', 'application', 'article', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('66', 'application', 'article', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('67', 'application', 'article', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('68', 'application', 'article', 'find', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('69', 'application', 'article', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('70', 'application', 'article', 'findone', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('71', 'application', 'article', 'publish', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('72', 'application', 'article', 'publish', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('73', 'application', 'article', 'unpublish', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('74', 'application', 'article', 'unpublish', '0', '', '2', null, null);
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
INSERT INTO `users-permissions_permission` VALUES ('133', 'application', 'home-slider', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('134', 'application', 'home-slider', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('135', 'application', 'home-slider', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('136', 'application', 'home-slider', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('137', 'application', 'home-slider', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('138', 'application', 'home-slider', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('139', 'application', 'home-slider', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('140', 'application', 'home-slider', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('141', 'application', 'home-slider', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('142', 'application', 'home-slider', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('143', 'application', 'home-slider', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('144', 'application', 'home-slider', 'update', '0', '', '2', null, null);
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
INSERT INTO `users-permissions_permission` VALUES ('412', 'application', 'article', 'publish', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('413', 'application', 'article', 'unpublish', '1', '', '3', null, null);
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
INSERT INTO `users-permissions_permission` VALUES ('426', 'application', 'home-slider', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('427', 'application', 'home-slider', 'findone', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('428', 'application', 'home-slider', 'count', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('429', 'application', 'home-slider', 'create', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('430', 'application', 'home-slider', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('431', 'application', 'home-slider', 'delete', '1', '', '3', null, null);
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
INSERT INTO `users-permissions_permission` VALUES ('553', 'application', 'about', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('554', 'application', 'about', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('555', 'application', 'about', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('556', 'application', 'about', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('557', 'application', 'about', 'find', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('558', 'application', 'about', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('559', 'application', 'about', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('560', 'application', 'about', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('561', 'application', 'about', 'update', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('562', 'application', 'contact', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('563', 'application', 'contact', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('564', 'application', 'contact', 'delete', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('565', 'application', 'contact', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('566', 'application', 'contact', 'find', '1', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('567', 'application', 'contact', 'find', '1', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('568', 'application', 'contact', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('569', 'application', 'contact', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('570', 'application', 'contact', 'update', '1', '', '3', null, null);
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
INSERT INTO `users-permissions_permission` VALUES ('600', 'application', 'customer', 'count', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('601', 'application', 'customer', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('602', 'application', 'customer', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('603', 'application', 'customer', 'create', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('604', 'application', 'customer', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('605', 'application', 'customer', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('606', 'application', 'customer', 'delete', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('607', 'application', 'customer', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('608', 'application', 'customer', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('609', 'application', 'customer', 'find', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('610', 'application', 'customer', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('611', 'application', 'customer', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('612', 'application', 'customer', 'findone', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('613', 'application', 'customer', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('614', 'application', 'customer', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('615', 'application', 'customer', 'update', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('616', 'application', 'article-comment', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('617', 'application', 'article-comment', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('618', 'application', 'article-comment', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('619', 'application', 'article-comment', 'count', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('620', 'application', 'article-comment', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('621', 'application', 'article-comment', 'create', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('622', 'application', 'article-comment', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('623', 'application', 'article-comment', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('624', 'application', 'article-comment', 'delete', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('625', 'application', 'article-comment', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('626', 'application', 'article-comment', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('627', 'application', 'article-comment', 'find', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('628', 'application', 'article-comment', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('629', 'application', 'article-comment', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('630', 'application', 'article-comment', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('631', 'application', 'article-comment', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('632', 'application', 'article-comment', 'findone', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('633', 'application', 'article-comment', 'update', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('634', 'application', 'professor', 'count', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('635', 'application', 'professor', 'count', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('636', 'application', 'professor', 'count', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('637', 'application', 'professor', 'create', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('638', 'application', 'professor', 'create', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('639', 'application', 'professor', 'create', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('640', 'application', 'professor', 'delete', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('641', 'application', 'professor', 'delete', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('642', 'application', 'professor', 'delete', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('643', 'application', 'professor', 'find', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('644', 'application', 'professor', 'find', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('645', 'application', 'professor', 'findone', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('646', 'application', 'professor', 'find', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('647', 'application', 'professor', 'findone', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('648', 'application', 'professor', 'findone', '0', '', '3', null, null);
INSERT INTO `users-permissions_permission` VALUES ('649', 'application', 'professor', 'update', '0', '', '1', null, null);
INSERT INTO `users-permissions_permission` VALUES ('650', 'application', 'professor', 'update', '0', '', '2', null, null);
INSERT INTO `users-permissions_permission` VALUES ('651', 'application', 'professor', 'update', '0', '', '3', null, null);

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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of users-permissions_role
-- ----------------------------
INSERT INTO `users-permissions_role` VALUES ('1', 'Authenticated', 'Default role given to authenticated user.', 'authenticated', null, null);
INSERT INTO `users-permissions_role` VALUES ('2', 'Public', 'Default role given to unauthenticated user.', 'public', null, null);
INSERT INTO `users-permissions_role` VALUES ('3', 'WebAdmin', 'web管理台管理员', 'webadmin', null, null);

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
  PRIMARY KEY (`id`),
  UNIQUE KEY `users-permissions_user_username_unique` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of users-permissions_user
-- ----------------------------
INSERT INTO `users-permissions_user` VALUES ('1', 'admin', 'admin@test.com', 'local', '$2a$10$Rgxd71mOkX3xpcfmleJShOtdbj63rA.DyTwNVrm/Me.4bjgFhW7.O', null, null, '1', '0', '3', '1', '1', '1', null, '1', '1', '2022-07-31 02:17:13', '2022-07-31 02:26:37');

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
