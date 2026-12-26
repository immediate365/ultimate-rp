-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.35 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.5.0.6677
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Dumping structure for table ultimate.achievements
CREATE TABLE IF NOT EXISTS `achievements` (
  `uid` int DEFAULT NULL,
  `achievement` varchar(32) DEFAULT NULL,
  UNIQUE KEY `uid` (`uid`,`achievement`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.admins
CREATE TABLE IF NOT EXISTS `admins` (
  `uid` int NOT NULL,
  `username` varchar(255) NOT NULL,
  `aName` varchar(255) NOT NULL,
  `aLevel` int NOT NULL,
  `totalReports` int NOT NULL,
  `monthlyReports` int NOT NULL,
  `weeklyReports` int NOT NULL,
  `monthlyReset` int NOT NULL,
  `weeklyReset` int NOT NULL,
  UNIQUE KEY `uid` (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.atms
CREATE TABLE IF NOT EXISTS `atms` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pos_x` float DEFAULT NULL,
  `pos_y` float DEFAULT NULL,
  `pos_z` float DEFAULT NULL,
  `pos_r` float DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.bans
CREATE TABLE IF NOT EXISTS `bans` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(24) DEFAULT NULL,
  `ip` varchar(16) DEFAULT NULL,
  `bannedby` varchar(24) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `reason` varchar(128) DEFAULT NULL,
  `permanent` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.businesses
CREATE TABLE IF NOT EXISTS `businesses` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ownerid` int DEFAULT '0',
  `owner` varchar(24) DEFAULT 'Nobody',
  `type` tinyint DEFAULT '0',
  `price` int DEFAULT '0',
  `entryfee` int DEFAULT '0',
  `locked` tinyint(1) DEFAULT '0',
  `timestamp` int DEFAULT '0',
  `pos_x` float DEFAULT '0',
  `pos_y` float DEFAULT '0',
  `pos_z` float DEFAULT '0',
  `pos_a` float DEFAULT '0',
  `int_x` float DEFAULT '0',
  `int_y` float DEFAULT '0',
  `int_z` float DEFAULT '0',
  `int_a` float DEFAULT '0',
  `interior` tinyint DEFAULT '0',
  `world` int DEFAULT '0',
  `outsideint` tinyint DEFAULT '0',
  `outsidevw` int DEFAULT '0',
  `cash` int DEFAULT '0',
  `products` int DEFAULT '500',
  `materials` int DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.changes
CREATE TABLE IF NOT EXISTS `changes` (
  `slot` tinyint DEFAULT NULL,
  `text` varchar(64) DEFAULT NULL,
  UNIQUE KEY `slot` (`slot`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.charges
CREATE TABLE IF NOT EXISTS `charges` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int DEFAULT NULL,
  `chargedby` varchar(24) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `reason` varchar(128) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.clothing
CREATE TABLE IF NOT EXISTS `clothing` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  `modelid` smallint DEFAULT NULL,
  `boneid` tinyint DEFAULT NULL,
  `attached` tinyint(1) DEFAULT NULL,
  `pos_x` float DEFAULT NULL,
  `pos_y` float DEFAULT NULL,
  `pos_z` float DEFAULT NULL,
  `rot_x` float DEFAULT NULL,
  `rot_y` float DEFAULT NULL,
  `rot_z` float DEFAULT NULL,
  `scale_x` float DEFAULT NULL,
  `scale_y` float DEFAULT NULL,
  `scale_z` float DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.crews
CREATE TABLE IF NOT EXISTS `crews` (
  `id` tinyint DEFAULT NULL,
  `crewid` tinyint DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  UNIQUE KEY `id` (`id`,`crewid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.divisions
CREATE TABLE IF NOT EXISTS `divisions` (
  `id` tinyint DEFAULT NULL,
  `divisionid` tinyint DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  UNIQUE KEY `id` (`id`,`divisionid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.entrances
CREATE TABLE IF NOT EXISTS `entrances` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ownerid` int DEFAULT '0',
  `owner` varchar(24) DEFAULT NULL,
  `name` varchar(40) DEFAULT NULL,
  `iconid` smallint DEFAULT '1239',
  `locked` tinyint(1) DEFAULT '0',
  `radius` float DEFAULT '3',
  `pos_x` float DEFAULT '0',
  `pos_y` float DEFAULT '0',
  `pos_z` float DEFAULT '0',
  `pos_a` float DEFAULT '0',
  `int_x` float DEFAULT '0',
  `int_y` float DEFAULT '0',
  `int_z` float DEFAULT '0',
  `int_a` float DEFAULT '0',
  `interior` tinyint DEFAULT '0',
  `world` int DEFAULT '0',
  `outsideint` tinyint DEFAULT '0',
  `outsidevw` int DEFAULT '0',
  `adminlevel` tinyint DEFAULT '0',
  `factiontype` tinyint DEFAULT '0',
  `vip` tinyint DEFAULT '0',
  `vehicles` tinyint(1) DEFAULT '0',
  `freeze` tinyint(1) DEFAULT '0',
  `password` varchar(64) DEFAULT 'None',
  `label` tinyint(1) DEFAULT '1',
  `mapicon` tinyint NOT NULL DEFAULT '0',
  `gang` tinyint DEFAULT '-1',
  `type` tinyint DEFAULT '0',
  `color` int DEFAULT '-256',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.factionlockers
CREATE TABLE IF NOT EXISTS `factionlockers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `factionid` tinyint DEFAULT NULL,
  `pos_x` float DEFAULT '0',
  `pos_y` float DEFAULT '0',
  `pos_z` float DEFAULT '0',
  `interior` tinyint DEFAULT '0',
  `world` int DEFAULT '0',
  `iconid` smallint DEFAULT '1239',
  `label` tinyint(1) DEFAULT '1',
  `weapon_kevlar` tinyint(1) DEFAULT '1',
  `weapon_medkit` tinyint(1) DEFAULT '1',
  `weapon_nitestick` varchar(1) DEFAULT '0',
  `weapon_mace` tinyint(1) DEFAULT '0',
  `weapon_deagle` tinyint(1) DEFAULT '1',
  `weapon_shotgun` tinyint(1) DEFAULT '1',
  `weapon_mp5` tinyint(1) DEFAULT '1',
  `weapon_m4` tinyint(1) DEFAULT '1',
  `weapon_spas12` tinyint(1) DEFAULT '1',
  `weapon_sniper` tinyint(1) DEFAULT '1',
  `weapon_camera` tinyint(1) DEFAULT '0',
  `weapon_fire_extinguisher` tinyint(1) DEFAULT '0',
  `weapon_painkillers` tinyint(1) DEFAULT '0',
  `price_kevlar` smallint DEFAULT '100',
  `price_medkit` smallint DEFAULT '50',
  `price_nitestick` smallint DEFAULT '0',
  `price_mace` smallint DEFAULT '0',
  `price_deagle` smallint DEFAULT '850',
  `price_shotgun` smallint DEFAULT '1000',
  `price_mp5` smallint DEFAULT '1500',
  `price_m4` smallint DEFAULT '2500',
  `price_spas12` smallint DEFAULT '3500',
  `price_sniper` smallint DEFAULT '5000',
  `price_camera` smallint DEFAULT '0',
  `price_fire_extinguisher` smallint DEFAULT '0',
  `price_painkillers` smallint DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.factionpay
CREATE TABLE IF NOT EXISTS `factionpay` (
  `id` tinyint DEFAULT NULL,
  `rank` tinyint DEFAULT NULL,
  `amount` int DEFAULT NULL,
  UNIQUE KEY `id` (`id`,`rank`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.factionranks
CREATE TABLE IF NOT EXISTS `factionranks` (
  `id` tinyint DEFAULT NULL,
  `rank` tinyint DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  UNIQUE KEY `id` (`id`,`rank`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.factions
CREATE TABLE IF NOT EXISTS `factions` (
  `id` tinyint DEFAULT NULL,
  `name` varchar(48) DEFAULT NULL,
  `leader` varchar(24) DEFAULT 'No-one',
  `type` tinyint DEFAULT '0',
  `color` int DEFAULT '-1',
  `rankcount` tinyint DEFAULT '6',
  `lockerx` float DEFAULT '0',
  `lockery` float DEFAULT '0',
  `lockerz` float DEFAULT '0',
  `lockerinterior` tinyint DEFAULT '0',
  `lockerworld` int DEFAULT '0',
  `turftokens` int DEFAULT NULL,
  `shortname` varchar(64) DEFAULT NULL,
  `motd` varchar(128) DEFAULT NULL,
  `budget` int DEFAULT '0',
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.factionskins
CREATE TABLE IF NOT EXISTS `factionskins` (
  `id` tinyint DEFAULT NULL,
  `slot` tinyint DEFAULT NULL,
  `skinid` smallint DEFAULT NULL,
  UNIQUE KEY `id` (`id`,`slot`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.flags
CREATE TABLE IF NOT EXISTS `flags` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int DEFAULT NULL,
  `flaggedby` varchar(24) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `description` varchar(128) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.furniture
CREATE TABLE IF NOT EXISTS `furniture` (
  `id` int NOT NULL AUTO_INCREMENT,
  `houseid` int DEFAULT NULL,
  `modelid` smallint DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  `price` int DEFAULT NULL,
  `pos_x` float DEFAULT NULL,
  `pos_y` float DEFAULT NULL,
  `pos_z` float DEFAULT NULL,
  `rot_x` float DEFAULT NULL,
  `rot_y` float DEFAULT NULL,
  `rot_z` float DEFAULT NULL,
  `interior` tinyint DEFAULT NULL,
  `world` int DEFAULT NULL,
  `door_opened` tinyint(1) DEFAULT '0',
  `door_locked` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.gangranks
CREATE TABLE IF NOT EXISTS `gangranks` (
  `id` tinyint DEFAULT NULL,
  `rank` tinyint DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  UNIQUE KEY `id` (`id`,`rank`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.gangs
CREATE TABLE IF NOT EXISTS `gangs` (
  `id` tinyint DEFAULT NULL,
  `name` varchar(32) DEFAULT 'None',
  `motd` varchar(128) DEFAULT 'None',
  `leader` varchar(24) DEFAULT 'No-one',
  `color` int DEFAULT '-256',
  `strikes` tinyint(1) DEFAULT '0',
  `level` tinyint DEFAULT '1',
  `points` int DEFAULT '0',
  `turftokens` int DEFAULT '0',
  `stash_x` float DEFAULT '0',
  `stash_y` float DEFAULT '0',
  `stash_z` float DEFAULT '0',
  `stashinterior` tinyint DEFAULT '0',
  `stashworld` int DEFAULT '0',
  `cash` int DEFAULT '0',
  `materials` int DEFAULT '0',
  `weed` int DEFAULT '0',
  `cocaine` int DEFAULT '0',
  `meth` int DEFAULT '0',
  `painkillers` int DEFAULT '0',
  `pistolammo` int DEFAULT '0',
  `shotgunammo` int DEFAULT '0',
  `smgammo` int DEFAULT '0',
  `arammo` int DEFAULT '0',
  `rifleammo` int DEFAULT '0',
  `hpammo` int DEFAULT '0',
  `poisonammo` int DEFAULT '0',
  `fmjammo` int DEFAULT '0',
  `weapon_9mm` int DEFAULT '0',
  `weapon_sdpistol` int DEFAULT '0',
  `weapon_deagle` int DEFAULT '0',
  `weapon_shotgun` int DEFAULT '0',
  `weapon_spas12` int DEFAULT '0',
  `weapon_sawnoff` int DEFAULT '0',
  `weapon_tec9` int DEFAULT '0',
  `weapon_uzi` int DEFAULT '0',
  `weapon_mp5` int DEFAULT '0',
  `weapon_ak47` int DEFAULT '0',
  `weapon_m4` int DEFAULT '0',
  `weapon_rifle` int DEFAULT '0',
  `weapon_sniper` int DEFAULT '0',
  `weapon_molotov` int DEFAULT '0',
  `armsdealer` tinyint(1) DEFAULT '0',
  `drugdealer` tinyint(1) DEFAULT '0',
  `arms_x` float DEFAULT '0',
  `arms_y` float DEFAULT '0',
  `arms_z` float DEFAULT '0',
  `arms_a` float DEFAULT '0',
  `drug_x` float DEFAULT '0',
  `drug_y` float DEFAULT '0',
  `drug_z` float DEFAULT '0',
  `drug_a` float DEFAULT '0',
  `armsworld` int DEFAULT '0',
  `drugworld` int DEFAULT '0',
  `drugweed` int DEFAULT '0',
  `drugcocaine` int DEFAULT '0',
  `drugmeth` int DEFAULT '0',
  `armsmaterials` int DEFAULT '0',
  `armsprice_1` int DEFAULT '0',
  `armsprice_2` int DEFAULT '0',
  `armsprice_3` int DEFAULT '0',
  `armsprice_4` int DEFAULT '0',
  `armsprice_5` int DEFAULT '0',
  `armsprice_6` int DEFAULT '0',
  `armsprice_7` int DEFAULT '0',
  `armsprice_8` int DEFAULT '0',
  `armsprice_9` int NOT NULL DEFAULT '0',
  `armsprice_10` int NOT NULL DEFAULT '0',
  `armsprice_11` int NOT NULL DEFAULT '0',
  `armsprice_12` tinyint NOT NULL DEFAULT '0',
  `weed_price` int DEFAULT '0',
  `cocaine_price` int DEFAULT '0',
  `meth_price` int DEFAULT '0',
  `matlevel` tinyint NOT NULL DEFAULT '0',
  `gunlevel` tinyint NOT NULL DEFAULT '0',
  `alliance` tinyint NOT NULL DEFAULT '-1',
  `war1` tinyint NOT NULL DEFAULT '0',
  `war2` tinyint NOT NULL DEFAULT '0',
  `war3` tinyint NOT NULL DEFAULT '0',
  `rank_9mm` tinyint NOT NULL DEFAULT '1',
  `rank_sdpistol` tinyint NOT NULL DEFAULT '1',
  `rank_deagle` tinyint NOT NULL DEFAULT '2',
  `rank_shotgun` tinyint NOT NULL DEFAULT '1',
  `rank_spas12` tinyint NOT NULL DEFAULT '4',
  `rank_sawnoff` tinyint NOT NULL DEFAULT '4',
  `rank_tec9` tinyint NOT NULL DEFAULT '1',
  `rank_uzi` tinyint NOT NULL DEFAULT '1',
  `rank_mp5` tinyint NOT NULL DEFAULT '2',
  `rank_ak47` tinyint NOT NULL DEFAULT '3',
  `rank_m4` tinyint NOT NULL DEFAULT '4',
  `rank_rifle` tinyint NOT NULL DEFAULT '2',
  `rank_sniper` tinyint NOT NULL DEFAULT '5',
  `rank_molotov` tinyint NOT NULL DEFAULT '5',
  `rank_vest` tinyint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.gangskins
CREATE TABLE IF NOT EXISTS `gangskins` (
  `id` tinyint DEFAULT NULL,
  `slot` tinyint DEFAULT NULL,
  `skinid` smallint DEFAULT NULL,
  UNIQUE KEY `id` (`id`,`slot`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.gangsold
CREATE TABLE IF NOT EXISTS `gangsold` (
  `id` tinyint DEFAULT NULL,
  `name` varchar(32) DEFAULT 'None',
  `motd` varchar(128) DEFAULT 'None',
  `leader` varchar(24) DEFAULT 'No-one',
  `color` int DEFAULT '-256',
  `strikes` tinyint(1) DEFAULT '0',
  `level` tinyint DEFAULT '1',
  `points` int DEFAULT '0',
  `turftokens` int DEFAULT '0',
  `stash_x` float DEFAULT '0',
  `stash_y` float DEFAULT '0',
  `stash_z` float DEFAULT '0',
  `stashinterior` tinyint DEFAULT '0',
  `stashworld` int DEFAULT '0',
  `cash` int DEFAULT '0',
  `materials` int DEFAULT '0',
  `weed` int DEFAULT '0',
  `cocaine` int DEFAULT '0',
  `meth` int DEFAULT '0',
  `painkillers` int DEFAULT '0',
  `pistolammo` int DEFAULT '0',
  `shotgunammo` int DEFAULT '0',
  `smgammo` int DEFAULT '0',
  `arammo` int DEFAULT '0',
  `rifleammo` int DEFAULT '0',
  `hpammo` int DEFAULT '0',
  `poisonammo` int DEFAULT '0',
  `fmjammo` int DEFAULT '0',
  `weapon_9mm` int DEFAULT '0',
  `weapon_sdpistol` int DEFAULT '0',
  `weapon_deagle` int DEFAULT '0',
  `weapon_shotgun` int DEFAULT '0',
  `weapon_spas12` int DEFAULT '0',
  `weapon_sawnoff` int DEFAULT '0',
  `weapon_tec9` int DEFAULT '0',
  `weapon_uzi` int DEFAULT '0',
  `weapon_mp5` int DEFAULT '0',
  `weapon_ak47` int DEFAULT '0',
  `weapon_m4` int DEFAULT '0',
  `weapon_rifle` int DEFAULT '0',
  `weapon_sniper` int DEFAULT '0',
  `weapon_molotov` int DEFAULT '0',
  `armsdealer` tinyint(1) DEFAULT '0',
  `drugdealer` tinyint(1) DEFAULT '0',
  `arms_x` float DEFAULT '0',
  `arms_y` float DEFAULT '0',
  `arms_z` float DEFAULT '0',
  `arms_a` float DEFAULT '0',
  `drug_x` float DEFAULT '0',
  `drug_y` float DEFAULT '0',
  `drug_z` float DEFAULT '0',
  `drug_a` float DEFAULT '0',
  `armsworld` int DEFAULT '0',
  `drugworld` int DEFAULT '0',
  `drugweed` int DEFAULT '0',
  `drugcocaine` int DEFAULT '0',
  `drugmeth` int DEFAULT '0',
  `armsmaterials` int DEFAULT '0',
  `armsprice_1` int DEFAULT '0',
  `armsprice_2` int DEFAULT '0',
  `armsprice_3` int DEFAULT '0',
  `armsprice_4` int DEFAULT '0',
  `armsprice_5` int DEFAULT '0',
  `armsprice_6` int DEFAULT '0',
  `armsprice_7` int DEFAULT '0',
  `armsprice_8` int DEFAULT '0',
  `armsprice_9` int NOT NULL DEFAULT '0',
  `armsprice_10` int NOT NULL DEFAULT '0',
  `armsprice_11` int NOT NULL DEFAULT '0',
  `armsprice_12` tinyint NOT NULL DEFAULT '0',
  `weed_price` int DEFAULT '0',
  `cocaine_price` int DEFAULT '0',
  `meth_price` int DEFAULT '0',
  `matlevel` tinyint NOT NULL DEFAULT '0',
  `gunlevel` tinyint NOT NULL DEFAULT '0',
  `alliance` tinyint NOT NULL DEFAULT '-1',
  `war1` tinyint NOT NULL DEFAULT '0',
  `war2` tinyint NOT NULL DEFAULT '0',
  `war3` tinyint NOT NULL DEFAULT '0',
  `rank_9mm` tinyint NOT NULL DEFAULT '1',
  `rank_sdpistol` tinyint NOT NULL DEFAULT '1',
  `rank_deagle` tinyint NOT NULL DEFAULT '2',
  `rank_shotgun` tinyint NOT NULL DEFAULT '1',
  `rank_spas12` tinyint NOT NULL DEFAULT '4',
  `rank_sawnoff` tinyint NOT NULL DEFAULT '4',
  `rank_tec9` tinyint NOT NULL DEFAULT '1',
  `rank_uzi` tinyint NOT NULL DEFAULT '1',
  `rank_mp5` tinyint NOT NULL DEFAULT '2',
  `rank_ak47` tinyint NOT NULL DEFAULT '3',
  `rank_m4` tinyint NOT NULL DEFAULT '4',
  `rank_rifle` tinyint NOT NULL DEFAULT '2',
  `rank_sniper` tinyint NOT NULL DEFAULT '5',
  `rank_molotov` tinyint NOT NULL DEFAULT '5',
  `rank_vest` tinyint NOT NULL DEFAULT '0',
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.garages
CREATE TABLE IF NOT EXISTS `garages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ownerid` int DEFAULT '0',
  `owner` varchar(24) DEFAULT NULL,
  `type` tinyint(1) DEFAULT '0',
  `price` int DEFAULT '0',
  `locked` tinyint(1) DEFAULT '0',
  `freeze` tinyint(1) NOT NULL DEFAULT '0',
  `timestamp` int DEFAULT '0',
  `pos_x` float DEFAULT '0',
  `pos_y` float DEFAULT '0',
  `pos_z` float DEFAULT '0',
  `pos_a` float DEFAULT '0',
  `exit_x` float DEFAULT '0',
  `exit_y` float DEFAULT '0',
  `exit_z` float DEFAULT '0',
  `exit_a` float DEFAULT '0',
  `world` int DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.houses
CREATE TABLE IF NOT EXISTS `houses` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ownerid` int DEFAULT '0',
  `owner` varchar(24) DEFAULT 'Nobody',
  `type` tinyint DEFAULT '0',
  `price` int DEFAULT '0',
  `rentprice` int DEFAULT '0',
  `level` tinyint DEFAULT '1',
  `locked` tinyint(1) DEFAULT '0',
  `timestamp` int DEFAULT '0',
  `pos_x` float DEFAULT '0',
  `pos_y` float DEFAULT '0',
  `pos_z` float DEFAULT '0',
  `pos_a` float DEFAULT '0',
  `int_x` float DEFAULT '0',
  `int_y` float DEFAULT '0',
  `int_z` float DEFAULT '0',
  `int_a` float DEFAULT '0',
  `interior` tinyint DEFAULT '0',
  `world` int DEFAULT '0',
  `outsideint` int DEFAULT '0',
  `outsidevw` int DEFAULT '0',
  `cash` int DEFAULT '0',
  `materials` int DEFAULT '0',
  `weed` int DEFAULT '0',
  `cocaine` int DEFAULT '0',
  `meth` int DEFAULT '0',
  `painkillers` int DEFAULT '0',
  `weapon_1` tinyint DEFAULT '0',
  `weapon_2` tinyint DEFAULT '0',
  `weapon_3` tinyint DEFAULT '0',
  `weapon_4` tinyint DEFAULT '0',
  `weapon_5` tinyint DEFAULT '0',
  `weapon_6` tinyint DEFAULT '0',
  `weapon_7` tinyint DEFAULT '0',
  `weapon_8` tinyint DEFAULT '0',
  `weapon_9` tinyint DEFAULT '0',
  `weapon_10` tinyint DEFAULT '0',
  `ammo_1` smallint DEFAULT '0',
  `ammo_2` smallint DEFAULT '0',
  `ammo_3` smallint DEFAULT '0',
  `ammo_4` smallint DEFAULT '0',
  `ammo_5` smallint DEFAULT '0',
  `ammo_6` tinyint DEFAULT '0',
  `ammo_7` tinyint DEFAULT '0',
  `ammo_8` tinyint DEFAULT '0',
  `ammo_9` tinyint DEFAULT '0',
  `ammo_10` tinyint DEFAULT '0',
  `pistolammo` smallint DEFAULT '0',
  `shotgunammo` smallint DEFAULT '0',
  `smgammo` smallint DEFAULT '0',
  `arammo` smallint DEFAULT '0',
  `rifleammo` smallint DEFAULT '0',
  `hpammo` smallint DEFAULT '0',
  `poisonammo` smallint DEFAULT '0',
  `fmjammo` smallint DEFAULT '0',
  `delivery` tinyint DEFAULT '1',
  `lights` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.kills
CREATE TABLE IF NOT EXISTS `kills` (
  `id` int NOT NULL AUTO_INCREMENT,
  `killer_uid` int DEFAULT NULL,
  `target_uid` int DEFAULT NULL,
  `killer` varchar(24) DEFAULT NULL,
  `target` varchar(24) DEFAULT NULL,
  `reason` varchar(24) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.landobjects
CREATE TABLE IF NOT EXISTS `landobjects` (
  `id` int NOT NULL AUTO_INCREMENT,
  `landid` int DEFAULT NULL,
  `modelid` smallint DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  `price` int DEFAULT NULL,
  `pos_x` float DEFAULT NULL,
  `pos_y` float DEFAULT NULL,
  `pos_z` float DEFAULT NULL,
  `rot_x` float DEFAULT NULL,
  `rot_y` float DEFAULT NULL,
  `rot_z` float DEFAULT NULL,
  `door_opened` tinyint(1) DEFAULT '0',
  `door_locked` tinyint(1) DEFAULT '0',
  `move_x` float DEFAULT '0',
  `move_y` float DEFAULT '0',
  `move_z` float DEFAULT '0',
  `move_rx` float DEFAULT '0',
  `move_ry` float DEFAULT '0',
  `move_rz` float DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.lands
CREATE TABLE IF NOT EXISTS `lands` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ownerid` int DEFAULT '0',
  `owner` varchar(24) DEFAULT 'Nobody',
  `price` int DEFAULT '0',
  `min_x` float DEFAULT '0',
  `min_y` float DEFAULT '0',
  `max_x` float DEFAULT '0',
  `max_y` float DEFAULT '0',
  `height` float DEFAULT '0',
  `level` tinyint DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.locations
CREATE TABLE IF NOT EXISTS `locations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL,
  `pos_x` float NOT NULL,
  `pos_y` float NOT NULL,
  `pos_z` float NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_admin
CREATE TABLE IF NOT EXISTS `log_admin` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_bans
CREATE TABLE IF NOT EXISTS `log_bans` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_cheat
CREATE TABLE IF NOT EXISTS `log_cheat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_contracts
CREATE TABLE IF NOT EXISTS `log_contracts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_cp
CREATE TABLE IF NOT EXISTS `log_cp` (
  `id` int NOT NULL AUTO_INCREMENT,
  `executer` text,
  `description` text,
  `date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_dicebet
CREATE TABLE IF NOT EXISTS `log_dicebet` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_faction
CREATE TABLE IF NOT EXISTS `log_faction` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_gang
CREATE TABLE IF NOT EXISTS `log_gang` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_give
CREATE TABLE IF NOT EXISTS `log_give` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_givecookie
CREATE TABLE IF NOT EXISTS `log_givecookie` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_givegun
CREATE TABLE IF NOT EXISTS `log_givegun` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_givemoney
CREATE TABLE IF NOT EXISTS `log_givemoney` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_makeadmin
CREATE TABLE IF NOT EXISTS `log_makeadmin` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_makehelper
CREATE TABLE IF NOT EXISTS `log_makehelper` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_namechanges
CREATE TABLE IF NOT EXISTS `log_namechanges` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_namehistory
CREATE TABLE IF NOT EXISTS `log_namehistory` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int DEFAULT NULL,
  `oldname` varchar(24) DEFAULT NULL,
  `newname` varchar(24) DEFAULT NULL,
  `changedby` varchar(24) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_property
CREATE TABLE IF NOT EXISTS `log_property` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_punishments
CREATE TABLE IF NOT EXISTS `log_punishments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_referrals
CREATE TABLE IF NOT EXISTS `log_referrals` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_setstat
CREATE TABLE IF NOT EXISTS `log_setstat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.log_vip
CREATE TABLE IF NOT EXISTS `log_vip` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.phonebook
CREATE TABLE IF NOT EXISTS `phonebook` (
  `name` varchar(24) DEFAULT NULL,
  `number` int DEFAULT NULL,
  UNIQUE KEY `number` (`number`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.points
CREATE TABLE IF NOT EXISTS `points` (
  `id` tinyint DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  `capturedby` varchar(24) DEFAULT 'No-one',
  `capturedgang` tinyint DEFAULT '-1',
  `type` tinyint DEFAULT '0',
  `profits` int DEFAULT '0',
  `time` tinyint DEFAULT '24',
  `point_x` float DEFAULT '0',
  `point_y` float DEFAULT '0',
  `point_z` float DEFAULT '0',
  `pointinterior` tinyint DEFAULT '0',
  `pointworld` int DEFAULT '0',
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.posts_acp
CREATE TABLE IF NOT EXISTS `posts_acp` (
  `title` varchar(64) NOT NULL,
  `date` date NOT NULL,
  `description` text NOT NULL,
  `postedby` varchar(24) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.shots
CREATE TABLE IF NOT EXISTS `shots` (
  `id` int NOT NULL AUTO_INCREMENT,
  `playerid` smallint DEFAULT NULL,
  `weaponid` tinyint DEFAULT NULL,
  `hittype` tinyint DEFAULT NULL,
  `hitid` int DEFAULT NULL,
  `hitplayer` varchar(24) DEFAULT NULL,
  `pos_x` float DEFAULT NULL,
  `pos_y` float DEFAULT NULL,
  `pos_z` float DEFAULT NULL,
  `timestamp` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.texts
CREATE TABLE IF NOT EXISTS `texts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sender_number` int DEFAULT NULL,
  `recipient_number` int DEFAULT NULL,
  `sender` varchar(24) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.turfs
CREATE TABLE IF NOT EXISTS `turfs` (
  `id` tinyint DEFAULT NULL,
  `name` varchar(32) DEFAULT NULL,
  `capturedby` varchar(24) DEFAULT 'No-one',
  `capturedgang` tinyint DEFAULT '-1',
  `type` tinyint DEFAULT '0',
  `time` tinyint DEFAULT '12',
  `min_x` float DEFAULT '0',
  `min_y` float DEFAULT '0',
  `max_x` float DEFAULT '0',
  `max_y` float DEFAULT '0',
  `height` float DEFAULT '0',
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.users
CREATE TABLE IF NOT EXISTS `users` (
  `passwordchanged` tinyint(1) NOT NULL DEFAULT '0',
  `uid` int NOT NULL AUTO_INCREMENT,
  `username` varchar(24) DEFAULT NULL,
  `password` varchar(129) DEFAULT NULL,
  `regdate` datetime DEFAULT NULL,
  `lastlogin` datetime DEFAULT NULL,
  `ip` varchar(16) DEFAULT NULL,
  `setup` tinyint(1) DEFAULT '1',
  `gender` tinyint(1) DEFAULT '1',
  `age` tinyint DEFAULT '18',
  `skin` smallint DEFAULT '299',
  `camera_x` float DEFAULT '0',
  `camera_y` float DEFAULT '0',
  `camera_z` float DEFAULT '0',
  `pos_x` float DEFAULT '0',
  `pos_y` float DEFAULT '0',
  `pos_z` float DEFAULT '0',
  `pos_a` float DEFAULT '0',
  `interior` tinyint DEFAULT '0',
  `world` int DEFAULT '0',
  `cash` int DEFAULT '5000',
  `bank` int DEFAULT '10000',
  `paycheck` int DEFAULT '0',
  `level` int DEFAULT '1',
  `exp` int DEFAULT '0',
  `minutes` tinyint DEFAULT '0',
  `hours` int DEFAULT '0',
  `adminlevel` int DEFAULT '0',
  `adminname` varchar(24) DEFAULT 'None',
  `helperlevel` tinyint DEFAULT '0',
  `health` float DEFAULT '100',
  `armor` float DEFAULT '0',
  `upgradepoints` int DEFAULT '0',
  `warnings` tinyint DEFAULT '0',
  `injured` tinyint(1) DEFAULT '0',
  `hospital` tinyint(1) DEFAULT '0',
  `spawnhealth` float DEFAULT '50',
  `spawnarmor` float DEFAULT '0',
  `jailtype` tinyint(1) DEFAULT '0',
  `jailtime` int DEFAULT '0',
  `newbiemuted` tinyint(1) DEFAULT '0',
  `helpmuted` tinyint(1) DEFAULT '0',
  `admuted` tinyint(1) DEFAULT '0',
  `livemuted` tinyint(1) DEFAULT '0',
  `globalmuted` tinyint(1) DEFAULT '0',
  `reportmuted` tinyint DEFAULT '0',
  `reportwarns` tinyint DEFAULT '0',
  `fightstyle` tinyint DEFAULT '4',
  `locked` tinyint(1) DEFAULT '0',
  `accent` varchar(16) DEFAULT 'None',
  `cookies` int DEFAULT '0',
  `phone` int DEFAULT '0',
  `job` int DEFAULT '-1',
  `secondjob` tinyint DEFAULT '-1',
  `crimes` int DEFAULT '0',
  `arrested` int DEFAULT '0',
  `wantedlevel` tinyint DEFAULT '0',
  `materials` int DEFAULT '0',
  `weed` int DEFAULT '0',
  `cocaine` int DEFAULT '0',
  `meth` int DEFAULT '0',
  `painkillers` int DEFAULT '0',
  `seeds` int DEFAULT '0',
  `ephedrine` int DEFAULT '0',
  `muriaticacid` int DEFAULT '0',
  `bakingsoda` int DEFAULT '0',
  `cigars` int DEFAULT '0',
  `walkietalkie` tinyint(1) DEFAULT '0',
  `channel` int DEFAULT '0',
  `rentinghouse` int DEFAULT '0',
  `spraycans` int DEFAULT '0',
  `boombox` tinyint(1) DEFAULT '0',
  `mp3player` tinyint(1) DEFAULT '0',
  `phonebook` tinyint(1) DEFAULT '0',
  `fishingrod` tinyint(1) DEFAULT '0',
  `fishingbait` int DEFAULT '0',
  `fishweight` int DEFAULT '0',
  `components` int DEFAULT '0',
  `courierskill` int DEFAULT '0',
  `fishingskill` int DEFAULT '0',
  `guardskill` int DEFAULT '0',
  `weaponskill` int DEFAULT '0',
  `mechanicskill` int DEFAULT '0',
  `lawyerskill` int DEFAULT '0',
  `detectiveskill` int DEFAULT '0',
  `smugglerskill` int DEFAULT '0',
  `toggletextdraws` tinyint(1) DEFAULT '0',
  `togglebug` tinyint(1) DEFAULT '0',
  `toggleooc` tinyint(1) DEFAULT '0',
  `togglephone` tinyint(1) DEFAULT '0',
  `toggleadmin` tinyint(1) DEFAULT '0',
  `togglehelper` tinyint(1) DEFAULT '0',
  `togglenewbie` tinyint(1) DEFAULT '0',
  `togglewt` tinyint(1) DEFAULT '0',
  `toggleradio` tinyint(1) DEFAULT '0',
  `togglevip` tinyint(1) DEFAULT '0',
  `togglemusic` tinyint(1) DEFAULT '0',
  `togglefaction` tinyint(1) DEFAULT '0',
  `togglegang` tinyint(1) DEFAULT '0',
  `togglenews` tinyint(1) DEFAULT '0',
  `toggleglobal` tinyint(1) DEFAULT '1',
  `togglecam` tinyint(1) DEFAULT '0',
  `carlicense` tinyint(1) DEFAULT '0',
  `vippackage` tinyint DEFAULT '0',
  `viptime` int DEFAULT '0',
  `vipcooldown` int DEFAULT '0',
  `weapon_0` tinyint DEFAULT '0',
  `weapon_1` tinyint DEFAULT '0',
  `weapon_2` tinyint DEFAULT '0',
  `weapon_3` tinyint DEFAULT '0',
  `weapon_4` tinyint DEFAULT '0',
  `weapon_5` tinyint DEFAULT '0',
  `weapon_6` tinyint DEFAULT '0',
  `weapon_7` tinyint DEFAULT '0',
  `weapon_8` tinyint DEFAULT '0',
  `weapon_9` tinyint DEFAULT '0',
  `weapon_10` tinyint DEFAULT '0',
  `weapon_11` tinyint DEFAULT '0',
  `weapon_12` tinyint DEFAULT '0',
  `ammo_0` smallint DEFAULT '0',
  `ammo_1` smallint DEFAULT '0',
  `ammo_2` smallint DEFAULT '0',
  `ammo_3` smallint DEFAULT '0',
  `ammo_4` smallint DEFAULT '0',
  `ammo_5` smallint DEFAULT '0',
  `ammo_6` smallint DEFAULT '0',
  `ammo_7` smallint DEFAULT '0',
  `ammo_8` smallint DEFAULT '0',
  `ammo_9` smallint DEFAULT '0',
  `ammo_10` smallint DEFAULT '0',
  `ammo_11` smallint DEFAULT '0',
  `ammo_12` smallint DEFAULT '0',
  `faction` tinyint DEFAULT '-1',
  `gang` tinyint DEFAULT '-1',
  `factionrank` tinyint DEFAULT '0',
  `gangrank` tinyint DEFAULT '0',
  `division` tinyint DEFAULT '-1',
  `contracted` int DEFAULT '0',
  `contractby` varchar(24) DEFAULT 'Nobody',
  `bombs` int DEFAULT '0',
  `completedhits` int DEFAULT '0',
  `failedhits` int DEFAULT '0',
  `reports` int DEFAULT '0',
  `helprequests` int DEFAULT '0',
  `speedometer` tinyint(1) DEFAULT '1',
  `factionmod` tinyint(1) DEFAULT '0',
  `gangmod` tinyint(1) DEFAULT '0',
  `banappealer` tinyint(1) DEFAULT '0',
  `helpermanager` tinyint(1) DEFAULT '0',
  `dynamicadmin` tinyint(1) DEFAULT '0',
  `adminpersonnel` tinyint(1) DEFAULT '0',
  `weedplanted` tinyint(1) DEFAULT '0',
  `weedtime` int DEFAULT '0',
  `weedgrams` int DEFAULT '0',
  `weed_x` float DEFAULT '0',
  `weed_y` float DEFAULT '0',
  `weed_z` float DEFAULT '0',
  `weed_a` float DEFAULT '0',
  `inventoryupgrade` int DEFAULT '0',
  `addictupgrade` int DEFAULT '0',
  `traderupgrade` int DEFAULT '0',
  `assetupgrade` int DEFAULT '0',
  `pistolammo` smallint DEFAULT '0',
  `shotgunammo` smallint DEFAULT '0',
  `smgammo` smallint DEFAULT '0',
  `arammo` smallint DEFAULT '0',
  `rifleammo` smallint DEFAULT '0',
  `hpammo` smallint DEFAULT '0',
  `poisonammo` smallint DEFAULT '0',
  `fmjammo` smallint DEFAULT '0',
  `ammotype` tinyint DEFAULT '0',
  `ammoweapon` tinyint DEFAULT '0',
  `dmwarnings` tinyint DEFAULT '0',
  `weaponrestricted` int DEFAULT '0',
  `referral_uid` int DEFAULT '0',
  `refercount` int DEFAULT '0',
  `watch` tinyint(1) DEFAULT '0',
  `gps` tinyint(1) DEFAULT '0',
  `prisonedby` varchar(24) DEFAULT 'No-one',
  `prisonreason` varchar(128) DEFAULT 'None',
  `togglehud` tinyint(1) DEFAULT '1',
  `clothes` smallint DEFAULT '-1',
  `showturfs` tinyint(1) DEFAULT '0',
  `showlands` tinyint(1) DEFAULT '0',
  `watchon` tinyint(1) DEFAULT '0',
  `gpson` tinyint(1) DEFAULT '0',
  `doublexp` int DEFAULT '0',
  `couriercooldown` int DEFAULT '0',
  `pizzacooldown` int DEFAULT '0',
  `detectivecooldown` int DEFAULT '0',
  `gascan` tinyint(1) DEFAULT NULL,
  `duty` int DEFAULT NULL,
  `bandana` tinyint DEFAULT NULL,
  `login_date` date DEFAULT NULL,
  `FormerAdmin` tinyint NOT NULL DEFAULT '0',
  `customtitle` varchar(128) NOT NULL,
  `customcolor` int NOT NULL DEFAULT '-256',
  `scanneron` tinyint(1) DEFAULT '0',
  `rimkits` int DEFAULT '0',
  `bodykits` int DEFAULT '0',
  `policescanner` tinyint(1) DEFAULT '0',
  `firstaid` int DEFAULT '0',
  `extraSongs` int NOT NULL DEFAULT '0',
  `top10` tinyint(1) NOT NULL DEFAULT '1',
  `totalfires` int DEFAULT '0',
  `totalpatients` int DEFAULT '0',
  `money_earned` bigint DEFAULT '0',
  `money_spent` bigint DEFAULT '0',
  `rope` int DEFAULT '0',
  `insurance` tinyint(1) DEFAULT '0',
  `adminhide` tinyint(1) DEFAULT '0',
  `passportphone` int DEFAULT '0',
  `passportskin` smallint DEFAULT '0',
  `passportlevel` int DEFAULT '0',
  `passportname` varchar(24) DEFAULT 'None',
  `passport` tinyint(1) DEFAULT '0',
  `globalmutetime` int DEFAULT '0',
  `reportmutetime` int DEFAULT '0',
  `newbiemutetime` int DEFAULT '0',
  `togglereports` tinyint(1) DEFAULT '0',
  `thiefcooldown` int DEFAULT '0',
  `crackcooldown` int DEFAULT '0',
  `laborupgrade` int DEFAULT '0',
  `scripter` tinyint(1) DEFAULT '0',
  `factionleader` tinyint(1) DEFAULT '0',
  `thiefskill` int DEFAULT '0',
  `togglewhisper` tinyint(1) DEFAULT '0',
  `landkeys` tinyint NOT NULL DEFAULT '-1',
  `rarecooldown` int DEFAULT '0',
  `diamonds` smallint DEFAULT '0',
  `bugged` tinyint(1) DEFAULT '0',
  `gameaffairs` tinyint(1) DEFAULT '0',
  `crew` tinyint DEFAULT '-1',
  `newbies` mediumint DEFAULT '0',
  `rollerskates` tinyint DEFAULT '0',
  `marriedto` int DEFAULT '-1',
  `humanresources` tinyint(1) DEFAULT '0',
  `complaintmod` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.vehicles
CREATE TABLE IF NOT EXISTS `vehicles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ownerid` int DEFAULT '0',
  `owner` varchar(24) DEFAULT 'Nobody',
  `modelid` smallint DEFAULT '0',
  `price` int DEFAULT '0',
  `tickets` int DEFAULT '0',
  `locked` tinyint(1) DEFAULT '0',
  `plate` varchar(32) DEFAULT 'None',
  `fuel` tinyint DEFAULT '100',
  `health` float DEFAULT '1000',
  `pos_x` float DEFAULT '0',
  `pos_y` float DEFAULT '0',
  `pos_z` float DEFAULT '0',
  `pos_a` float DEFAULT '0',
  `color1` smallint DEFAULT '0',
  `color2` smallint DEFAULT '0',
  `paintjob` tinyint DEFAULT '-1',
  `interior` tinyint DEFAULT '0',
  `world` int DEFAULT '0',
  `neon` smallint DEFAULT '0',
  `neonenabled` tinyint(1) DEFAULT '0',
  `trunk` tinyint(1) DEFAULT '0',
  `mod_1` smallint DEFAULT '0',
  `mod_2` smallint DEFAULT '0',
  `mod_3` smallint DEFAULT '0',
  `mod_4` smallint DEFAULT '0',
  `mod_5` smallint DEFAULT '0',
  `mod_6` smallint DEFAULT '0',
  `mod_7` smallint DEFAULT '0',
  `mod_8` smallint DEFAULT '0',
  `mod_9` smallint DEFAULT '0',
  `mod_10` smallint DEFAULT '0',
  `mod_11` smallint DEFAULT '0',
  `mod_12` smallint DEFAULT '0',
  `mod_13` smallint DEFAULT '0',
  `mod_14` smallint DEFAULT '0',
  `cash` int DEFAULT '0',
  `materials` int DEFAULT '0',
  `weed` int DEFAULT '0',
  `cocaine` int DEFAULT '0',
  `meth` int DEFAULT '0',
  `painkillers` int DEFAULT '0',
  `weapon_1` tinyint DEFAULT '0',
  `weapon_2` tinyint DEFAULT '0',
  `weapon_3` tinyint DEFAULT '0',
  `ammo_1` smallint DEFAULT '0',
  `ammo_2` smallint DEFAULT '0',
  `ammo_3` smallint DEFAULT '0',
  `gangid` tinyint DEFAULT '-1',
  `factiontype` tinyint DEFAULT '0',
  `vippackage` tinyint NOT NULL DEFAULT '0',
  `job` tinyint DEFAULT '-1',
  `respawndelay` int DEFAULT '0',
  `pistolammo` smallint DEFAULT '0',
  `shotgunammo` smallint DEFAULT '0',
  `smgammo` smallint DEFAULT '0',
  `arammo` smallint DEFAULT '0',
  `rifleammo` smallint DEFAULT '0',
  `hpammo` smallint DEFAULT '0',
  `poisonammo` smallint DEFAULT '0',
  `fmjammo` smallint DEFAULT '0',
  `alarm` tinyint NOT NULL DEFAULT '0',
  `weapon_4` tinyint NOT NULL DEFAULT '0',
  `weapon_5` tinyint NOT NULL DEFAULT '0',
  `siren` tinyint DEFAULT '0',
  `rank` tinyint DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

-- Dumping structure for table ultimate.weapons
CREATE TABLE IF NOT EXISTS `weapons` (
  `uid` int DEFAULT NULL,
  `slot` tinyint DEFAULT NULL,
  `weaponid` tinyint DEFAULT NULL,
  `ammo` smallint DEFAULT NULL,
  UNIQUE KEY `uid` (`uid`,`slot`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Data exporting was unselected.

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
