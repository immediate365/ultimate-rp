
// pHitman (unique), pHitmanLeader

/*
	SendClientMessageEx(playerid, COLOR_GREY, "{%06x}%s{FFFFFF}: /contracts /takehit /profile /passport /plantbomb /pickupbomb /detonate", color >>> 8, FactionInfo[factionid][fName]);
	SendClientMessageEx(playerid, COLOR_GREY, "{%06x}%s{FFFFFF}: /hfind /noknife /execute /hm", color >>> 8, FactionInfo[factionid][fName]);
*/
/*
	Hitman Rank system.
	Hitman Badge system.
*/

#define COLOR_AGENCY 0x32A86BFF

IsAHitman(playerid)
{
	return (PlayerInfo[playerid][pHitman] >= 1);
}

SendHitmanMessage(color, const text[], {Float,_}:...)
{
	static
  	    args,
	    str[192];

	if((args = numargs()) <= 2)
	{
	    foreach(new i : Player)
	    {
	        if(PlayerInfo[i][pLogged] && IsAHitman(i))
	        {
			    SendClientMessage(i, color, text);
			}
		}
	}
	else
	{
		while(--args >= 2)
		{
			#emit LCTRL 	5
			#emit LOAD.alt 	args
			#emit SHL.C.alt 2
			#emit ADD.C 	12
			#emit ADD
			#emit LOAD.I
			#emit PUSH.pri
		}
		#emit PUSH.S 		text
		#emit PUSH.C 		192
		#emit PUSH.C 		str
		#emit LOAD.S.pri 	8
		#emit ADD.C 		4
		#emit PUSH.pri
		#emit SYSREQ.C 		format
		#emit LCTRL 		5
		#emit SCTRL 		4

		foreach(new i : Player)
	    {
	        if(PlayerInfo[i][pLogged] && IsAHitman(i))
	        {
			    SendClientMessage(i, color, str);
			}
		}
		#emit RETN
	}
	return 1;
}

#define sfmt(%0,%1,%2) format(%0,sizeof(%0),%1,%2)
CMD:makehitman(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] < 8 && !PlayerInfo[playerid][pHitmanLeader])
	{
		return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	new targetid, rank;
	if(sscanf(params, "uii", targetid, rank))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /makehitman [playerid] [rank]");
	}
	if(rank < 1 || rank > 6)
	{
		return SendClientMessage(playerid, COLOR_GREY, "Rank must be higher than one.");
	}

	PlayerInfo[targetid][pHitman] = rank;
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET hitman = %i WHERE uid = %i LIMIT 1", PlayerInfo[targetid][pHitman], PlayerInfo[targetid][pID]);
	mysql_tquery(connectionID, queryBuffer);
	SendClientMessage(targetid, COLOR_AQUA, "You have been appointed a hitman. Use /hmahelp for command-specific help.");

	new string[128];
	sfmt(string, "> {33CCFF}[HMA]: {fcba03}%s has been made a rank %i hitman by %s", GetPlayerRPName(targetid), rank, GetPlayerRPName(playerid));
	foreach(new i : Player) {
		if((PlayerInfo[i][pAdmin] >= 8 || PlayerInfo[i][pHitman] || PlayerInfo[i][pHitmanLeader]) && PlayerInfo[i][pLogged]) {
			SendClientMessage(i, COLOR_LIGHTRED, string);
		}
	}

	return 1;
}
// Hitman kick. Hitman offlinekick. Hitman makeleader
CMD:makehmaleader(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] < 8)
	{
		return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	new targetid;
	if(sscanf(params, "ui", targetid))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /makehmaleader [playerid]");
	}
	if(!PlayerInfo[targetid][pHitman])
	{
		return SendClientMessage(playerid, COLOR_GREY, "Player must already be part of the hitman agency.");
	}

	PlayerInfo[targetid][pHitmanLeader] = 1;

	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET hmaleader = %i WHERE uid = %i LIMIT 1", PlayerInfo[targetid][pHitmanLeader], PlayerInfo[targetid][pID]);
	mysql_tquery(connectionID, queryBuffer);

	SendClientMessage(targetid, COLOR_AQUA, "You have been appointed a hitman leader. Use /hmahelp for command-specific help.");

	new string[128];
	sfmt(string, "> {33CCFF}[HMA]: {fcba03}%s has been given hitman-leader by %s", GetPlayerRPName(targetid), GetPlayerRPName(playerid));
	foreach(new i : Player) {
		if((PlayerInfo[i][pAdmin] >= 8 || PlayerInfo[i][pHitmanLeader]) && PlayerInfo[i][pLogged]) {
			SendClientMessage(i, COLOR_LIGHTRED, string);
		}
	}

	return 1;
}

CMD:ohmakick(playerid, params[]) 
{
	if(PlayerInfo[playerid][pAdmin] < 8 && !PlayerInfo[playerid][pHitmanLeader])
	{
		return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}	
	new playername[24];
	if(sscanf(params, "s[24]", playername))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /hmakick [playername]");
	}
	if(IsPlayerOnline(playername)) {
		return SendClientMessage(playerid, COLOR_GREY, "That player is online. Use /hmakick instead.");
	}
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT uid, hitman FROM users WHERE username = '%e' LIMIT 1", playername);
	mysql_tquery(connectionID, queryBuffer, "HitmanOfflineKick", "is", playerid, playername);
	return 1;
}

