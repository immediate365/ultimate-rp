
// ---------------------------------------
#define CREATEDUFFLEBAG
#define MAX_DUFFLEBAGS 				200
#define MAX_DUFFLEBAG_WEAPONS		7
#define MAX_DUFFLEBAG_MATERIALS		25000
#define MAX_DUFFLEBAG_MONEY			1000000 
#define MAX_DUFFLEBAG_DRUGS			750		
#define DUFFLEBAG_DISAPPEAR_TIME	600		
#define DUFFLEBAG_COOLDOWN			1200
//----------------------------------------

enum dufflebaginfo
{
	dfID,
	bool:dfCreated, // is the dufflebag ID in use?
	bool:dfDropped, // is the dufflebag currently on the ground?
	bool:dfHold, 	// is the dufflebag currently being held?
	Float:dfPos[3], // position X, Y and Z if on the ground
	Text3D:dfText,	// 3d label of the duffle
	dfPlayer,		// playerid of the duffle (it's possible that there is not)
	dfObject,		// objectid of the duffle
	dfTimer,		// timer to auto remove the dufflebag if it's removed

	/* Dufflebag Items */
	dfWeapon[MAX_DUFFLEBAG_WEAPONS],	// 7 slots for weapons
	dfMaterials, 	// materials storage
	dfMoney,		// money storage

	dfWorld,
	dfInterior,

	/* Drugs */
	dfCocaine,
	dfMeth,
	dfCannabis,
	dfEcstasy,
	dfPainkillers,
};

new DuffleBag[MAX_DUFFLEBAGS][dufflebaginfo];
new bool:holdingDufflebag[MAX_PLAYERS];		// is a player holding a dufflebag
new holdingDufflebagID[MAX_PLAYERS]; 		// the ID of the dufflebag that a player is holding



//-----------------------------------------------
forward IsDisallowedWeapon(playerid);
public IsDisallowedWeapon(playerid)
{
	new weaponid = GetPlayerWeapon(playerid);
	switch(weaponid)
	{
		case WEAPON_CHAINSAW: 			return 1; // chainsaw
		case WEAPON_GRENADE: 			return 1; //grenade
		case WEAPON_TEARGAS: 			return 1; // tear gas
		case WEAPON_MOLTOV: 			return 1; // molotov
		case WEAPON_FLAMETHROWER: 		return 1; // flamethrower
		case WEAPON_SATCHEL: 			return 1; // satchel charge (C4)
		case WEAPON_BOMB:				return 1; // detonator of C4
		case WEAPON_SPRAYCAN: 			return 1; // spraycan
		case WEAPON_FIREEXTINGUISHER: 	return 1; // fire extinguisher
	}
	return 0;
}
forward DufflebagTimer(duffleid);
public DufflebagTimer(duffleid)
{
	DeleteDuffleBag(duffleid);
	return 1;
}
//------------------------------------------------

IsPlayerHoldingDuffleBag(playerid) // is the player holding a duffle bag?
{
	if(holdingDufflebag[playerid] != false) return 1;
	return 0;
}

