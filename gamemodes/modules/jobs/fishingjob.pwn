new bool:carFishing[MAX_VEHICLES];
new carNet[MAX_VEHICLES];
enum netData {
	netVehicle,
	Float:netX,
	Float:netY,
	Float:netZ,
	Float:netRX,
	Float:netRY,
	Float:netRZ
}
new const netCoords[][netData] = {
	{452, 0.100000, -5.499997, 0.699999, 88.000000, 0.000000, 0.000000},
	{453, 0.199999, -5.699996, 0.299999, 90.000000, 0.000000, 0.000000},
	{473, 0.200000, -2.899999, 0.399999, 89.000000, 0.000000, 0.000000}
};


enum {
    FISH_AREA_EVERYWHERE = 0,
    FISH_AREA_PIER,
    FISH_AREA_EAST_BEACH,
    FISH_AREA_ON_BOAT,
}
 

enum fishInfo {
	fishName[24],
	fishSellPrice,
	fishArea,
	Float:fishWeight,
	fishChance
}

new const fishData[][fishInfo] = {
	{"Mackerel", 10, FISH_AREA_EVERYWHERE, 1.6, 2},
	{"Trout", 20, FISH_AREA_EVERYWHERE, 4.4, 3},
	{"Carp", 40, FISH_AREA_EVERYWHERE, 6.3, 4},
	{"Snapper", 70, FISH_AREA_EVERYWHERE, 8.6, 6},
	{"Haddock", 90, FISH_AREA_EVERYWHERE, 9.2, 7},
	{"Largemouth Bass", 55, FISH_AREA_EVERYWHERE, 5.5, 4},
	{"Pacific Cod", 250, FISH_AREA_EVERYWHERE, 12.0, 10},
	{"Great Barracuda", 140, FISH_AREA_EVERYWHERE, 24.0, 8},
	{"Pink Salmon", 30, FISH_AREA_EVERYWHERE, 3.7, 2},
	{"Sardine", 5, FISH_AREA_EVERYWHERE, 0.130, 2},
	{"Clownfish", 25, FISH_AREA_EVERYWHERE, 0.250, 2},
	{"Atlantic Cod", 420, FISH_AREA_ON_BOAT, 53.0, 15},
	{"Sailfish", 250, FISH_AREA_ON_BOAT, 55.0, 10},
	{"Sawfish", 500, FISH_AREA_ON_BOAT, 330.0, 20},
	{"Swordfish", 725, FISH_AREA_ON_BOAT, 650.0, 50},
	{"Bigeye Tuna", 600, FISH_AREA_ON_BOAT, 120.0, 40},
	{"Cutthroat Trout", 80, FISH_AREA_EAST_BEACH, 10.0, 6},
	{"Mackerel Tuna", 75, FISH_AREA_EAST_BEACH, 7.7, 5},
	{"Wahoo", 160, FISH_AREA_EAST_BEACH, 18.0, 7},
	{"Triggerfish", 65, FISH_AREA_EAST_BEACH, 5.9, 4},
	{"Skipjack Tuna", 180, FISH_AREA_PIER, 19.0, 25},
	{"Dolphinfish", 190, FISH_AREA_PIER, 22.0, 12},
 	{"Silver Hake", 15, FISH_AREA_PIER, 1.3, 2},
 	{"Greater Fork-beard", 35, FISH_AREA_PIER, 1.9, 3},
	{"Sockeye Salmon", 50, FISH_AREA_PIER, 4.2, 3}
};
enum fishingAreas {
	Float:fishingX,
	Float:fishingY,
	Float:fishingZ,
	Float:fishingA,
	fishingAreaTag
}
new const fishingCoords[][fishingAreas] = {
	{166.9831, -1944.4927, 3.7734, 302.5489, FISH_AREA_PIER},
	{166.3525, -1959.7261, 3.7696, 236.1218, FISH_AREA_PIER},
	{154.4576, -1966.8004, 3.7734, 183.4812, FISH_AREA_PIER},
	{142.5842, -1959.6857, 3.7734, 127.0807, FISH_AREA_PIER},
	{141.2303, -1945.9650, 3.7734, 58.7733, FISH_AREA_PIER},
	{148.0170, -1925.8844, 3.7734, 88.7483, FISH_AREA_PIER},
	{148.2742, -1909.5829, 3.7734, 90.0016, FISH_AREA_PIER},
	{147.8591, -1889.6343, 3.7734, 88.7483, FISH_AREA_PIER},
	{148.0871, -1866.4098, 3.7734, 89.6883, FISH_AREA_PIER},
	{148.1526, -1845.3607, 3.7734, 89.0616, FISH_AREA_PIER},
	{148.7350, -1821.9083, 3.7507, 89.6883, FISH_AREA_PIER},
	{401.6316, -2088.7981, 7.8359, 177.6556, FISH_AREA_PIER},
	{395.7450, -2088.7983, 7.8359, 180.1623, FISH_AREA_PIER},
	{389.7832, -2088.7983, 7.8359, 180.1623, FISH_AREA_PIER},
	{383.7625, -2088.7983, 7.8359, 180.1623, FISH_AREA_PIER},
	{377.9658, -2088.7983, 7.8359, 180.1623, FISH_AREA_PIER},
	{371.8878, -2088.7983, 7.8359, 180.1623, FISH_AREA_PIER},
	{366.0553, -2088.7983, 7.8359, 180.1623, FISH_AREA_PIER},
	{360.1226, -2088.7983, 7.8359, 180.1623, FISH_AREA_PIER},
	{354.3379, -2088.7983, 7.8359, 180.1623, FISH_AREA_PIER},
	{2942.4155, -2051.4285, 3.5480, 271.2152, FISH_AREA_EAST_BEACH},
	{715.4738, -1625.0398, 2.4297, 358.1137, FISH_AREA_EVERYWHERE},
	{716.4086, -1628.7551, 2.4297, 269.4630, FISH_AREA_EVERYWHERE},
	{716.2524, -1634.5615, 2.4297, 269.4630, FISH_AREA_EVERYWHERE},
	{715.4271, -1640.5941, 2.4297, 179.2222, FISH_AREA_EVERYWHERE},
	{715.5179, -1690.7722, 2.4297, 359.0772, FISH_AREA_EVERYWHERE},
	{716.2921, -1694.6079, 2.4297, 271.3431, FISH_AREA_EVERYWHERE},
	{716.3137, -1701.1263, 2.4297, 268.5232, FISH_AREA_EVERYWHERE},
	{715.3999, -1706.2449, 2.4297, 179.8490, FISH_AREA_EVERYWHERE}
};