forward HitmanOfflineKick(playerid, const playername[]);
public HitmanOfflineKick(playerid, const playername[]) 
{
	if(cache_num_rows()) 
	{
		new id, hma;
		cache_get_value_index_int(0, 0, id);
		cache_get_value_index_int(0, 1, hma);

		if(!hma)
			return SendClientMessage(playerid, COLOR_GREY, "That player is not a hitman.");

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET hitman = 0, hmaleader = 0 WHERE uid = %i LIMIT 1", id);
		mysql_tquery(connectionID, queryBuffer);
		new string[128];
		sfmt(string, "> {33CCFF}[HMA]: {fcba03}%s has been removed from hitman by %s", playername, GetPlayerRPName(playerid));

		foreach(new i : Player) 
		{
			if((PlayerInfo[i][pAdmin] >= 8 || PlayerInfo[i][pHitman] || PlayerInfo[i][pHitmanLeader]) && PlayerInfo[i][pLogged]) 
			{
				SendClientMessage(i, COLOR_LIGHTRED, string);
			}
		}
	}
	else
	{
		SendClientMessage(playerid, COLOR_GREY, "Player not found.");
	}
	return 1;
}

CMD:hmakick(playerid, params[]) 
{
	if(PlayerInfo[playerid][pAdmin] < 8 && !PlayerInfo[playerid][pHitmanLeader])
	{
		return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}	
	new targetid;
	if(sscanf(params, "u", targetid))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /hmakick [playerid]");
	}

	PlayerInfo[targetid][pHitman] = 0;
	PlayerInfo[playerid][pHitmanLeader] = 0;

	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET hitman = 0, hmaleader = 0 WHERE uid = %i LIMIT 1", PlayerInfo[targetid][pID]);
	mysql_tquery(connectionID, queryBuffer);

	SendClientMessage(targetid, COLOR_AQUA, "You have been removed from the hitman agency.");

	new string[128];
	sfmt(string, "> {33CCFF}[HMA]: {fcba03}%s has been removed from hitman by %s", GetPlayerRPName(targetid), GetPlayerRPName(playerid));
	foreach(new i : Player) {
		if((PlayerInfo[i][pAdmin] >= 8 || PlayerInfo[i][pHitman] || PlayerInfo[i][pHitmanLeader]) && PlayerInfo[i][pLogged])
		{
			SendClientMessage(i, COLOR_LIGHTRED, string);
		}
	}
	return 1;
}

CMD:listhitman(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] < 8 && !PlayerInfo[playerid][pHitmanLeader]) {
		return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	if(PlayerInfo[playerid][pAdmin] < 8 && !PlayerInfo[playerid][pHitmanLeader])
	{
		return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}	
	mysql_tquery(connectionID, "SELECT username, DATE_FORMAT(lastlogin, '%D %M @ %k:%i') AS last_date, hitman FROM users WHERE hitman > 0 ORDER BY hitman DESC", "ListHitmanAgents", "i", playerid);
	return 1;
}

forward ListHitmanAgents(playerid);
public ListHitmanAgents(playerid) 
{
	new rows = cache_num_rows(), username[MAX_PLAYER_NAME], lastlogin[24], hma;

	if(!rows)
		return 0;

	SendClientMessage(playerid, COLOR_RED, "________Hitman Roster________");

	for(new i = 0; i < rows; i ++)
	{
		cache_get_value_name(i, "username", username);
		cache_get_value_name(i, "last_date", lastlogin);
		cache_get_value_name_int(i, "hitman", hma);
		SendClientMessageEx(playerid, COLOR_GREY2, "(%i) %s - Last Seen: %s", hma, username, lastlogin);
	}
	return 1;
}

// hitman chat.
CMD:hma(playerid, params[])
{
    if(!IsAHitman(playerid))
        return -1;
    
    if(isnull(params))
        return SendClientMessage(playerid, COLOR_GREY, "USAGE: /hma [message] - Broadcast a message to members of the agency.");

    SendHitmanMessage(COLOR_AGENCY, "** (( (%i) Hitman %s: %s ))", PlayerInfo[playerid][pHitman], GetPlayerRPName(playerid), params);

    return 1;
}

