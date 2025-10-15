/*
Navicat MySQL Data Transfer

Source Server         : localhost_3306
Source Server Version : 50740
Source Host           : localhost:3306
Source Database       : cancer

Target Server Type    : MYSQL
Target Server Version : 50740
File Encoding         : 65001

Date: 2024-03-07 00:41:10
*/

SET FOREIGN_KEY_CHECKS=0;
-- ----------------------------
-- Table structure for `auth_group`
-- ----------------------------
DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(80) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of auth_group
-- ----------------------------

-- ----------------------------
-- Table structure for `auth_group_permissions`
-- ----------------------------
DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE `auth_group_permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `group_id` (`group_id`,`permission_id`),
  KEY `auth_group_permissi_permission_id_23962d04_fk_auth_permission_id` (`permission_id`),
  CONSTRAINT `auth_group_permissions_ibfk_1` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_group_permissions_ibfk_2` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of auth_group_permissions
-- ----------------------------

-- ----------------------------
-- Table structure for `auth_permission`
-- ----------------------------
DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `content_type_id` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_ibfk_1` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of auth_permission
-- ----------------------------
INSERT INTO `auth_permission` VALUES ('1', 'Can add log entry', '1', 'add_logentry');
INSERT INTO `auth_permission` VALUES ('2', 'Can change log entry', '1', 'change_logentry');
INSERT INTO `auth_permission` VALUES ('3', 'Can delete log entry', '1', 'delete_logentry');
INSERT INTO `auth_permission` VALUES ('4', 'Can add permission', '2', 'add_permission');
INSERT INTO `auth_permission` VALUES ('5', 'Can change permission', '2', 'change_permission');
INSERT INTO `auth_permission` VALUES ('6', 'Can delete permission', '2', 'delete_permission');
INSERT INTO `auth_permission` VALUES ('7', 'Can add group', '3', 'add_group');
INSERT INTO `auth_permission` VALUES ('8', 'Can change group', '3', 'change_group');
INSERT INTO `auth_permission` VALUES ('9', 'Can delete group', '3', 'delete_group');
INSERT INTO `auth_permission` VALUES ('10', 'Can add user', '4', 'add_user');
INSERT INTO `auth_permission` VALUES ('11', 'Can change user', '4', 'change_user');
INSERT INTO `auth_permission` VALUES ('12', 'Can delete user', '4', 'delete_user');
INSERT INTO `auth_permission` VALUES ('13', 'Can add content type', '5', 'add_contenttype');
INSERT INTO `auth_permission` VALUES ('14', 'Can change content type', '5', 'change_contenttype');
INSERT INTO `auth_permission` VALUES ('15', 'Can delete content type', '5', 'delete_contenttype');
INSERT INTO `auth_permission` VALUES ('16', 'Can add session', '6', 'add_session');
INSERT INTO `auth_permission` VALUES ('17', 'Can change session', '6', 'change_session');
INSERT INTO `auth_permission` VALUES ('18', 'Can delete session', '6', 'delete_session');

-- ----------------------------
-- Table structure for `auth_user`
-- ----------------------------
DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(30) NOT NULL,
  `first_name` varchar(30) NOT NULL,
  `last_name` varchar(30) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of auth_user
-- ----------------------------

-- ----------------------------
-- Table structure for `auth_user_groups`
-- ----------------------------
DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE `auth_user_groups` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_30a071c9_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_ibfk_1` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of auth_user_groups
-- ----------------------------

-- ----------------------------
-- Table structure for `auth_user_user_permissions`
-- ----------------------------
DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE `auth_user_user_permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`,`permission_id`),
  KEY `auth_user_user_perm_permission_id_3d7071f0_fk_auth_permission_id` (`permission_id`),
  CONSTRAINT `auth_user_user_permissions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `auth_user_user_permissions_ibfk_2` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of auth_user_user_permissions
-- ----------------------------

-- ----------------------------
-- Table structure for `chatm`
-- ----------------------------
DROP TABLE IF EXISTS `chatm`;
CREATE TABLE `chatm` (
  `chat_id` int(4) NOT NULL AUTO_INCREMENT,
  `uid` int(3) NOT NULL,
  `did` int(11) NOT NULL,
  `chat_date` date NOT NULL,
  PRIMARY KEY (`chat_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of chatm
