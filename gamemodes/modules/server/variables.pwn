new Text:welcomepm;
new Text:welcomepm1;
new Text:welcomepm2;
new Text:welcomepm3;
///welcomepm onplayerregister//
new Text:loginwb1;
//new Text:TDEditor_TD[8];
new Text:PublicTD[6];
new Text:newSmartPhone[20];
new Text:newSmartPhone_Menu[20];
new Text:newSmartPhone_Info[20];
new Text:newSmartPhone_Call[6];
new Text:houseLights;
new pmEnabled = 1;
new pdCheckpoint;
new IsPlayerSteppingInVehicle[MAX_PLAYERS] = -1;
new Text:Blind;
new pdActor;
new courtjail[MAX_PLAYERS];
// giftbox made
new mysteryegg;
//new Text3D:mysteryegg3DText;
//new GiftAllowed;

// ---------------------------------------

#if defined SERVER_INTRO
    new Text:introTextdraws[26];
#endif
new MySQL:connectionID;
new MySQL:radioConnectionID;
new MySQL:webConnectionID;
new MySQL:shopConnectionID;
new queryBuffer[1526];
new Text:WebsiteTD;
new Text:AnimationTD;
new Text:TimeTD;
new Text:LoginScreen[11];
new enabledOOC;
new enabledNewbie = 1;
new enabledGlobal = 0;
new enabledReports = 1;
new noBet = 0;
new pizzaVehicles[6];
new courierVehicles[7];
new sweeperVehicles[4];
new taxiVehicles[4];
new testVehicles[5];
new garbageVehicles[6];
new Text:Tutorial[4];
new Text:Damage[MAX_PLAYERS];
new DCC_Channel:msgChannelID, DCC_Channel:adminChannel, DCC_Channel:dispatchChannel;//, DCC_Channel:maskChannel;
//new RequestsClient:forumAPI;
new gHour, gWorldTime, gWeather = 13;
new gCharity; //gCharityHealth, gCharityArmor;
new gPlayerRecord, gRecordDate[24], gServerMOTD[128], gTax, gVault, gNewsVault, gAnticheatBans;
new adminMOTD[128], helperMOTD[128];
new MaxCapCount[2] = {  2 , 1 }; // index: 0 = turfs, 1 = points
new gacooldown;
new gConnections, gTotalRegistered, gTotalKills, gTotalDeaths, gTotalHours;
new gDoubleXP, gDisabledVPN = 1, antiNT = 0, gAntiAim = 1;
new gPlayingHoursReward;
new gLastAd;
new gLastDisease, gDisease = 1;
new gLastMusic;
new gGMX;
new gAnticheat = 1;
//new gPaycheck;
new gVIPHealth, gVIPArmor;
new gParachutes[2];
new gSeedsStock = 200, gCocaineStock = 100, gEphedrineStock = 50;
new Text3D:gSeedsStockText, Text3D:gCocaineText, Text3D:gEphedrineStockText;
new gPrisonCells[9], gPDDoors[12], /*gPDGates[2],*/ gFBIGates[2], gNewPDDoors[19], gSheriffCells[24], gArmyGate;
new gFires, gFireObjects[MAX_FIRES] = {INVALID_STREAMER_ID, ...}, Float:gFireHealth[MAX_FIRES];
new gScriptObject[MAX_OBJECTS char];
//new zone_paintball[2], area_paintball[2], 
new zone_fisherman;
//new pbNext;
new FarmerVehicles[19];
new Harvesting[MAX_PLAYERS];
new Trailer[MAX_PLAYERS];
new aimWarnings[MAX_PLAYERS];
new quizQuestion[72];
new quizAnswer[64];
new CreateQuiz = -1;
//New registration
new	PlayerText: CharTextdraw[MAX_PLAYERS][19];
//new twoFactorAuth[MAX_PLAYERS][17];
//new TempSecret[MAX_PLAYERS][17];
//new passwordCache[MAX_PLAYERS][129];
new fLastCache;
new factionCache[MAX_FACTIONS];

/*new gLastCache;
new gangCache[MAX_GANGS];*/