stock returnBoatCapacity(modelid, bool:carConversion = false) {
	if (carConversion)
	    modelid = GetVehicleModel(modelid);

	switch (modelid) {
	    case 452: return 15;
	    case 453: return 20;
	    case 472: return 10;
	    case 473: return 5;
	}
	return 0;
}
returnFishCount(playerid) {
	new	
		idxCount;

	for (new index = 0; index != 10; index ++) {
		if (PlayerInfo[playerid][pFish][index])
			idxCount++;
	}
	return idxCount;
}
IsPlayerAtFishingPlace(playerid)
{
	for (new index = 0; index != sizeof(fishingCoords); index ++) {
		if (IsPlayerInRangeOfPoint(playerid, 5.0, fishingCoords[index][fishingX], fishingCoords[index][fishingY], fishingCoords[index][fishingZ]))
			return 1;
	}
	return 0;
}


CMD:gofish(playerid, params[])
{
	return callcmd::fish(playerid, params);
}
CMD:fjournal(playerid, params[])
{
	if(!PlayerHasJob(playerid, JOB_FISHERMAN))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you're not a Fisherman.");
	}
	new
        string[2000],
		headerStr[128] = "{ffff00}Name\tWeight\tValue | Rarity | Location\n";

	for (new i = 0; i != sizeof(fishData); i ++) {
		switch (fishData[i][fishArea]) {
		    case FISH_AREA_PIER:
	    		format(string, sizeof(string), "%s{ffffff}%s\t{afafaf}%.3f kg\t{afafaf}$%d | 1 in %d | Marina Beach\n", string, fishData[i][fishName], fishData[i][fishWeight], fishData[i][fishSellPrice], fishData[i][fishChance]);
            case FISH_AREA_EAST_BEACH:
	    		format(string, sizeof(string), "%s{ffffff}%s\t{afafaf}%.3f kg\t{afafaf}$%d | 1 in %d | East Beach\n", string, fishData[i][fishName], fishData[i][fishWeight], fishData[i][fishSellPrice], fishData[i][fishChance]);
			case FISH_AREA_EVERYWHERE:
			    format(string, sizeof(string), "%s{ffffff}%s\t{afafaf}%.3f kg\t{afafaf}$%d | 1 in %d | Everywhere\n", string, fishData[i][fishName], fishData[i][fishWeight], fishData[i][fishSellPrice], fishData[i][fishChance]);
			default:
			    format(string, sizeof(string), "%s{ffffff}%s\t{afafaf}%.3f kg\t{afafaf}$%d | 1 in %d | On Boat\n", string, fishData[i][fishName], fishData[i][fishWeight], fishData[i][fishSellPrice], fishData[i][fishChance]);
		}
	}
	format(string, sizeof(string), "%s\%s", headerStr, string);
	Dialog_Show(playerid, dudewtf, DIALOG_STYLE_TABLIST_HEADERS, "Fisher Journal", string, "<<>>", "");
	return 1;
}
CMD:fish(playerid, params[])
{
	new vehicleid = GetPlayerVehicleID(playerid);
	if (PlayerInfo[playerid][pFishTime] != -1) {
		KillTimer(PlayerInfo[playerid][pFishTime]);
	    PlayerInfo[playerid][pFishTime] = -1;
	    SendClientMessage(playerid, COLOR_WHITE, "You have stopped fishing (no fish caught).");
	    TogglePlayerControllable(playerid, true);
	    if (PlayerInfo[playerid][pFishArea] != FISH_AREA_ON_BOAT)
	    	RemovePlayerAttachedObject(playerid, 9);
	    	
		if (!vehicleid)
			ClearAnimations(playerid);
		
		if (PlayerInfo[playerid][pFishBoat] != INVALID_VEHICLE_ID) {
			if (IsValidDynamicObject(carNet[PlayerInfo[playerid][pFishBoat]]))
			    DestroyDynamicObject(carNet[PlayerInfo[playerid][pFishBoat]]);
				
			carFishing[PlayerInfo[playerid][pFishBoat]] = false;
		}
		PlayerInfo[playerid][pFishBoat] = INVALID_VEHICLE_ID;
	    return 1;
	}
	if(!PlayerHasJob(playerid, JOB_FISHERMAN))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you're not a Fisherman.");
	}
	if(!PlayerInfo[playerid][pFishingRod])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You don't have a fishing rod. You need a fishing rod to fish!");
	}
	if(PlayerInfo[playerid][pFishTime] != -1)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are fishing already. Wait for your line to be reeled in first.");
	}
	if(returnFishCount(playerid) >= 10)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You have too much fish and can't fish any longer.");
	}
	if(IsABoat(vehicleid))
	{
	    if (!returnBoatCapacity(vehicleid, true))
	        return SendClientMessage(playerid, COLOR_GREY, "Your boat isn't compatible.");
	        
		if (GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
		    return SendClientMessage(playerid, COLOR_GREY, "Only the driver can start fishing.");
		    
        if(!IsVehicleOwner(playerid, vehicleid) && VehicleInfo[vehicleid][vJob] != JOB_FISHERMAN)
	    	return SendClientMessage(playerid, COLOR_GREY, "You can't use a boat which you don't own.");

		PlayerInfo[playerid][pFishArea] = FISH_AREA_ON_BOAT;
		PlayerInfo[playerid][pFishTime] = gettime() + 120;
		PlayerInfo[playerid][pFishBoat] = vehicleid;
		carFishing[PlayerInfo[playerid][pFishBoat]]= true;
		SetVehicleParams(vehicleid, VEHICLE_ENGINE, false);
		SendClientMessage(playerid, COLOR_WHITE, "Fishing from this boat will take up to 2 minutes!");
		SendClientMessage(playerid, COLOR_GREY, "You can walk around the boat while fishing.");
		SendClientMessage(playerid, COLOR_GREY, "To stop early, type '/fish' again (no fish will be caught).");
		
		for (new i = 0; i != sizeof(netCoords); i ++) if (netCoords[i][netVehicle] == GetVehicleModel(vehicleid)) {
		    carNet[PlayerInfo[playerid][pFishBoat]] = CreateDynamicObject(2945, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0);
			AttachDynamicObjectToVehicle(carNet[PlayerInfo[playerid][pFishBoat]], vehicleid, netCoords[i][netX], netCoords[i][netY], netCoords[i][netZ], netCoords[i][netRX], netCoords[i][netRY], netCoords[i][netRZ]);
			break;
		}
		return 1;
	}
	if(!IsPlayerAtFishingPlace(playerid) || GetPlayerState(playerid) != PLAYER_STATE_ONFOOT)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You must be onfoot and at a fishing spot in order to use this command.");
	}

	for (new index = 0; index != sizeof(fishingCoords); index ++) {
		if (!IsPlayerInRangeOfPoint(playerid, 5.0, fishingCoords[index][fishingX], fishingCoords[index][fishingY], fishingCoords[index][fishingZ]))
			continue;

		ApplyAnimation(playerid, "SAMP", "FishingIdle", 4.1, 0, 0, 0, 1, 0, 1);

		SetPlayerAttachedObject(playerid, 9, 18632, 6, 0.112999, 0.024000, 0.000000, -172.999954, 28.499994, 0.000000);
		SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s reels the line of their fishing rod into the water.", GetPlayerRPName(playerid, 1));
		PlayerInfo[playerid][pFishTime] = SetTimerEx("CatchFish", (10 + random(30)) * 1000, false, "ii", playerid, fishingCoords[index][fishingAreaTag]);
		//PlayerInfo[playerid][pFishArea] = fishingCoords[index][fishingAreaTag];
		//TogglePlayerControllable(playerid, false);
		SetCameraBehindPlayer(playerid);
	    SetPlayerFacingAngle(playerid, fishingCoords[index][fishingA]);
		//SendClientMessage(playerid, COLOR_GREY, "You have been frozen until you stop fishing.");
		SendClientMessage(playerid, COLOR_GREY, "To stop early, type '/fish' again (no fish will be caught).");
		if(PlayerInfo[playerid][pFishingBait] > 0)
		{
			PlayerInfo[playerid][pFishingBait]--;
			PlayerInfo[playerid][pUsedBait] = 1;

			mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `users` SET fishingbait = fishingbait - 1 WHERE uid = %i", PlayerInfo[playerid][pID]);
			mysql_tquery(connectionID, queryBuffer);

			SendClientMessage(playerid, COLOR_AQUA, "* You used one fish bait. Your odds of catching a rare fish have increased!");
		}
		else
		{
			PlayerInfo[playerid][pUsedBait] = 0;
		}
		break;
	}

	return 1;
}