HandleContract(playerid, killerid)
{
    if(PlayerInfo[killerid][pContractTaken] == playerid)
	{
	    new price = PlayerInfo[playerid][pContracted] / 2;

	    SendClientMessageEx(killerid, COLOR_YELLOW, "You have completed your contract on %s and received %s.", GetPlayerRPName(playerid), FormatNumber(price));
		SendClientMessageEx(killerid, COLOR_YELLOW, "You have earned one cookie and now have %i.", PlayerInfo[playerid][pCookies]+1);
	    SendClientMessageEx(playerid, COLOR_YELLOW, "You have been killed by a hitman and lost %s.", FormatNumber(price));

	    SendHitmanMessage(COLOR_AGENCY, "Agency: %s has successfully completed the contract on %s and gained %s.", GetPlayerRPName(killerid), GetPlayerRPName(playerid), FormatNumber(price));

	    GivePlayerCash(playerid, -price);
		PlayerInfo[playerid][pCookies] += 1;
	    GivePlayerCash(killerid, price);

	    PlayerInfo[killerid][pContractTaken] = INVALID_PLAYER_ID;
	    PlayerInfo[killerid][pCompletedHits]++;
	    PlayerInfo[playerid][pContracted] = 0;
	    PlayerInfo[playerid][pContractBy] = 0;

	    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET contracted = 0, contractby = 'Nobody' WHERE uid = %i", PlayerInfo[playerid][pID]);
	    mysql_tquery(connectionID, queryBuffer);

	    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET completedhits = %i WHERE uid = %i", PlayerInfo[killerid][pCompletedHits], PlayerInfo[killerid][pID]);
	    mysql_tquery(connectionID, queryBuffer);

        foreach(new i : Player)
        {
            if(PlayerInfo[i][pContractTaken] == playerid)
            {
                PlayerInfo[i][pContractTaken] = INVALID_PLAYER_ID;
			}
		}

		Log_Write("log_contracts", "%s (uid: %i) successfully completed their hit on %s (uid: %i) for $%i.", GetPlayerRPName(killerid), PlayerInfo[killerid][pID], GetPlayerRPName(playerid), PlayerInfo[playerid][pID], price);
	}
	else if(PlayerInfo[playerid][pContractTaken] == killerid)
	{
	    new price = PlayerInfo[killerid][pContracted];

	    SendClientMessageEx(playerid, COLOR_YELLOW, "You have failed your contract on %s and lost %s.", GetPlayerRPName(playerid), FormatNumber(price));
	    SendClientMessageEx(killerid, COLOR_YELLOW, "You have killed a hitman chasing after you and received %s. The contract on your head has been removed.", FormatNumber(price));
	    SendHitmanMessage(COLOR_AGENCY, "Agency: %s has failed the contract on %s and lost %s.", GetPlayerRPName(playerid), GetPlayerRPName(killerid), FormatNumber(price));

	    GivePlayerCash(playerid, -price);
	    GivePlayerCash(killerid, price);

	    PlayerInfo[playerid][pContractTaken] = INVALID_PLAYER_ID;
	    PlayerInfo[playerid][pFailedHits]++;
	    PlayerInfo[killerid][pContracted] = 0;
	    PlayerInfo[killerid][pContractBy] = 0;

	    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET contracted = 0, contractby = 'Nobody' WHERE uid = %i", PlayerInfo[killerid][pID]);
	    mysql_tquery(connectionID, queryBuffer);

	    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET failedhits = %i WHERE uid = %i", PlayerInfo[playerid][pFailedHits], PlayerInfo[playerid][pID]);
	    mysql_tquery(connectionID, queryBuffer);

        foreach(new i : Player)
        {
            if(PlayerInfo[i][pContractTaken] == killerid)
            {
                PlayerInfo[i][pContractTaken] = INVALID_PLAYER_ID;
			}
		}

		Log_Write("log_contracts", "%s (uid: %i) failed their hit on %s (uid: %i) and lost $%i.", GetPlayerRPName(playerid), PlayerInfo[playerid][pID], GetPlayerRPName(killerid), PlayerInfo[killerid][pID], price);
	}
}

CMD:hmalocker(playerid, params[])
{
	if(!IsAHitman(playerid))
        return -1;

	new lockerid = GetNearbyLocker(playerid); 

	if(lockerid == -1 || FactionInfo[LockerInfo[lockerid][lFaction]][fType] != FACTION_HITMAN)
	{
		return SendClientMessage(playerid, COLOR_GREY, "You are not in range of hitman agency locker.");
	}

	Dialog_Show(playerid, HitmanLocker, DIALOG_STYLE_LIST, "Locker", "Order weapons\nChange clothes", "Select", "Cancel");
	return 1;
}

Dialog:HitmanLocker(playerid, response, listitem, inputtext[]) {

	if(response)
	{
		if(listitem == 0) // Order weapons
		{
			Dialog_Show(playerid, HitmanEquipment, DIALOG_STYLE_LIST, "Order weapons", "Kevlar Vest ($1,000)\nKnife ($1,500)\nSilenced pistol ($1,000)\nShotgun ($1,500)\nDesert Eagle ($2,000)\nMP5 ($2,500)\nCountry rifle ($4,000)\nAK-47 ($6,000)\nM4 ($8,000)\nSPAS-12 ($8,500)\nSniper rifle ($9,000)\nBomb ($15,000)\nSatchel Charge ($30,000)\nNite Stick ($2,000)\nShovel ($2,000)\nBrass Knuckles ($1,500)\nChainsaw ($20,000)\nMolotov Cocktail ($50,000)\nFire Extinguisher ($10,000)\nSpraycan ($2,000)", "Order", "Cancel");
		}
		else if(listitem == 1) // Change clothes
		{
			Dialog_Show(playerid, HitmanClothing, DIALOG_STYLE_INPUT, "Change clothes", "Please input the ID of the skin you wish to purchase.\n(( List of skins: http://wiki.sa-mp.com/wiki/Skins:All ))", "Submit", "Cancel");
		}
	}
}


