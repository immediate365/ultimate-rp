#include <YSI\y_hooks>
/*
    pModShop,
	pModPreview,
	pOldComponent,
	pVehicleParams[7],
*/


GetVehicleComponentTypeCount(vehicleid, type)
{
	new count;

	for(new i = MIN_COMPONENT_ID; i <= MAX_COMPONENT_ID; i ++)
	{
		if(IsValidComponentForVehicle(vehicleid, i) && GetVehicleComponentType(i) == type)
		{
			count++;
		}
	}

	return count;
}

IsVehicleModifiable(vehicleid)
{
	for(new i = CARMODTYPE_SPOILER; i <= CARMODTYPE_VENT_LEFT; i ++)
	{
		if(GetVehicleComponentTypeCount(vehicleid, i) > 0)
		{
			return 1;
		}
	}

	return 0;
}

GetVehicleComponentPriceEx(componentid)
{
	new price = GetVehicleComponentPrice(componentid);

	return price > 0 ? price : 500;
}

GetVehicleComponentName(componentid)
{
	new
		name[32];
	GetComponentName(componentid, name, sizeof(name));
	return name;
}

CancelComponentPreview(playerid)
{
	if(PlayerInfo[playerid][pModPreview] >= 1000)
	{
		RemoveVehicleComponent(GetPlayerVehicleID(playerid), PlayerInfo[playerid][pModPreview]);
		AddVehicleComponent(GetPlayerVehicleID(playerid), PlayerInfo[playerid][pOldComponent]);
	}

	PlayerInfo[playerid][pModPreview] = 0;
}

IsPlayerInModdingShop(playerid)
{
	return IsPlayerInRangeOfPoint(playerid, 30.0, 614.8823, -125.0021, 998.0926) && GetPlayerInterior(playerid) == 3 && GetPlayerVirtualWorld(playerid) == 9999;
}

ExitModdingShop(playerid)
{
	if(IsPlayerInModdingShop(playerid))
	{
		if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
		{
			CancelComponentPreview(playerid);
			SetVehiclePos(GetPlayerVehicleID(playerid), 1041.4913, -1031.0121, 32.0686);
			SetVehicleZAngle(GetPlayerVehicleID(playerid), 180.0000);
			SetVehicleVirtualWorld(GetPlayerVehicleID(playerid), 0);
			LinkVehicleToInterior(GetPlayerVehicleID(playerid), 0);
			SetVehicleParamsEx(GetPlayerVehicleID(playerid), PlayerInfo[playerid][pVehicleParams][0], PlayerInfo[playerid][pVehicleParams][1], PlayerInfo[playerid][pVehicleParams][2], PlayerInfo[playerid][pVehicleParams][3], PlayerInfo[playerid][pVehicleParams][4], PlayerInfo[playerid][pVehicleParams][5], PlayerInfo[playerid][pVehicleParams][6]);
		}
		else
		{
			SetPlayerPos(playerid, 1041.4913, -1031.0121, 32.0686);
			SetPlayerFacingAngle(playerid, 180.0000);
		}

		SetPlayerInterior(playerid, 0);
		SetPlayerVirtualWorld(playerid, 0);
		PlayerInfo[playerid][pModPreview] = -1;
	}
	return 1;
}



ShowModMainMenu(playerid)
{
	if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	{
		new vehicleid = GetPlayerVehicleID(playerid), string[256];

		for(new i = CARMODTYPE_SPOILER; i <= CARMODTYPE_VENT_LEFT; i ++)
		{
			if(GetVehicleComponentTypeCount(vehicleid, i) > 0)
			{
				format(string, sizeof(string), "%s\n%s", string, componentSlotNames[i]);
			}
		}

		if(isnull(string))
		{
			SendClientMessageEx(playerid, COLOR_GREY, "This vehicle cannot be modified.");
		}
		else
		{
			Dialog_Show(playerid, ModdingMenu, DIALOG_STYLE_LIST, "{FFFF00}Modding - Main Menu", string, "Select", "Exit");
		}
	}

	return 1;
}

ShowModBrowseMenu(playerid)
{
	if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	{
		new vehicleid = GetPlayerVehicleID(playerid), string[512], count;

		string = "Component\tPrice";

		for(new i = MIN_COMPONENT_ID; i <= MAX_COMPONENT_ID; i ++)
		{
			if(GetVehicleComponentType(i) == PlayerInfo[playerid][pSelected] && IsValidComponentForVehicle(vehicleid, i))
			{
				format(string, sizeof(string), "%s\n%s\t($%i)", string, GetVehicleComponentName(i), GetVehicleComponentPriceEx(i));
				count++;
			}
		}

		if(isnull(string))
		{
			SendClientMessageEx(playerid, COLOR_GREY, "There are no mods in this category available for your vehicle.");
			ShowModMainMenu(playerid);
		}
		else
		{
			strcat(string, "\n{FFFF00}<< Go Back");
			Dialog_Show(playerid, ModdingBrowse, DIALOG_STYLE_TABLIST_HEADERS, "{FFFF00}Modding - Select Mod", string, "Select", "Exit");
		}
	}

	return 1;
}

