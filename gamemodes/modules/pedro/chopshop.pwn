#include <YSI\y_hooks>

#define MAX_CHOPSHOP 15

enum csData
{
	chopshop_id,
	chopshop_wanted[10],
    Float:chopshop_pos[6],
    chopshop_object[2],
    Text3D:chopshop_dPoint,
    Float:chopshop_dPosX,
    Float:chopshop_dPosY,
    Float:chopshop_dPosZ,
    chopshop_money,
    chopshop_exist
};

new ChopShopInfo[MAX_CHOPSHOP][csData];
enum chop_vehicles {
    csWantedmodel,
    csWantedprice
};

new ChopVehicles[][chop_vehicles] = { // VEHICLEID - PRICE
    {402,   220000}, //Buffalo
    {411,   630000}, //Infernus
    {415,   700000}, //Cheetah
    {429,   240000}, //Banshee
    {434,   230000}, //Hotknife
    {451,   600000}, //Turismo
    {475,   90000}, //Sabre
    {477,   191000}, //ZR-350
    {480,   240000}, //Comet
    {496,   160000}, //Blista Compact
    {506,   245000}, //Super GT
    {541,   1000000}, //Bullet
    {558,   96000}, //Uranus
    {559,   200000}, //Jester
    {560,   280000}, //Sultan
    {562,   215000}, //Elegy
    {565,   126000}, //Flash
    {587,   121000}, //Euros
    {589,   114000}, //Club
    {602,   115000}, //Alpha
    {603,   215000}, //Phoenix
    {440,   11000}, // Rumpo
    {543,   11500}, // Sadler
    {422,   15000}, // Bobcat
    {478,   8500}, // Walton
    {413,   13000}, // Pony
    {499,   16000}, // Benson
    {498,   15500}, // Boxville
    {414,   16500}, // Mule
    {445,   34000}, // Admiral
    {401,   20000}, // Bravura
    {518,   22000}, // Buccaneer
    {527,   19000}, // Cadrona
    {542,   80000}, // Clover
    {507,   27000}, // Elegant
    {585,   20000}, // Emperor
    {533,   30000}, // Feltzer
    {482,   25000}, // Burrito
    {419,   17500}, // Esperanto
    {526,   24000}, // Fortune
    {466,   25000}, // Glendale
    {492,   26000}, // Greenwood
    {474,   20000}, // Hermes
    {546,   18000}, // Intruder
    {517,   26000}, // Majestic
    {410,   19000}, // Manana
    {551,   32000}, // Merit
    {516,   17500}, // Nebula
    {470,   40000}, // Patriot
    {467,   15500}, // Oceanic
    {426,   35000}, // Premier
    {436,   16000}, // Previon
    {547,   15500}, // Primo
    {405,   34500}, // Sentinel
    {580,   37000}, // Stafford
    {550,   30500}, // Sunrise
    {549,   14000}, // Tampa
    {540,   22000}, // Vincent
    {491,   19000}, // Virgo
    {529,   13000}, // Willard
    {421,   45000}, // Washington
    {479,   12500}, // Regina
    {458,   25000}, // Solair
    {404,   11000}, // Perenniel
    {561,   34500}, // Stratum
    {418,   14000}, // Moonbeam
    {500,   40000}, // Mesa
    {400,   35000}, // Landstalker
    {579,   65000}, // Huntley
    {566,   35500}, // Tahoma
    {576,   24000}, // Tornado
    {412,   23000}, // Voodoo
    {567,   29000}, // Savanna
    {534,   27000}, // Remington
    {536,   24500}, // Blade
    {575,   22000}, // Broadway
    {508,   35000}, //Journey
    {600,   16000}, //Picador
    {489,   60000}, //Rancher
    {439,   40000}, //Stallion
    {535,   70000}, //Slamvan
    {545,   75000}, //Hustler
    {555,   100000}, //Windsor
	{461,   95000}, //PCJ-600
	{463,   18000}, //Freeway
	{462,   2500}, //Faggio
	{468,   14000}, //Sanchez
	{481,   1500}, //BMX
	{509,   1700}, //Bike
	{510,   1900}, //Mountain Bike
	{521,   105000}, //FCR-900
	{581,   110000}, //BF-400
	{586,   12000}, //Wayfarer
	{471,   9500} //Quad
};
new PlayerChoppingVehicle[MAX_PLAYERS],
	PlayerBar:ChopTime[MAX_PLAYERS],
	ChopTimer[MAX_PLAYERS];