Dialog:HitmanEquipment(playerid, response, listitem, inputtext[])
{
	if(response)
	{
		switch(listitem)
		{
			case 0:
			{
				if(PlayerInfo[playerid][pCash] < 1000)
				{
					return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
				}

				GivePlayerCash(playerid, -1000);
				SetScriptArmour(playerid, 100.0);

				SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a kevlar vest for $1,000.");
				GameTextForPlayer(playerid, "~r~-$1000", 5000, 1);
			}
			case 1:
			{
				if(PlayerInfo[playerid][pCash] < 1500)
				{
					return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
				}

				GivePlayerWeaponEx(playerid, 4);
				GivePlayerCash(playerid, -1500);

				SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a knife for $1,500.");
				GameTextForPlayer(playerid, "~r~-$1500", 5000, 1);
			}
			case 2:
			{
				if(PlayerInfo[playerid][pCash] < 1000)
				{
					return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
				}

				GivePlayerWeaponEx(playerid, 23);
				GivePlayerCash(playerid, -1000);

				SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a silenced pistol for $1,000.");
				GameTextForPlayer(playerid, "~r~-$1000", 5000, 1);
			}
			case 3:
			{
				if(PlayerInfo[playerid][pCash] < 1500)
				{
					return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
				}

				GivePlayerWeaponEx(playerid, 25);
				GivePlayerCash(playerid, -1500);

				SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a shotgun for $1,500.");
				GameTextForPlayer(playerid, "~r~-$1500", 5000, 1);
			}
			case 4:
			{
				if(PlayerInfo[playerid][pCash] < 2000)
				{
					return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
				}

				GivePlayerWeaponEx(playerid, 24);
				GivePlayerCash(playerid, -2000);

				SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a Desert Eagle for $2,000.");
				GameTextForPlayer(playerid, "~r~-$2000", 5000, 1);
			}
			case 5:
			{
				if(PlayerInfo[playerid][pCash] < 2500)
				{
					return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
				}

				GivePlayerWeaponEx(playerid, 29);
				GivePlayerCash(playerid, -2500);

				SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered an MP5 for $2,500.");
				GameTextForPlayer(playerid, "~r~-$2500", 5000, 1);
			}
			case 6:
			{
				if(PlayerInfo[playerid][pCash] < 4000)
				{
					return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
				}

				GivePlayerWeaponEx(playerid, 33);
				GivePlayerCash(playerid, -4000);

				SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a country rifle for $4,000.");
				GameTextForPlayer(playerid, "~r~-$4000", 5000, 1);
			}
			case 7:
			{
				if(PlayerInfo[playerid][pCash] < 6000)
				{
					return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
				}

				GivePlayerWeaponEx(playerid, 30);
				GivePlayerCash(playerid, -6000);

				SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered an AK-47 for $6,000.");
				GameTextForPlayer(playerid, "~r~-$6000", 5000, 1);
			}
			case 8:
			{
				if(PlayerInfo[playerid][pCash] < 8000)
				{
					return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
				}

				GivePlayerWeaponEx(playerid, 31);
				GivePlayerCash(playerid, -8000);

				SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered an M4 for $8,000.");
				GameTextForPlayer(playerid, "~r~-$8000", 5000, 1);
			}
			case 9:
			{
				if(PlayerInfo[playerid][pCash] < 8500)
				{
					return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
				}

				GivePlayerWeaponEx(playerid, 27);
				GivePlayerCash(playerid, -8500);

				SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a SPAS-12 for $8,500.");
				GameTextForPlayer(playerid, "~r~-$8500", 5000, 1);
			}
			case 10:
			{
				if(PlayerInfo[playerid][pCash] < 9000)
				{
					return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
				}

				GivePlayerWeaponEx(playerid, 34);
				GivePlayerCash(playerid, -9000);

				SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a sniper rifle for $9,000.");
				GameTextForPlayer(playerid, "~r~-$9000", 5000, 1);
			}
			case 11:
			{
				if(PlayerInfo[playerid][pCash] < 15000)
				{
					return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
				}
				if(PlayerInfo[playerid][pBombs] > GetPlayerCapacity(playerid, CAPACITY_BOMB))
				{
					return SendClientMessageEx(playerid, COLOR_GREY, "You have more than %i bombs. You can't buy anymore.", GetPlayerCapacity(playerid, CAPACITY_BOMB));
				}

				PlayerInfo[playerid][pBombs]++;
				GivePlayerCash(playerid, -15000);

				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET bombs = %i WHERE uid = %i", PlayerInfo[playerid][pBombs], PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);

				SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a bomb for $15,000. /plantbomb to place the bomb.");
				GameTextForPlayer(playerid, "~r~-$15000", 5000, 1);
			}
			case 12:
			{
							    if(PlayerInfo[playerid][pCash] < 30000)
							    {
							        return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
					            }

								GivePlayerWeaponEx(playerid, 39, .faction = PlayerInfo[playerid][pFaction]);
					            GivePlayerCash(playerid, -30000);

					            SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a Satchel Charge for $30,000.");
					            GameTextForPlayer(playerid, "~r~-$30000", 5000, 1);
					    	}
							case 13:
							{
							    if(PlayerInfo[playerid][pCash] < 2000)
							    {
							        return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
					            }

								GivePlayerWeaponEx(playerid, 3, .faction = PlayerInfo[playerid][pFaction]);
					            GivePlayerCash(playerid, -2000);

					            SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a Nite Stick for $2,000.");
					            GameTextForPlayer(playerid, "~r~-$2,000", 5000, 1);
					    	}
							case 14:
							{
							    if(PlayerInfo[playerid][pCash] < 2000)
							    {
							        return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
					            }

								GivePlayerWeaponEx(playerid, 6, .faction = PlayerInfo[playerid][pFaction]);
					            GivePlayerCash(playerid, -2000);

					            SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a Shovel for $2,000.");
					            GameTextForPlayer(playerid, "~r~-$2,000", 5000, 1);
					    	}
							case 15:
							{
							    if(PlayerInfo[playerid][pCash] < 1500)
							    {
							        return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
					            }

								GivePlayerWeaponEx(playerid, 1, .faction = PlayerInfo[playerid][pFaction]);
					            GivePlayerCash(playerid, -1500);

					            SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a Brass Knuckles for $1,500.");
					            GameTextForPlayer(playerid, "~r~-$1,500", 5000, 1);
					    	}
							case 16:
							{
							    if(PlayerInfo[playerid][pCash] < 20000)
							    {
							        return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
					            }

								GivePlayerWeaponEx(playerid, 9, .faction = PlayerInfo[playerid][pFaction]);
					            GivePlayerCash(playerid, -20000);

					            SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a Chainsaw for $20,000.");
					            GameTextForPlayer(playerid, "~r~-$20,000", 5000, 1);
					    	}
							case 17:
							{
							    if(PlayerInfo[playerid][pCash] < 50000)
							    {
							        return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
					            }

								GivePlayerWeaponEx(playerid, 18, .faction = PlayerInfo[playerid][pFaction]);
					            GivePlayerCash(playerid, -50000);

					            SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a Molotov Cocktail for $50,000.");
					            GameTextForPlayer(playerid, "~r~-$50,000", 5000, 1);
					    	}
							case 18:
							{
							    if(PlayerInfo[playerid][pCash] < 10000)
							    {
							        return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
					            }

								GivePlayerWeaponEx(playerid, 42, .faction = PlayerInfo[playerid][pFaction]);
					            GivePlayerCash(playerid, -10000);

					            SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a Fire Extinguisher for $10,000.");
					            GameTextForPlayer(playerid, "~r~-$10,000", 5000, 1);
					    	}
							case 19:
							{
							    if(PlayerInfo[playerid][pCash] < 2000)
							    {
							        return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
					            }

								GivePlayerWeaponEx(playerid, 41, .faction = PlayerInfo[playerid][pFaction]);
					            GivePlayerCash(playerid, -2000);

					            SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered a Spraycan for $2,000.");
					            GameTextForPlayer(playerid, "~r~-$2,000", 5000, 1);
					    	}		
			/*case 12:
										{
				if(PlayerInfo[playerid][pCash] < 500)
				{
					return SendClientMessage(playerid, COLOR_GREY, "You can't afford this weapon.");
				}
				if(PlayerInfo[playerid][pBullets] > GetPlayerCapacity(playerid, CAPACITY_BULLET))
				{
					return SendClientMessageEx(playerid, COLOR_GREY, "You have more than %i bullets. You can't buy anymore.", GetPlayerCapacity(playerid, CAPACITY_BULLET));
				}

				PlayerInfo[playerid][pBullets]+=50;
				GivePlayerCash(playerid, -500);

				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET bullets = %i WHERE uid = %i", PlayerInfo[playerid][pBullets], PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);

				SendClientMessageEx(playerid, COLOR_AQUA, "** You ordered 50x bullets for $500. /loadgun to use them.");
				GameTextForPlayer(playerid, "~r~-$500", 5000, 1);
			}*/
		}
	}
	return 1;
}

