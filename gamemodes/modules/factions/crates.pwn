#define     MAX_CRATES              50
#define     MAX_CRATE_WEAPONS       15 // 15 weapons? idk tbh
#define     TABLE_CRATES            "`crates`"
#define     CRATE_OBJECT            3014
#define     FACTION_CRATE_OBJECT    964

enum e_Crates {
    c_ID,
    c_Exists,
    c_Type,
    c_Weapons[MAX_CRATE_WEAPONS],
    c_Amount, //locker stock
    c_Faction,
    Float:c_PosX,
    Float:c_PosY,
    Float:c_PosZ,
    Float:c_PosRZ,
    Text3D:c_Text,
    c_Object,
    c_Status //status 0 = dropped, 1 = in hand, 2 = in vehicle
}

new CrateInfo[MAX_CRATES][e_Crates];
new playerHasCrate[MAX_PLAYERS char]; //to check if a player has crate
new playerHandlingCrate[MAX_PLAYERS char]; //returns crate

new vehicleHasCrate[MAX_VEHICLES]; //to check if a vehicle has crate
new vehicleHandlingCrate[MAX_VEHICLES]; // returns crate


enum {
    //not mixed, each crate has its own type and will contain only the item which is declared here
	CRATE_TYPE_NONE,
	CRATE_TYPE_MELEE,
	CRATE_TYPE_PISTOLS,
	CRATE_TYPE_SHOTGUNS,
	CRATE_TYPE_SMGS,
	CRATE_TYPE_RIFLES,
	CRATE_TYPE_EXPLOSIVES
};

enum {
    CRATE_STATUS_NONE,
    CRATE_STATUS_DROPPED,
    CRATE_STATUS_INHAND,
    CRATE_STATUS_VEHICLE
}


//---------------------------------

stock GetVehicleCrateCapacity(vehicleid) //Temporary
{
    switch(GetVehicleModel(vehicleid)) {
        case 560..600: return 2;
    }
}

GetNearbyCrate(playerid)
{
    for(new i = 0; i < MAX_CRATES; i++) {
        if(IsValidCrate(i)) {
            if(IsPlayerInRangeOfPoint(playerid, 2.0, CrateInfo[i][c_PosX], CrateInfo[i][c_PosY], CrateInfo[i][c_PosZ])) {
                return i;
            }
        }
    }
    return -1;
}

IsValidCrate(id)
{
	return (id >= 0 && id < MAX_CRATES) && CrateInfo[id][c_Exists];
}

GetNextCrate()
{
	for (new i = 0; i < MAX_CRATES; i ++)
	{
		if (!CrateInfo[i][c_Exists])
		{
			return i;
		}
	}
	return -1;
}

isRifleWeapon(weapon) {
    switch(weapon) {
        case 30, 31, 33, 34: return 1;
    }
    return 0;
}

DoesWeaponFit(crate, weaponid) {
    switch(CrateInfo[crate][c_Type]) {
        case CRATE_TYPE_MELEE: {
            return (weaponid >= 1 && weaponid <= 18);
        }
        case CRATE_TYPE_PISTOLS: {
            return (weaponid >= 22 && weaponid <= 24);
        }
        case CRATE_TYPE_SHOTGUNS: {
            return (weaponid >= 25 && weaponid <= 27);
        }
        case CRATE_TYPE_SMGS: {
            return (weaponid >= 28 && weaponid <= 29);
        }
        case CRATE_TYPE_RIFLES: {
            return isRifleWeapon(weaponid);
        }
    }
    return 0;
}

IsWeaponCrate(crate) {
    if(!IsValidCrate(crate)) return 1;
    switch(CrateInfo[crate][c_Type]) 
    {
        case CRATE_TYPE_MELEE, CRATE_TYPE_PISTOLS, CRATE_TYPE_SHOTGUNS, CRATE_TYPE_SMGS, CRATE_TYPE_RIFLES: 
        {
            return 1;
        }
    }
    return 0;
}

//---------------------------------

forward InsertCrateWeapon(playerid, crate);
public InsertCrateWeapon(playerid, crate)
{
    if(!IsValidCrate(crate)) return SendClientMessage(playerid, COLOR_WHITE, "There's no crate nearby.");
    if(GetNearbyCrate(playerid) == -1) return SendClientMessage(playerid, COLOR_WHITE, "There's no crate nearby.");
    new const playerWeapon = GetScriptWeapon(playerid);
    if(!DoesWeaponFit(crate, playerWeapon)) return SendClientMessage(playerid, COLOR_WHITE, "This weapon doesn't fit this type of crate.");
    //insert
    return 1;
}