GetAvailableChopShop()
{
	for(new i = 0; i < MAX_CHOPSHOP; i++)
	{
		if(!ChopShopInfo[i][chopshop_exist])
		{
            return i;
        }
	}
    return -1;
}

forward OnChopShopCreated(id);
public OnChopShopCreated(id)
{
    ChopShopInfo[id][chopshop_id] = cache_insert_id();
    SaveChopshop(id);
	return 1;
}

stock IsValidChopShopID(id)
{
	return (id >= 0 && id < MAX_CHOPSHOP) && ChopShopInfo[id][chopshop_exist];
}

stock EditChopShop(playerid, id)
{
	if(!IsValidChopShopID(id)) return SendClientMessage(playerid, COLOR_RED, "This chopshop does not exist.");
	return EditDynamicObjectEx(playerid, EDIT_TYPE_CHOPSHOP, ChopShopInfo[id][chopshop_object][0], id);
}
stock GetRandomModel(id)
{
	for(new i = 0; i < 10; i ++)
	{
		if(IsValidChopShopID(id))
		{
		    ChopShopInfo[id][chopshop_wanted][i] = ChopVehicles[Random(sizeof(ChopVehicles))][csWantedmodel];
		}
	}
    return 0;
}
stock GetChopShopModelPrice(modelid)
{
    for(new i = 0; i < sizeof(ChopVehicles); i ++)
    {
        if(ChopVehicles[i][csWantedmodel] == modelid)
        {
            return ChopVehicles[i][csWantedprice];
        }
    }
    return -1;
}

DeleteChopShop(id)
{
    if(IsValidChopShopID(id))
    {
        if(IsValidDynamicObject(ChopShopInfo[id][chopshop_object][0]))
            DestroyDynamicObject(ChopShopInfo[id][chopshop_object][0]);

        if(IsValidDynamicObject(ChopShopInfo[id][chopshop_object][1]))
            DestroyDynamicObject(ChopShopInfo[id][chopshop_object][1]);

        if(IsValidDynamic3DTextLabel(ChopShopInfo[id][chopshop_dPoint]))
            DestroyDynamic3DTextLabel(ChopShopInfo[id][chopshop_dPoint]);
        
        ChopShopInfo[id][chopshop_pos][0] = 0.0;
        ChopShopInfo[id][chopshop_pos][1] = 0.0;
        ChopShopInfo[id][chopshop_pos][2] = 0.0;
        ChopShopInfo[id][chopshop_pos][3] = 0.0;
        ChopShopInfo[id][chopshop_pos][4] = 0.0;
        ChopShopInfo[id][chopshop_pos][5] = 0.0;
        ChopShopInfo[id][chopshop_object][0] = INVALID_OBJECT_ID;
        ChopShopInfo[id][chopshop_object][1] = INVALID_OBJECT_ID;
        ChopShopInfo[id][chopshop_dPoint] = Text3D:INVALID_3DTEXT_ID;

        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "DELETE FROM `chopshop` WHERE id = %d", ChopShopInfo[id][chopshop_id]);
        mysql_tquery(connectionID, queryBuffer);

        ChopShopInfo[id][chopshop_exist] = 0;
    }
    return 1;
}