//Dialogs
Dialog:ModdingMenu(playerid, response, listitem, inputtext[])
{
	if((response) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	{
		for(new i = 0; i < sizeof(componentSlotNames); i ++)
		{
			if(!strcmp(componentSlotNames[i], inputtext) && GetVehicleComponentTypeCount(GetPlayerVehicleID(playerid), i) > 0)
			{
				PlayerInfo[playerid][pSelected] = i;
				ShowModBrowseMenu(playerid);
				return 1;
			}
		}
	}
	else
	{
		ExitModdingShop(playerid);
	}

	return 1;
}

Dialog:ModdingBrowse(playerid, response, listitem, inputtext[])
{
	if((response) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	{
		new count, vehicleid = GetPlayerVehicleID(playerid);

		for(new i = MIN_COMPONENT_ID; i <= MAX_COMPONENT_ID; i ++)
		{
			if(GetVehicleComponentType(i) == PlayerInfo[playerid][pSelected] && IsValidComponentForVehicle(vehicleid, i) && count++ == listitem)
			{
				PlayerInfo[playerid][pModPreview] = i;
				PlayerInfo[playerid][pOldComponent] = GetVehicleComponentInSlot(vehicleid, GetVehicleComponentType(i));

				SetVehicleParamsEx(vehicleid, 0, 0, 0, 0, 0, 0, 0);
				AddVehicleComponent(vehicleid, PlayerInfo[playerid][pModPreview]);

				SendClientMessageEx(playerid, COLOR_WHITE, "You are previewing {FFDD00}%s{FFFFFF}. Move your camera with your mouse in order to preview.", GetVehicleComponentName(i));
				SendClientMessageEx(playerid, COLOR_WHITE, "Press {FFDD00}~k~~VEHICLE_FIREWEAPON~{FFFFFF} if you wish to confirm your purchase, or go back to the previous menu.");
				return 1;
			}
		}

		ShowModMainMenu(playerid);
	}
	else
	{
		ExitModdingShop(playerid);
	}

	return 1;
}

Dialog:ModdingPurchase(playerid, response, listitem, inputtext[])
{
	if((response) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	{
		new price = GetVehicleComponentPriceEx(PlayerInfo[playerid][pModPreview]);

		if(PlayerInfo[playerid][pCash] >= price)
		{
			new vehicle = IsValidVehicle(GetPlayerVehicleID(playerid));

			if(vehicle >= 0)
			{
				new
					slot = GetVehicleComponentType(PlayerInfo[playerid][pModPreview]);
				VehicleInfo[vehicle][vMods][slot] = PlayerInfo[playerid][pModPreview];
				SaveVehicleModifications(vehicle);
			}

			GivePlayerCash(playerid, -price);
			SendClientMessageEx(playerid, COLOR_WHITE, "You have purchased %s for $%i.", GetVehicleComponentName(PlayerInfo[playerid][pModPreview]), price);
			ShowModMainMenu(playerid);
			PlayerInfo[playerid][pModPreview] = 0;
		}
		else
		{
			CancelComponentPreview(playerid);
			ShowModBrowseMenu(playerid);
			SendClientMessageEx(playerid, COLOR_GREY, "You can't afford to purchase this mod.");
		}
	}
	else
	{
		CancelComponentPreview(playerid);
		ShowModBrowseMenu(playerid);
	}

	return 1;
}
//hooks

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys) {
    if(newkeys & KEY_FIRE && IsPlayerInModdingShop(playerid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER && PlayerInfo[playerid][pModPreview] >= 1000)
	{
		Dialog_Show(playerid, ModdingPurchase, DIALOG_STYLE_MSGBOX, "{FFFF00}Modding - Choose Option", "{FFFFFF}Do you want to purchase this {FFFF00}%s{FFFFFF} for {33CC33}$%i{FFFFFF}?", "Yes", "No", GetVehicleComponentName(PlayerInfo[playerid][pModPreview]), GetVehicleComponentPriceEx(PlayerInfo[playerid][pModPreview]));
	}
    return 1;
}