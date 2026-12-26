#include <YSI_Coding\y_hooks>

enum ICourierPos {
    Float:cpPosX,
    Float:cpPosY,
    Float:cpPosZ,
    Float:cpRadius
};

static 
     s_getLoadCar[MAX_PLAYERS],
     s_getLoad[MAX_PLAYERS],
     s_courierLoad[][ICourierPos] = {
        { 2174.9336, -2164.9548, 13.5469, 5.0 }, 
        { 2172.3462, -2167.4639, 13.5469, 5.0 }, 
        { 2162.2915, -2177.1055, 13.5469, 5.0 }, 
        { 2159.7192, -2180.1924, 13.5469, 5.0 }, 
        { 2147.7898, -2191.2729, 13.5544, 5.0 }, 
        { 2145.4966, -2193.9072, 13.5544, 5.0 } 
     }
;

stock IsPlayerInRangeOfVehicle(playerid, vehicleid, Float: radius = 5.0) 
{
    if(IsPlayerConnected(playerid) && IsValidVehicle(vehicleid)) 
    {
        static Float:pPos[3], Float: vPos[3];
        GetPlayerPos(playerid, pPos[0], pPos[1], pPos[2]);
        GetVehiclePos(vehicleid, vPos[0], vPos[1], vPos[2]);

        if(VectorSize(pPos[0] - vPos[0], pPos[1] - vPos[1], pPos[2] - vPos[2]) <= radius)
        {
            return 1;
        }
    }
    return 0;
}

hook OnPlayerConnect(playerid) {
    s_getLoad[playerid] = -1;
    s_getLoadCar[playerid] = INVALID_VEHICLE_ID;
}

hook OnPlayerEnterCheckpoint(playerid) 
{
    if(s_getLoad[playerid] >= 0) 
    {
        if(IsPlayerInAnyVehicle(playerid)) {
            return SendClientMessage(playerid, COLOR_GREY, "You cannot grab crates while inside a vehicle.");
        }
        new i = s_getLoad[playerid];
        if(IsPlayerInRangeOfPoint(playerid, s_courierLoad[i][cpRadius], s_courierLoad[i][cpPosX], s_courierLoad[i][cpPosY], s_courierLoad[i][cpPosZ]))
        {
            SetPlayerAttachedObject(playerid, 9, 1220, 5, 0.137832, 0.176979, 0.151424, 96.305931, 185.363006, 20.328088, 0.699999, 0.800000, 0.699999);
            SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);

            ApplyAnimation(playerid, "CARRY", "liftup", 4.1, 0, 0, 0, 0, 0, 1);

            SendClientMessage(playerid, COLOR_GREEN, "Go back to your vehicle to load this crate of deliveries. ");

            s_getLoad[playerid] = -999;
            new Float: vPos[3];

            GetVehiclePos(s_getLoadCar[playerid], vPos[0], vPos[1], vPos[2]);

            SetPlayerCheckpoint(playerid, vPos[0], vPos[1], vPos[2], 10.0);
            return 1;
        }
        DisablePlayerCheckpoint(playerid);

    }
    else if (s_getLoad[playerid] == -999) 
    {
        if(IsPlayerInRangeOfVehicle(playerid, s_getLoadCar[playerid], 10.0)) 
        {
            SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
            RemovePlayerAttachedObject(playerid, 9);
            ClearAnimations(playerid);
            SendClientMessage(playerid, COLOR_AQUA, "Products successfully loaded. Proceed to your designated business type and /deliver there.");
            s_getLoad[playerid] = -555;
        }
        DisablePlayerCheckpoint(playerid);
    }

    return 1;
}