HoldingDufflebagID(playerid) // the ID of the duffle bag that the player is holding
{
	return holdingDufflebagID[playerid];
}
/*
IsAllowedDuffleFaction(playerid) // this makes sure the player is in PD, FBI or SANG, in order to forcefully take a duffle bag from another player (must be restrained)
{
	if(GetFactionType(playerid) == FACTION_POLICE || GetFactionType(playerid) == FACTION_FEDERAL) return 1;
	return 0;
}*/
/*
ShowPlayerDuffleContents(playerid, duffleid)
{
	SendClientMessage(playerid, COLOR_WHITE, "Duffle bag Contents:");

	new msg[128], weapname[40];
	for(new i = 0; i < MAX_DUFFLEBAG_WEAPONS; i++)
	{
		if(DuffleBag[duffleid][dfWeapon][i] == 0) // if the weapon id in that slot is 0, which means it's not used
		{
			format(msg, sizeof(msg), "Slot %d: None", i); // display the slot ID of that weapon slot
			SendClientMessage(playerid, COLOR_GREY, msg);
		}
		else // if there's a weapon, display its slot and name
		{
			GetWeaponName(DuffleBag[duffleid][dfWeapon][i], weapname, sizeof(weapname)); // get that weapon's name
			format(msg, sizeof(msg), "Slot %d: %s", i, weapname); // display the slot ID of that weapon and tell the player what weapon it is
			SendClientMessage(playerid, COLOR_GREY, msg);
		}
	}

	format(msg, sizeof(msg), "Materials: %d", DuffleBag[duffleid][dfMaterials]);
	SendClientMessage(playerid, COLOR_GREY, msg);
	format(msg, sizeof(msg), "Money: $%d", DuffleBag[duffleid][dfMoney]);
	SendClientMessage(playerid, COLOR_GREY, msg);
	format(msg, sizeof(msg), "Cocaine: %d.0g", DuffleBag[duffleid][dfCocaine]);
	SendClientMessage(playerid, COLOR_GREY, msg);
	format(msg, sizeof(msg), "Meth: %d.0g", DuffleBag[duffleid][dfMeth]);
	SendClientMessage(playerid, COLOR_GREY, msg);
	format(msg, sizeof(msg), "Weed: %d.0g", DuffleBag[duffleid][dfCannabis]);
	SendClientMessage(playerid, COLOR_GREY, msg);
	format(msg, sizeof(msg), "Ecstasy: %d.0g", DuffleBag[duffleid][dfEcstasy]);
	SendClientMessage(playerid, COLOR_GREY, msg);
	format(msg, sizeof(msg), "Painkillers: %d.0", DuffleBag[duffleid][dfPainkillers]);
	SendClientMessage(playerid, COLOR_GREY, msg);
	return 1;
}
*/
/*
IsPlayerNearDuffle(playerid)
{
	new duffleid = -1;
	for(new i = 0; i < MAX_DUFFLEBAGS; i++)
	{
		// dfDropped is checked as well, just in case, to make sure it's on the ground.
		if(IsPlayerInRangeOfPoint(playerid, 3, DuffleBag[i][dfPos][0], DuffleBag[i][dfPos][1], DuffleBag[i][dfPos][2]) && DuffleBag[i][dfDropped])
		{
			duffleid = i;
			break;
		}
	}
	return duffleid;
}
*/
/*
CreateDuffleBag()
{
	
	dfID,
	bool:dfCreated, // is the dufflebag ID in use?
	bool:dfDropped, // is the dufflebag currently on the ground?
	bool:dfHold, 	// is the dufflebag currently being held?
	Float:dfPos[3], // position X, Y and Z if on the ground
	Text3D:dfText,	// 3d label of the duffle
	dfPlayer,		// playerid of the duffle (it's possible that there is not)
	dfObject,		// objectid of the duffle
	dfTimer,		// timer to auto remove the dufflebag if it's removed
 
	dfWeapon[MAX_DUFFLEBAG_WEAPONS],	// 7 slots for weapons
	dfMaterials, 	// materials storage
	dfMoney,		// money storage

 
	dfCocaine,
	dfMeth,
	dfCannabis,
	dfEcstasy,
	dfPainkillers,
	
	new duffleid = -1;
	for(new i = 0; i < MAX_DUFFLEBAGS; i++)
	{
		if(DuffleBag[i][dfCreated]) continue;

		DuffleBag[i][dfCreated] = true;
 
		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO `dufflebags` (weapon_0, weapon_1, weapon_2, weapon_3, weapon_4, weapon_5, weapon_6) VALUES ('0', '0', '0', '0', '0', '0', '0')");
		mysql_tquery(connectionID, queryBuffer, "OnDuffleBagCreated", "i", i);		
		duffleid = i;
		break;
	}
	return duffleid;
}
*/

forward LoadPlayerDuffleBags(playerid);
public LoadPlayerDuffleBags(playerid)
{
	new rows;
    cache_get_row_count(rows);
	new lilstring[50];
	if(rows)
	{
		for(new i = 0; i < rows; i++)
		{
			DuffleBag[i][dfCreated] = true;
			DuffleBag[i][dfDropped] = false;
			DuffleBag[i][dfObject] = INVALID_STREAMER_ID;
			DuffleBag[i][dfPlayer] = PlayerInfo[playerid][pID];
			DuffleBag[i][dfID] = cache_get_field_content_int(i, "id");
			DuffleBag[i][dfMaterials] = cache_get_field_content_int(i, "materials");
			DuffleBag[i][dfMeth] = cache_get_field_content_int(i, "meth");
			DuffleBag[i][dfMoney] = cache_get_field_content_int(i, "money");
			DuffleBag[i][dfEcstasy] = cache_get_field_content_int(i, "ecstasy");
			DuffleBag[i][dfCannabis] = cache_get_field_content_int(i, "weed");
			DuffleBag[i][dfPainkillers] = cache_get_field_content_int(i, "painkillers");

			for(new e = 0; e < MAX_DUFFLEBAG_WEAPONS; e++)
			{
				format(lilstring, sizeof(lilstring), "weapon_%d", e);
				DuffleBag[i][dfWeapon][e] = cache_get_field_content_int(i, lilstring);
			}
			AttachDufflebagToPlayer(playerid, i);
		}
	}
}

SaveDuffleBag(duffleid)
{
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `dufflebags` SET materials = %d, \
																  meth = %d, weed = %d, ecstasy = %d, painkillers = %d, \
																  money = %d, world = %d, interior = %d, dropped = %d, owner = %d WHERE id = %d", DuffleBag[duffleid][dfMaterials], DuffleBag[duffleid][dfMeth]
																  , DuffleBag[duffleid][dfCannabis], DuffleBag[duffleid][dfEcstasy]
																  , DuffleBag[duffleid][dfPainkillers], DuffleBag[duffleid][dfMoney]
																  , DuffleBag[duffleid][dfWorld], DuffleBag[duffleid][dfInterior], DuffleBag[duffleid][dfDropped]
																  , DuffleBag[duffleid][dfPlayer], DuffleBag[duffleid][dfID]);
	mysql_tquery(connectionID, queryBuffer);

	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `dufflebags` SET `pos_x` = '%f', `pos_y` = '%f', `pos_z` = '%f' WHERE id = %d", DuffleBag[duffleid][dfPos][0], DuffleBag[duffleid][dfPos][1], DuffleBag[duffleid][dfPos][2], DuffleBag[duffleid][dfID]);
	mysql_tquery(connectionID, queryBuffer);
}