CMD:sellfish(playerid, params[])
{

	if(!PlayerHasJob(playerid, JOB_FISHERMAN))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you're not a Fisherman.");
	}
	if(!IsPlayerInRangeOfPoint(playerid, 10.0, 2286.4951,-2445.4578, 0))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not at the fishing point.");
	}
	if(!PlayerInfo[playerid][pFishWeight])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You have no fish which you can sell.");
	}

	new amount = (PlayerInfo[playerid][pFishWeight] * 5) + Random(125, 500);

    if(PlayerInfo[playerid][pLaborUpgrade] > 0)
	{
		amount += percent(amount, PlayerInfo[playerid][pLaborUpgrade]);
		SendClientMessage(playerid, COLOR_GREY, "You received a bonus due to your labor upgrade.");
	}

	SendClientMessageEx(playerid, COLOR_AQUA, "** You earned {00AA00}$%i{33CCFF} on your paycheck for selling %i kg of fish.", amount, PlayerInfo[playerid][pFishWeight]);

	if(GetJobLevel(playerid, JOB_FISHERMAN) > 1)
	{
		new bonus;
		bonus = amount * (GetJobLevel(playerid, JOB_FISHERMAN)-1)*3/100; //3% bonus
		SendClientMessageEx(playerid, COLOR_AQUA, "BONUS: You received an additional %s for your fishing job level.", FormatNumber(bonus));
		amount += bonus;
	}
	
	AddToPaycheck(playerid, amount);
	AddExperience(playerid, 1);
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET fishweight = 0 WHERE uid = %i", PlayerInfo[playerid][pID]);
	mysql_tquery(connectionID, queryBuffer);

	PlayerInfo[playerid][pFishWeight] = 0;
	return 1;
}

