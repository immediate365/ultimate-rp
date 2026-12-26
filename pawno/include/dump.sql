-- phpMyAdmin SQL Dump
-- version 3.3.9.2
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: May 02, 2011 at 12:25 PM
-- Server version: 5.0.92
-- PHP Version: 5.2.6

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `fwright_xvrdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `adminLog`
--

CREATE TABLE IF NOT EXISTS `adminLog` (
  `entryID` int(11) NOT NULL auto_increment,
  `value` varchar(255) NOT NULL,
  `entryTime` timestamp NOT NULL default CURRENT_TIMESTAMP,
  `tickcount` int(12) NOT NULL default '0',
  PRIMARY KEY  (`entryID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `adminLog`
--


-- --------------------------------------------------------

--
-- Table structure for table `assets`
--

CREATE TABLE IF NOT EXISTS `assets` (
  `assetID` int(6) NOT NULL auto_increment,
  `assetName` varchar(255) NOT NULL default '(null)',
  `assetValue` varchar(255) NOT NULL default '(null)',
  PRIMARY KEY  (`assetID`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `assets`
--



-- --------------------------------------------------------

--
-- Table structure for table `bans`
--

CREATE TABLE IF NOT EXISTS `bans` (
  `banID` int(12) NOT NULL auto_increment,
  `playerNameBanned` varchar(24) NOT NULL,
  `playerBanReason` varchar(512) NOT NULL,
  `playerBanDate` timestamp NOT NULL default CURRENT_TIMESTAMP,
  `IPBanned` varchar(32) NOT NULL,
  `playerBannedBy` varchar(24) NOT NULL default 'System',
  PRIMARY KEY  (`banID`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 ROW_FORMAT=DYNAMIC AUTO_INCREMENT=2 ;

--
-- Dumping data for table `bans`
--


-- --------------------------------------------------------

--
-- Table structure for table `businesses`
--

CREATE TABLE IF NOT EXISTS `businesses` (
  `businessID` int(6) NOT NULL auto_increment,
  `businessName` varchar(32) NOT NULL default '(null)',
  `businessOwner` varchar(24) NOT NULL default 'Nobody',
  `businessType` int(6) NOT NULL default '0',
  `businessExteriorX` varchar(255) NOT NULL default '0',
  `businessExteriorY` varchar(255) NOT NULL default '0',
  `businessExteriorZ` varchar(255) NOT NULL default '0',
  `businessInteriorX` varchar(255) NOT NULL default '0',
  `businessInteriorY` varchar(255) NOT NULL default '0',
  `businessInteriorZ` varchar(255) NOT NULL default '0',
  `businessInterior` int(6) NOT NULL default '0',
  `businessLock` int(6) NOT NULL default '1',
  `businessPrice` int(12) NOT NULL default '0',
  `businessVault` int(12) NOT NULL default '0',
  `businessMiscX` varchar(255) NOT NULL default '0.0',
  `businessMiscY` varchar(255) NOT NULL default '0.0',
  `businessMiscZ` varchar(255) NOT NULL default '0.0',
  PRIMARY KEY  (`businessID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `businesses`
--


-- --------------------------------------------------------

--
-- Table structure for table `chatLogs`
--

CREATE TABLE IF NOT EXISTS `chatLogs` (
  `entryID` int(12) NOT NULL auto_increment,
  `value` varchar(255) NOT NULL,
  `playerinternalid` int(12) NOT NULL default '0',
  PRIMARY KEY  (`entryID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `chatLogs`
--


-- --------------------------------------------------------

--
-- Table structure for table `controlPanelLogins`
--

CREATE TABLE IF NOT EXISTS `controlPanelLogins` (
  `loginID` int(6) NOT NULL auto_increment,
  `loginName` varchar(24) NOT NULL,
  `loginPassword` varchar(129) NOT NULL,
  `loginTimestamp` timestamp NOT NULL default CURRENT_TIMESTAMP,
  `loginIP` varchar(32) NOT NULL,
  `attemptStatus` int(2) NOT NULL default '1',
  `unixTimestamp` int(64) NOT NULL default '0',
  PRIMARY KEY  (`loginID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `controlPanelLogins`
--


-- --------------------------------------------------------

--
-- Table structure for table `groups`
--

CREATE TABLE IF NOT EXISTS `groups` (
  `groupID` int(12) NOT NULL auto_increment,
  `groupRankName1` varchar(32) NOT NULL default '(null)',
  `groupRankName2` varchar(32) NOT NULL default '(null)',
  `groupRankName3` varchar(32) NOT NULL default '(null)',
  `groupRankName4` varchar(32) NOT NULL default '(null)',
  `groupRankName5` varchar(32) NOT NULL default '(null)',
  `groupRankName6` varchar(32) NOT NULL default '(null)',
  `groupName` varchar(255) NOT NULL default 'None',
  `groupHQExteriorPosX` varchar(255) NOT NULL default '0',
  `groupHQExteriorPosY` varchar(255) NOT NULL default '0',
  `groupHQExteriorPosZ` varchar(255) NOT NULL default '0',
  `groupHQInteriorPosX` varchar(255) NOT NULL default '0',
  `groupHQInteriorPosY` varchar(255) NOT NULL default '0',
  `groupHQInteriorPosZ` varchar(255) NOT NULL default '0',
  `groupHQInteriorID` int(4) NOT NULL default '0',
  `groupHQLockStatus` int(2) NOT NULL default '1',
  `groupMOTD` varchar(128) NOT NULL default '(null)',
  `groupSafePosX` varchar(255) NOT NULL default '0',
  `groupSafePosY` varchar(255) NOT NULL default '0',
  `groupSafePosZ` varchar(255) NOT NULL default '0',
  `groupType` int(12) NOT NULL default '0',
  `groupSafeMoney` int(6) NOT NULL default '1',
  `groupSafeMats` int(6) NOT NULL default '1',
  PRIMARY KEY  (`groupID`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=12 ;

--
-- Dumping data for table `groups`
--



-- --------------------------------------------------------

--
-- Table structure for table `houses`
--

CREATE TABLE IF NOT EXISTS `houses` (
  `houseID` int(12) NOT NULL auto_increment,
  `houseExteriorPosX` varchar(255) NOT NULL default '0',
  `houseExteriorPosY` varchar(255) NOT NULL default '0',
  `houseExteriorPosZ` varchar(255) NOT NULL default '0',
  `houseInteriorPosX` varchar(255) NOT NULL default '0',
  `houseInteriorPosY` varchar(255) NOT NULL default '0',
  `houseInteriorPosZ` varchar(255) NOT NULL default '0',
  `houseInteriorID` int(4) NOT NULL default '0',
  `houseExteriorID` int(4) NOT NULL default '0',
  `houseOwner` varchar(24) NOT NULL default 'Nobody',
  `housePrice` int(12) NOT NULL default '0',
  `houseLocked` int(2) NOT NULL default '1',
  `houseMoney` int(12) NOT NULL default '0',
  `houseWeapon1` int(12) NOT NULL default '0',
  `houseWeapon2` int(12) NOT NULL default '0',
  `houseWeapon3` int(12) NOT NULL default '0',
  `houseMaterials` int(12) NOT NULL default '0',
  `houseWardrobe1` int(12) NOT NULL default '0',
  `houseWardrobe2` int(12) NOT NULL default '0',
  `houseWardrobe3` int(12) NOT NULL default '0',
  `houseWardrobe4` int(12) NOT NULL default '0',
  `houseWardrobe5` int(12) NOT NULL default '0',
  `houseWeapon4` int(12) NOT NULL default '0',
  `houseWeapon5` int(12) NOT NULL default '0',
  PRIMARY KEY  (`houseID`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `houses`
--



-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE IF NOT EXISTS `jobs` (
  `jobID` int(12) NOT NULL auto_increment,
  `jobType` int(12) NOT NULL default '0',
  `jobPositionX` varchar(255) NOT NULL,
  `jobPositionY` varchar(255) NOT NULL,
  `jobPositionZ` varchar(255) NOT NULL,
  `jobName` varchar(255) NOT NULL,
  PRIMARY KEY  (`jobID`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`jobID`, `jobType`, `jobPositionX`, `jobPositionY`, `jobPositionZ`, `jobName`) VALUES
(1, 1, '1366.959960', '-1291.690551', '13.546875', 'Arms Dealer'),
(2, 2, '606.585144', '-1438.753540', '14.052495', 'Detective'),
(3, 3, '2329.9673', '-2315.4370', '13.5469', 'Mechanic'),
(4, 4, '376.1711', '-2071.6523', '7.8359', 'Fisherman');

-- --------------------------------------------------------

--
-- Table structure for table `phoneContacts`
--

CREATE TABLE IF NOT EXISTS `phoneContacts` (
  `contactID` int(32) NOT NULL auto_increment,
  `contactAdded` int(32) NOT NULL,
  `contactAddee` int(32) NOT NULL,
  `contactName` varchar(24) NOT NULL,
  PRIMARY KEY  (`contactID`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=10 ;

--
-- Dumping data for table `phoneContacts`
--



-- --------------------------------------------------------

--
-- Table structure for table `phoneLogs`
--

CREATE TABLE IF NOT EXISTS `phoneLogs` (
  `logID` int(32) NOT NULL auto_increment,
  `phoneNumber` int(32) NOT NULL,
  `phoneName` varchar(24) NOT NULL,
  `phoneAction` varchar(768) NOT NULL,
  PRIMARY KEY  (`logID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `phoneLogs`
--


-- --------------------------------------------------------

--
-- Table structure for table `playerAccounts`
--

CREATE TABLE IF NOT EXISTS `playerAccounts` (
  `playerID` int(12) NOT NULL auto_increment,
  `playerName` varchar(24) NOT NULL,
  `playerPassword` varchar(129) NOT NULL,
  `playerEmail` varchar(255) NOT NULL,
  `playerMoney` int(16) NOT NULL default '10000',
  `playerBanned` int(12) NOT NULL default '0',
  `playerPublicProfile` int(2) NOT NULL,
  `playerAdminLevel` int(6) NOT NULL default '0',
  `playerRegistrationDate` timestamp NOT NULL default CURRENT_TIMESTAMP,
  `playerSkin` int(3) NOT NULL default '299',
  `playerPosX` varchar(255) NOT NULL default '738.9963',
  `playerPosY` varchar(255) NOT NULL default '-1417.2211',
  `playerPosZ` varchar(255) NOT NULL default '13.5234',
  `playerBankMoney` int(16) NOT NULL default '20000',
  `playerHealth` varchar(255) NOT NULL default '100',
  `playerArmour` int(255) NOT NULL default '0',
  `playerAccent` varchar(40) NOT NULL default 'American',
  `playerSeconds` int(5) NOT NULL default '0',
  `playerInterior` int(6) NOT NULL default '0',
  `playerVirtualWorld` int(6) NOT NULL default '0',
  `playerJob` int(3) NOT NULL default '0',
  `playerWeapon0` int(6) NOT NULL default '0',
  `playerWeapon1` int(6) NOT NULL default '0',
  `playerWeapon2` int(6) NOT NULL default '0',
  `playerWeapon3` int(6) NOT NULL default '0',
  `playerWeapon4` int(6) NOT NULL default '0',
  `playerWeapon5` int(6) NOT NULL default '0',
  `playerWeapon6` int(6) NOT NULL default '0',
  `playerWeapon7` int(6) NOT NULL default '0',
  `playerWeapon8` int(6) NOT NULL default '0',
  `playerWeapon9` int(6) NOT NULL default '0',
  `playerWeapon10` int(6) NOT NULL default '0',
  `playerWeapon11` int(6) NOT NULL default '0',
  `playerWeapon12` int(6) NOT NULL default '0',
  `playerJobSkill1` int(6) NOT NULL default '0',
  `playerJobSkill2` int(6) NOT NULL default '0',
  `playerMaterials` int(12) NOT NULL default '0',
  `playerGroup` int(6) NOT NULL default '0',
  `playerGroupRank` int(6) NOT NULL default '0',
  `playerHours` int(12) NOT NULL default '0',
  `playerWarning1` varchar(32) NOT NULL default '(null)',
  `playerWarning2` varchar(32) NOT NULL default '(null)',
  `playerWarning3` varchar(32) NOT NULL default '(null)',
  `playerHospitalized` int(3) NOT NULL default '0',
  `playerAdminName` varchar(24) NOT NULL default '(null)',
  `playerFirstLogin` int(2) NOT NULL default '1',
  `playerGender` int(2) NOT NULL default '0',
  `playerPrisonID` int(2) NOT NULL default '0',
  `playerPrisonTime` int(6) NOT NULL default '0',
  `playerPhoneNumber` int(12) NOT NULL default '-1',
  `playerPhoneBook` int(2) NOT NULL default '0',
  `playerIP` varchar(32) NOT NULL default '0.0.0.0',
  `playerHelperLevel` int(6) NOT NULL default '0',
  `playerDropCarTimeout` int(12) NOT NULL default '0',
  `playerRope` int(6) NOT NULL default '0',
  `playerAdminDuty` int(2) NOT NULL default '0',
  `playerCrimes` int(12) NOT NULL default '0',
  `playerArrests` int(12) NOT NULL default '0',
  `playerWarrants` int(12) NOT NULL default '0',
  `playerPasswordToken` int(16) NOT NULL default '0',
  `playerCarModel` int(6) NOT NULL default '0',
  `playerCarMod0` int(6) NOT NULL default '0',
  `playerCarMod1` int(6) NOT NULL default '0',
  `playerCarMod2` int(6) NOT NULL default '0',
  `playerCarMod3` int(6) NOT NULL default '0',
  `playerCarMod4` int(6) NOT NULL default '0',
  `playerCarMod5` int(6) NOT NULL default '0',
  `playerCarMod6` int(6) NOT NULL default '0',
  `playerCarMod7` int(6) NOT NULL default '0',
  `playerCarMod8` int(6) NOT NULL default '0',
  `playerCarMod9` int(6) NOT NULL default '0',
  `playerCarMod10` int(6) NOT NULL default '0',
  `playerCarMod11` int(6) NOT NULL default '0',
  `playerCarMod12` int(6) NOT NULL default '0',
  `playerCarPosX` varchar(255) NOT NULL default '0.0',
  `playerCarPosY` varchar(255) NOT NULL default '0.0',
  `playerCarPosZ` varchar(255) NOT NULL default '0.0',
  `playerCarPosZAngle` varchar(255) NOT NULL default '0.0',
  `playerCarColour1` int(6) NOT NULL default '-1',
  `playerCarColour2` int(6) NOT NULL default '-1',
  `playerAge` int(6) NOT NULL,
  `playerCarPaintJob` int(6) NOT NULL default '-1',
  `playerCarLock` int(6) NOT NULL default '0',
  `playerStatus` int(6) NOT NULL default '0',
  `playerBiography` longtext NOT NULL,
  `playerFightStyle` int(6) NOT NULL default '0',
  `playerVIP` int(6) NOT NULL default '0',
  `playerExpireVIP` int(64) NOT NULL default '0',
  `playerCarWeapon1` int(12) NOT NULL default '0',
  `playerCarWeapon2` int(12) NOT NULL default '0',
  `playerCarWeapon3` int(12) NOT NULL default '0',
  `playerCarWeapon4` int(12) NOT NULL default '0',
  `playerCarWeapon5` int(12) NOT NULL default '0',
  `playerCarTrunk1` int(12) NOT NULL default '0',
  `playerCarTrunk2` int(12) NOT NULL default '0',
  `playerPhoneCredit` int(12) NOT NULL default '0',
  `playerWalkieTalkie` int(12) NOT NULL default '-1',
  `playerAdminTitle` varchar(255) NOT NULL default '(null)',
  `playerCarLicensePlate` varchar(32) NOT NULL default '3VF4 TW0',
  PRIMARY KEY  (`playerID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 ROW_FORMAT=DYNAMIC AUTO_INCREMENT=1 ;

--
-- Dumping data for table `playerAccounts`
--


-- --------------------------------------------------------

--
-- Table structure for table `playerAdvertisements`
--

CREATE TABLE IF NOT EXISTS `playerAdvertisements` (
  `adID` int(12) NOT NULL auto_increment,
  `playerID` int(12) NOT NULL default '0',
  `advertisementText` varchar(255) NOT NULL,
  `advertisementTimestamp` timestamp NOT NULL default CURRENT_TIMESTAMP,
  `Time2` int(64) NOT NULL,
  PRIMARY KEY  (`adID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `playerAdvertisements`
--


-- --------------------------------------------------------

--
-- Table structure for table `playerConnections`
--

CREATE TABLE IF NOT EXISTS `playerConnections` (
  `conID` int(12) NOT NULL auto_increment,
  `conName` varchar(24) NOT NULL default '(null)',
  `conIP` varchar(32) NOT NULL default '0.0.0.0',
  `conTS` timestamp NOT NULL default CURRENT_TIMESTAMP,
  PRIMARY KEY  (`conID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `playerConnections`
--


-- --------------------------------------------------------

--
-- Table structure for table `vehicles`
--

CREATE TABLE IF NOT EXISTS `vehicles` (
  `vehicleID` int(11) NOT NULL auto_increment,
  `vehicleModelID` int(11) NOT NULL default '0',
  `vehiclePosX` varchar(255) NOT NULL default '0',
  `vehiclePosY` varchar(255) NOT NULL default '0',
  `vehiclePosZ` varchar(255) NOT NULL default '0',
  `vehiclePosRotation` varchar(255) NOT NULL default '0',
  `vehicleGroup` int(12) NOT NULL default '0',
  `vehicleCol1` int(4) NOT NULL default '-1',
  `vehicleCol2` int(4) NOT NULL default '-1',
  PRIMARY KEY  (`vehicleID`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=228 ;

--
-- Dumping data for table `vehicles`
--