ChangeChopShopDropPoint(playerid, id, Float:x, Float:y, Float:z)
{
    if(IsValidChopShopID(id))
    {
        ChopShopInfo[id][chopshop_dPosX] = x;
        ChopShopInfo[id][chopshop_dPosY] = y;
        ChopShopInfo[id][chopshop_dPosZ] = z;
        ReloadChopShop(id);
        SendClientMessageEx(playerid, COLOR_WHITE, "You have successfully changed the drop point of chop shop id %d", id);
    }
    return 1;
}
ReloadChopShop(id)
{
    if(IsValidChopShopID(id))
    {
        if(IsValidDynamicObject(ChopShopInfo[id][chopshop_object][0]))
            DestroyDynamicObject(ChopShopInfo[id][chopshop_object][0]);

        if(IsValidDynamicObject(ChopShopInfo[id][chopshop_object][1]))
            DestroyDynamicObject(ChopShopInfo[id][chopshop_object][1]);

        if(IsValidDynamic3DTextLabel(ChopShopInfo[id][chopshop_dPoint]))
            DestroyDynamic3DTextLabel(ChopShopInfo[id][chopshop_dPoint]);

        if(ChopShopInfo[id][chopshop_dPosX] != 0.0)
            ChopShopInfo[id][chopshop_dPoint] = CreateDynamic3DTextLabel("Chop Shop\n{FFFFFF}/chopvehicle", COLOR_PURPLE, ChopShopInfo[id][chopshop_dPosX], ChopShopInfo[id][chopshop_dPosY], ChopShopInfo[id][chopshop_dPosZ], 10.0, .worldid = -1, .interiorid = -1);
      
        ChopShopInfo[id][chopshop_object][0] = CreateDynamicObject(3077, ChopShopInfo[id][chopshop_pos][0], ChopShopInfo[id][chopshop_pos][1], ChopShopInfo[id][chopshop_pos][2], ChopShopInfo[id][chopshop_pos][3], ChopShopInfo[id][chopshop_pos][4], ChopShopInfo[id][chopshop_pos][5]);

        if(ChopShopInfo[id][chopshop_pos][5] > 0)
        {
            ChopShopInfo[id][chopshop_object][1] = CreateDynamicObject(19482, ChopShopInfo[id][chopshop_pos][0], ChopShopInfo[id][chopshop_pos][1]+0.1, ChopShopInfo[id][chopshop_pos][2]+1.9, ChopShopInfo[id][chopshop_pos][3], ChopShopInfo[id][chopshop_pos][4], ChopShopInfo[id][chopshop_pos][5]-90);
        }
        else
        {
            ChopShopInfo[id][chopshop_object][1] = CreateDynamicObject(19482, ChopShopInfo[id][chopshop_pos][0], ChopShopInfo[id][chopshop_pos][1]+0.1, ChopShopInfo[id][chopshop_pos][2]+1.9, ChopShopInfo[id][chopshop_pos][3], ChopShopInfo[id][chopshop_pos][4], ChopShopInfo[id][chopshop_pos][5]+90);
        }
     
        new string[512];
        format(string, sizeof(string), "Wanted\n((/chopvehicle))\n%s     %s\n%s     %s\n%s     %s\n%s     %s\n%s     %s",
        GetVehicleName(ChopShopInfo[id][chopshop_wanted][0]),
        GetVehicleName(ChopShopInfo[id][chopshop_wanted][1]),
        GetVehicleName(ChopShopInfo[id][chopshop_wanted][2]),
        GetVehicleName(ChopShopInfo[id][chopshop_wanted][3]),
        GetVehicleName(ChopShopInfo[id][chopshop_wanted][4]),
        GetVehicleName(ChopShopInfo[id][chopshop_wanted][5]),
        GetVehicleName(ChopShopInfo[id][chopshop_wanted][6]),
        GetVehicleName(ChopShopInfo[id][chopshop_wanted][7]),
        GetVehicleName(ChopShopInfo[id][chopshop_wanted][8]),
        GetVehicleName(ChopShopInfo[id][chopshop_wanted][9]));
        SetDynamicObjectMaterialText(ChopShopInfo[id][chopshop_object][1], 0, string, OBJECT_MATERIAL_SIZE_512x256, "Comic Sans MS", 26, 1, -1, 0, 1);
    }
}