forward LoadDroppedDuffleBags();
public LoadDroppedDuffleBags()
{
	new rows;
    cache_get_row_count(rows);
	new lilstring[50];
	for(new i = 0; i < rows; i++)
	{
		DuffleBag[i][dfCreated] = true;
		DuffleBag[i][dfDropped] = true;
		DuffleBag[i][dfID] = cache_get_field_content_int(i, "id");
		DuffleBag[i][dfMaterials] = cache_get_field_content_int(i, "materials");
		DuffleBag[i][dfMeth] = cache_get_field_content_int(i, "meth");
		DuffleBag[i][dfMoney] = cache_get_field_content_int(i, "money");
		DuffleBag[i][dfEcstasy] = cache_get_field_content_int(i, "ecstasy");
		DuffleBag[i][dfCannabis] = cache_get_field_content_int(i, "weed");
		DuffleBag[i][dfPainkillers] = cache_get_field_content_int(i, "painkillers");
		cache_get_value_name_float(i, "pos_x", DuffleBag[i][dfPos][0]);
		cache_get_value_name_float(i, "pos_y", DuffleBag[i][dfPos][1]);
		cache_get_value_name_float(i, "pos_z", DuffleBag[i][dfPos][2]);
		DuffleBag[i][dfWorld] = cache_get_field_content_int(i, "world");
		DuffleBag[i][dfInterior] = cache_get_field_content_int(i, "int");
		for(new e = 0; e < MAX_DUFFLEBAG_WEAPONS; e++)
		{
			format(lilstring, sizeof(lilstring), "weapon_%d", e);
			DuffleBag[i][dfWeapon][e] = cache_get_field_content_int(i, lilstring);
		}
		DropDufflebagEx(i);
	}
}

forward OnDuffleBagCreated(duffleid);
public OnDuffleBagCreated(duffleid)
{
	DuffleBag[duffleid][dfID] = cache_insert_id();
}

DeleteDuffleBag(duffleid)
{
	/* We're resetting ALL of the dufflebag's variables since the ID might be
		used again and therefore we wouldn't want it to keep previous data.	*/

	DestroyDynamicObject(DuffleBag[duffleid][dfObject]);

	DuffleBag[duffleid][dfCreated] = false;
	DuffleBag[duffleid][dfDropped] = false;
	DuffleBag[duffleid][dfHold] = false;
	DuffleBag[duffleid][dfPos][0] = 0;
	DuffleBag[duffleid][dfPos][1] = 0;
	DuffleBag[duffleid][dfPos][2] = 0;
	DuffleBag[duffleid][dfPlayer] = -1;
	DuffleBag[duffleid][dfObject] = INVALID_OBJECT_ID;
	KillTimer(DuffleBag[duffleid][dfTimer]);
	DestroyDynamic3DTextLabel(DuffleBag[duffleid][dfText]);
	for(new i = 0; i < MAX_DUFFLEBAG_WEAPONS; i++)
	{
		DuffleBag[duffleid][dfWeapon][i] = 0;
	}
	DuffleBag[duffleid][dfMaterials] = 0;
	DuffleBag[duffleid][dfMoney] = 0;
	DuffleBag[duffleid][dfCocaine] = 0;
	DuffleBag[duffleid][dfMeth] = 0;
	DuffleBag[duffleid][dfCannabis] = 0;
	DuffleBag[duffleid][dfEcstasy] = 0;
	DuffleBag[duffleid][dfPainkillers] = 0;
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "DELETE FROM `dufflebags` WHERE id = %d", DuffleBag[duffleid][dfID]);
	mysql_tquery(connectionID, queryBuffer);
	return 1;
}

AttachDufflebagToPlayer(playerid, duffleid)
{
	holdingDufflebag[playerid] = true;
	holdingDufflebagID[playerid] = duffleid;
	SetPlayerAttachedObject(playerid, 9, 11745, 5, 0.175999, -0.038000, 0.020999, 0, -96.099967, 98.399986, 1.0, 1.0, 1.0);
	DuffleBag[duffleid][dfHold] = true;
	DuffleBag[duffleid][dfPlayer] = PlayerInfo[playerid][pID];
	DuffleBag[duffleid][dfDropped] = false;
	if(IsValidDynamic3DTextLabel(DuffleBag[duffleid][dfText])) DestroyDynamic3DTextLabel(DuffleBag[duffleid][dfText]);

	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `dufflebags` SET owner = %d WHERE id = %d", PlayerInfo[playerid][pID], DuffleBag[duffleid][dfID]);
	mysql_tquery(connectionID, queryBuffer);
	return 1;
}