CMD:noknife(playerid, params[])
{
    if(!IsAHitman(playerid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you're not a hitman.");
	}
	if(PlayerInfo[playerid][pNoKnife])
	{
	    PlayerInfo[playerid][pNoKnife] = 0;
		GivePlayerWeaponEx(playerid, 4);
	    SendClientMessage(playerid, COLOR_AQUA, "You've disabled no knife mode, your armed weapon can be anything");
	}
	else
	{
	    PlayerInfo[playerid][pNoKnife] = 1;
		RemovePlayerWeapon(playerid, 4);
		SendClientMessage(playerid, COLOR_AQUA, "You've enabled no knife mode, your armed weapon will never be a knife.");
	}
	SetPlayerWeapons(playerid);
	return 1;
}

CMD:execute(playerid, params[])
{
    if(!IsAHitman(playerid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you're not a hitman.");
	}
	if(!PlayerInfo[playerid][pExecute])
	{
		callcmd::me(playerid, "loads their weapon with full metal jacket titanium bullets.");
		PlayerInfo[playerid][pExecute] = 1;
	}
	else
	{
	    callcmd::me(playerid, "throws away their clip.");
		PlayerInfo[playerid][pExecute] = 0;
	}
	return 1;
}

/*CMD:hbadge(playerid, params[])
{
	new color;
	
	return 1;
}*/


CMD:contracts(playerid, params[])
{
    if(!IsAHitman(playerid) && PlayerInfo[playerid][pAdmin] < 4)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}

	SendClientMessage(playerid, COLOR_PURPLE1, "_______ Pending Contracts _______");

	foreach(new i : Player)
	{
	    if(PlayerInfo[i][pContracted] > 0)
	    {
	        SendClientMessageEx(playerid, COLOR_GREY2, "ID: %i | Target: %s | Bounty price: %s | Last contracter: %s", i, GetPlayerRPName(i), FormatNumber(PlayerInfo[i][pContracted]), PlayerInfo[i][pContractBy]);
		}
	}

	SendClientMessage(playerid, COLOR_YELLOW, "** Use /takehit [id] or /denyhit [id] to handle contracts.");
	return 1;
}

CMD:denyhit(playerid, params[])
{
	new targetid;

	if(!IsAHitman(playerid) && PlayerInfo[playerid][pAdmin] < 2)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you're not a hitman.");
	}
	if(sscanf(params, "u", targetid))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /denyhit [playerid]");
	}
	if(!IsPlayerConnected(targetid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "The player specified is disconnected.");
	}
	if(!PlayerInfo[targetid][pContracted])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "That player hasn't been contracted.");
	}

    SendAdminMessage(COLOR_LIGHTRED, "> %s has cancelled the contract on %s for $%i.", GetPlayerRPName(playerid), GetPlayerRPName(targetid), PlayerInfo[targetid][pContracted]);

	if(IsAHitman(playerid))
	{
		SendHitmanMessage(COLOR_AGENCY, "** (%i) %s has cancelled the contract on %s for %s. **", PlayerInfo[playerid][pHitman], GetPlayerRPName(playerid), GetPlayerRPName(targetid), FormatNumber(PlayerInfo[targetid][pContracted]));
	}

	PlayerInfo[targetid][pContracted] = 0;
    strcpy(PlayerInfo[targetid][pContractBy], "No-one", MAX_PLAYER_NAME);

    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET contracted = 0, contractby = 'No-one' WHERE uid = %i", PlayerInfo[targetid][pID]);
	mysql_tquery(connectionID, queryBuffer);
	return 1;
}