CreateCrate(playerid, type, status)
{
    new Float:x, Float:y, Float:z, Float:a;
    GetPlayerPos(playerid, x, y, z);
    GetPlayerFacingAngle(playerid, a);

    new crate = GetNextCrate();

    if(crate != -1) {

        CrateInfo[crate][c_Exists] = 1;
        CrateInfo[crate][c_Type] = type;
        CrateInfo[crate][c_PosX] = x;
        CrateInfo[crate][c_PosY] = y;
        CrateInfo[crate][c_PosZ] = z;
        CrateInfo[crate][c_PosRZ] = a;
        CrateInfo[crate][c_Status] = status; //status 0 = dropped, 1 = in hand, 2 = in vehicle

        CrateInfo[crate][c_Object] = INVALID_STREAMER_ID;
		CrateInfo[crate][c_Text] = Text3D:INVALID_3DTEXT_ID;

        ReloadCrateObject(crate);
       // mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO `crates` VALUES('%d', %d, %d, %d, %d, %d, '%f', '%f', '%f')", 
       // CrateInfo[crate][c])
    }
    return crate;
}

GetCrateTypeName(crate) {
    new name[25];
    if(IsValidCrate(crate)) {
        switch(CrateInfo[crate][c_Type]) {
            case CRATE_TYPE_MELEE: name = "Melee";
            case CRATE_TYPE_PISTOLS: name = "Pistols";
            case CRATE_TYPE_SHOTGUNS: name = "Shotguns";
            case CRATE_TYPE_SMGS: name = "SMG";
            case CRATE_TYPE_RIFLES: name = "Rifles";
            default: name = "Undefined";
        }
    }
    return name;
}

GetCrateData(crate) {
    if(IsValidCrate(crate)) {
        if(IsWeaponCrate(crate)) return CrateInfo[crate][c_Weapons];
    }
    return -1;
}

DestroyCrateDetails(crate) {

    if(!IsValidCrate(crate)) return;

    if(IsValidDynamicObject(CrateInfo[crate][c_Object])) {
        DestroyDynamicObject(CrateInfo[crate][c_Object]);
        CrateInfo[crate][c_Object] = INVALID_STREAMER_ID;
    }
    if(IsValidDynamic3DTextLabel(CrateInfo[crate][c_Text])) {
        DestroyDynamic3DTextLabel(CrateInfo[crate][c_Text]);
        CrateInfo[crate][c_Text] = Text3D:INVALID_3DTEXT_ID;
    }
}

ReloadCrateObject(crate) {
    if(IsValidCrate(crate)) 
    {
        if(IsValidDynamicObject(CrateInfo[crate][c_Object]))
            DestroyDynamicObject(CrateInfo[crate][c_Object]);

        if(IsValidDynamic3DTextLabel(CrateInfo[crate][c_Text]))
            DestroyDynamic3DTextLabel(CrateInfo[crate][c_Text]);

        CrateInfo[crate][c_Object] = CreateDynamicObject(CRATE_OBJECT, CrateInfo[crate][c_PosX], CrateInfo[crate][c_PosY], CrateInfo[crate][c_PosZ] - 0.9, 0.7, 0.0, CrateInfo[crate][c_PosRZ]);
        new 
            string[320]
        ;
        if(CrateInfo[crate][c_Faction]) {
            format(string, sizeof(string), "{3399ff}[Crate]{E6E6E6} (%d)\nFaction: %s\nType: %s", crate, FactionInfo[CrateInfo[crate][c_Faction]][fName], GetCrateTypeName(crate));
        } else {
            format(string, sizeof(string), "{3399ff}[Crate]{E6E6E6} (%d)\nType: %s\nAmount: %d", crate, GetCrateTypeName(crate), GetCrateData(crate));
        }
        CrateInfo[crate][c_Text] = CreateDynamic3DTextLabel(string, 0xAA00AAAA, CrateInfo[crate][c_PosX], CrateInfo[crate][c_PosY], CrateInfo[crate][c_PosZ] - 0.5, 10.0, .attachedplayer = INVALID_PLAYER_ID, .attachedvehicle = INVALID_VEHICLE_ID, .testlos = 0, .playerid = -1);
    }
}