new hasInactives[MAX_PLAYERS char];
new xmState[MAX_PLAYERS]; // 0 not join, 1 joined, 2 ready
new xmasRedeem[MAX_PLAYERS];
//new Float:deathPos[MAX_PLAYERS][3];
//new BobTheBuilder[MAX_PLAYERS] = 0;
new WeaponSettings[MAX_PLAYERS][17][weaponSettings], WeaponTick[MAX_PLAYERS], EditingWeapon[MAX_PLAYERS];
new EventInfo[eventEnum];
new RobberyInfo[robberyEnum];
new MarkedPositions[MAX_PLAYERS][3][mEnum];
new PlayerInfo[MAX_PLAYERS+1][pEnum];
new FarmerInfo[MAX_PLAYERS+1][farmerInfo];
new ReportInfo[MAX_REPORTS][rEnum];
new HouseInfo[MAX_HOUSES][hEnum];
new GarageInfo[MAX_GARAGES][gEnum];
new BusinessInfo[MAX_BUSINESSES][bEnum];
new EntranceInfo[MAX_ENTRANCES][eEnum];
new ClothingInfo[MAX_PLAYERS][MAX_PLAYER_CLOTHING][cEnum];
new VehicleInfo[MAX_VEHICLES][vEnum];
new FactionInfo[MAX_FACTIONS][fEnum];
new FactionRanks[MAX_FACTIONS][MAX_FACTION_RANKS][32];
new FactionDivisions[MAX_FACTIONS][MAX_FACTION_DIVISIONS][32];
new GangCrews[MAX_GANGS][MAX_GANG_CREWS][32];
//new dummyPlayer[pEnum];
new droppedWeapons[1000][wepEnum];
new serverCrypto[coinEnum];
new playerCorpses[MAX_PLAYERS][corpseEnum];
new factionWeapons[MAX_PLAYERS+1][13];
new BitcoinMachines[MAX_PLAYERS][btc_Mine];
new LocationInfo[MAX_LOCATIONS][locEnum];
/*new DivisionInfo[MAX_FACTION_DIVISIONS][crEnum];
new CrewInfo[MAX_FACTION_DIVISIONS][crEnum];*/
new Lockpicker[MAX_PLAYERS][LockEnum];
new VehicleGuns[MAX_VEHICLES][VehicleGunRack];
new AtmInfo[MAX_ATMS][aEnum];
new LockerInfo[MAX_LOCKERS][lkEnum];
new LandInfo[MAX_LANDS][lEnum];
new GangInfo[MAX_GANGS][gaEnum];
new GangRanks[MAX_GANGS][7][32];
new PointInfo[MAX_POINTS][ptEnum];
new TurfInfo[MAX_TURFS][tEnum];
new factionVehicle[MAX_VEHICLES char];
new adminVehicle[MAX_VEHICLES char];
new helperVehicle[MAX_VEHICLES];
new vehicleFuel[MAX_VEHICLES] = {100, ...};
new vehicleSiren[MAX_VEHICLES] = {INVALID_STREAMER_ID, ...};
new vehicleStream[MAX_VEHICLES][128];
new vehicleColors[MAX_VEHICLES][2];
new bool:chattingWith[MAX_PLAYERS][MAX_PLAYERS char];
new Text3D:vehicleCallsign[MAX_VEHICLES] = {Text3D:INVALID_3DTEXT_ID, ...};
new PayCheckCode[MAX_PLAYERS];
new RadarType[MAX_PLAYERS] = 0;
new CarRadars[MAX_PLAYERS];

new PlayerText:_crTextTarget[MAX_PLAYERS];
new PlayerText:_crTextSpeed[MAX_PLAYERS];
new PlayerText:_crTickets[MAX_PLAYERS];
//deploy sys > Pedro
new 	
	gPreviewDeploy[MAX_PLAYERS] = {-1, ...},
	gPreviewDeployID[MAX_PLAYERS];

new const deployObjects[] = {
	1238, 2899, 979, 18728, 1237, 19834, 1282, 1425, 981, 3091, 1434, 1422, 1423
};
/*
new const starterMaleSkins[] = {
	2,15,20,25,30,36,44,57,78,100,128,179

};
new const starterFemaleSkins[] = {
	9,41,53,55,56,148,191,225,233
};*/

new	DeployedItems[MAX_DEPLOYED_ITEMS][e_Deploys];
//-------------------------------------------------
#if defined XMAS
new treeObjects[54];

new xmasLocked;
new xmasDm_PlayerCount;
new xmasDm_started;
#endif
