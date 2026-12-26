/******************** HEIST SYSTEM *******************************************/

#define MAX_ROBBERIES 10

enum heistUpgrades {
	HE_UPGRADE_DELAY_POLICE = 0,
	HE_UPGRADE_QUICK,
	HE_UPGRADE_MORE_REWARD,
	HE_UPGRADE_UNLOCKED_VAULT
};


enum heistEnum {
	heName[64],
	heSetupCost,
	Float:hePosX,
	Float:hePosY,
	Float:hePosZ,
	heVW,
	heInt,
	heRobTime,
	heMaxRobbers,
	heLastRobbed,
};

const HE_TIME_NEVER = 0;

new heistLocations[][heistEnum] =
{
	// Name, Cost, Pos X, Pos Y, Pos Z, VW, INT, RobTime, MaxPeople, Last Robbed
 	{"Bank of Los Santos", 50000, 1677.34, -998.15, 672.05, 3, 5, 300, 5, HE_TIME_NEVER}
};

enum hRobberyEnum {
	rType,
	rMastermindID,
	rRobTotal,
	rState,
	rPlanningHouse,
	heUpgrades[heistUpgrades]
};

enum {
	HE_STATE_PLANNING = 0,
	HE_STATE_NOT_STARTED,
	HE_STATE_IN_PROGRESS,
	HE_STATE_DELIVERY,
};

new HeistInfo[MAX_ROBBERIES][hRobberyEnum];

stock heist_Init()
{
	new string[128];
	//print(heistLocations[0][heistEnum:0]);
	for(new i = 0; i < sizeof(heistLocations); i++)
	{
		format(string, sizeof(string), "%s\nHeist\n/hestart to begin.", heistLocations[i][heName]);
		CreateDynamic3DTextLabel(string, COLOR_YELLOW, heistLocations[i][hePosX], heistLocations[i][hePosY], heistLocations[i][hePosZ], 10.0, .worldid = heistLocations[i][heVW], .interiorid = heistLocations[i][heInt]);
	}
	for(new i = 0; i < MAX_ROBBERIES; i++)
	{
	    ResetHeist(i);
	}
	return 1;
}

stock heist_OnPlayerDisconnect(playerid)
{
	for(new i = 0; i < MAX_ROBBERIES; i ++)
	{
	    if(HeistInfo[i][rMastermindID] == playerid)
	    {
	        HeistInfo[i][rMastermindID] = INVALID_PLAYER_ID;
			foreach(new x : Player)
			{
			    if(PlayerInfo[x][pRobberyGroup] == i)
			    {
					SendClientMessage(i, COLOR_AQUA, "The robbery leader has left. Robbery has now been abandoned.");
			    }
			}
   			ResetHeist(i);
			break;
		}
	}
	return 1;
}


stock SendHeistMessage(heistid, color, const text[], {Float,_}:...)
{
	static
  	    args,
	    str[192];

	if((args = numargs()) <= 3)
	{
	    foreach(new i : Player)
	    {
	        if(PlayerInfo[i][pLogged] && PlayerInfo[i][pRobberyGroup] == heistid)
	        {
	    		SendClientMessage(i, color, text);
			}
		}
	}
	else
	{
		while(--args >= 3)
		{
			#emit LCTRL 	5
			#emit LOAD.alt 	args
			#emit SHL.C.alt 2
			#emit ADD.C 	12
			#emit ADD
			#emit LOAD.I
			#emit PUSH.pri
		}
		#emit PUSH.S 	text
		#emit PUSH.C 	192
		#emit PUSH.C 	str
		#emit PUSH.S	8
		#emit SYSREQ.C 	format
		#emit LCTRL 	5
		#emit SCTRL 	4

		foreach(new i : Player)
	    {
	        if(PlayerInfo[i][pLogged] && PlayerInfo[i][pRobberyGroup] == heistid)
	        {
	    		SendClientMessage(i, color, str);
			}
		}

		#emit RETN
	}
	return 1;
}