Dialog:PickLoad(playerid, response, listitem, inputtext[])
{
    if(response) 
    {
        if(!PlayerHasJob(playerid, JOB_COURIER))
        {
            return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you are not a Courier.");
        }

        switch(listitem)
        {
            case 0:
            {
                //SendClientMessage(playerid, COLOR_AQUA, "You selected {FF6347}Grocery supplies{33CCFF}. Use /deliver at any Supermarket to drop off this shipment.");
                PlayerInfo[playerid][pShipment] = BUSINESS_STORE;
            }
            case 1:
            {
                //SendClientMessage(playerid, COLOR_AQUA, "You selected {FF6347}Ammunition{33CCFF}. Use /deliver at any Gun Shop to drop off this shipment.");
                PlayerInfo[playerid][pShipment] = BUSINESS_GUNSHOP;
            }
            case 2:
            {
                //SendClientMessage(playerid, COLOR_AQUA, "You selected {FF6347}Clothing items{33CCFF}. Use /deliver at any Clothes Shop to drop off this shipment.");
                PlayerInfo[playerid][pShipment] = BUSINESS_CLOTHES;
            }
            case 3:
            {
                //SendClientMessage(playerid, COLOR_AQUA, "You selected {FF6347}Food & drinks{33CCFF}. Use /deliver at any Restaurant to drop off this shipment.");
                PlayerInfo[playerid][pShipment] = BUSINESS_RESTAURANT;
            }
            case 4:
            {
                //SendClientMessage(playerid, COLOR_AQUA, "You selected {FF6347}Beverages{33CCFF}. Use /deliver at any Club/Bar to drop off this shipment.");
                PlayerInfo[playerid][pShipment] = BUSINESS_BARCLUB;
            }
            case 5:
            {
                //SendClientMessage(playerid, COLOR_AQUA, "You selected {FF6347}Tools & equipment{33CCFF}. Use /deliver at any Tool Shop to drop off this shipment.");
                PlayerInfo[playerid][pShipment] = BUSINESS_TOOLSHOP;
            }
            case 6:
            {
                //SendClientMessage(playerid, COLOR_AQUA, "You selected {FF6347}Advertisement Supplies{33CCFF}. Use /deliver at any Ad store to drop off this shipment.");
                PlayerInfo[playerid][pShipment] = BUSINESS_AGENCY;
            }
            case 7:
            {
                //SendClientMessage(playerid, COLOR_AQUA, "You selected {FF6347}Legal Drugs{33CCFF}. Use /deliver at any Drug store to drop off this shipment.");
                PlayerInfo[playerid][pShipment] = BUSINESS_DRUGSTORE;
            }
            case 8:
            {
                //SendClientMessage(playerid, COLOR_AQUA, "You selected {FF6347}Sex Shop Supplies{33CCFF}. Use /deliver at any Sex shop to drop off this shipment.");
                PlayerInfo[playerid][pShipment] = BUSINESS_SEX;
            }
        }
        PlayerInfo[playerid][pLastLoad] = gettime();

        s_getLoad[playerid] = random( sizeof s_courierLoad );
        SetPlayerCheckpoint(playerid, s_courierLoad[ s_getLoad[playerid] ][cpPosX], s_courierLoad[ s_getLoad[playerid] ][cpPosY], s_courierLoad[ s_getLoad[playerid] ][cpPosZ], s_courierLoad[ s_getLoad[playerid] ][cpRadius]);
        PlayerInfo[playerid][pCP] = CHECKPOINT_COURIER;

        SendClientMessage(playerid, COLOR_AQUA, "Proceed on foot to grab the crate.");

    } else {
        SendClientMessage(playerid, COLOR_GREY, "Failed to choose a item type.");
    }
    return 1;
}

CMD:load(playerid, const params[])
{
    new vehicleid = GetPlayerVehicleID(playerid);
	if(!PlayerHasJob(playerid, JOB_COURIER))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you are not a Courier.");
	}
	if(PlayerInfo[playerid][pCourierCooldown] > 0)
	{
	    return SendClientMessageEx(playerid, COLOR_GREY, "You need to wait %i more seconds before you can load another delivery.", PlayerInfo[playerid][pCourierCooldown]);
	}
	if(GetVehicleModel(vehicleid) != 414 && GetVehicleModel(vehicleid) != 498 && GetVehicleModel(vehicleid) != 499 && GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You need to be driving a Mule, Benson or a Boxville.");
	}
	// if(PlayerInfo[playerid][pShipment] >= 0)
	// {
	//     return SendClientMessage(playerid, COLOR_GREY, "You have a shipment loaded already. You need to deliver it first.");
	// }
    s_getLoadCar[playerid] = vehicleid;
    s_getLoad[playerid] = -1;
	Dialog_Show(playerid, PickLoad, DIALOG_STYLE_LIST, "{800080}Choose the load you want to deliver.", "Grocery supplies\nAmmunition\nClothing items\nFood & drinks\nBeverages\nTools & equipment\nAdvertisement Supplies\nDrug Store\nSex Shop", "Select", "Cancel");
	return 1;
}