CMD:myfish(playerid, params[])
{
    if(!PlayerHasJob(playerid, JOB_FISHERMAN))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you're not a Fisherman.");
	}

	SendClientMessage(playerid, COLOR_PURPLE1, "_______ My Fish _______");
	SendClientMessageEx(playerid, COLOR_GREY2, "You have %i/1500 lbs of fish in your inventory.", PlayerInfo[playerid][pFishWeight]);
	return 1;
}


forward CatchFish(playerid, area_type);
public CatchFish(playerid, area_type) {
	static rFactor[FISH_AREA_ON_BOAT + 1];

	if(!rFactor[area_type])
	{
		for(new i = 0; i < sizeof fishData; i ++) {
			if(fishData[i][fishArea] == area_type) {
				rFactor[area_type] += fishData[i][fishChance];
			}
		}
	}

	new ra = random(rFactor[area_type]), fish;

	if(ra <= 1) { // [100% - inf%] chance - get nothing!
		SendClientMessage(playerid, COLOR_GREY, "The reel came back empty...");
		return 1;
	}

	for(new i = 0; i < sizeof fishData; i ++) {
		if(fishData[i][fishArea] == area_type) {
			if(fishData[i][fishChance] <= ra) { 
				fish = i;
				if(random(2) == 1) {
					break;
				}
			}
		}
	}

	SendClientMessageEx(playerid, COLOR_AQUA, "You caught a %s weighing %.2f kg.", fishData[fish][fishName], fishData[fish][fishWeight]);
	for(new i = 0; i < 10; i ++) {
		if(PlayerInfo[playerid][pFish][i] == -1)
		{
			PlayerInfo[playerid][pFish][i] = fish;
			return 1;
		}
	}
	SendClientMessage(playerid, COLOR_AQUA, "Error! Could not place in your inventory for some reason, may be full.");
	return 0;
}