/*enum getaway_HeistEnum {
	g_he_Name
	g_he_posX,
	g_he_posY,
	g_he_posZ
}

new getAwayLocations[][getaway_HeistEnum] =
{
	{-1380.5033,1494.5842,1.8516,258.5546 ; BoatSF_Heist }
	{ -2238.4197,-1744.4788,480.8460,292.4944 ; Chilliad_Heist }
	{ 260.5604,2895.6992,10.3186,187.2852 ; desert_Heist }
	{ -340.5317,1540.9832,75.5625,358.6592 ; desert2_Heist }
	{ -2976.5107,503.4075,2.4297,29.0946 ; SF_heist }
	{ -2525.0806,-614.4783,132.5625,152.8083 ; SF2_heist }
	{ 2896.4736,-2942.9856,-3.1829,226.7318 ; ocean_ls_heist }
	{ 3045.8987,436.2202,0.2269,63.9480 ; ocean2_ls_heist }

}*/


stock Heist_MemberCount(rId)
{
	new ct;
	if(rId >= 0)
	{
		foreach(new i : Player)
		{
		    if(PlayerInfo[i][pRobberyGroup] == rId)
		    {
		       ct++;
		    }
		}
	}
	return ct;
}

stock ResetHeist(rId)
{
	HeistInfo[rId][rType] = 0;
	HeistInfo[rId][rMastermindID] = INVALID_PLAYER_ID;
	foreach(new i : Player)
	{
	    if(PlayerInfo[i][pRobberyGroup] == rId)
	    {
	        PlayerInfo[i][pRobberyGroup] = -1;
	        SendClientMessage(i, COLOR_AQUA, "* The robbery was ended.");
	    }
	}
	HeistInfo[rId][rRobTotal] = 0;
	HeistInfo[rId][rState] = 0;

	return 1;
}
stock GetHeistName(iType)
{
	new heistName[40];

	if(iType == 1)
	{
	   heistName = "Angel Pine Bank";
	}
	else if(iType == 2)
	{
	    heistName = "Star Tower Art Gallery";
	}
	else if(iType == 3)
	{
	    heistName = "Las Venturas ";
	}
	else if(iType == 4)
	{
	   heistName = "Desert Army Base";
	}

	return heistName;
}
stock GetHeistID(sType[])
{
	new iType = 0;
	if(!strcmp(sType, "Bank", true))
	{
	    iType = 1;
	}
	else if(!strcmp(sType, "Art", true))
	{
	    iType = 2;
	}
	else if(!strcmp(sType, "LVMuseum", true))
	{
	    iType = 3;
	}
	else if(!strcmp(sType, "DEArmy", true))
	{
	    iType = 4;
	}

	return iType;
}

// Commands

CMD:heisthelp(playerid, params[])
{
	SendClientMessage(playerid, COLOR_AQUA, "HEIST HELP | /setupheist, /heinvite, /heaccept, /hecancel, /hekick, /heinvest, /hestart");
	SendClientMessage(playerid, COLOR_AQUA, GetHeistName(1));
	return 1;
}

