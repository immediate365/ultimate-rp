#include <YSI_Coding\y_hooks>

new LastDismantle[MAX_PLAYERS];

hook OnPlayerConnect(playerid)
{
	LastDismantle[playerid] = 0;
}
// https://ultimaterp.net/forum/index.php?threads/weapon-dismantling-disassembling-recycling.10128/
// Dismantle guns
/*CMD:dismantlegun(playerid, params[])
{	
	new weaponid = 0, matrefund, wName[32];
    if(!PlayerHasJob(playerid, JOB_WEAPONDEALER) && PlayerInfo[playerid][pVIPPackage] < 3)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you're not a Weapons Dealer.");
	}
	if(PlayerInfo[playerid][pHours] < 2 || PlayerInfo[playerid][pWeaponRestricted] > 0)
    {
        return SendClientMessage(playerid, COLOR_GREY, "You are either weapon restricted or you played less than two playing hours.");
    }
	if(IsLawEnforcement(playerid))
    {
        return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you are part of law enforcement.");
	}
	if(IsPlayerInAnyVehicle(playerid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't sell weapons from within a vehicle.");
	}
	if(gettime() - LastDismantle[playerid] < 600)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You must wait %i seconds before you can dismantle another gun.", (600 - gettime() + LastDismantle[playerid]));
	}
	if(sscanf(params, "s[32]", wName))
	{
		return SendClientMessage(playerid, COLOR_GREY, "USAGE: /dismantlegun [weapon name]");
	}
	for(new i = 0; i < sizeof sellgunArray; i ++)
	{
		if(!strcmp(wName, sellgunArray[i][sgName], true))
		{
			if(GetJobLevel(playerid, JOB_WEAPONDEALER) < sellgunArray[i][sgLevel])
			{
				return SendClientMessageEx(playerid, COLOR_GREY, "You need to be a level %i weapon dealer to dismantle a %s", sellgunArray[i][sgLevel], sellgunArray[i][sgName]);
			}
			matrefund = floatround(float(sellgunArray[i][sgMats]) * 0.15);
			weaponid = sellgunArray[i][sgWeapon];		
			break;
		}
	}

	if(!weaponid)
	{
		SendClientMessage(playerid, COLOR_GREY, "Invalid weapon name specified.");
		return 1;
	}

	if(PlayerInfo[playerid][pWeapons][weaponSlotIDs[weaponid]] != weaponid)
	{
		return SendClientMessage(playerid, COLOR_GREY, "You can't dismantle this weapon as you don't have it.");
	}

	if(PlayerInfo[playerid][pMaterials] + matrefund > GetPlayerCapacity(playerid, CAPACITY_MATERIALS))
	{
		SendClientMessageEx(playerid, COLOR_GREY, "You currently have %i/%i materials. You can't carry anymore until you upgrade your inventory skill.", PlayerInfo[playerid][pMaterials], GetPlayerCapacity(playerid, CAPACITY_MATERIALS));
		return 1;
	}

	LastDismantle[playerid] = gettime();
	PlayerInfo[playerid][pMaterials] += matrefund;
	SendClientMessageEx(playerid, COLOR_AQUA, "You were able to salvage %i materials for dismantling your %s", matrefund, GetWeaponNameEx(weaponid));
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET materials = %i, lastdismantle = %i WHERE uid = %i", PlayerInfo[playerid][pMaterials], LastDismantle[playerid], PlayerInfo[playerid][pID]);
	mysql_tquery(connectionID, queryBuffer);
	RemovePlayerWeapon(playerid, weaponid);


	return 1;
}*/

// https://ultimaterp.net/forum/index.php?threads/suggestion-new-gang-command.5963/
// Cancel Turf