CMD:givehit(playerid, params[]) {

	new targetid, hitid;

	if(!IsAHitman(playerid) || !PlayerInfo[playerid][pHitmanLeader])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you're not a hitman leader.");
	}
	if(sscanf(params, "uu", targetid, hitid))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /takehit [playerid] [hitid]");
	}
	if(!IsPlayerConnected(targetid) || !IsPlayerConnected(hitid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "The player(s) specified are disconnected.");
	}
	if(targetid == playerid || hitid == playerid)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command on yourself.");
	}
	if(targetid == hitid) {
		return SendClientMessage(playerid, COLOR_GREY, "You can't give the player a hit on themselves.");
	}
	if(!PlayerInfo[hitid][pContracted])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "That player hasn't been contracted.");
	}
	if(PlayerInfo[hitid][pCash] + PlayerInfo[hitid][pBank] < PlayerInfo[hitid][pContracted] / 2)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "That player's total wealth is lower than the contract price. You can't put them in debt.");
	}

	PlayerInfo[targetid][pContractTaken] = hitid;
	SendHitmanMessage(COLOR_YELLOW, "** Agency: %s has give the contract to kill %s for %s to outsider %s. **", GetPlayerRPName(playerid), GetPlayerRPName(hitid), FormatNumber(PlayerInfo[targetid][pContracted]), GetPlayerRPName(targetid));
	SendClientMessageEx(targetid, COLOR_AQUA, "You have been give a hit. You will receive %s once you have assassinated {00AA00}%s{33CCFF}.", FormatNumber(PlayerInfo[hitid][pContracted]), GetPlayerRPName(hitid));
	return 1;

}

CMD:takehit(playerid, params[])
{
	new targetid;

	if(!IsAHitman(playerid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you're not a hitman.");
	}
	if(sscanf(params, "u", targetid))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /takehit [playerid]");
	}
	if(!IsPlayerConnected(targetid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "The player specified is disconnected.");
	}
	if(targetid == playerid)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command on yourself.");
	}
	if(!PlayerInfo[targetid][pContracted])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "That player hasn't been contracted.");
	}
	if(PlayerInfo[targetid][pCash] + PlayerInfo[targetid][pBank] < PlayerInfo[targetid][pContracted] / 2)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "That player's total wealth is lower than the contract price. You can't put them in debt.");
	}

	PlayerInfo[playerid][pContractTaken] = targetid;
	SendHitmanMessage(COLOR_YELLOW, "** Agency: %s has accepted the contract to kill %s for %s. **", GetPlayerRPName(playerid), GetPlayerRPName(targetid), FormatNumber(PlayerInfo[targetid][pContracted]));
	SendClientMessageEx(playerid, COLOR_AQUA, "You have taken the hit. You will receive %s once you have assassinated {00AA00}%s{33CCFF}.", FormatNumber(PlayerInfo[targetid][pContracted]), GetPlayerRPName(targetid));
	return 1;
}

CMD:profile(playerid, params[])
{
    new targetid;

	if(!IsAHitman(playerid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you're not a hitman.");
	}
	if(sscanf(params, "u", targetid))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /profile [playerid]");
	}
	if(!IsPlayerConnected(targetid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "The player specified is disconnected.");
	}

	SendClientMessageEx(playerid, COLOR_PURPLE1, "_____ %s _____", GetPlayerRPName(targetid));
	SendClientMessageEx(playerid, COLOR_GREY2, "Gender: %s", (PlayerInfo[targetid][pGender] == 2) ? ("Female") : ("Male"));
	SendClientMessageEx(playerid, COLOR_GREY2, "Age: %i years old", PlayerInfo[targetid][pAge]);

	if(PlayerInfo[targetid][pFaction] != -1)
	{
	    SendClientMessageEx(playerid, COLOR_GREY2, "Faction: %s", FactionInfo[PlayerInfo[targetid][pFaction]][fName]);
	    SendClientMessageEx(playerid, COLOR_GREY2, "Rank: %s (%i)", FactionRanks[PlayerInfo[targetid][pFaction]][PlayerInfo[targetid][pFactionRank]], PlayerInfo[targetid][pFactionRank]);
	}
	else
	{
	    SendClientMessageEx(playerid, COLOR_GREY2, "Faction: None");
	}

	if(PlayerInfo[targetid][pContracted] > 0)
	{
		SendClientMessageEx(playerid, COLOR_GREY2, "Contract: %s", FormatNumber(PlayerInfo[targetid][pContracted]));
		SendClientMessageEx(playerid, COLOR_GREY2, "Last Contracter: %s", PlayerInfo[targetid][pContractBy]);
	}

	SendClientMessageEx(playerid, COLOR_GREY2, "Completed Hits: %i", PlayerInfo[targetid][pCompletedHits]);
	SendClientMessageEx(playerid, COLOR_GREY2, "Failed Hits: %i", PlayerInfo[targetid][pFailedHits]);
	return 1;
}

CMD:ohmembers(playerid, params[]) return callcmd::ohmalist(playerid, params);
CMD:ohmalist(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] < 8 && !PlayerInfo[playerid][pFactionMod] && !PlayerInfo[playerid][pHitmanLeader]) return 1;
	mysql_tquery(connectionID, "SELECT * FROM `users` WHERE `hitman` > 0", "OnPlayerListHMAMembers", "i", playerid);
	return 1;
}
forward OnPlayerListHMAMembers(playerid);
public OnPlayerListHMAMembers(playerid)
{
	new rows;
	cache_get_row_count(rows);
	if(rows)
	{
		new name[MAX_PLAYER_NAME], rank;
		for(new i = 0; i < rows; i++) {
			cache_get_value_name(i, "username", name);
			cache_get_value_name_int(i, "hitman", rank);
			SendClientMessageEx(playerid, COLOR_WHITE, "ID %d | Name: %s | Rank: %d", i, name, rank);
		}
	}
	return 1;
}