/*CMD:setupheist(playerid, params[])
{
	new sType[10], iType = 0;e
	if(sscanf(params, "s[10] ", sType))
	{
	    SendClientMessage(playerid, COLOR_GREY, "Choose: LSBank, SFMint, LVMuseum, DEArmy");
		return 1;
	}

	// Convert the target robbery string into more easily readble integer.
	iType = GetHeistID(sType);

	if(!iType)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "Invalid type! try: LSBank, SFMint, LVMuseum, DEArmy");
	}
	if((house = GetInsideHouse(playerid)) >= 0 && (IsHouseOwner(playerid, house) || PlayerInfo[playerid][pRentingHouse] == HouseInfo[house][hID]))
	{

	}
	else
	{
		return SendClientMessage(playerid, COLOR_GREY, "You must be inside a house you own or rent to use as your base of operations.");
	}



	// Get a valid robbery ID
	new rId = -1;
	for(new i = 0; i < MAX_ROBBERIES; i++)
	{
	    if(HeistInfo[i][rState] == 0)
		{
		    rId = i;
		    break;
		}
	}
	if(rId == -1)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You cannot attempt this heist at the moment.");
	}

	// Setup a valid robbery group.

	HeistInfo[rId][rType] = iType;
	HeistInfo[rId][rMastermindID] = playerid;
	PlayerInfo[playerid][pRobberyGroup] = rId;
	HeistInfo[rId][rState] = HE_STATE_PLANNING;
	HeistInfo[rId][rRobTotal] = 0;

	SendClientMessage(playerid, COLOR_AQUA, "Robbery is now in the planning stage. You may now invite people and invest in equipment.");
	SendClientMessageEx(playerid, COLOR_AQUA, "Use /heinvite to invite people (up to %i for this heist) | Optionally use /heinvest to invest | /hestart when ready.", heistLocations[iType-1][heMaxRobbers]);

	return 1;
}

CMD:he(playerid, params[])
{
	if(PlayerInfo[playerid][pRobberyGroup] < 0)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not part of a heist group.");
	}
	SendHeistMessage(playerid, COLOR_AQUA, "[HEIST] %s:{FFFF00} %s", GetPlayerRPName(playerid), params);
	return 1;
}

CMD:heinvite(playerid, params[])
{
	new targetid, robID;
	if(sscanf(params, "u", targetid) || !IsPlayerConnected(targetid))
	{
	    SendClientMessage(playerid, COLOR_GREY, "USAGE: /heinvite [playerid]");
		return 1;
	}
	if((robID = PlayerInfo[playerid][pRobberyGroup]) == -1 || HeistInfo[robID][rMastermindID] != playerid)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You must be a heist leader to do this.");
	}
	if(PlayerInfo[targetid][pRobberyGroup] >= 0)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "That player is already involved in a heist group.");
	}
	new rCt;
	foreach(new i : Player)
	{
	    if(PlayerInfo[i][pRobberyGroup] == robID || PlayerInfo[i][pHeistInvite] == robID)
	    {
			rCt++;
	    }
	}
	if(rCt > heistLocations[robID][heMaxRobbers])
	{
		return SendClientMessage(playerid, COLOR_AQUA, "No more players can be involved in this heist.");
	}

	PlayerInfo[targetid][pHeistInvite] = robID;

	SendHeistMessage(robID, COLOR_AQUA, "[HEIST] %s invited %s to join the heist.", GetPlayerRPName(playerid), GetPlayerRPName(targetid));

	SendClientMessageEx(targetid, COLOR_AQUA, "** You were invited by %s to join them in the %s heist. (use /heaccept or /hecancel)", GetPlayerRPName(playerid), GetHeistName(HeistInfo[robID][rType]));

	return 1;
}
CMD:heaccept(playerid, params[])
{
	new rCt;
	if(PlayerInfo[playerid][pHeistInvite] >= 0)
	{
		foreach(new i : Player)
		{
		    if(PlayerInfo[i][pRobberyGroup] == PlayerInfo[playerid][pHeistInvite])
		    {
				rCt++;
		    }
		}
		if(rCt > heistLocations[PlayerInfo[playerid][pHeistInvite]][heMaxRobbers])
		{
		    SendClientMessage(playerid, COLOR_GREY, "That heist is already full. Invite cancelled.");
		    PlayerInfo[playerid][pHeistInvite] = -1;
		    return 1;
		}
	    PlayerInfo[playerid][pRobberyGroup] = PlayerInfo[playerid][pHeistInvite];

	    SendHeistMessage(PlayerInfo[playerid][pRobberyGroup], COLOR_AQUA, "[HEIST] %s has joined the heist.", GetPlayerRPName(playerid) );

		SendClientMessage(playerid, COLOR_GREY, "You have accepted the heist invite. Await further instructions from your heist leader.");

		PlayerInfo[playerid][pHeistInvite] = -1;
	}
	else
	{
	    SendClientMessage(playerid, COLOR_GREY, "You have no invitations pending.");
	}
	return 1;
}
CMD:hecancel(playerid, params[])
{
	if(PlayerInfo[playerid][pRobberyGroup] >= 0 && HeistInfo[PlayerInfo[playerid][pRobberyGroup]][rMastermindID] == playerid)
	{
		foreach(new i : Player)
		{
		    if(PlayerInfo[i][pHeistInvite] == PlayerInfo[playerid][pRobberyGroup])
		    {
    			PlayerInfo[i][pHeistInvite] = -1;
		        SendClientMessage(playerid, COLOR_GREY, "Your heist invite was cancelled by the heist leader.");
		    }
		}
	    SendHeistMessage(PlayerInfo[playerid][pRobberyGroup], COLOR_AQUA, "[HEIST] %s cancelled all out going heist invites.", GetPlayerRPName(playerid));
	}
	else if(PlayerInfo[playerid][pHeistInvite] >= 0)
	{
	    SendHeistMessage(PlayerInfo[playerid][pHeistInvite], COLOR_AQUA, "[HEIST] %s denied the invitation to join the heist.", GetPlayerRPName(playerid));

		SendClientMessage(playerid, COLOR_GREY, "You have denied the heist invite.");

		PlayerInfo[playerid][pHeistInvite] = -1;
	}
	return 1;
}


CMD:heinvest(playerid, params[])
{
	new isLeader, robID = -1, option;

	for(new i = 0; i < MAX_ROBBERIES; i++)
	{
	    if(HeistInfo[i][rMastermindID] == playerid)
		{
		    isLeader = true;
			robID = i;
			break;
		}
	}
	if(robID == -1 || HeistInfo[robID][rMastermindID] != playerid)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You must be a heist leader to do this.");
	}
	if(GetInsideHouse(playerid) != HeistInfo[robID][rPlanningHouse])

	if(isLeader && HeistInfo[robID][rState] == HE_STATE_PLANNING)
	{

	    	HE_UPGRADE_DELAY_POLICE = 0,
			HE_UPGRADE_QUICK,
			HE_UPGRADE_MORE_REWARD,
			HE_UPGRADE_UNLOCKED_VAULT

		if(sscanf(params, "i", option) && !(1 <= option <= 4))
		{
	    	SendClientMessage(playerid, COLOR_AQUA, "1. Delayed Police Alarm, 2. Faster Looting, 3. Higher Reward, 4. Unlocked Vault");
			return 1;
		}
		option--;
		switch(option)
		{
		    case HE_UPGRADE_DELAY_POLICE:
		    {
		        HeistInfo[robID][heUpgrades][HE_UPGRADE_DELAY_POLICE] = !HeistInfo[robID][heUpgrades][HE_UPGRADE_DELAY_POLICE];
		        SendClientMessageEx(playerid, COLOR_AQUA, "** HE_UPGRADE_DELAY_POLICE: %i", HeistInfo[robID][heUpgrades][HE_UPGRADE_DELAY_POLICE]);
			}
		    case HE_UPGRADE_QUICK:
			{
			    HeistInfo[robID][heUpgrades][HE_UPGRADE_QUICK] = !HeistInfo[robID][heUpgrades][HE_UPGRADE_QUICK];
		     	SendClientMessageEx(playerid, COLOR_AQUA, "** HE_UPGRADE_QUICK: %i", HeistInfo[robID][heUpgrades][HE_UPGRADE_QUICK]);
			}
			case HE_UPGRADE_MORE_REWARD:
			{
			    HeistInfo[robID][heUpgrades][HE_UPGRADE_MORE_REWARD] = !HeistInfo[robID][heUpgrades][HE_UPGRADE_MORE_REWARD];
			    SendClientMessageEx(playerid, COLOR_AQUA, "** HE_UPGRADE_MORE_REWARD: %i", HeistInfo[robID][heUpgrades][HE_UPGRADE_MORE_REWARD]);
			}
			case HE_UPGRADE_UNLOCKED_VAULT:
		    {
                HeistInfo[robID][heUpgrades][HE_UPGRADE_UNLOCKED_VAULT] = !HeistInfo[robID][heUpgrades][HE_UPGRADE_UNLOCKED_VAULT];
		        SendClientMessageEx(playerid, COLOR_AQUA, "** HE_UPGRADE_UNLOCKED_VAULT: %i", HeistInfo[robID][heUpgrades][HE_UPGRADE_UNLOCKED_VAULT]);
			}
		}
		// Show Dialog.
	}
	else
	{
	    SendClientMessage(playerid, COLOR_GREY, "The heist must be in planning phase and you must be heist leader to use this option.");
	}
	return 1;
}

CMD:hestart(playerid, params[])
{
	new robID;
	if((robID = PlayerInfo[playerid][pRobberyGroup]) == -1 || HeistInfo[robID][rMastermindID] != playerid)
	{
	    return SendClientMessage(playerid, COLOR_AQUA, "You must be a heist leader to do this.");
	}
	if(Heist_MemberCount(robID) < 2)
	{
	    return SendClientMessage(playerid, COLOR_AQUA, "You need at least 2 members to start a heist.");
	}
	if(HeistInfo[robID][rState] != HE_STATE_PLANNING)
	{
	    return SendClientMessage(playerid, COLOR_AQUA, "The robbery must be in planning stage to use this command.");
	}

    SendClientMessage(playerid, COLOR_AQUA, "Feature not ready!");
	return 1;
}*/