-- ----------------------------

-- ----------------------------
-- Table structure for `chats`
-- ----------------------------
DROP TABLE IF EXISTS `chats`;
CREATE TABLE `chats` (
  `chat_id` int(4) NOT NULL,
  `msg` varchar(6000) NOT NULL,
  `typ` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of chats
-- ----------------------------

-- ----------------------------
-- Table structure for `django_admin_log`
-- ----------------------------
DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin__content_type_id_5151027a_fk_django_content_type_id` (`content_type_id`),
  KEY `django_admin_log_user_id_1c5f563_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_ibfk_2` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of django_admin_log
-- ----------------------------

-- ----------------------------
-- Table structure for `django_content_type`
-- ----------------------------
DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_3ec8c61c_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of django_content_type
-- ----------------------------
INSERT INTO `django_content_type` VALUES ('1', 'admin', 'logentry');
INSERT INTO `django_content_type` VALUES ('3', 'auth', 'group');
INSERT INTO `django_content_type` VALUES ('2', 'auth', 'permission');
INSERT INTO `django_content_type` VALUES ('4', 'auth', 'user');
INSERT INTO `django_content_type` VALUES ('5', 'contenttypes', 'contenttype');
INSERT INTO `django_content_type` VALUES ('6', 'sessions', 'session');

-- ----------------------------
-- Table structure for `django_migrations`
-- ----------------------------
DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE `django_migrations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of django_migrations
-- ----------------------------
INSERT INTO `django_migrations` VALUES ('1', 'contenttypes', '0001_initial', '2022-02-28 06:39:32');
INSERT INTO `django_migrations` VALUES ('2', 'auth', '0001_initial', '2022-02-28 06:39:32');
INSERT INTO `django_migrations` VALUES ('3', 'admin', '0001_initial', '2022-02-28 06:39:32');
INSERT INTO `django_migrations` VALUES ('4', 'contenttypes', '0002_remove_content_type_name', '2022-02-28 06:39:32');
INSERT INTO `django_migrations` VALUES ('5', 'auth', '0002_alter_permission_name_max_length', '2022-02-28 06:39:32');
INSERT INTO `django_migrations` VALUES ('6', 'auth', '0003_alter_user_email_max_length', '2022-02-28 06:39:32');
INSERT INTO `django_migrations` VALUES ('7', 'auth', '0004_alter_user_username_opts', '2022-02-28 06:39:32');
INSERT INTO `django_migrations` VALUES ('8', 'auth', '0005_alter_user_last_login_null', '2022-02-28 06:39:32');
INSERT INTO `django_migrations` VALUES ('9', 'auth', '0006_require_contenttypes_0002', '2022-02-28 06:39:32');
INSERT INTO `django_migrations` VALUES ('10', 'sessions', '0001_initial', '2022-02-28 06:39:32');

-- ----------------------------
-- Table structure for `django_session`
-- ----------------------------
DROP TABLE IF EXISTS `django_session`;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_de54fa62` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of django_session
-- ----------------------------
INSERT INTO `django_session` VALUES ('09jwz3niv1l62ondp4uplpzzk0v9k5ua', 'eyJ1aWQiOjksInV0eXBlIjoidXNlciJ9:1rhjCf:QYHoO34KoyNzW9EUxc0Bgb5e27SzJ3l8guS51AiY6PU', '2024-03-20 04:48:29');
INSERT INTO `django_session` VALUES ('19737jvecwgoyrmlewxk9hovvihfpadt', 'N2ZmOTA1OGQzOWI0ZWY5NzcwYmE1NWQ5ODJjZTVhMTBmNDhmNWU4NTp7InR5cGUiOiJ1c2VyIiwiaWQiOjR9', '2022-11-21 07:34:17');
INSERT INTO `django_session` VALUES ('28kotfuwgebuulldiu609ifo7rlfncmx', 'YWIyODYxYzExOWZkNDA2ODZiYWU2ODQ0ZWEyOTNlZmMxNjJkZWJiZTp7InR5cGUiOiJhZG1pbiIsImlkIjoxfQ==', '2022-11-20 20:05:59');
INSERT INTO `django_session` VALUES ('29if2eyu78fzjy6370bapwiuh98q7w7n', 'ZGI3ZjVkZmJiODBmZGFmYjJiZDhkYmE3NmNmNmE2ZjdiY2VkODU1ODp7InR5cGUiOiJ1c2VyIiwiaWQiOjF9', '2022-04-23 16:34:16');
INSERT INTO `django_session` VALUES ('2ga2x0lgeul3f3jmq7y3o8j42hf3k6zz', 'ZGI3ZjVkZmJiODBmZGFmYjJiZDhkYmE3NmNmNmE2ZjdiY2VkODU1ODp7InR5cGUiOiJ1c2VyIiwiaWQiOjF9', '2022-04-24 15:08:28');
INSERT INTO `django_session` VALUES ('31vyi74mt1uldqag9h5ybg1wl6wemp27', 'NzM0MGNlNDEyMGMzODU0MzQzYjcxMWNlMTMzNmIwOTJkMWJjYmIxNDp7InR5cGUiOiJ1c2VyIiwiZW1haWwiOiJyZWV0aHVzaGFqaUBnbWFpbC5jb20iLCJpZCI6MX0=', '2022-04-23 05:42:43');
INSERT INTO `django_session` VALUES ('4nw02sd33h0otb249a9jc7ee0km7eita', 'eyJ1aWQiOjE1LCJ1dHlwZSI6ImRvbm9yIn0:1rhTt6:g-LtrUC4tISPBZHqhwMqhCgG0t8mJ8up_qfUxqfns78', '2024-03-19 12:27:16');
INSERT INTO `django_session` VALUES ('50xeiq65meam6e6y64q7acq2r91e5c28', 'eyJ1aWQiOjEsInV0eXBlIjoidXNlciJ9:1ptsbt:6PJ0DECYWHLN0BzKFTM9hc8OYqaswDR4ePwqRAZE8Dg', '2023-05-16 16:12:13');
INSERT INTO `django_session` VALUES ('63emwbn31nqkxu5rass6le9tar832up5', 'eyJ1aWQiOjEsInV0eXBlIjoidXNlciJ9:1py7yC:6WUgfjx42iAORWpghkwhRjWxF3E7GRaDNyeyuI_nfFo', '2023-05-28 09:24:48');
INSERT INTO `django_session` VALUES ('6ufrpxfatkjwgfgwp1r4d47ta8qylgpd', 'eyJ1aWQiOjEsInV0eXBlIjoidXNlciJ9:1puPOW:Dz_wywXugm_7XlGcefJkpY1977GnKBDvJm4LM4nGUfM', '2023-05-18 03:12:36');
INSERT INTO `django_session` VALUES ('783hk250hu3ab54hhosk84us2ljmhtw5', 'YWIyODYxYzExOWZkNDA2ODZiYWU2ODQ0ZWEyOTNlZmMxNjJkZWJiZTp7InR5cGUiOiJhZG1pbiIsImlkIjoxfQ==', '2022-10-23 16:33:39');
INSERT INTO `django_session` VALUES ('8631kbqgqf4f2iugyjll6mey0zp30q46', 'eyJ1aWQiOjAsInV0eXBlIjoiYWRtaW4ifQ:1rV4nz:TmUL1CQTERXzNm1npBna3erojVJW4eIyS4BY6qJAHh0', '2024-02-14 07:14:43');
INSERT INTO `django_session` VALUES ('9stcvahc0q61ala5q20558sshqby1m8i', 'Mjg2ZjFiZjJmZWJlMzhlNmZjOThlZWIzMmI3NDE3YjQyOGI2ZjU2YTp7InR5cGUiOiJidWlsZGVyIiwiZW1haWwiOjF9', '2022-03-30 14:45:03');
INSERT INTO `django_session` VALUES ('c1dwdyttjlpkby76tmb7ypduk972xx54', 'eyJ1aWQiOjEsInV0eXBlIjoidXNlciJ9:1pzhdq:Yu8FM4ARlQRHYEPFPZ9EGeR0B1DqT4CGB67qW6eIPOc', '2023-06-01 17:42:18');
INSERT INTO `django_session` VALUES ('c629696y9dmdnkck7dca8w3dhg3t7prv', 'N2ZmOTA1OGQzOWI0ZWY5NzcwYmE1NWQ5ODJjZTVhMTBmNDhmNWU4NTp7InR5cGUiOiJ1c2VyIiwiaWQiOjR9', '2022-11-14 12:53:43');
INSERT INTO `django_session` VALUES ('kixcuakh7cx0rqv8a68axg5sly58jl25', 'eyJ1aWQiOjEsInV0eXBlIjoidXNlciJ9:1ovXDS:o4rAr0tY62A4tKKJwl8HL4Y4besW9kdeUVP5WIdbYQs', '2022-12-01 05:13:34');
INSERT INTO `django_session` VALUES ('n0muncj2d8unvv9wfywod3mtbjavfunx', 'eyJ1aWQiOjgsInV0eXBlIjoidXNlciJ9:1rh6cX:ppBD2LTiUyx8oFc08yBZrSD-sfEQxiGYM275L3ZHkj4', '2024-03-18 11:36:37');
INSERT INTO `django_session` VALUES ('owgst0o0cjn6sq7f4j1somjlx2iietd8', 'e30:1rhwdK:WWTpkgGVvp9Oy1MhUQXR4n1l_1WF9KdVCa4powbefSw', '2024-03-20 19:08:55');
INSERT INTO `django_session` VALUES ('qupq6i83w1qgqgwcl7kmx1stvnkrql78', 'N2ZmOTA1OGQzOWI0ZWY5NzcwYmE1NWQ5ODJjZTVhMTBmNDhmNWU4NTp7InR5cGUiOiJ1c2VyIiwiaWQiOjR9', '2022-11-21 06:51:04');
INSERT INTO `django_session` VALUES ('rk113xdeway6zrqyij6d47tfbnmpg5s0', 'N2ZmOTA1OGQzOWI0ZWY5NzcwYmE1NWQ5ODJjZTVhMTBmNDhmNWU4NTp7InR5cGUiOiJ1c2VyIiwiaWQiOjR9', '2022-11-21 04:29:45');
INSERT INTO `django_session` VALUES ('ruda6ve46lm7trr9m2qty3vwygmms8sl', 'YWIyODYxYzExOWZkNDA2ODZiYWU2ODQ0ZWEyOTNlZmMxNjJkZWJiZTp7InR5cGUiOiJhZG1pbiIsImlkIjoxfQ==', '2022-11-21 07:47:30');
INSERT INTO `django_session` VALUES ('sceoazvlj29xsus3vvmxhzhpjp1v6zml', 'eyJ1aWQiOjEsInV0eXBlIjoidXNlciJ9:1pyrke:_v-eq0uskinEUe_k1FThRcCzkXySx2lvVedRlggmCNQ', '2023-05-30 10:17:52');
INSERT INTO `django_session` VALUES ('wfmszz9pidle9htjx7u6dywphlan8h0t', 'eyJ1aWQiOjAsInV0eXBlIjoiYWRtaW4ifQ:1puQGy:cszh9adoFPOnEjnboayMEephhxzRjFYl4r8cAhD7BJ4', '2023-05-18 04:08:52');
INSERT INTO `django_session` VALUES ('xcu05r7vbmkq220gwu86uj5cb2l5199k', 'eyJ1aWQiOjEzLCJ1dHlwZSI6ImRvbm9yIn0:1rfBcc:sxYFkn8HsTdGc7m5LtbxG70ZnFs-c1DdNny_Oo3Z4qo', '2024-03-13 04:32:46');
INSERT INTO `django_session` VALUES ('zncj4alnj7ulrpdn1l8667ahnjuugsyo', 'YWIyODYxYzExOWZkNDA2ODZiYWU2ODQ0ZWEyOTNlZmMxNjJkZWJiZTp7InR5cGUiOiJhZG1pbiIsImlkIjoxfQ==', '2022-11-10 09:22:47');

-- ----------------------------
-- Table structure for `docs`
-- ----------------------------
DROP TABLE IF EXISTS `docs`;
CREATE TABLE `docs` (
  `docid` int(10) NOT NULL AUTO_INCREMENT,
  `img` varchar(1000) NOT NULL,
  `type` varchar(20) NOT NULL,
  `rqid` int(11) NOT NULL,
  PRIMARY KEY (`docid`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of docs
-- ----------------------------
INSERT INTO `docs` VALUES ('1', 'IMG_20230416_090044.', 'asdfg', '0');
INSERT INTO `docs` VALUES ('2', 'IMG_20230416_090114.', 'jkn', '0');
INSERT INTO `docs` VALUES ('3', 'IMG_20230509_232035.', 'asdfgh', '0');
INSERT INTO `docs` VALUES ('4', 'Screenshot (195).png', 'jjjj', '0');
INSERT INTO `docs` VALUES ('5', 'Screenshot (195).png', 'ration card', '0');
INSERT INTO `docs` VALUES ('6', 'Screenshot (197).png', '', '0');
INSERT INTO `docs` VALUES ('7', 'Screenshot (197).png', '', '0');
INSERT INTO `docs` VALUES ('8', 'blossom bazar.docx', 'ration card', '2');

-- ----------------------------
-- Table structure for `doctor`
-- ----------------------------
DROP TABLE IF EXISTS `doctor`;
CREATE TABLE `doctor` (
  `docid` int(10) NOT NULL AUTO_INCREMENT,
  `docname` varchar(20) NOT NULL,
  `docadd` varchar(50) NOT NULL,
  `dochos` varchar(50) NOT NULL,
  `lino` varchar(50) NOT NULL,
  `docemail` varchar(20) NOT NULL,
  `docph` int(10) NOT NULL,
  `docqu` varchar(20) NOT NULL,
  `docex` varchar(10) NOT NULL,
  PRIMARY KEY (`docid`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of doctor
-- ----------------------------
INSERT INTO `doctor` VALUES ('1', 'Jaison Man', 'Padipurayil HOUSE\r\nCherrimukku konni PO', '', '', 'jessonmano', '2147483647', '0', '0');
INSERT INTO `doctor` VALUES ('2', 'JAISON Man', 'PADIPPURAYIL HOUSE CHERRIMUKKU KONNI P.O', '', '', 'jaisonmano', '2147483647', '1', '8');
INSERT INTO `doctor` VALUES ('3', 'Jaison Manoj', 'Padipurayil HOUSE\r\nCherrimukku konni PO', '', '', 'jessonmanoj14@gmail.', '2147483647', '12', '98');
INSERT INTO `doctor` VALUES ('4', 'Jaison Manoj', 'Padipurayil HOUSE\r\nCherrimukku konni PO', 'pushpagiri', '12457896', 'jessonmanoj14@gmail.', '2147483647', 'MBBS', '5');
INSERT INTO `doctor` VALUES ('5', 'manu', 'hjfhfhh', 'dhdhh', '6666666666', 'ad@gmail.com', '2147483647', 'mca', '1');

-- ----------------------------
-- Table structure for `donations`
-- ----------------------------
DROP TABLE IF EXISTS `donations`;
CREATE TABLE `donations` (
  `doid` int(10) NOT NULL AUTO_INCREMENT,
  `ddate` date NOT NULL,
  `don` varchar(6000) NOT NULL,
  `type` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL,
  `rqid` int(11) DEFAULT NULL,
  `uid` int(11) DEFAULT NULL,
  PRIMARY KEY (`doid`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of donations
-- ----------------------------
INSERT INTO `donations` VALUES ('1', '2024-01-11', '6', 'out', '', null, null);
INSERT INTO `donations` VALUES ('2', '2024-03-06', 'paracetamol available 300', 'Medicine support', 'pending', '5', '15');
INSERT INTO `donations` VALUES ('3', '2024-03-06', '20000', 'Financial support', 'pending', '6', '15');

-- ----------------------------
-- Table structure for `donor`
-- ----------------------------
DROP TABLE IF EXISTS `donor`;
CREATE TABLE `donor` (
  `donid` int(11) NOT NULL AUTO_INCREMENT,
  `donname` varchar(20) NOT NULL,
  `donadd` varchar(50) NOT NULL,
  `donoc` varchar(20) NOT NULL,
  `donemail` varchar(20) NOT NULL,
  `donph` int(10) NOT NULL,
  `uidno` varchar(50) NOT NULL,
  `status` varchar(20) NOT NULL,
  PRIMARY KEY (`donid`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of donor
-- ----------------------------
INSERT INTO `donor` VALUES ('1', 'Jaison Man', 'Padipurayil HOUSE\r\nCherrimukku konni PO', '', 'jessonmanoj14@gmail.', '2147483647', '0', '');
INSERT INTO `donor` VALUES ('2', 'Jaison Man', 'Padipurayil HOUSE\r\nCherrimukku konni PO', '', 'jessonmanoj14@gmail.', '2147483647', '0', '');
INSERT INTO `donor` VALUES ('3', 'Jaison ', 'Padipurayil HOUSE\r\nCherrimukku ', '', 'jessonmanoj14@gmail.', '2147483647', '0', '');
INSERT INTO `donor` VALUES ('4', 'AMAL ', 'VARYAPURAM', '', 'amal@gmail.com', '2147483647', '0', '');
INSERT INTO `donor` VALUES ('5', 'Jaison Manoj', 'Padipurayil HOUSE\r\nCherrimukku konni PO', 'Student', 'jessonmanoj14@gmail.', '2147483647', '0', '');
INSERT INTO `donor` VALUES ('6', 'Manoj', 'Padipurayil, Cherrimukku konni', 'Student', 'jaisonmanoj15@gmail.', '2147483647', '124578965478991', '');
INSERT INTO `donor` VALUES ('7', 'JESSON MANOJ', 'Padipurayil HOUSE\r\nCherrimukku konni PO', 'Student', 'jessonmanoj14@gmail.', '2147483647', '124578965478991', '');
INSERT INTO `donor` VALUES ('8', 'asif', 'konni', 'kozhi', 'asif@gmail.com', '45789654', '124578965478991', 'approved');
INSERT INTO `donor` VALUES ('9', 'asif', 'konni', 'kozhi', 'asif@gmail.com', '1245698745', '124578965478991', 'rejected');
INSERT INTO `donor` VALUES ('10', 'asif', 'konni', 'kozhi', 'asif@gmail.com', '2147483647', '124578965478991', 'rejected');
INSERT INTO `donor` VALUES ('11', 'asif', 'konni', 'kozhi', 'asif@gmail.com', '2147483647', '124578965478991', 'rejected');
INSERT INTO `donor` VALUES ('12', 'AMAL', 'PATAHANMTHITTA', 'Student', 'amal1@gmail.com', '2147483647', '124578965478991', '');
INSERT INTO `donor` VALUES ('13', 'JOY MANOJ', 'KONNI', 'Bussiness', 'joymanoj@gmail.com', '2147483647', '254687954621', 'rejected');
INSERT INTO `donor` VALUES ('14', 'joy', 'konni', '', '', '0', '', 'approved');
INSERT INTO `donor` VALUES ('15', 'manu', 'bhjhjgjh', 'faming', 'ad@gmail.com', '2147483647', '7777777777777', 'approved');

-- ----------------------------
-- Table structure for `hospital`
-- ----------------------------
DROP TABLE IF EXISTS `hospital`;
CREATE TABLE `hospital` (
  `hosid` int(11) NOT NULL AUTO_INCREMENT,
  `hosname` varchar(20) NOT NULL,
  `hosadd` varchar(50) NOT NULL,
  `hosdi` varchar(10) NOT NULL,
  `hosemail` varchar(20) NOT NULL,
  `hosph` int(10) NOT NULL,
  `weblink` varchar(50) NOT NULL,
  PRIMARY KEY (`hosid`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of hospital
-- ----------------------------
INSERT INTO `hospital` VALUES ('4', 'pushpagiri', 'thiruvalla', 'ortho', 'pushpagiri@gmail.com', '2147483647', 'https://pushpagiri.in/');
INSERT INTO `hospital` VALUES ('5', 'pushpagiri1', 'konni', 'pta', 'jessonmanoj14@gmail.', '2147483647', 'https://pushpagiri.in/');
INSERT INTO `hospital` VALUES ('6', 'Jaison Manoj', 'Padipurayil HOUSECherrimukku konni PO', 'hdhh', 'jessonmanoj14@gmail.', '888888888', 'jjjjjjjjjj');

-- ----------------------------
-- Table structure for `login`
-- ----------------------------
DROP TABLE IF EXISTS `login`;
CREATE TABLE `login` (
  `uid` int(10) NOT NULL,
  `utype` varchar(20) NOT NULL,
  `username` varchar(30) NOT NULL,
  `password` varchar(30) NOT NULL,
  `lid` int(10) NOT NULL AUTO_INCREMENT,
  `status` varchar(20) NOT NULL,
  PRIMARY KEY (`lid`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of login
-- ----------------------------
INSERT INTO `login` VALUES ('0', 'admin', 'admin', 'admin', '1', 'true');
INSERT INTO `login` VALUES ('7', 'user', 'jessonmano', '123', '2', '');
INSERT INTO `login` VALUES ('8', 'user', 'jj@gmail.c', '123', '3', '');
INSERT INTO `login` VALUES ('9', 'user', 'mm@gmail.com', '123', '4', '');
INSERT INTO `login` VALUES ('10', 'user', 'amal@gmail.com', '123', '5', '');
INSERT INTO `login` VALUES ('11', 'user', 'jesson@gmail.com', '123', '6', '');
INSERT INTO `login` VALUES ('7', 'user', 'jaisonmanoj15@gmail.com', '123', '7', '');
INSERT INTO `login` VALUES ('7', 'user', 'jessonmanoj14@gmail.com', '123', '8', '');
INSERT INTO `login` VALUES ('11', 'donor', 'asif@gmail.com', '123', '9', '');
INSERT INTO `login` VALUES ('12', 'donor', 'amal1@gmail.com', '123', '10', 'pending');
INSERT INTO `login` VALUES ('13', 'donor', 'joymanoj@gmail.com', '123', '11', 'pending');
INSERT INTO `login` VALUES ('8', 'user', 'somini@gmail.com', '123', '12', '');
INSERT INTO `login` VALUES ('14', 'donor', '', '', '13', 'pending');
INSERT INTO `login` VALUES ('5', 'doctor', 'ad@gmail.com', '1234', '14', 'approved');
INSERT INTO `login` VALUES ('15', 'donor', 'ad@gmail.com', 'ad', '15', 'pending');
INSERT INTO `login` VALUES ('9', 'user', 'ad@gmail.com', '123', '16', '');

-- ----------------------------
-- Table structure for `med`
-- ----------------------------
DROP TABLE IF EXISTS `med`;
CREATE TABLE `med` (
  `medid` int(10) NOT NULL AUTO_INCREMENT,
  `details` varchar(200) NOT NULL,
  `uid` int(10) NOT NULL,
  `rqid` int(10) NOT NULL,
  PRIMARY KEY (`medid`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of med
-- ----------------------------
INSERT INTO `med` VALUES ('1', 'jjjjj', '15', '0');
INSERT INTO `med` VALUES ('2', 'ggg', '15', '0');
INSERT INTO `med` VALUES ('3', 'hhh', '15', '0');
INSERT INTO `med` VALUES ('4', 'fff', '15', '0');
INSERT INTO `med` VALUES ('5', 'jdjjd', '15', '5');
INSERT INTO `med` VALUES ('6', 'Sdsdasd', '15', '5');
INSERT INTO `med` VALUES ('7', 'Sdsdasd', '15', '5');

-- ----------------------------
-- Table structure for `medicine`
-- ----------------------------
DROP TABLE IF EXISTS `medicine`;
CREATE TABLE `medicine` (
  `rqid` int(11) NOT NULL AUTO_INCREMENT,
  `rtype` varchar(30) NOT NULL,
  `dlts` varchar(200) NOT NULL,
  `status` varchar(30) NOT NULL,
  `uid` int(10) NOT NULL,
  PRIMARY KEY (`rqid`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of medicine
-- ----------------------------
INSERT INTO `medicine` VALUES ('2', 'paracetamol', '2024-01-04', '5', '0');
INSERT INTO `medicine` VALUES ('3', 'paracetamol650', '2024-01-10', '1', '0');
INSERT INTO `medicine` VALUES ('4', 'Medicine support', 'dddddddd', 'pending', '0');
INSERT INTO `medicine` VALUES ('5', 'Medicine support', 'hhhhhhh', 'approved', '8');
INSERT INTO `medicine` VALUES ('6', 'Financial support', 'asasdsad', 'approved', '9');

-- ----------------------------
-- Table structure for `pay`
-- ----------------------------
DROP TABLE IF EXISTS `pay`;
CREATE TABLE `pay` (
  `pid` int(10) NOT NULL DEFAULT '0',
  `uid` int(10) NOT NULL,
  `did` int(10) NOT NULL,
  `amt` int(10) NOT NULL,
  `date` date NOT NULL,
  PRIMARY KEY (`pid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of pay
-- ----------------------------
INSERT INTO `pay` VALUES ('0', '0', '15', '1000', '2024-03-05');

-- ----------------------------
-- Table structure for `register`
-- ----------------------------
DROP TABLE IF EXISTS `register`;
CREATE TABLE `register` (
  `uid` int(10) NOT NULL AUTO_INCREMENT,
  `name` varchar(20) NOT NULL,
  `address` varchar(50) NOT NULL,
  `phoneno` int(10) NOT NULL,
  `street` varchar(20) NOT NULL,
  `city` varchar(20) NOT NULL,
  `pincode` int(6) NOT NULL,
  `dob` varchar(10) NOT NULL,
  `email` varchar(20) NOT NULL,
  `gender` varchar(50) NOT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of register
-- ----------------------------
INSERT INTO `register` VALUES ('3', 'JAISON Manoj', 'PADIPPURAYIL HOUSE CHERRIMUKKU KONNI P.O', '2147483647', '', 'Pathanamthitta', '689691', '2024-01-18', 'jaisonmanoj61@gmail.', '');
INSERT INTO `register` VALUES ('6', 'Jaison Manoj', 'Padipurayil HOUSE\r\nCherrimukku konni PO', '2147483647', '', 'Pathanamthitta', '689691', '2024-01-19', 'jessonmanoj14@gmail.', '');
INSERT INTO `register` VALUES ('8', '', 'konni', '2147483647', 'konni', 'konni', '689691', '2024-01-04', 'somini@gmail.com', 'male');
INSERT INTO `register` VALUES ('9', 'Anju T Pillai', 'dddddd', '2147483647', 'dfh', 'hhhhhhh', '888888', '2023-10-05', 'ad@gmail.com', 'male');

-- ----------------------------
-- Table structure for `stock`
-- ----------------------------
DROP TABLE IF EXISTS `stock`;
CREATE TABLE `stock` (
  `stid` int(10) NOT NULL AUTO_INCREMENT,
  `mediname` varchar(10) NOT NULL,
  `medicount` int(50) NOT NULL,
  PRIMARY KEY (`stid`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of stock
-- ----------------------------
INSERT INTO `stock` VALUES ('1', 'paracetamo', '5');
INSERT INTO `stock` VALUES ('2', 'paracetamo', '14');