CMD:hmembers(playerid, params[]) return callcmd::hmalist(playerid, params);
CMD:hmalist(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] < 8 && !PlayerInfo[playerid][pFactionMod] && !PlayerInfo[playerid][pHitmanLeader])
	    return 1;

	foreach(new i : Player)
	{
	    if(IsAHitman(i))
	    {
	        SendClientMessageEx(playerid, COLOR_GREY, "ID: %i | Name: %s | Rank: %i | uID: %i", i, GetPlayerRPName(i), PlayerInfo[i][pHitman], PlayerInfo[i][pID]);
	    }
	}

	return 1;
}

CMD:moniker(playerid, params[])
{
    if(!IsAHitman(playerid))
	{
		return SendClientMessage(playerid, COLOR_GREY, "You can't use this command.");
	}
	if(PlayerInfo[playerid][pAcceptedHelp])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't enable your custom tag until you stop assisting. (/return)");
	}
	if(PlayerInfo[playerid][pAdminDuty])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't enable your custom tag until you are off admin duty.");
	}
	if(PlayerInfo[playerid][pTagType] != TAG_HMA)
	{
		new moniker[24];
		if(sscanf(params, "s[24]", moniker)) {
			SendClientMessage(playerid, COLOR_GREY, "USAGE: /moniker {FFFFFF}<display_name>");
			return 1;
		}
		if(strlen(moniker) < 3) {
			return SendClientMessage(playerid, COLOR_GREY, "Moniker must be atleast 3 characters long.");
		}
        if(PlayerInfo[playerid][pAdminDuty])
		{
	    	return SendClientMessage(playerid, COLOR_GREY, "You can't enable your tag while on admin duty.");
		}
		if(PlayerInfo[playerid][pAcceptedHelp])
		{
		    return SendClientMessage(playerid, COLOR_GREY, "You can't enable your tag while assisting someone.");
	    }
		strcpy(PlayerInfo[playerid][pMoniker], moniker);
        SetPlayerSpecialTag(playerid, TAG_HMA);
	    SendClientMessage(playerid, COLOR_AQUA, "** You have enabled the custom tag above your head.");
	}
	else
	{
		SetPlayerSpecialTag(playerid, TAG_NONE);
	    SendClientMessage(playerid, COLOR_AQUA, "** You have removed the custom tag from above your head.");
	}

	return 1;
}

CMD:hmahelp(playerid, params[]) {
	if(PlayerInfo[playerid][pHitmanLeader]) {
		SendClientMessage(playerid, COLOR_AGENCY, "LEADER: /makehitman, /makehmaleader, /ohmakick, /hmakick, /listhitman, /hmalist, /givehit");
	}
	if(PlayerInfo[playerid][pHitman] > 0) {
		SendClientMessage(playerid, COLOR_AGENCY, "MEMBER: /hma, /hmalocker, /noknife, /execute, /contracts, /denyhit, /takehit, /profile, /moniker");
		SendClientMessage(playerid, COLOR_AGENCY, "MEMBER: /plantbomb, /pickupbomb, /detonate, /mole, /ocontracts");
	}
	return 1;
}

CMD:plantbomb(playerid, params[])
{
    if(!IsAHitman(playerid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you're not a hitman.");
	}
	if(PlayerInfo[playerid][pBombs] < 1)
	{
		return SendClientMessage(playerid, COLOR_GREY, "You don't have any bombs.");
	}
	if(PlayerInfo[playerid][pPlantedBomb])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You have planted a bomb already.");
	}
    if(GetPlayerInterior(playerid) > 0 || GetPlayerVirtualWorld(playerid) > 0)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't plant a bomb inside.");
	}
	if(IsPlayerInAnyVehicle(playerid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't plant a bomb while inside of a vehicle");
	}

	GetPlayerPos(playerid, PlayerInfo[playerid][pBombX], PlayerInfo[playerid][pBombY], PlayerInfo[playerid][pBombZ]);
    ApplyAnimation(playerid, "BOMBER", "BOM_Plant", 4.1, 0, 0, 0, 0, 0);

	PlayerInfo[playerid][pPlantedBomb] = 1;
	PlayerInfo[playerid][pBombObject] = CreateDynamicObject(19602, PlayerInfo[playerid][pBombX], PlayerInfo[playerid][pBombY], PlayerInfo[playerid][pBombZ] - 1.0, 0.0, 0.0, 0.0);
	PlayerInfo[playerid][pBombs]--;

	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET bombs = %i WHERE uid = %i", PlayerInfo[playerid][pBombs], PlayerInfo[playerid][pID]);
	mysql_tquery(connectionID, queryBuffer);

	SendClientMessage(playerid, COLOR_WHITE, "** Bomb has been planted, use /detonate to make it go BOOM!");
	return 1;
}

CMD:pickupbomb(playerid, params[])
{
    if(!IsAHitman(playerid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you're not a hitman.");
	}
	if(!PlayerInfo[playerid][pPlantedBomb])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You haven't planted a bomb which you can pickup.");
	}
	if(!IsPlayerInRangeOfPoint(playerid, 3.0, PlayerInfo[playerid][pBombX], PlayerInfo[playerid][pBombY], PlayerInfo[playerid][pBombZ]))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not in range of your planted bomb.");
	}

    ApplyAnimation(playerid, "BOMBER", "BOM_Plant", 4.1, 0, 0, 0, 0, 0);
	DestroyDynamicObject(PlayerInfo[playerid][pBombObject]);

    PlayerInfo[playerid][pBombObject] = INVALID_STREAMER_ID;
	PlayerInfo[playerid][pPlantedBomb] = 0;
	PlayerInfo[playerid][pBombs]++;

	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET bombs = %i WHERE uid = %i", PlayerInfo[playerid][pBombs], PlayerInfo[playerid][pID]);
	mysql_tquery(connectionID, queryBuffer);

	SendClientMessage(playerid, COLOR_WHITE, "** You have picked up your bomb.");
	return 1;
}

