CREATE TABLE `comployee` (
  `comployee_no` varchar(30) NOT NULL,
  `comployee_name` varchar(25) NOT NULL,
  `sex` varchar(5) NOT NULL,
  `age` int(10) unsigned NOT NULL,
  `dept` varchar(45) NOT NULL,
  `profession` varchar(20) NOT NULL,
  `address` varchar(60) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `comployee_status` varchar(10) NOT NULL,
  PRIMARY KEY (`comployee_no`),
  KEY `fk_comployee_dept` (`dept`),
  CONSTRAINT `fk_comployee_dept` FOREIGN KEY (`dept`) REFERENCES `department` (`dept`)
) ENGINE=InnoDB DEFAULT CHARSET=gb2312;

CREATE TABLE `department` (
  `dept` varchar(45) NOT NULL,
  PRIMARY KEY (`dept`)
) ENGINE=InnoDB DEFAULT CHARSET=gb2312;

CREATE TABLE `user_info` (
  `userName` varchar(30) NOT NULL,
  `pwd` varchar(100) NOT NULL,
  `comployee_no` varchar(30) NOT NULL,
  `competence` varchar(15) NOT NULL,
  PRIMARY KEY (`userName`),
  KEY `fk_userinfo_comployee` (`comployee_no`),
  CONSTRAINT `fk_userinfo_comployee` FOREIGN KEY (`comployee_no`) REFERENCES `comployee` (`comployee_no`)
) ENGINE=InnoDB DEFAULT CHARSET=gb2312;

CREATE TABLE `zc_info` (
  `zc_id` varchar(30) NOT NULL,
  `zc_no` varchar(30) NOT NULL,
  `zc_name` varchar(50) NOT NULL,
  `zc_price` float NOT NULL,
  `zc_factory` varchar(50) NOT NULL,
  `zc_produceTime` varchar(20) NOT NULL DEFAULT '2008-01-01',
  `zc_buyTime` varchar(20) NOT NULL DEFAULT '2008-01-01',
  `zc_buyer` varchar(15) NOT NULL,
  `zc_type` varchar(20) NOT NULL,
  `zc_status` varchar(15) NOT NULL,
  `zc_bzxx` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`zc_id`)
) ENGINE=InnoDB DEFAULT CHARSET=gb2312;

CREATE TABLE `zc_inout` (
  `inout_no` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `zc_id` varchar(30) NOT NULL,
  `comployee_no` varchar(30) NOT NULL,
  `out_time` varchar(20) NOT NULL,
  `should_time` varchar(20) NOT NULL,
  `back_time` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`inout_no`),
  KEY `fk_zcinfo_zcinout` (`zc_id`),
  CONSTRAINT `FK_zc_inout_1` FOREIGN KEY (`zc_id`) REFERENCES `zc_info` (`zc_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=gb2312;

CREATE TABLE `zc_wx` (
  `repair_no` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `zc_id` varchar(30) NOT NULL,
  `send_time` varchar(30) NOT NULL,
  `sender` varchar(50) NOT NULL,
  `login_user` varchar(50) NOT NULL,
  `reason` varchar(50) DEFAULT NULL,
  `wx_time` varchar(30) DEFAULT NULL,
  `wx_result` varchar(45) DEFAULT NULL,
  `cost` float DEFAULT NULL,
  `wx_comment` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`repair_no`),
  KEY `fk_zcinfo_zcwx` (`zc_id`),
  CONSTRAINT `fk_zcinfo_zcwx` FOREIGN KEY (`zc_id`) REFERENCES `zc_info` (`zc_id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=gb2312;