SaveChopshop(id)
{

	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE chopshop SET offsetX = %f, offsetY = %f, offsetZ = %f, rotX = %f, rotY = %f, rotZ = %f, money = %i WHERE id = %i",
		ChopShopInfo[id][chopshop_pos][0],
		ChopShopInfo[id][chopshop_pos][1],
		ChopShopInfo[id][chopshop_pos][2],
		ChopShopInfo[id][chopshop_pos][3],
		ChopShopInfo[id][chopshop_pos][4],
		ChopShopInfo[id][chopshop_pos][5],
		ChopShopInfo[id][chopshop_money],
		ChopShopInfo[id][chopshop_id]);
	mysql_tquery(connectionID, queryBuffer);
	return 1;
}

stock GetChopshopID(playerid)
{
	for(new i; i < MAX_CHOPSHOP; i ++)
	{
	    if(!ChopShopInfo[i][chopshop_exist])
			continue;
	    
	    if(IsPlayerInRangeOfPoint(playerid, 3.0, ChopShopInfo[i][chopshop_pos][0], ChopShopInfo[i][chopshop_pos][1], ChopShopInfo[i][chopshop_pos][2]))
	    {
	        return i;
	    }
	}
	return -1;
}

stock CheckWantedModel(cs_id, modelid)
{
	for(new i = 0; i < 10; i ++)
	{
		if(ChopShopInfo[cs_id][chopshop_wanted][i] == modelid)
		{
		    return 1;
		}
	}
	return 0;
}


ChopVehicle(vehicleid, playerid, price, time) // time = ms
{
	ShowPlayerProgressBar(playerid, ChopTime[playerid]);
	ChopTimer[playerid] = SetTimerEx("VehicleChopFinished", time, true, "iii", vehicleid, playerid, price);
	return 1;
}

forward VehicleChopFinished(vehicleid, playerid, price);
public VehicleChopFinished(vehicleid, playerid, price)
{
	new Float:value = GetPlayerProgressBarValue(playerid, ChopTime[playerid]);
    if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
    {
        SendClientMessageEx(playerid, COLOR_GREY,  "You aren't in a vehicle that you can chop.");
        KillTimer(ChopTimer[playerid]);
        return 1;
    }
	if(IsPlayerInRangeOfChopShop(playerid) == -1)
	{
		SendClientMessageEx(playerid, COLOR_GREY,  "You're not in range of any chopshop.");
		KillTimer(ChopTimer[playerid]);
		return 1;
	}
	if(value <= 90.0) SetPlayerProgressBarValue(playerid, ChopTime[playerid], value+10);
	else if(value == 100.0) 
	{
		KillTimer(ChopTimer[playerid]);
		GivePlayerCash(playerid, price);
		DestroyVehicleEx(vehicleid);
		PlayerChoppingVehicle[playerid] = -1;
		HidePlayerProgressBar(playerid, ChopTime[playerid]);
		TogglePlayerControllable(playerid, 1);
		SendClientMessageEx(playerid, COLOR_AQUA, "You have successfully chopped this vehicle and received {00aa00}%s{33CCFF}.", FormatNumber(price));
		return 1;
	}
	return 1;
}

hook OnGameModeInit()
{

	return 1;
}

hook OnPlayerConnect(playerid)
{
	PlayerChoppingVehicle[playerid] = -1;
	ChopTime[playerid] = CreatePlayerProgressBar(playerid, 258.00, 360.00, 122.50, 16.50, 528866986, 100.0000, 0);
}

IsPlayerInRangeOfChopShop(playerid)
{
	for(new id = 0; id < MAX_CHOPSHOP; id ++)
	{
		if(IsPlayerInRangeOfPoint(playerid, 3.0, ChopShopInfo[id][chopshop_dPosX], ChopShopInfo[id][chopshop_dPosY], ChopShopInfo[id][chopshop_dPosZ])) return id;	
	}
	return -1;
}