CMD:deliver(playerid, const params[])
{
	new businessid, products, amount, vehicleid = GetPlayerVehicleID(playerid);

    if(s_getLoad[playerid] != -555) {
        return SendClientMessage(playerid, COLOR_GREY, "You must load products in your van first.");
    }
    if(!PlayerHasJob(playerid, JOB_COURIER))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you are not a Courier.");
	}
	if(GetVehicleModel(vehicleid) != 414 && GetVehicleModel(vehicleid) != 498 && GetVehicleModel(vehicleid) != 499 && GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You need to be driving a Mule, Benson or a Boxville.");
	}
	if(PlayerInfo[playerid][pShipment] == -1)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You have no shipment loaded which you can deliver.");
	}
	if((businessid = GetNearbyBusiness(playerid, 7.0)) == -1 || BusinessInfo[businessid][bType] != PlayerInfo[playerid][pShipment])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not in range of a business which accepts this type of load.");
	}
	if(IsPlayerInRangeOfPoint(playerid, 50.0, -70, -1123, 1.08))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "This business is too close.");
	}
	if(gettime() - PlayerInfo[playerid][pLastLoad] < 20 && PlayerInfo[playerid][pAdmin] < 2 && !PlayerInfo[playerid][pKicked])
    {
        PlayerInfo[playerid][pACWarns]++;

        if(PlayerInfo[playerid][pACWarns] < MAX_ANTICHEAT_WARNINGS)
        {
            SendAdminMessage(COLOR_YELLOW, "[AdmWarn] %s[%i] is possibly teleport delivering (time: %i).", GetPlayerRPName(playerid), playerid, gettime() - PlayerInfo[playerid][pLastLoad]);
		}
		else
		{
		    SendClientMessageToAllEx(COLOR_LIGHTRED, "[AC] %s was autobanned by %s, reason: Teleport delivering", GetPlayerRPName(playerid), SERVER_ANTICHEAT);
		    BanPlayer(playerid, SERVER_ANTICHEAT, "Teleport delivering");
		}
    }

	products = (GetJobLevel(playerid, JOB_COURIER) * 5) + 5;

	if(PlayerInfo[playerid][pShipment] == BUSINESS_STORE) {
		amount = 37;
  	} else if(PlayerInfo[playerid][pShipment] == BUSINESS_GUNSHOP) {
	  	amount = 32;
    } else if(PlayerInfo[playerid][pShipment] == BUSINESS_CLOTHES) {
		amount = 54;
  	} else if(PlayerInfo[playerid][pShipment] == BUSINESS_RESTAURANT) {
	  	amount = 49;
 	} else if(PlayerInfo[playerid][pShipment] == BUSINESS_BARCLUB) {
	 	amount = 34;
	} else if(PlayerInfo[playerid][pShipment] == BUSINESS_TOOLSHOP) {
	 	amount = 26;
	} else if(PlayerInfo[playerid][pShipment] == BUSINESS_AGENCY)  {
		amount = 39;
	} else if(PlayerInfo[playerid][pShipment] == BUSINESS_DRUGSTORE) {
	 	amount = 30;
	} else if(PlayerInfo[playerid][pShipment] == BUSINESS_SEX) {
	 	amount = 32;
	}
	amount += GetJobLevel(playerid, JOB_COURIER) * 25 + Random(40, 175) + floatround(GetPlayerDistanceFromPoint(playerid, -63.4372, -1121.4932, 1.1103) / 10.0);

    if(PlayerInfo[playerid][pLaborUpgrade] > 0)
	{
		amount += percent(amount, PlayerInfo[playerid][pLaborUpgrade]);
		SendClientMessage(playerid, COLOR_GREY, "You received a bonus due to your labor upgrade.");
	}

	SendClientMessageEx(playerid, COLOR_AQUA, "** You have earned {00AA00}$%i{33CCFF} on your paycheck for delivering %i products.", amount, products);
	AddToPaycheck(playerid, amount);
    AddExperience(playerid, 1);

	BusinessInfo[businessid][bProducts] += products;
	PlayerInfo[playerid][pShipment] = -1;
	PlayerInfo[playerid][pCourierCooldown] = 120;

	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE businesses SET products = %i WHERE id = %i", BusinessInfo[businessid][bProducts], BusinessInfo[businessid][bID]);
	mysql_tquery(connectionID, queryBuffer);

    IncreaseJobSkill(playerid, JOB_COURIER);

	return 1;
}