DropCrate(playerid, crate) {

    new Float:x, Float:y, Float:z, Float:rz;
    GetPlayerPos(playerid, x, y, z);
    GetPlayerFacingAngle(playerid, rz);
    //
    playerHasCrate[playerid] = 0;
    playerHandlingCrate[playerid] = -1;
    //
    CrateInfo[crate][c_Faction] = PlayerInfo[playerid][pFaction];
    CrateInfo[crate][c_Status] = CRATE_STATUS_DROPPED;
    CrateInfo[crate][c_PosX] = x;
    CrateInfo[crate][c_PosY] = y;
    CrateInfo[crate][c_PosZ] = z;
    CrateInfo[crate][c_PosRZ] = rz;
    ReloadCrateObject(crate);
}

PickupCrate(playerid, crate) {

    if(!IsValidCrate(crate)) return 0;

	SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);
	ApplyAnimation(playerid, "CARRY", "liftup", 4.1, 0, 0, 0, 0, 0, 1);

    playerHandlingCrate[playerid] = crate;
    playerHasCrate[playerid] = 1;
    SetPlayerAttachedObject(playerid, 9, CRATE_OBJECT, 1, 0.242999, 0.324000, 0.012000, -17.200078, 20.699993, 9.800034, 0.579999, 0.617999, 0.676999);
    
    if(IsValidDynamic3DTextLabel(CrateInfo[crate][c_Text])) DestroyDynamic3DTextLabel(CrateInfo[crate][c_Text]);
    if(IsValidDynamicObject(CrateInfo[crate][c_Object])) DestroyDynamicObject(CrateInfo[crate][c_Object]);
    DestroyCrateDetails(crate);
    return 1;
}

stock UnloadCrate(playerid, vehicleid) { }
stock LoadCrate(playerid, vehicleid) { }


forward OpenCrate(playerid, crate);
public OpenCrate(playerid, crate)
{

    if(!IsValidCrate(crate)) return 0;
	new
		rows;

	cache_get_row_count(rows);
    new string[512];
    if(IsWeaponCrate(crate)) {
        string = "Add Gun";
    }
    if(rows) {
        for (new i = 0; i < rows; i ++) {
            new weapon;
            cache_get_value_name_int(i, "gunType", weapon);
            new quantity;
            cache_get_value_name_int(i, "gunQuantity", quantity);

            format(string, sizeof(string), "%s\n%s (%i left)", string, GetWeaponNameEx(weapon), quantity);
            cache_get_value_name_int(i, "gunID", gListedItems[playerid][i]);
        }
    }
    PlayerInfo[playerid][pSelected] = crate;
    Dialog_Show(playerid, crateDialog, DIALOG_STYLE_LIST, "{FFFFFF}Crate", string, "Take", "Cancel");
    return 1;
}
forward OnPlayerTakeGun(playerid, id);
public OnPlayerTakeGun(playerid, id)
{
	new rows;
	cache_get_row_count(rows);
	if (rows)
	{
		new weapon;
		cache_get_value_name_int(0, "gunType", weapon);
		new quantity;
		cache_get_value_name_int(0, "gunQuantity", quantity);
		
		quantity--;
		
		if (quantity) {
			mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE "#TABLE_CRATES" SET gunQuantity = gunQuantity - 1 WHERE gunID = %i", id);
		} else {
			mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "DELETE FROM "#TABLE_CRATES" WHERE gunID = %i", id);
		}
		mysql_tquery(connectionID, queryBuffer);

		SendClientMessageEx(playerid, COLOR_GREY, "You have taken a %s from the crate.", GetWeaponNameEx(weapon));
        GivePlayerWeaponEx(playerid, weapon);
	}
}
forward OnPlayerTakeDrug(playerid, id);
public OnPlayerTakeDrug(playerid, id)
{
	new rows;
	cache_get_row_count(rows);
	if (rows)
	{
		new weapon;
		cache_get_value_name_int(0, "drugType", weapon);
		new quantity;
		cache_get_value_name_int(0, "drugQuantity", quantity);
		
		quantity--;
		
		if (quantity) {
			mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE "#TABLE_CRATES" SET drugQuantity = drugQuantity - 1 WHERE gunID = %i", id);
		} else {
			mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "DELETE FROM "#TABLE_CRATES" WHERE gunID = %i", id);
		}
		mysql_tquery(connectionID, queryBuffer);
	}
}
//------------------------------------------
Dialog:crateDialog(playerid, response, listitem, inputtext[])
{
	if (response)
	{
        new crate = PlayerInfo[playerid][pSelected];
        if(listitem == 0)
        {
            if(IsWeaponCrate(crate)) {
                //add gun
         
                if(!DoesWeaponFit(crate, GetScriptWeapon(playerid))) {
                    return SendClientMessage(playerid, COLOR_GREY, "This gun doesn't fit the crate type.");
                }
                else {
                    RemovePlayerWeapon(playerid, GetScriptWeapon(playerid));
                    CrateInfo[crate][c_Weapons][GetScriptWeapon(playerid)]++;
                }
            }
        } 
 
        if(!IsValidCrate(crate)) return 0;

        if(IsWeaponCrate(crate)) {
            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT gunType, gunQuantity FROM "#TABLE_CRATES" WHERE gunID = %i", gListedItems[playerid][listitem]);
            mysql_tquery(connectionID, queryBuffer, "OnPlayerTakeGun", "ii", playerid, gListedItems[playerid][listitem]);
        }
	}
	return 1;
}