RemoveDufflebagFromPlayer(playerid, duffleid)
{
	holdingDufflebag[playerid] = false;
	holdingDufflebagID[playerid] = -1;
	RemovePlayerAttachedObject(playerid, 9);
	DuffleBag[duffleid][dfHold] = false;
	DuffleBag[duffleid][dfPlayer] = -1;
	return 1;
}
DropDufflebagEx(duffleid)
{

	DuffleBag[duffleid][dfDropped] = true;
	DuffleBag[duffleid][dfObject] = CreateDynamicObject(11745, DuffleBag[duffleid][dfPos][0], DuffleBag[duffleid][dfPos][1], DuffleBag[duffleid][dfPos][2], 0, 0, 5.22000, DuffleBag[duffleid][dfWorld], DuffleBag[duffleid][dfInterior], -1, 100.0);
	DuffleBag[duffleid][dfTimer] = SetTimerEx("DufflebagTimer", DUFFLEBAG_DISAPPEAR_TIME * 1000, false, "i", duffleid);	// 1 seconds (1000 miliseconds) multiplied by the seconds defined to remove a dufflebag.
	DuffleBag[duffleid][dfText] = CreateDynamic3DTextLabel("{FF5E5A}Duffle Bag\n{FFFFFF}/dufflebag pickup", -1, DuffleBag[duffleid][dfPos][0], DuffleBag[duffleid][dfPos][1], DuffleBag[duffleid][dfPos][2]+0.3, 5);
	return 1;
}