CMD:chopvehicle(playerid, params[])
{
	new vehicleid = GetPlayerVehicleID(playerid),
		modelid = GetVehicleModel(vehicleid),
        chopshop = IsPlayerInRangeOfChopShop(playerid)
    ;

	if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return SendClientMessageEx(playerid, COLOR_GREY,  "You must be driving a vehicle to use this command.");

	if(IsVehicleOwner(playerid, vehicleid)) return SendClientMessageEx(playerid, COLOR_GREY,  "You cannot chop your own vehicle but you can sell it for scrap at any scrapyard.");

	if(chopshop == -1) return SendClientMessageEx(playerid, COLOR_GREY,  "You're not in range of any chopshop.");

    if(PlayerChoppingVehicle[playerid] == 1) return SendClientMessageEx(playerid, COLOR_GREY,  "You are already chopping a vehicle.");

	if(!IsValidVehicle(vehicleid)) return SendClientMessageEx(playerid, COLOR_GREY,  "This vehicle is invalid.");

    if(CheckWantedModel(chopshop, modelid) == -1) return SendClientMessageEx(playerid, COLOR_GREY,  "Sorry we don't accept this kind of vehicle model.");

	ChopVehicle(vehicleid, playerid, GetChopShopModelPrice(modelid), 5000);

	SendClientMessage(playerid, -1, "You are now chopping this vehicle. Please wait.");
	TogglePlayerControllable(playerid, 0);
	PlayerChoppingVehicle[playerid] = 1;
	return 1;
}


CMD:createchopshop(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] < 7 && !PlayerInfo[playerid][pDynamicAdmin])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}

    new Float: x, Float: y, Float: z;
    GetPlayerPos(playerid, x, y, z);

    new id = AddChopShop(x, y, z);

    if(id == -1) return SendClientMessage(playerid, COLOR_GREY, "There are no more available chopshops to be created.");

    EditDynamicObjectEx(playerid, EDIT_TYPE_CHOPSHOP, ChopShopInfo[id][chopshop_object][0], id);
    return 1;
}

CMD:editchopshop(playerid, params[])
{
    new chopshopid;
    if(PlayerInfo[playerid][pAdmin] < 7 && !PlayerInfo[playerid][pDynamicAdmin])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	else
	{
        if(sscanf(params, "i", chopshopid)) return SendClientMessageEx(playerid, COLOR_SYNTAX,  "/editchopshop [id]");
        if(!IsValidChopShopID(chopshopid))
        {
            return SendClientMessageEx(playerid, COLOR_GREY,  "Invalid Chopshop.");
        }
        PlayerInfo[playerid][pSelected] = chopshopid;
	    Dialog_Show(playerid, DIALOG_CHOPSHOP, DIALOG_STYLE_LIST, "ChopShop Manager:", "Change Wanted List\nChopShop Info\nMove ChalkBoard\nChange Drop Point\n{ff0000}Delete Chopshop", "Select", "<<");
	}
	return 1;
}

Dialog:DIALOG_CHOPSHOP(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new cs_id = PlayerInfo[playerid][pSelected];
        switch(listitem)
        {
            case 0: GetRandomModel(cs_id), ReloadChopShop(cs_id);
            case 1: return 1;//ShowChopShop(playerid);
            case 2: EditChopShop(playerid, cs_id);
            case 3: 
            {
                new Float:x, Float:y, Float:z;
                GetPlayerPos(playerid, x, y, z);

                ChangeChopShopDropPoint(playerid, cs_id, x, y, z);
            }
            case 4: DeleteChopShop(cs_id);
        }
    }
    return 1;
}

AddChopShop(Float:x, Float:y, Float:z)
{
	new
		id = GetAvailableChopShop();

	if (id != -1)
	{
		ChopShopInfo[id][chopshop_exist] = 1;
        ChopShopInfo[id][chopshop_pos][0] = x;
        ChopShopInfo[id][chopshop_pos][1] = y;
        ChopShopInfo[id][chopshop_pos][2] = z;
		ChopShopInfo[id][chopshop_object][0] = INVALID_OBJECT_ID;
		ChopShopInfo[id][chopshop_object][1] = INVALID_OBJECT_ID;
		ReloadChopShop(id);

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO `chopshop` (money) VALUES(0)");
		mysql_tquery(connectionID, queryBuffer, "OnChopShopCreated", "i", id);
	}
	return id;
}