//------------------------------------------
CMD:crate(playerid, params[]) {
    new crate = GetNearbyCrate(playerid);
    if(crate == -1) return SendClientMessageEx(playerid, COLOR_GREY, "You are not near a crate.");
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM "#TABLE_CRATES" WHERE id = %i", CrateInfo[crate][c_ID]);
    mysql_tquery(connectionID, queryBuffer, "OpenCrate", "ii", playerid, crate);
    return 1;
}

CMD:loadcrate(playerid, params[]) 
{
    new vehicleid = GetNearbyVehicle(playerid);
	if(vehicleid == INVALID_VEHICLE_ID)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not in range of any vehicle.");
	}
	if(!VehicleHasDoors(vehicleid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "This vehicle has no boot.");
	}
	if(!GetVehicleParams(vehicleid, VEHICLE_BOOT))
	{
		return SendClientMessage(playerid, COLOR_GREY, "The vehicle trunk is not open");
	}
    SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
	RemovePlayerAttachedObject(playerid, 9);
    return 1;
}

CMD:unloadcrate(playerid, params[])
{
    new vehicleid = GetNearbyVehicle(playerid);
	if(vehicleid == INVALID_VEHICLE_ID) return SendClientMessage(playerid, COLOR_GREY, "You are not in range of any vehicle.");
	if(!VehicleHasDoors(vehicleid)) return SendClientMessage(playerid, COLOR_GREY, "This vehicle has no boot.");
	if(vehicleHasCrate[vehicleid] == 0) return SendClientMessage(playerid, COLOR_GREY, "This vehicle has no crate in the trunk");
    if(!GetVehicleParams(vehicleid, VEHICLE_BOOT)) return SendClientMessage(playerid, COLOR_GREY, "The vehicle trunk is not open");
    new crate = vehicleHandlingCrate[vehicleid];
    if(!IsValidCrate(crate)) return SendClientMessage(playerid, COLOR_GREY, "This vehicle has no crate in the trunk");



    return 1;
}

CMD:dropcrate(playerid, params[]) {
    if(!playerHasCrate[playerid]) return 1;
    new crate = playerHandlingCrate[playerid];
    if(IsValidCrate(crate)) {
        DropCrate(playerid, crate);
        SendClientMessage(playerid, COLOR_WHITE, "You have dropped a crate.");
        SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
	    RemovePlayerAttachedObject(playerid, 9);
    }
    return 1;
}

CMD:pickupcrate(playerid, params[])
{
    new crate = GetNearbyCrate(playerid);
    if(!IsValidCrate(crate)) return SendClientMessageEx(playerid, COLOR_GREY, "There's no crate nearby to pick up.");
    if(playerHasCrate[playerid]) return SendClientMessage(playerid, COLOR_GREY, "You are already handling a crate.");
    PickupCrate(playerid, crate);
    return 1;
}
CMD:testcrate(playerid, params[])
{
    new crate = GetNearbyCrate(playerid);
    if(!DoesWeaponFit(crate, GetScriptWeapon(playerid))) return SendClientMessage(playerid, COLOR_GREY, "Ur weapon doesnt fit this type of crate");
    printf("fits");
    return 1;
}
CMD:createcrate(playerid, params[])
{
    new type, status;
    if(sscanf(params, "ii", type, status)) return 1;
    new id = CreateCrate(playerid, type, status);
    if(id == -1) return SendClientMessage(playerid, COLOR_GREY, "Something wrong happened");
    else SendClientMessage(playerid, COLOR_GREY, "Crate Created");
    return 1;
}
//------------------------------------------

hook OnPlayerDeath(playerid, killerid, reason)
{
    if(PlayerInfo[playerid][pLogged]) {
        if(playerHasCrate[playerid]) {
            DropCrate(playerid, playerHandlingCrate[playerid]);
        }
    }
    return 1;
}