 	// 	Paintball
	//	Deagle Float:minx, Float:miny, Float:maxx, Float:maxy)

/*	zone_paintball[0] = GangZoneCreateEx(1287.0806, 2055.0513, 1487.7770, 2275.3984);
 	area_paintball[0]	= CreateDynamicRectangle(1287.0806, 2055.0513, 1487.7770, 2275.3984);
	// 	Sniper
 	zone_paintball[1] = GangZoneCreateEx(-2591.2288, -1814.2455, -2178.9082, -1394.5500);
	area_paintball[1] = CreateDynamicRectangle(-2591.2288, -1814.2455, -2178.9082, -1394.5500);
*/
	// Fisherman Zone

    zone_fisherman = GangZoneCreateEx(461.5355, -2886.3293, 902.3220, -2176.9253);
    /*LoadDonorObjects();
	for(new playerid = 0; playerid < MAX_PLAYERS; playerid++)
	{
		if(!IsPlayerConnected(playerid)) continue;
		BobTheBuilder[playerid] = 1;
	}*/

	// LOGIN SCREEN NEW


 /*// Materials pickup 1
	CreateDynamic3DTextLabel("Materials pickup 1\nCost: $150\n/smugglemats to begin.", COLOR_YELLOW, 1421.6913, -1318.4719, 13.5547, 10.0);
	CreateDynamicPickup(1318, 1, 1421.6913, -1318.4719, 13.5547);

	// Materials pickup 2
	CreateDynamic3DTextLabel("Materials pickup 2\nCost: $150\n/smugglemats to begin.", COLOR_YELLOW, 2393.4885, -2008.5726, 13.3467, 10.0);
	CreateDynamicPickup(1318, 1, 2393.4885, -2008.5726, 13.3467);*/

 	// Materials pickup 1
	CreateDynamic3DTextLabel("Materials pickup 1\nCost: $150\n/getmats to begin.", COLOR_YELLOW, 1421.6913, -1318.4719, 13.5547, 20.0);
	CreateDynamicPickup(1242, 1, 1421.6913, -1318.4719, 13.5547);

	// Materials pickup 25
	CreateDynamic3DTextLabel("Materials pickup 2\nCost: $150\n/getmats to begin.", COLOR_YELLOW, 2393.4885, -2008.5726, 13.3467, 20.0);
	CreateDynamicPickup(1242, 1, 2393.4885, -2008.5726, 13.3467);

	// boat run
	CreateDynamic3DTextLabel("Marina Materiasl Depot\nCost: $150\n/getmats to begin.", COLOR_YELLOW, 714.5344, -1565.1694, 1.76807, 40.0);
	CreateDynamicPickup(1318, 1, 714.5344, -1565.1694, 1.7680);

	// plane run
	CreateDynamic3DTextLabel("LSI Materials Depot\nCost: $150\n/getmats to begin.", COLOR_YELLOW, 2112.3240,-2432.8130,13.5469, 40.0);
	CreateDynamicPickup(1318, 1, 2112.3240, -2432.8130, 13.5469);


	CreateDynamic3DTextLabel("[Repair Point]\n{FFD200}Cost: $100\n{33CCFF}/mrepair{FFD200} to fix your vehicle.", COLOR_GREEN, 2044.39, -1852.64, 13.53, 5.0);

	pdActor = CreateActor(306, -1572.2156, 2050.6260, 601.9232, 21.6950);
	ApplyActorAnimation(pdActor, "MISC", "SEAT_talk_01", 4.1, 1, 0, 0, 0, 0);
	SetActorVirtualWorld(pdActor, GetStaticEntranceWorld("Police Department"));

	CreateDynamic3DTextLabel("Front Desk", -1, -1573.8062,2052.6907,601.9232, 5.0);
	pdCheckpoint = CreateDynamicCP(-1573.8062,2052.6907,601.9232, 1.5, GetStaticEntranceWorld("Police Department"), -1, -1, 5.0);

	gArmyGate = CreateDynamicObject(2933, 1577.6567, 713.5912, 11.6840, 0.0000, 0.0000, -90.0000);

	// Hospital exit
	CreateDynamic3DTextLabel("(( /exit ))", COLOR_GREY2, -45.3173, 157.9171, 999.0613, 20.0);

	CreateDynamic3DTextLabel("[Insurance]\nCounty General\nCost: $2000\n/buyinsurance to spawn here.", COLOR_DOCTOR, -28.2710, 151.3092, 999.0621, 10.0, .worldid = HOSPITAL_COUNTY);
	CreateDynamicPickup(1240, 1, -28.2710, 151.3092, 999.0621, .worldid = HOSPITAL_COUNTY);

	CreateDynamic3DTextLabel("[Insurance]\nAll Saints Hospital\nCost: $2000\n/buyinsurance to spawn here.", COLOR_DOCTOR, -28.2710, 151.3092, 999.0621, 10.0, .worldid = HOSPITAL_ALLSAINTS);
	CreateDynamicPickup(1240, 1, -28.2710, 151.3092, 999.0621, .worldid = HOSPITAL_ALLSAINTS);

	CreateDynamic3DTextLabel("[Insurance]\nDillimore Hospital\nCost: $2000\n/buyinsurance to spawn here.", COLOR_DOCTOR, -28.2710, 151.3092, 999.0621, 10.0, .worldid = HOSPITAL_DILLIMORE);
	CreateDynamicPickup(1240, 1, -28.2710, 151.3092, 999.0621, .worldid = HOSPITAL_DILLIMORE);

	CreateDynamic3DTextLabel("Couier job is no longer operating here.", COLOR_YELLOW, -63.4372, -1121.4932, 1.1103, 10.0);
	CreateDynamicPickup(1239, 1, -63.4372, -1121.4932, 1.1103);
	
	CreateDynamic3DTextLabel("[Fishing point]\n/sellfish to sell your fish.", COLOR_YELLOW, 2286.4951,-2445.4578, 1, 10.0);
	CreateDynamicPickup(1239, 1, 2286.4951,-2445.4578, 1);
	
	CreateDynamic3DTextLabel("[Trailer Point]\n/loadtruck to attach a trailer.", COLOR_YELLOW, -491.1068, -527.7388, 25.0856, 10.0);
	CreateDynamicPickup(1239, 1, -491.1068,-527.7388,25.0856);

	CreateDynamic3DTextLabel("[Airdrops]\n/airdrop to load airdrops.", COLOR_YELLOW, 1921.7537, -2263.6831, 13.5469, 10.0);
	CreateDynamicPickup(1239, 1, 1921.7537,-2263.6831,13.5469);

	CreateDynamic3DTextLabel("[Garbage Pickup]\n/garbage\nto begin delivery.", COLOR_YELLOW, 1622.7959,-1825.0040,13.5293, 10.0);
	CreateDynamicPickup(1239, 1, 1622.7959,-1825.0040,13.5293);

	CreateDynamic3DTextLabel("[Mechanic components]\n/buycomps to purchase.", COLOR_YELLOW, 2330.0369, -2315.4553, 13.5469, 10.0);
	CreateDynamicPickup(1239, 1, 2330.0369, -2315.4553, 13.5469);

	CreateDynamic3DTextLabel("[Drivers test]\nCost: $500\n/taketest to begin.", COLOR_YELLOW, -2033.2953, -117.4508, 1035.1719, 10.0);
	CreateDynamicPickup(1239, 1, -2033.2953, -117.4508, 1035.1719);

	CreateDynamic3DTextLabel("[Grotti dealership]\n{FFD200}/buyvehicle{FFFFFF} to view catalog.", COLOR_YELLOW, 542.0433, -1293.5909, 17.2422, 10.0);
	CreateDynamicPickup(1274, 1, 542.0433, -1293.5909, 17.2422);


	CreateDynamic3DTextLabel("[Boat Sellpoint]\n{FFD200}/sellmyboat{FFFFFF} to sell your boat.", COLOR_YELLOW, 239.1365,-1910.6487,0.6797, 10.0);
	CreateDynamicPickup(1274, 1, 239.1365,-1910.6487,0.6797);

	CreateDynamic3DTextLabel("[Vehicle Upgrade]\n{33CCFF}/upgradevehicle{FFFFFF} for upgrades.", COLOR_YELLOW, 528.7552,-1285.1317,17.2422, 10.0);
	CreateDynamicPickup(1274, 1, 528.7552,-1285.1317,17.2422);

	CreateDynamic3DTextLabel("[Boat dealership]\n/buyvehicle to view catalog.", COLOR_YELLOW, 222.1424,-1892.4954,1.2642, 10.0);
	CreateDynamicPickup(1274, 1, 222.1424,-1892.4954,1.2642);

	CreateDynamic3DTextLabel("[Aircraft dealership]\n/buyvehicle to view catalog.", COLOR_YELLOW, 1892.6315, -2328.6721, 13.5469, 10.0);
	CreateDynamicPickup(1274, 1, 1892.6315, -2328.6721, 13.5469);

	CreateDynamic3DTextLabel("[Paintball arena]\n/paintball to begin!", COLOR_YELLOW, 752.4182,-244.4575,1199.6615, 10.0);
	CreateDynamicPickup(1254, 1, 752.4182,-244.4575,1199.6615);

	CreateDynamic3DTextLabel("[Name changes]\nCost: $750/level\n/changename to request one.", COLOR_YELLOW, 1515.6221,-1794.5569,853.5380, 10.0);
	CreateDynamicPickup(1239, 1, 1515.6221,-1794.5569,853.5380);

	CreateDynamic3DTextLabel("[Gender change]\nCost: $35,000\n/changegender to change your gender.", COLOR_YELLOW, 1515.6691,-1802.3534,853.5380, 10.0);
	CreateDynamicPickup(1239, 1, 1515.6691,-1802.3534,853.5380);

	CreateDynamic3DTextLabel("[Age change]\nCost: $12,500/level\n/changeage to change your age.", COLOR_YELLOW, 1514.3511,-1808.7684,853.5380, 10.0);
	CreateDynamicPickup(1239, 1, 1514.3511,-1808.7684,853.5380);

	CreateDynamic3DTextLabel("[Government Information]\n/taxhelp for more.", COLOR_YELLOW, 1514.3040,-1788.5645,853.5380, 10.0);
	CreateDynamicPickup(1239, 1, 1514.3040,-1788.5645,853.5380);
	//638.70, -108.69, -78.91);
	
	CreateDynamic3DTextLabel("[Weapon License]\nCost: $7,500 | 1 month\n/weaponlicense to buy one.", COLOR_YELLOW, 1464.1808,-1790.3422,2349.6851, 10.0);
    CreateDynamicPickup(1239, 1, 1464.1808,-1790.3422,2349.6851);

	CreateDynamic3DTextLabel("[Drug smuggling]\nCost: $500\n/smuggledrugs to begin smuggling.", COLOR_YELLOW, 52.0937, -292.2513, 1.7001, 10.0);
	CreateDynamicPickup(1279, 1, 52.0937, -292.2513, 1.7001);

	CreateDynamic3DTextLabel("[Meth cookoff]\nRequires ephedrine\n/cookmeth to begin cooking.", COLOR_YELLOW, 1.2179, 2.8095, 999.4284, 10.0, .interiorid = 2, .worldid = 10);
	CreateDynamicPickup(1577, 1, 1.2179, 2.8095, 999.4284, .interiorid = 2, .worldid = 10);

	//CreateDynamic3DTextLabel("Banking commands\n/bankhelp for more help.", COLOR_YELLOW, 1667.4260, -972.6691, 683.6873, 10.0);
	//CreateDynamicPickup(1239, 1, 1667.4260, -972.6691, 683.6873);

    CreateDynamic3DTextLabel("[Bank]\n{FFD200}Banking help.\n/bankhelp for a list of commands.", COLOR_AQUA, 1667.4180, -972.4201, 683.6855, 10.0);
	//gPaycheck =
	CreateDynamicPickup(1274, 1, 1667.4180, -972.4201, 683.6855);

	gEphedrineStockText = CreateDynamic3DTextLabel("[Raw ephedrine]{FFD200}\nStock: 100\n/buydrug ephedrine [amount]", COLOR_AQUA, 323.7289, 1117.4187, 1083.8828, 10.0);
	CreateDynamicPickup(1577, 1, 323.7289, 1117.1797, 1083.8828);

	gSeedsStockText = CreateDynamic3DTextLabel("[Marijuana seeds]{FFD200}\nStock: 100\n/buydrug seeds [amount]", COLOR_GREEN, 321.8347, 1117.1797, 1083.8828, 10.0);
	CreateDynamicPickup(1578, 1, 321.8347, 1117.1797, 1083.8828);

	gCocaineText = CreateDynamic3DTextLabel("[Cocaine]{FFD200}\nStock: 100\n/buydrug cocaine [amount]", COLOR_WHITE, 2342.7766, -1187.0839, 1027.9766, 10.0);
    CreateDynamicPickup(1575, 1, 2342.7766, -1187.0839, 1027.9766);

	gVIPHealth = CreateDynamicPickup(1240, 1, 1825.3673, -1309.5450, 1131.7552, .worldid = 7, .interiorid = 3);
	gVIPArmor = CreateDynamicPickup(1242, 1, 1826.3057, -1306.8455, 1131.7552, .worldid = 7, .interiorid = 3);

	CreateDynamic3DTextLabel("[Clothing]\n{33CCFF}/clothes{FFFFFF} to change your skin.", COLOR_YELLOW, 1826.3379, -1308.8324, 1131.7552, 15.0);

    gParachutes[0] = CreateDynamicPickup(371, 1, 1544.6744,-1353.1564, 329.48); // Star tower
	gParachutes[1] = CreateDynamicPickup(371, 1, 315.9415, 1010.6052, 1953.0031); // Andromada interior

    
	CreateDynamicPickup(18635, 1, 1289.0077, -1280.3518, -23.5863+3000.0);
	CreateDynamic3DTextLabel("[Crafting]\n{33CCFF}/craftpickaxe{FFFFFF}\nor\n\n{33CCFF}/pickaxe ($250)\n{FFFFFF}to grab a pickaxe.", COLOR_YELLOW, 1289.0077,-1280.3518,-23.5863+3000.0, 25.0);

		
	CreateDynamic3DTextLabel("[Chop Shop]\n{33CCFF}/chopcar{FFFFFF}\nto chop a vehicle for materials.", COLOR_YELLOW, 2240.82, 2233.33, 10.79, 10.0, .worldid = 0);
    CreateDynamicPickup(1313, 1, 2240.82, 2233.33, 10.79, .worldid = 0);


	//CreateDynamic3DTextLabel("Rent car\nPress Y to rent a vehicle", COLOR_WHITE, 896.3558, -1115.9691, 24.2234, 5.0, 0, 0, .worldid = 0);

	// Other TXTdraws
	//CreateDynamic3DTextLabel("Court Room", COLOR_YELLOW, 1448.7922, -1800.9678, 3235.6521, 3.0);
	CreateDynamic3DTextLabel("[Court]\nDistrict Court Room", COLOR_YELLOW, -501.3289, 349.6656, 2003.5195, 3.0);
	
	CreateDynamic3DTextLabel("[State Impound]\n{33CCFF}/unimpound\n{FFFFFF}To retrieve your vehicle from the state impound.", COLOR_YELLOW, -2033.0809, -116.1665, 1035.1719, 10.0);
	//CreateDynamic3DTextLabel("/impound\nTo state impound vehicle", COLOR_YELLOW, 1151.3224, -1203.5023, 19.4656, 10.0);
	//CreateDynamic3DTextLabel("/impound\nTo state impound vehicle", COLOR_YELLOW, 1597.78, -1559.47, 14.18, 10.0);
	for(new i = 0; i < sizeof(arrestPoints); i ++)
	{
		CreateDynamic3DTextLabel("[Arrest Point]\n{33CCFF}/arrest{FFFFFF} to arrest a suspect.", COLOR_YELLOW, arrestPoints[i][0], arrestPoints[i][1], arrestPoints[i][2], 7.0);
		CreateDynamicPickup(1247, 1, arrestPoints[i][0], arrestPoints[i][1], arrestPoints[i][2]);
	}
      // Cartel
	CreateDynamic3DTextLabel("[Gang Mission Point]\n{33CCFF}Cartel", COLOR_YELLOW, 305.9173, -1384.7197, 14.1271, 10.0, .worldid = 0);
	CreateDynamicPickup(1313, 1, 305.9173, -1384.7197, 14.1271, .worldid = 0);

	// Syndicate
	CreateDynamic3DTextLabel("[Gang Mission Point]\n{33CCFF}Syndicate", COLOR_YELLOW, 2353.5740, -1186.1897,28.0723, 10.0, .worldid = 0);
	CreateDynamicPickup(1313, 1, 2353.5740, -1186.1897,28.0723, .worldid = 0);

	// Street gang
	CreateDynamic3DTextLabel("[Gang Mission Point]\n{33CCFF}Street", COLOR_YELLOW, 2179.0051, -1660.8855, 14.9376, 10.0, .worldid = 0);
	CreateDynamicPickup(1313, 1, 2179.0051, -1660.8855, 14.9376, .worldid = 0);

	// Mafia gang
	CreateDynamic3DTextLabel("[Gang Mission Point]\n{33CCFF}Mafia", COLOR_YELLOW, 2187.7129, -2308.3679, 14.7647, 10.0, .worldid = 0);
	CreateDynamicPickup(1313, 1, 2187.7129, -2308.3679, 14.7647, .worldid = 0);

	// MC Club
	CreateDynamic3DTextLabel("[Gang Mission Point]\n{33CCFF}Motorcycle Club", COLOR_YELLOW, 1519.5267, 2246.2351, 10.8203, 10.0, .worldid = 0);
	CreateDynamicPickup(1313, 1, 1519.5267, 2246.2351, 10.8203, .worldid = 0);

	// Racing Crew
	CreateDynamic3DTextLabel("[Gang Mission Point]\n{33CCFF}Racing crew", COLOR_YELLOW, -1969.1144, 296.2750, 35.1719, 10.0, .worldid = 0);
	CreateDynamicPickup(1313, 1, -1969.1144, 296.2750, 35.1719, .worldid = 0);

	// Delivery Gang Mission
	CreateDynamic3DTextLabel("[Gang Mission Point]\n{FF0000}DELIVERY LOCATION", COLOR_YELLOW, 1596.5135, -1564.3433, 13.5922, 10.0, .worldid = 0);
	CreateDynamicPickup(1313, 1, 1596.5135, -1564.3433, 13.5922, .worldid = 0);

    // Boat and plane fuel stations
    CreateDynamicPickup(1318, 1, 1439.7886, -2445.6777, 13.8547);
    CreateDynamic3DTextLabel("/refuel\nto refuel your aircraft.", COLOR_YELLOW, 1439.7886, -2445.6777, 13.8547, 50.0);
    CreateDynamic3DTextLabel("/refuel\nto refuel your boat.", COLOR_YELLOW, 133.461380, -1815.096557, 3.389328, 15.0);
    CreateDynamic3DTextLabel("/refuel\nto refuel your boat.", COLOR_YELLOW, 138.547210, -1815.308593, 3.389328, 15.0);
    CreateDynamic3DTextLabel("/refuel\nto refuel your boat.", COLOR_YELLOW, 144.042800, -1815.534912, 3.389328, 15.0);

	//modshop
	CreateDynamicPickup(1239, 2, 1041.2220, -1028.3320, 32.1016);
	CreateDynamic3DTextLabel("{ffff00}[Mod Shop]\n{afafaf}/enter to mod your vehicle.", COLOR_GREY, 1041.2220, -1028.3320, 32.1016, 10.0);

	// Hospital garage doors
	CreateDynamicObject(10149, 1150.004394, -1345.316284, 14.201147, 0.000000, 0.000000, 270.000000);
    CreateDynamicObject(10149, 2007.520874, -1408.116088, 16.992187, 0.000000, 0.000000, 0.000000);
    CreateDynamic3DTextLabel("[Emergency]\n{33CCFF}/deliverpatient {FFFFFF}to drop off a patient", COLOR_DOCTOR, 1147.3577, -1345.3729, 13.6328, 10.0);
    CreateDynamicPickup(1240, 1, 1147.3577, -1345.3729, 13.6328);
    CreateDynamic3DTextLabel("[Emergency]\n{33CCFF}/deliverpatient {FFFFFF}to drop off a patient", COLOR_DOCTOR, 2007.6256, -1410.2455, 16.9922, 10.0);
    CreateDynamicPickup(1240, 1, 2007.6256, -1410.2455, 16.9922);

    CreateDynamicPickup(1240, 1, 1161.1458,-1364.4767,26.6485); // allsaints roof
    CreateDynamic3DTextLabel("[Emergency]\n{33CCFF}/deliverpatient {FFFFFF}to drop off a patient", COLOR_DOCTOR, 1161.1458,-1364.4767,26.6485, 10.0);
	CreateDynamicPickup(1240, 1, 2070.4307,-1422.8580,48.3315); // county roof
	CreateDynamic3DTextLabel("[Emergency]\n{33CCFF}/deliverpatient {FFFFFF}to drop off a patient", COLOR_DOCTOR, 2070.4307,-1422.8580,48.331, 10.0);
	CreateDynamicPickup(1240, 1, 1510.7773,-2151.7322,13.7483); // fmd hq
	CreateDynamic3DTextLabel("[Emergency]\n{33CCFF}/deliverpatient {FFFFFF}to drop off a patient", COLOR_DOCTOR, 1510.7773,-2151.7322,13.7483, 10.0);
	CreateDynamicPickup(1240, 1, 1480.4819,-2166.9712,35.2578); // hq roof
	CreateDynamic3DTextLabel("[Emergency]\n{33CCFF}/deliverpatient {FFFFFF}to drop off a patient", COLOR_DOCTOR, 1480.4819,-2166.9712,35.2578, 10.0);
	CreateDynamicPickup(1240, 1, 1539.1060,-2167.2058,35.2578); // hq roof 2
	CreateDynamic3DTextLabel("[Emergency]\n{33CCFF}/deliverpatient {FFFFFF}to drop off a patient", COLOR_DOCTOR, 1539.1060,-2167.2058,35.2578, 10.0);

	CreateDynamicPickup(1240, 1, 657.05, -499.37, 16.34); // county deliver
	CreateDynamic3DTextLabel("[Emergency]\n{33CCFF}/deliverpatient {FFFFFF}to drop off a patient", COLOR_DOCTOR, 657.05, -499.37, 16.34, 10.0);

	for(new i = 0; i < sizeof(staticEntrances); i ++)
	{
	    format(string, sizeof(string), "[%s entrance]\n{33CCFF}/enter{FFFFFF} to go inside.\n", staticEntrances[i][eName]);

	    CreateDynamicPickup(1239, 1, staticEntrances[i][ePosX], staticEntrances[i][ePosY], staticEntrances[i][ePosZ]);
	    CreateDynamic3DTextLabel(string, COLOR_GREY1, staticEntrances[i][ePosX], staticEntrances[i][ePosY], staticEntrances[i][ePosZ], 10.0);

	    if(staticEntrances[i][eMapIcon])
	    {
	        CreateDynamicMapIcon(staticEntrances[i][ePosX], staticEntrances[i][ePosY], staticEntrances[i][ePosZ], staticEntrances[i][eMapIcon], 0);
		}
	}

	for(new i = 0; i < sizeof(jobLocations); i ++)
	{
	    format(string, sizeof(string), "[%s job]\n{33CCFF}/join{FFFFFF} to become one.", jobLocations[i][jobName]);

	    CreateDynamicPickup(1314, 1, jobLocations[i][jobX], jobLocations[i][jobY], jobLocations[i][jobZ]);
	    CreateDynamic3DTextLabel(string, COLOR_YELLOW, jobLocations[i][jobX], jobLocations[i][jobY], jobLocations[i][jobZ], 10.0);
	    CreateDynamicMapIcon(jobLocations[i][jobX], jobLocations[i][jobY], jobLocations[i][jobZ], 56, 0, .style = MAPICON_GLOBAL);
	}

	for(new i = 0; i < sizeof(atmMachines); i ++)
	{
	    CreateDynamicObject(19324, atmMachines[i][atmX], atmMachines[i][atmY], atmMachines[i][atmZ], 0.0, 0.0, atmMachines[i][atmA]);
	    CreateDynamic3DTextLabel("[ATM machine]\n{FFD200}/atm{FFFFFF} to operate.", COLOR_AQUA, atmMachines[i][atmX], atmMachines[i][atmY], atmMachines[i][atmZ] + 0.4, 10.0);
	}

	for(new i = 0; i < sizeof(minerPositions); i ++)
	{
	    CreateDynamic3DTextLabel("/mine\nto begin mining.", COLOR_YELLOW, minerPositions[i][0], minerPositions[i][1], minerPositions[i][2]+3000.0, 25.0);
	}