DropDufflebag(playerid, duffleid)
{
	if(PlayerInfo[playerid][pInjured])
	{
		DuffleBag[duffleid][dfPos][0] = PlayerInfo[playerid][pPosX];
		DuffleBag[duffleid][dfPos][1] = PlayerInfo[playerid][pPosY];
		DuffleBag[duffleid][dfPos][2] = PlayerInfo[playerid][pPosZ]-1;
	}
	else
	{
		new Float: newpos[3];
		GetPlayerPos(playerid, newpos[0], newpos[1], newpos[2]);
		DuffleBag[duffleid][dfPos][0] = newpos[0];
		DuffleBag[duffleid][dfPos][1] = newpos[1];
		DuffleBag[duffleid][dfPos][2] = newpos[2]-0.78; // -0.78 to make sure it's on the ground
	}
	DuffleBag[duffleid][dfWorld] = GetPlayerVirtualWorld(playerid);
	DuffleBag[duffleid][dfInterior] = GetPlayerInterior(playerid);

	RemoveDufflebagFromPlayer(playerid, duffleid);
	DuffleBag[duffleid][dfDropped] = true;
	DuffleBag[duffleid][dfObject] = CreateDynamicObject(11745, DuffleBag[duffleid][dfPos][0], DuffleBag[duffleid][dfPos][1], DuffleBag[duffleid][dfPos][2], 0, 0, 5.22000, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid), -1, 100.0);
	DuffleBag[duffleid][dfTimer] = SetTimerEx("DufflebagTimer", DUFFLEBAG_DISAPPEAR_TIME * 1000, false, "i", duffleid);	// 1 seconds (1000 miliseconds) multiplied by the seconds defined to remove a dufflebag.
	DuffleBag[duffleid][dfText] = CreateDynamic3DTextLabel("{FF5E5A}Duffle Bag\n{FFFFFF}/dufflebag pickup", -1, DuffleBag[duffleid][dfPos][0], DuffleBag[duffleid][dfPos][1], DuffleBag[duffleid][dfPos][2]+0.3, 5);
	SaveDuffleBag(duffleid);
	return 1;
}
//-------------------------------------------------------
/*
CMD:dufflebag(playerid, params[])
{
    if(!PlayerUseAnims(playerid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You're currently unable to use this command at this moment.");
	}
	if(PlayerInfo[playerid][pHours] < 2) return SendClientMessage(playerid, COLOR_GREY, "You must play for at least 2 hours before you can get a duffle bag.");
	new action[2][32], slot, amount;
	if(sscanf(params, "s[32] ", action[0]))
	{
		SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag [name]");
		if(IsAllowedDuffleFaction(playerid)) SendClientMessage(playerid, COLOR_GREY, "Available names: pickup, check, deposit, withdraw, show, drop, give, take");
		else SendClientMessage(playerid, COLOR_GREY, "Available names: pickup, check, deposit, withdraw, show, drop, give");
		return 1;
	}

	if(!strcmp(action[0], "pickup", true))
	{
		if(IsPlayerHoldingDuffleBag(playerid)) return SendClientMessage(playerid, COLOR_GREY, "You already have a duffle bag in hand.");
		if(PlayerInfo[playerid][pInjured]) return SendClientMessage(playerid, COLOR_GREY, "You can not do this right now.");
		new duffleid = IsPlayerNearDuffle(playerid);
		if(duffleid == -1) return SendClientMessage(playerid, COLOR_GREY, "You are not near a duffle bag that you can pick up.");
		DestroyDynamicObject(DuffleBag[duffleid][dfObject]);
		AttachDufflebagToPlayer(playerid, duffleid);
		DuffleBag[duffleid][dfDropped] = false;
		KillTimer(DuffleBag[duffleid][dfTimer]);
		SaveDuffleBag(duffleid);
		SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s picks up a duffle bag.", GetPlayerRPName(playerid, 1));

		PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
	}
	else if(!strcmp(action[0], "check", true))
	{
		// duffleid is a dufflebag that's on ground near the player, however we prioritize the dufflebag that the player is holding
		new duffleid = IsPlayerNearDuffle(playerid);

		if(IsPlayerHoldingDuffleBag(playerid)) ShowPlayerDuffleContents(playerid, HoldingDufflebagID(playerid));
		else if(duffleid != -1) ShowPlayerDuffleContents(playerid, duffleid);
		else SendClientMessage(playerid, COLOR_GREY, "You are not near a duffle bag, or do not have one in hand.");
	}
	else if(!strcmp(action[0], "deposit", true))
	{
		if(!IsPlayerHoldingDuffleBag(playerid)) return SendClientMessage(playerid, COLOR_GREY, "You are not holding a duffle bag.");
		if(sscanf(params, "s[32] s[32] ", action[0], action[1]))
		{
			SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag deposit [item]");
			SendClientMessage(playerid, COLOR_GREY, "Available Items: weapon, materials, money, cocaine, meth, cannabis, ecstasy, painkillers");
			return 1;
		}

		new duffleid = HoldingDufflebagID(playerid);

		if(!strcmp(action[1], "weapon", true))
		{
 
			if(PlayerInfo[playerid][pHours] < 2) return SendClientMessage(playerid, COLOR_GREY, "You must play for at least 2 hours before you can use this.");
			if(GetPlayerWeapon(playerid) == 0) return SendClientMessage(playerid, COLOR_GREY, "You are not holding any weapon.");
			if(IsDisallowedWeapon(playerid)) return SendClientMessage(playerid, COLOR_GREY, "You may not store this weapon.");
			if(IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, COLOR_GREY, "You can't do this in a vehicle.");
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], slot))
			{
				SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag deposit weapon [slot]");
			}			
			if(slot >= MAX_DUFFLEBAG_WEAPONS || slot < 0)
			{
				new msg[70];
				format(msg, sizeof(msg), "Invalid slot (slots 0-%d).", MAX_DUFFLEBAG_WEAPONS-1);
				return SendClientMessage(playerid, COLOR_GREY, msg);
			}
			new getweap = GetScriptWeapon(playerid);
			if(!PlayerHasWeapon(playerid, getweap))
			{
				SendAdminMessage(COLOR_LIGHTRED, "{FF0000}AdmWarning{FFFFFF}: %s has attempted to duffle bag store a fake weapon.", GetPlayerRPName(playerid, 0));
				return SendClientMessage(playerid, COLOR_GREY, "You are not carrying a weapon.");
			}
			if(factionWeapons[playerid][weaponSlotIDs[getweap]] >= 0)
			{
				return SendClientMessage(playerid, COLOR_GREY, "This weapon belongs to a faction and cannot be deposited.");
			}
			if(DuffleBag[duffleid][dfWeapon][slot] != 0) return SendClientMessage(playerid, COLOR_GREY, "There is already a weapon in that slot.");

			DuffleBag[duffleid][dfWeapon][slot] = GetPlayerWeapon(playerid);
			RemovePlayerWeapon(playerid, getweap);
			SetPlayerArmedWeapon(playerid, 0);
			new weapname[40];
			GetWeaponName(getweap, weapname, sizeof(weapname));
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s puts their %s inside of their duffle bag.", GetPlayerRPName(playerid, 1), weapname);
			SaveDuffleBag(duffleid);
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
		else if(!strcmp(action[1], "materials", true))
		{
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], amount)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag deposit materials [amount]");
			if(amount <= 0) return SendClientMessage(playerid, COLOR_GREY, "Invalid amount.");
			if(amount > PlayerInfo[playerid][pMaterials]) return SendClientMessage(playerid, COLOR_GREY, "You don't have that many materials on you.");
			new mats = DuffleBag[duffleid][dfMaterials];
			new calc = mats + amount;
			new str[128];
			if(calc > MAX_DUFFLEBAG_MATERIALS)
			{
				format(str, sizeof(str), "The duffle bag can only carry %d materials.", MAX_DUFFLEBAG_MATERIALS);
				return SendClientMessage(playerid, COLOR_GREY, str);
			}

			DuffleBag[duffleid][dfMaterials] += amount;
			PlayerInfo[playerid][pMaterials] -= amount;
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s puts some materials inside of their duffle bag.", GetPlayerRPName(playerid, 1));
			SaveDuffleBag(duffleid);

			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
		else if(!strcmp(action[1], "money", true))
		{
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], amount)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag deposit money [amount]");
			if(amount <= 0) return SendClientMessage(playerid, COLOR_GREY, "Invalid amount.");
			if(amount > PlayerInfo[playerid][pCash]) return SendClientMessage(playerid, COLOR_GREY, "You don't have that much money on you.");

			new cash = DuffleBag[duffleid][dfMoney];
			new calc = cash + amount;

			new str[128];
			if(calc > MAX_DUFFLEBAG_MONEY)
			{
				format(str, sizeof(str), "The duffle bag can only carry $%d money.", MAX_DUFFLEBAG_MONEY);
				return SendClientMessage(playerid, COLOR_GREY, str);
			}
			DuffleBag[duffleid][dfMoney] += amount;
			GivePlayerCash(playerid, -amount);
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s puts some money inside of their duffle bag.", GetPlayerRPName(playerid, 1));
			SaveDuffleBag(duffleid);
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
		else if(!strcmp(action[1], "cocaine", true))
		{
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], amount)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag deposit cocaine [amount]");
			if(amount <= 0) return SendClientMessage(playerid, COLOR_GREY, "Invalid amount.");
			if(amount > PlayerInfo[playerid][pCocaine]) return SendClientMessage(playerid, COLOR_GREY, "You don't have that much cocaine on you.");

			new cocaine = DuffleBag[duffleid][dfCocaine];
			new calc = cocaine + amount;

			new str[128];
			if(calc > MAX_DUFFLEBAG_DRUGS)
			{
				format(str, sizeof(str), "The duffle bag can only carry %d.0g cocaine.", MAX_DUFFLEBAG_DRUGS);
				return SendClientMessage(playerid, COLOR_GREY, str);
			}
			DuffleBag[duffleid][dfCocaine] += amount;
			PlayerInfo[playerid][pCocaine] -= amount;
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s puts some cocaine inside of their duffle bag.", GetPlayerRPName(playerid, 1));
			SaveDuffleBag(duffleid);
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
		else if(!strcmp(action[1], "meth", true))
		{
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], amount)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag deposit meth [amount]");
			if(amount <= 0) return SendClientMessage(playerid, COLOR_GREY, "Invalid amount.");
			if(amount > PlayerInfo[playerid][pMeth]) return SendClientMessage(playerid, COLOR_GREY, "You don't have that much meth on you.");

			new meth = DuffleBag[duffleid][dfMeth];
			new calc = meth + amount;

			new str[128];
			if(calc > MAX_DUFFLEBAG_DRUGS)
			{
				format(str, sizeof(str), "The duffle bag can only carry %d.0g meth.", MAX_DUFFLEBAG_DRUGS);
				return SendClientMessage(playerid, COLOR_GREY, str);
			}
			DuffleBag[duffleid][dfMeth] += amount;
			PlayerInfo[playerid][pMeth] -= amount;
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s puts some meth inside of their duffle bag.", GetPlayerRPName(playerid, 1));
			SaveDuffleBag(duffleid);
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
		else if(!strcmp(action[1], "cannabis", true) || !strcmp(action[1], "weed", true))
		{
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], amount)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag deposit cannabis [amount]");
			if(amount <= 0) return SendClientMessage(playerid, COLOR_GREY, "Invalid amount.");
			if(amount > PlayerInfo[playerid][pWeed]) return SendClientMessage(playerid, COLOR_GREY, "You don't have that much cannabis on you.");

			new cannabis = DuffleBag[duffleid][dfCannabis];
			new calc = cannabis + amount;

			new str[128];
			if(calc > MAX_DUFFLEBAG_DRUGS)
			{
				format(str, sizeof(str), "The duffle bag can only carry %d.0g cannabis.", MAX_DUFFLEBAG_DRUGS);
				return SendClientMessage(playerid, COLOR_GREY, str);
			}
			DuffleBag[duffleid][dfCannabis] += amount;
			PlayerInfo[playerid][pWeed] -= amount;
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s puts some cannabis inside of their duffle bag.", GetPlayerRPName(playerid, 1));
			SaveDuffleBag(duffleid);
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
		else if(!strcmp(action[1], "ecstasy", true))
		{
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], amount)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag deposit ecstasy [amount]");
			if(amount <= 0) return SendClientMessage(playerid, COLOR_GREY, "Invalid amount.");
			if(amount > PlayerInfo[playerid][pEcstasy]) return SendClientMessage(playerid, COLOR_GREY, "You don't have that much ecstasy on you.");

			new ecstasy = DuffleBag[duffleid][dfEcstasy];
			new calc = ecstasy + amount;

			new str[128];
			if(calc > MAX_DUFFLEBAG_DRUGS)
			{
				format(str, sizeof(str), "The duffle bag can only carry %d.0g ecstasy.", MAX_DUFFLEBAG_DRUGS);
				return SendClientMessage(playerid, COLOR_GREY, str);
			}
			DuffleBag[duffleid][dfEcstasy] += amount;
			PlayerInfo[playerid][pEcstasy] -= amount;
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s puts some ecstasy inside of their duffle bag.", GetPlayerRPName(playerid, 1));
			SaveDuffleBag(duffleid);
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
		else if(!strcmp(action[1], "painkillers", true))
		{
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], amount)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag deposit painkillers [amount]");
			if(amount <= 0) return SendClientMessage(playerid, COLOR_GREY, "Invalid amount.");
			if(amount > PlayerInfo[playerid][pPainkillers]) return SendClientMessage(playerid, COLOR_GREY, "You don't have that much painkillers on you.");

			new painkillers = DuffleBag[duffleid][dfPainkillers];
			new calc = painkillers + amount;

			new str[128];
			if(calc > MAX_DUFFLEBAG_DRUGS)
			{
				format(str, sizeof(str), "The duffle bag can only carry %d painkillers.", MAX_DUFFLEBAG_DRUGS);
				return SendClientMessage(playerid, COLOR_GREY, str);
			}
			DuffleBag[duffleid][dfPainkillers] += amount;
			PlayerInfo[playerid][pPainkillers] -= amount;
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s puts some painkillers inside of their duffle bag.", GetPlayerRPName(playerid, 1));
			SaveDuffleBag(duffleid);
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
	}
	else if(!strcmp(action[0], "withdraw", true))
	{
		if(!IsPlayerHoldingDuffleBag(playerid)) return SendClientMessage(playerid, COLOR_GREY, "You are not holding a duffle bag.");
		if(sscanf(params, "s[32] s[32] ", action[0], action[1]))
		{
			SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag withdraw [item]");
			SendClientMessage(playerid, COLOR_GREY, "Available Items: weapon, materials, money, cocaine, meth, cannabis, ecstasy, painkillers");
			return 1;
		}
		new duffleid = HoldingDufflebagID(playerid);
		if(!strcmp(action[1], "weapon", true))
		{
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], slot)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag withdraw weapon [slot]");
			if(PlayerInfo[playerid][pHours] < 2) return SendClientMessage(playerid, COLOR_GREY, "You must play for at least 2 hours before you can use this.");
			if(IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, COLOR_GREY, "You can't do this in a vehicle.");
			if(slot >= MAX_DUFFLEBAG_WEAPONS || slot < 0)
			{
				new msg[70];
				format(msg, sizeof(msg), "Invalid slot (slots 0-%d).", MAX_DUFFLEBAG_WEAPONS-1);
				return SendClientMessage(playerid, COLOR_GREY, msg);
			}
			if(DuffleBag[duffleid][dfWeapon][slot] == 0) return SendClientMessage(playerid, COLOR_GREY, "There is no weapon in that slot.");
			GivePlayerWeaponEx(playerid, DuffleBag[duffleid][dfWeapon][slot]);
			SetPlayerArmedWeapon(playerid, DuffleBag[duffleid][dfWeapon][slot]);
			new weapname[40];
			GetWeaponName(DuffleBag[duffleid][dfWeapon][slot], weapname, sizeof(weapname));
			DuffleBag[duffleid][dfWeapon][slot] = 0;
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s takes a %s from their duffle bag.", GetPlayerRPName(playerid, 1), weapname);
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
		else if(!strcmp(action[1], "materials", true))
		{
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], amount)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag withdraw materials [amount]");
			if(amount <= 0) return SendClientMessage(playerid, COLOR_GREY, "Invalid amount.");
			if(amount > DuffleBag[duffleid][dfMaterials]) return SendClientMessage(playerid, COLOR_GREY, "The duffle bag doesn't have that much materials.");

			DuffleBag[duffleid][dfMaterials] -= amount;
			PlayerInfo[playerid][pMaterials] += amount;
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s withdraws some materials from the dufflebag.", GetPlayerRPName(playerid, 1));
			SaveDuffleBag(duffleid);
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
		else if(!strcmp(action[1], "money", true))
		{
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], amount)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag deposit money [amount]");
			if(amount <= 0) return SendClientMessage(playerid, COLOR_GREY, "Invalid amount.");
			if(amount > DuffleBag[duffleid][dfMoney]) return SendClientMessage(playerid, COLOR_GREY, "The duffle bag doesn't have that much money.");
			DuffleBag[duffleid][dfMoney] -= amount;
			GivePlayerCash(playerid, amount);
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s takes some money from their duffle bag.", GetPlayerRPName(playerid, 1));
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
		else if(!strcmp(action[1], "cocaine", true))
		{
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], amount)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag withdraw cocaine [amount]");
			if(amount <= 0) return SendClientMessage(playerid, COLOR_GREY, "Invalid amount.");
			if(amount > DuffleBag[duffleid][dfCocaine]) return SendClientMessage(playerid, COLOR_GREY, "The duffle bag doesn't have that much cocaine.");



			DuffleBag[duffleid][dfCocaine] -= amount;
			PlayerInfo[playerid][pCocaine] += amount;
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s takes some cocaine from their duffle bag.", GetPlayerRPName(playerid, 1));
			SaveDuffleBag(duffleid);
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
		else if(!strcmp(action[1], "meth", true))
		{
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], amount)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag withdraw meth [amount]");
			if(amount <= 0) return SendClientMessage(playerid, COLOR_GREY, "Invalid amount.");
			if(amount > DuffleBag[duffleid][dfMeth]) return SendClientMessage(playerid, COLOR_GREY, "The duffle bag doesn't have that much meth.");

			DuffleBag[duffleid][dfMeth] -= amount;
			PlayerInfo[playerid][pMeth] += amount;
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s takes some meth from their duffle bag.", GetPlayerRPName(playerid, 1));

			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
		else if(!strcmp(action[1], "cannabis", true))
		{
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], amount)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag withdraw cannabis [amount]");
			if(amount <= 0) return SendClientMessage(playerid, COLOR_GREY, "Invalid amount.");
			if(amount > DuffleBag[duffleid][dfCannabis]) return SendClientMessage(playerid, COLOR_GREY, "The duffle bag doesn't have that much cannabis.");
			DuffleBag[duffleid][dfCannabis] -= amount;
			PlayerInfo[playerid][pWeed] += amount;
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s takes some cannabis from their duffle bag.", GetPlayerRPName(playerid, 1));
 			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
		else if(!strcmp(action[1], "ecstasy", true))
		{
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], amount)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag withdraw ecstasy [amount]");
			if(amount <= 0) return SendClientMessage(playerid, COLOR_GREY, "Invalid amount.");
			if(amount > DuffleBag[duffleid][dfEcstasy]) return SendClientMessage(playerid, COLOR_GREY, "The duffle bag doesn't have that much ecstasy.");


			DuffleBag[duffleid][dfEcstasy] -= amount;
			PlayerInfo[playerid][pEcstasy] += amount;
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s takes some ecstasy from their duffle bag.", GetPlayerRPName(playerid, 1));
			SaveDuffleBag(duffleid);
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
		else if(!strcmp(action[1], "painkillers", true))
		{
			if(sscanf(params, "s[32] s[32] i", action[0], action[1], amount)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag withdraw painkillers [amount]");
			if(amount <= 0) return SendClientMessage(playerid, COLOR_GREY, "Invalid amount.");
			if(amount > DuffleBag[duffleid][dfPainkillers]) return SendClientMessage(playerid, COLOR_GREY, "The duffle bag doesn't have that much painkillers.");


			DuffleBag[duffleid][dfPainkillers] -= amount;
			PlayerInfo[playerid][pPainkillers] += amount;
			SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s takes some painkillers from their duffle bag.", GetPlayerRPName(playerid, 1));
			SaveDuffleBag(duffleid);
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		}
	}
	else if(!strcmp(action[0], "show", true))
	{
		if(!IsPlayerHoldingDuffleBag(playerid)) return SendClientMessage(playerid, COLOR_GREY, "You do not have a duffle bag in hand.");
		new target;
		if(sscanf(params, "s[32] u", action[0], target)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag show [PartOfName/playerid]");
		if(!IsPlayerConnected(target) || target == INVALID_PLAYER_ID) return SendClientMessage(playerid, COLOR_GREY, "Invalid player.");
		if(!IsPlayerInRangeOfPlayer(3, playerid, target)) return SendClientMessage(playerid, COLOR_GREY, "You are not near that player.");

		ShowPlayerDuffleContents(target, HoldingDufflebagID(playerid));
		SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s shows %s their duffle bag content.", GetPlayerRPName(playerid, 1), GetPlayerRPName(target, 1));

	}
	else if(!strcmp(action[0], "drop", true))
	{
		if(!IsPlayerHoldingDuffleBag(playerid)) return SendClientMessage(playerid, COLOR_GREY, "You do not have a duffle bag in hand.");
		
		DropDufflebag(playerid, HoldingDufflebagID(playerid));
		SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s drops a duffle bag.", GetPlayerRPName(playerid, 1));
		PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		SaveDuffleBag(HoldingDufflebagID(playerid));
	}
	else if(!strcmp(action[0], "give", true))
	{
		if(!IsPlayerHoldingDuffleBag(playerid)) return SendClientMessage(playerid, COLOR_GREY, "You do not have a duffle bag in hand.");
		new target;
		if(sscanf(params, "s[32] u", action[0], target)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag give [PartOfName/playerid]");
		if(!IsPlayerConnected(target) || target == INVALID_PLAYER_ID) return SendClientMessage(playerid, COLOR_GREY, "Invalid player.");
		if(!IsPlayerInRangeOfPlayer(playerid, target, 3.0)) return SendClientMessage(playerid, COLOR_GREY, "You are not near that player.");
		if(IsPlayerHoldingDuffleBag(target)) return SendClientMessage(playerid, COLOR_GREY, "That player already has a duffle bag in their hand.");

		new duffleid = HoldingDufflebagID(playerid); // get the id of the duffle bag that is given
		RemoveDufflebagFromPlayer(playerid, duffleid); // remove it from the player's hand, this will not reset anything but the player's variables, hence why we stored the id above
		AttachDufflebagToPlayer(target, duffleid); // give it to the target
		SaveDuffleBag(duffleid);
		SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s hands %s their duffle bag.", GetPlayerRPName(playerid, 1), GetPlayerRPName(target, 1));

	}
	else if(!strcmp(action[0], "take", true))
	{
		if(!IsAllowedDuffleFaction(playerid)) return 1;
		new target;
		if(sscanf(params, "s[32] u", action[0], target)) return SendClientMessage(playerid, COLOR_GREY, "{00BFFF}Usage:{FFFFFF} /dufflebag take [PartOfName/playerid]");
		if(!IsPlayerConnected(target) || target == INVALID_PLAYER_ID) return SendClientMessage(playerid, COLOR_GREY, "Invalid player.");
		if(!IsPlayerInRangeOfPlayer(playerid, target, 3.0)) return SendClientMessage(playerid, COLOR_GREY, "You are not near that player.");
		if(!IsPlayerHoldingDuffleBag(target)) return SendClientMessage(playerid, COLOR_GREY, "That player doesn't have a duffle bag in their hand.");
		if(!PlayerInfo[target][pCuffed]) return SendClientMessage(playerid, COLOR_GREY, "The player must be restrained first.");
		if(IsPlayerHoldingDuffleBag(playerid)) return SendClientMessage(playerid, COLOR_GREY, "You already have a duffle bag in hand.");
		new duffleid = HoldingDufflebagID(target); // get the id of the duffle bag that is given
		RemoveDufflebagFromPlayer(target, duffleid); // remove it from the player's hand, this will not reset anything but the player's variables, hence why we stored the id above
		AttachDufflebagToPlayer(playerid, duffleid); // give it to the target
		SendProximityMessage(playerid, 30.0, COLOR_PURPLE, "* %s forcefully takes %s's duffle bag.", GetPlayerRPName(playerid, 1), GetPlayerRPName(target, 1));
		SaveDuffleBag(duffleid);
	}
	return 1;
}
*/