CMD:cancelpoint(playerid, params[])
{
	new nearest;
	if((nearest = GetNearbyPoint(playerid)) == -1)
	{
		return SendClientMessage(playerid, COLOR_GREY, "You are not in range of any points which you are claiming.");
	}

	if(PointInfo[nearest][pExists] && IsPlayerInRangeOfPoint(playerid, 1.0, PointInfo[nearest][pPointX], PointInfo[nearest][pPointY], PointInfo[nearest][pPointZ]) && GetPlayerInterior(playerid) == PointInfo[nearest][pPointInterior] && GetPlayerVirtualWorld(playerid) == PointInfo[nearest][pPointWorld])
	{
	    if(PointInfo[nearest][pCaptureTime] > 0 && PointInfo[nearest][pCapturer] == playerid)
	    {
	        SendProximityMessage(nearest, 20.0, COLOR_RED, "(( %s has cancelled capturing this point. ))", GetPlayerRPName(playerid));

	        PointInfo[nearest][pCapturer] = INVALID_PLAYER_ID;
	        PointInfo[nearest][pCaptureTime] = 0;
	        ReloadPoint(nearest);
	        return 1;
	    }
	}
	SendClientMessage(playerid, COLOR_GREY, "You are either not in range of a point or not capturing one.");
	return 1;
}
CMD:cancelturf(playerid, params[])
{
	new nearest;
	if((nearest = GetNearbyTurf(playerid)) == -1)
	{
		return SendClientMessage(playerid, COLOR_GREY, "You are not in range of any turfs which you are claiming.");
	}
	
	if(TurfInfo[nearest][tExists] && TurfInfo[nearest][tCaptureTime] > 0 && TurfInfo[nearest][tCapturer] == playerid)
    {
		if(PlayerInfo[playerid][pGang] >= 0)
        {
            GangInfo[PlayerInfo[playerid][pGang]][gTurfTokens]++;
            SendGangMessage(PlayerInfo[playerid][pGang], COLOR_YELLOW, "%s has cancelled the capture. 1 turf token was refunded to your gang.", GetPlayerRPName(playerid));

            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE gangs SET turftokens = turftokens + 1 WHERE id = %i", PlayerInfo[playerid][pGang]);
            mysql_tquery(connectionID, queryBuffer);
		}

        SendTurfMessage(nearest, COLOR_RED, "(( %s has cancelled capturing this turf. ))", GetPlayerRPName(playerid));

        TurfInfo[nearest][tCapturer] = INVALID_PLAYER_ID;
        TurfInfo[nearest][tCaptureTime] = 0;
        ReloadTurf(nearest);
    }
	return 1;
}


// https://ultimaterp.net/forum/index.php?threads/furniture-land-suggestion.9356/
// Easily addable Furniture for lands/houses.
/** Presumed schema
 * id - key
 * name[?]
 * price
 * model
***/
/*
Not sure when I'll finish this
#include <vector>

new Vector:dynamicFurniture;

stock AppendFurnitureList(name, price, model)
{
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO furniturearray VALUES (null, %e, %i, %i)", name, price, model);
	mysql_tquery(connectionID, queryBuffer, "OnDynamicFurnitureInserted", "sii", name, price, model);
}
forward OnDynamicFurnitureInserted(name[], price, model);
public OnDynamicFurnitureInserted(name[], price, model)
{
	vector_push_back_arr(Vector:dynamicFurniture, {cache_insert_id(), name, price, model});
	return 1;
}

enum DynamicFurniture {
	fID,
	fName[64],
	fPrice,
	fModel
}

stock DynamicFurniture:GetFurnitureById(id, DynamicFurniture:arr[], arr_length = sizeof arr)
{
    if ((dynamicFurniture != VECTOR_NULL) && id >= 0)
    {
        new ret, Pointer:ptr = MEM_new_arr(id, sizeof id);
        if(ret = VECTOR_find_ptr(dynamicFurniture, ptr, 0))
        {
        	new Pointer:value_ptr = VECTOR_get_ptr(dynamicFurniture, ret);
        	
	        if (value_ptr != MEM_NULLPTR)
	        {
	            MEM_get_arr(value_ptr, _, arr, arr_length);
	        }
		}

        MEM_delete(ptr);
		return 1;
	}

	return -1;
}
*/