CMD:detonate(playerid, params[])
{
	if(!PlayerInfo[playerid][pPlantedBomb])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You haven't planted a bomb which you can detonate.");
	}
	if(!IsPlayerInRangeOfPoint(playerid, 50.0, PlayerInfo[playerid][pBombX], PlayerInfo[playerid][pBombY], PlayerInfo[playerid][pBombZ]))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are too far away from your planted bomb.");
	}

	CreateExplosion(PlayerInfo[playerid][pBombX], PlayerInfo[playerid][pBombY], PlayerInfo[playerid][pBombZ], 11, 10.0);
    DestroyDynamicObject(PlayerInfo[playerid][pBombObject]);

	if(PlayerInfo[playerid][pContractTaken] != INVALID_PLAYER_ID && IsPlayerInRangeOfPoint(PlayerInfo[playerid][pContractTaken], 10.0, PlayerInfo[playerid][pBombX], PlayerInfo[playerid][pBombY], PlayerInfo[playerid][pBombZ]))
	{
	    SetPlayerHealth(PlayerInfo[playerid][pContractTaken], 0.0);
	    HandleContract(PlayerInfo[playerid][pContractTaken], playerid);
	}

    PlayerInfo[playerid][pBombObject] = INVALID_STREAMER_ID;
	PlayerInfo[playerid][pPlantedBomb] = 0;

	SendClientMessage(playerid, COLOR_WHITE, "** You have detonated your bomb!");
	return 1;
}

CMD:mole(playerid, params[]) // MADE BY THE ONE AND ONLY jfk!
{
 	if(!IsAHitman(playerid) && PlayerInfo[playerid][pAdmin] < 3)
 	{
		return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
 	}
 	if(isnull(params))
 	{
     	SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /mole [text]");
     	SendClientMessage(playerid, COLOR_YELLOW, "This command sends a SMS to the entire server. Abusing this command will result in heavy punishment.");
     	return 1;
 	}
	SendClientMessageToAllEx(COLOR_YELLOW, "** SMS from Satan: %s, Ph: 666 **", params);
 	return 1;
}

//copy pasta from the banlist
ShowContractList(playerid, page) {
	PlayerInfo[playerid][pBanPage] = page;
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT username, contracted, contractby FROM users WHERE contracted > 0 ORDER BY id DESC LIMIT %i, %i", (page - 1) * MAX_LISTED_BANS, MAX_LISTED_BANS);
	mysql_tquery(connectionID, queryBuffer, "ListContractedPlayers", "i", playerid);
}


CMD:ocontracts(playerid, params[])
{
    if(!IsAHitman(playerid) && PlayerInfo[playerid][pAdmin] < 2)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	new page;
	sscanf(params, "I(1)", page);

	if(page < 1)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "Page must be greater than 1 | R: [1 <= page < INT_MAX].");
	}
	page --;
	
	SendClientMessage(playerid, COLOR_PURPLE1, "_______ Contracts _______");
	
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT username, contracted, contractby FROM users WHERE contracted > 0 LIMIT %i, 10", PlayerInfo[playerid][pID], page * 10);
    mysql_tquery(connectionID, queryBuffer, "ListContractedPlayers", "ii", playerid, page);
	return 1;
}

forward ListContractedPlayers(playerid, page);
public ListContractedPlayers(playerid, page)
{
 	new
		rows,
		fields,
		player[MAX_PLAYER_NAME],
		buffer[MAX_LISTED_BANS * 64],
		contractedby[MAX_PLAYER_NAME],
		contractedPrice;

	cache_get_row_count(rows);
	cache_get_field_count(fields);

	buffer = "Name\tContract\tContracted by";
	if(!rows) return SendClientMessageEx(playerid, COLOR_GREY, "There are no contracts.");
	for (new i = 0; i < rows; i ++)
	{
		cache_get_value_name_int(i, "id", gListedItems[playerid][i]);
		cache_get_value_name(i, "username", player);
		cache_get_value_name(i, "contractby", contractedby);
		cache_get_value_name_int(i, "contracted", contractedPrice);

		if (mysql_isnull(player))
		{
			format(buffer, sizeof(buffer), "%s\n%s\t%s\t%s", buffer, player, FormatNumber(contractedPrice), contractedby);
		}
		else
		{
			format(buffer, sizeof(buffer), "%s\n%s\t%s\t%s", buffer, player, FormatNumber(contractedPrice), contractedby);
		}
	}

	if (PlayerInfo[playerid][pBanPage] > 1)
	{
		strcat(buffer, "\n<< Go Back");
	}
	if (rows == MAX_LISTED_BANS)
	{
		strcat(buffer, "\n>> Next Page");
	}
	if (!strlen(buffer))
	{
		SendClientMessageEx(playerid, COLOR_GREY, "There are no contracted players to display.");
	}
	else
	{
		Dialog_Show(playerid, ContractList, DIALOG_STYLE_TABLIST_HEADERS, "{FFFFFF}Contract List", buffer, "Select", "Cancel");
	}
	return 1;
}

Dialog:ContractList(playerid, response, listitem, inputtext[])
{
	if(PlayerInfo[playerid][pHitman] == -1) return 0; 

	if (response)
	{
		if (!strcmp(inputtext, ">> Next Page"))
		{
			ShowContractList(playerid, PlayerInfo[playerid][pBanPage] + 1);
		}
		else if (!strcmp(inputtext, "<< Go Back"))
		{
			ShowContractList(playerid, PlayerInfo[playerid][pBanPage] - 1);
		}
	}
	return 1;
}
