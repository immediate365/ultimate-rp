UpdateLandText(landid)
{
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT COUNT(*) FROM landobjects WHERE landid = %i", LandInfo[landid][lID]);
	mysql_tquery(connectionID, queryBuffer, "OnQueryFinished", "ii", THREAD_UPDATE_LANDLABELS, landid);
}


ShowLandsOnMap(playerid, enable)
{
	foreach(new i : Land)
	{
	    if(LandInfo[i][lExists])
	    {
		    if(enable) {
 				GangZoneShowForPlayer(playerid, LandInfo[i][lGangZone], (LandInfo[i][lOwnerID] >= 0) ? (0xFF6347AA) : (0x33CC33AA));
			} else {
		    	GangZoneHideForPlayer(playerid, LandInfo[i][lGangZone]);
			}
		}
	}

	PlayerInfo[playerid][pShowLands] = enable;
}

IsPointInLand(landid, Float:x, Float:y)
{
	if((LandInfo[landid][lMinX] <= x <= LandInfo[landid][lMaxX]) && (LandInfo[landid][lMinY] <= y <= LandInfo[landid][lMaxY]))
	{
	    return 1;
	}

	return 0;
}


HasLandPerms(playerid, landid)
{
	if(LandInfo[landid][lOwnerType] == E_LAND_NONE) 
		return 0;
    if(LandInfo[landid][lOwnerID] == PlayerInfo[playerid][pGang] && LandInfo[landid][lOwnerType] == E_LAND_GANG)
        return 1;
    if(LandInfo[landid][lOwnerID] == PlayerInfo[playerid][pFaction] && LandInfo[landid][lOwnerType] == E_LAND_FACTION)
		return 1;
		
	return PlayerInfo[playerid][pLandPerms] == landid || IsLandOwner(playerid, landid) || LIST_contains_val(PlayerInfo[playerid][pLandKeys], landid);
}

IsLandOwner(playerid, landid)
{
	if(LandInfo[landid][lOwnerID] == PlayerInfo[playerid][pID] && LandInfo[landid][lOwnerType] == E_LAND_PLAYER)
	    return 1;
    if(LandInfo[landid][lOwnerID] == PlayerInfo[playerid][pGang] && PlayerInfo[playerid][pGangRank] >= 5 && LandInfo[landid][lOwnerType] == E_LAND_GANG)
        return 1;
	if(LandInfo[landid][lOwnerID] == PlayerInfo[playerid][pFaction] && PlayerInfo[playerid][pFactionLeader] && LandInfo[landid][lOwnerType] == E_LAND_FACTION)
	    return 1;

	return 0;
}

GetLandID(sql_id)
{
	foreach (new i : Land)
	{
		if(LandInfo[i][lID] == sql_id) {
			return i;
		}
	}
	return -1;
}

SetLandOwner(landid, type, extraid)
{
	switch(type)
	{
	    case E_LAND_NONE:
	    {
	        strcpy(LandInfo[landid][lOwner], "Nobody", 7);
		    LandInfo[landid][lOwnerID] = -1;
			LandInfo[landid][lOwnerType] = E_LAND_NONE;
	    }
	    case E_LAND_PLAYER:
	    {
	    	GetPlayerName(extraid, LandInfo[landid][lOwner], MAX_PLAYER_NAME);
	    	LandInfo[landid][lOwnerID] = PlayerInfo[extraid][pID];
	    	LandInfo[landid][lOwnerType] = E_LAND_PLAYER;
		}
		case E_LAND_GANG:
		{
		    strcpy(LandInfo[landid][lOwner], GangInfo[extraid][gName], 32);
	    	LandInfo[landid][lOwnerID] = extraid;
	    	LandInfo[landid][lOwnerType] = E_LAND_GANG;
		}
		case E_LAND_FACTION:
		{
			strcpy(LandInfo[landid][lOwner], FactionInfo[extraid][fName], 48);
	    	LandInfo[landid][lOwnerID] = extraid;
	    	LandInfo[landid][lOwnerType] = E_LAND_FACTION;
		}
	}

	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE lands SET ownerid = %i, owner = '%e', ownertype = %i WHERE id = %i", LandInfo[landid][lOwnerID], LandInfo[landid][lOwner], LandInfo[landid][lOwnerType], LandInfo[landid][lID]);
	mysql_tquery(connectionID, queryBuffer);

	ReloadLand(landid);
}

GetLandObjectID(sql_id)
{
    for(new i = 0, j = Streamer_GetUpperBound(STREAMER_TYPE_OBJECT); i <= j; i ++)
    {
        if(IsValidDynamicObject(i) && Streamer_GetExtraInt(i, E_OBJECT_TYPE) == E_OBJECT_LAND && Streamer_GetExtraInt(i, E_OBJECT_INDEX_ID) == sql_id)
        {
            return i;
		}
	}

	return INVALID_STREAMER_ID;
}

GetLandObjectCapacity(level, land)
{
	new objects = 0;
	switch(level)
	{
	    case 1: objects = 100;
	    case 2: objects = 150;
	    case 3: objects = 200;
	    case 4: objects = 250;
	    case 5: objects = 300;
	    case 6: objects = 350;
	}
	if(LandInfo[land][lStreamType] > 0)
	    objects *= 2;
	    
	if(LandInfo[land][lCustomObjectLimit] > 0)
		objects = LandInfo[land][lCustomObjectLimit];
	
	return objects;
}

RemoveLandObject(objectid)
{
    if(IsValidDynamicObject(objectid) && Streamer_GetExtraInt(objectid, E_OBJECT_TYPE) == E_OBJECT_LAND)
	{
 		new
	        id = Streamer_GetExtraInt(objectid, E_OBJECT_INDEX_ID);

	    DeleteLandObject(objectid);

	    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "DELETE FROM landobjects WHERE id = %i", id);
	    mysql_tquery(connectionID, queryBuffer);
		return 1;
	}
	return 0;
}

DeleteLandObject(objectid)
{
	if(IsValidDynamicObject(objectid) && Streamer_GetExtraInt(objectid, E_OBJECT_TYPE) == E_OBJECT_LAND)
	{
    	new Text3D:textid = Text3D:Streamer_GetExtraInt(objectid, E_OBJECT_3DTEXT_ID);

        if(IsValidDynamic3DTextLabel(textid))
        {
            DestroyDynamic3DTextLabel(textid);
        }
        DestroyDynamicObject(objectid);
	}
}

RemoveAllLandObjects(landid)
{
    if(LandInfo[landid][lExists])
	{
	    for(new i = 0, j = Streamer_GetUpperBound(STREAMER_TYPE_OBJECT); i <= j; i ++)
	    {
	        if(IsValidDynamicObject(i) && Streamer_GetExtraInt(i, E_OBJECT_TYPE) == E_OBJECT_LAND && Streamer_GetExtraInt(i, E_OBJECT_EXTRA_ID) == LandInfo[landid][lID])
	        {
             	DeleteLandObject(i);
			}
		}

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "DELETE FROM landobjects WHERE landid = %i", LandInfo[landid][lID]);
		mysql_tquery(connectionID, queryBuffer);
	}
}

ReloadAllLandObjects(landid)
{
    if(LandInfo[landid][lExists])
	{
	    for(new i = 0, j = Streamer_GetUpperBound(STREAMER_TYPE_OBJECT); i <= j; i ++)
	    {
	        if(IsValidDynamicObject(i) && Streamer_GetExtraInt(i, E_OBJECT_TYPE) == E_OBJECT_LAND && Streamer_GetExtraInt(i, E_OBJECT_EXTRA_ID) == LandInfo[landid][lID])
	        {
             	DeleteLandObject(i);
			}
		}

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM landobjects WHERE landid = %i", LandInfo[landid][lID]);
		mysql_tquery(connectionID, queryBuffer, "THREAD_LOAD_LANDOBJECTS", "i", LandInfo[landid][lLabels]);
	}
}

ReloadLand(landid)
{
	if(LandInfo[landid][lExists])
	{
	    DestroyDynamicArea(LandInfo[landid][lArea]);
	    GangZoneDestroyEx(LandInfo[landid][lGangZone]);
	    
	    DestroyDynamic3DTextLabel(LandInfo[landid][lTextdraw]);
	    DestroyDynamicPickup(LandInfo[landid][lPickup]);

	    LandInfo[landid][lArea] = CreateDynamicRectangle(LandInfo[landid][lMinX], LandInfo[landid][lMinY], LandInfo[landid][lMaxX], LandInfo[landid][lMaxY]);
     	LandInfo[landid][lGangZone] = GangZoneCreateEx(LandInfo[landid][lMinX], LandInfo[landid][lMinY], LandInfo[landid][lMaxX], LandInfo[landid][lMaxY]);
     	
	    LandInfo[landid][lTextdraw] = CreateDynamic3DTextLabel("Land", COLOR_GREY, LandInfo[landid][lMinX], LandInfo[landid][lMinY], LandInfo[landid][lHeight] - 1.0, 10.0);
	    LandInfo[landid][lPickup] = CreateDynamicPickup(19524, 1, LandInfo[landid][lMinX], LandInfo[landid][lMinY], LandInfo[landid][lHeight] - 1.0);
	    
		UpdateLandText(landid);
	    foreach(new i : Player)
	    {
	        if(PlayerInfo[i][pShowLands])
	        {
	            GangZoneShowForPlayer(i, LandInfo[landid][lGangZone], (LandInfo[landid][lOwnerID] >= 0) ? (0xFF6347AA) : (0x33CC33AA));
			}
		}
	}
}

GetNearbyLand(playerid)
{
    if(GetPlayerInterior(playerid) == 0 && GetPlayerVirtualWorld(playerid) == 0)
	{
		foreach(new i : Land)
		{
			if(LandInfo[i][lExists] && IsPlayerInDynamicArea(playerid, LandInfo[i][lArea]))
			{
			    return i;
			}
		}
	}

	return -1;
}


ReloadLandObject(objectid, labels)
{
	if(IsValidDynamicObject(objectid) && Streamer_GetExtraInt(objectid, E_OBJECT_TYPE) == E_OBJECT_LAND)
	{
	    new
	        id = Streamer_GetExtraInt(objectid, E_OBJECT_INDEX_ID);

	    DeleteLandObject(objectid);

	    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM landobjects WHERE id = %i", id);
	    mysql_tquery(connectionID, queryBuffer, "THREAD_LOAD_LANDOBJECTS", "i", labels);
	}
}


// table: landkeys{ landid(int), uid(int) };
forward OnAdjustLandPerms(playerid, landid, username[]);
public OnAdjustLandPerms(playerid, landid, username[])
{
    new uid, rows = cache_num_rows();
    if(rows)
	{
	    cache_get_value_name_int(0, "uid", uid);
		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "DELETE FROM landkeys WHERE landid = %i AND uid = %i", LandInfo[landid][lID], uid);
		mysql_tquery(connectionID, queryBuffer);
		
		SendClientMessageEx(playerid, COLOR_GREY, "%s's land permissions have been removed.", username);
	}
	else
	{
		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO landkeys VALUES(%i, (SELECT uid FROM users WHERE username = '%e'))", LandInfo[landid][lID], username);
		mysql_tquery(connectionID, queryBuffer);

		SendClientMessageEx(playerid, COLOR_GREY, "%s has been granted permissision to build in your land.", username);
	}
	return 1;
}

forward OnAdminCreateLand(playerid, landid, price, Float:minx, Float:miny, Float:maxx, Float:maxy, Float:height);
public OnAdminCreateLand(playerid, landid, price, Float:minx, Float:miny, Float:maxx, Float:maxy, Float:height)
{
	strcpy(LandInfo[landid][lOwner], "Nobody", MAX_PLAYER_NAME);

	LandInfo[landid][lExists] = 1;
	LandInfo[landid][lID] = cache_insert_id();
	LandInfo[landid][lOwnerID] = -1;
	LandInfo[landid][lOwnerType] = E_LAND_NONE;
	LandInfo[landid][lLevel] = 1;
	LandInfo[landid][lPrice] = price;
	LandInfo[landid][lMinX] = minx;
	LandInfo[landid][lMinY] = miny;
	LandInfo[landid][lMaxX] = maxx;
	LandInfo[landid][lMaxY] = maxy;

	LandInfo[landid][lHeight] = height;
	LandInfo[landid][lGangZone] = -1;
    LandInfo[landid][lArea] = -1;
    Iter_Add(Land, landid);

    ReloadLand(landid);
	SendAdminMessage(COLOR_LIGHTRED, "> %s{FF6347} %s has created land id %i (%s)", GetAdminRank1(playerid), GetPlayerRPName(playerid), landid, FormatNumber(price));
    SendClientMessageEx(playerid, COLOR_GREEN, "** Land %i created successfully.", landid);
}



forward THREAD_LOAD_LANDS(extraid);
public THREAD_LOAD_LANDS(extraid)
{
    new rows = cache_num_rows();
    for(new i = 0; i < rows && i < MAX_LANDS; i ++)
    {
        cache_get_value_name(i, "owner", LandInfo[i][lOwner], MAX_PLAYER_NAME);

        LandInfo[i][lID] = cache_get_field_content_int(i, "id");
        LandInfo[i][lOwnerID] = cache_get_field_content_int(i, "ownerid");
        LandInfo[i][lOwnerType] = cache_get_field_content_int(i, "ownertype");
        LandInfo[i][lLevel] = cache_get_field_content_int(i, "level");
        LandInfo[i][lPrice] = cache_get_field_content_int(i, "price");
        LandInfo[i][lMinX] = cache_get_field_content_float(i, "min_x");
        LandInfo[i][lMinY] = cache_get_field_content_float(i, "min_y");
        LandInfo[i][lMaxX] = cache_get_field_content_float(i, "max_x");
        LandInfo[i][lMaxY] = cache_get_field_content_float(i, "max_y");
        LandInfo[i][lHeight] = cache_get_field_content_float(i, "height");
        LandInfo[i][lStreamType] = cache_get_field_content_int(i, "streamtype");
        LandInfo[i][lCustomObjectLimit] = cache_get_field_content_int(i, "objectlimit");
        LandInfo[i][lTogPerms] = cache_get_field_content_int(i, "togperms");

        LandInfo[i][lGangZone] = -1;
        LandInfo[i][lArea] = -1;
        LandInfo[i][lLabels] = 0;
        //LandInfo[i][lTextdraw];
        LandInfo[i][lExists] = 1;
        Iter_Add(Land, i);

        ReloadLand(i);
    }

    printf("["#SERVER_REVISION"] %i lands loaded.", rows);
    return 1;
}

forward THREAD_LOAD_LANDOBJECTS(extraid);
public THREAD_LOAD_LANDOBJECTS(extraid)
{
    new rows = cache_num_rows();
    new objectid, streamid;
    for(new i = 0; i < rows; i ++)
    {
        if((streamid = GetLandID(cache_get_field_content_int(i, "landid"))) >= 0 && LandInfo[streamid][lStreamType] > 0) {
            objectid = CreateDynamicObject(cache_get_field_content_int(i, "modelid"), cache_get_field_content_float(i, "pos_x"), cache_get_field_content_float(i, "pos_y"), cache_get_field_content_float(i, "pos_z"), cache_get_field_content_float(i, "rot_x"), cache_get_field_content_float(i, "rot_y"), cache_get_field_content_float(i, "rot_z"), .areaid = LandInfo[streamid][lArea]);
            //Streamer_SetIntData(STREAMER_TYPE_OBJECT, objectid, E_STREAMER_AREA_ID, LandInfo[cache_get_field_content_int(i, "landid")][lArea]);
        }
        else
            objectid = CreateDynamicObject(cache_get_field_content_int(i, "modelid"), cache_get_field_content_float(i, "pos_x"), cache_get_field_content_float(i, "pos_y"), cache_get_field_content_float(i, "pos_z"), cache_get_field_content_float(i, "rot_x"), cache_get_field_content_float(i, "rot_y"), cache_get_field_content_float(i, "rot_z"), .worldid = 0, .interiorid = 0);

        Streamer_SetExtraInt(objectid, E_OBJECT_TYPE, E_OBJECT_LAND);
        Streamer_SetExtraInt(objectid, E_OBJECT_INDEX_ID, cache_get_field_content_int(i, "id"));
        Streamer_SetExtraInt(objectid, E_OBJECT_EXTRA_ID, cache_get_field_content_int(i, "landid"));
        Streamer_SetExtraFloat(objectid, E_OBJECT_X, cache_get_field_content_float(i, "pos_x"));
        Streamer_SetExtraFloat(objectid, E_OBJECT_Y, cache_get_field_content_float(i, "pos_y"));
        Streamer_SetExtraFloat(objectid, E_OBJECT_Z, cache_get_field_content_float(i, "pos_z"));

        if(cache_get_field_content_int(i, "move_x") != 0.0 && cache_get_field_content_int(i, "move_y") != 0.0) {
            LIST_push_back_val(gateArray, objectid);
        }

        static
            matIdx[3],
            matColorIdx[3];

        cache_get_value_name_int(i, "Mat1", matIdx[0]);
        cache_get_value_name_int(i, "Mat2", matIdx[1]);
        cache_get_value_name_int(i, "Mat3", matIdx[2]);
        cache_get_value_name_int(i, "MatColor1", matColorIdx[0]);
        cache_get_value_name_int(i, "MatColor2", matColorIdx[1]);
        cache_get_value_name_int(i, "MatColor3", matColorIdx[2]);

        if(extraid)
        {
            static
                string[128],
                Text3D:e3dtext;

            cache_get_value_name(i, "name", string);
            format(string, sizeof(string), "Name: %s\nID: %i\nMaterials[] = [%i, %i, %i]", string, objectid, matIdx[0], matIdx[1], matIdx[2]);
            e3dtext =  CreateDynamic3DTextLabel(string, COLOR_GREY2, cache_get_field_content_float(i, "pos_x"), cache_get_field_content_float(i, "pos_y"), cache_get_field_content_float(i, "pos_z"), 10.0);
            Streamer_SetExtraInt(objectid, E_OBJECT_3DTEXT_ID, _:e3dtext);
        }
        

        for(new m = 0; m != 3; m ++) //texture check-up
        {
            if(MaterialIDs[matIdx[m]][ModelID] != 0)
            {
                SetDynamicObjectMaterial(objectid, m, MaterialIDs[matIdx[m]][ModelID], MaterialIDs[matIdx[m]][TxdName], MaterialIDs[matIdx[m]][TextureName], MaterialColors[matColorIdx[m]][ColorHex]);
            }
            else if(matColorIdx[m] != 0)
            {
                SetDynamicObjectMaterial(objectid, m, -1, MaterialIDs[matIdx[m]][TxdName], MaterialIDs[matIdx[m]][TextureName], MaterialColors[matColorIdx[m]][ColorHex]);
            }
        }
    }
    return 1;
}


CMD:editland(playerid, params[])
{
	new landid, option[32], param[64];
	if(PlayerInfo[playerid][pAdmin] < 7 && !PlayerInfo[playerid][pDynamicAdmin])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	if(sscanf(params, "is[32]S()[64]", landid, option, param))
	{
	    SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /editland [landid] [option]");
		SendClientMessage(playerid, COLOR_GREY, "OPTIONS: Price, Level, Height, Owner, Areaphase");
		return 1;
	}
    if(!strcmp(option, "price", true))
	{
	
 		if(PlayerInfo[playerid][pAdmin] < 7)
			return SendClientMessage(playerid, COLOR_GREY, "You must be Assistant Management or above to use this.");
			
	    new value;
		if(sscanf(param, "i", value))
	    {
			return SendClientMessageEx(playerid, COLOR_SYNTAX, "USAGE: /editland [%i] [%s] [value]", landid, option);
		}
		if(!(1<= value <= 100000000))
		{
		    return SendClientMessageEx(playerid, COLOR_SYNTAX, "Value cannot be less than 1 or more than 100M");
		}
	    LandInfo[landid][lPrice] = value;
	    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE lands SET price = %i WHERE id = %i", value, LandInfo[landid][lID]);
		mysql_tquery(connectionID, queryBuffer);

		SendAdminMessage(COLOR_LIGHTRED, "> %s{FF6347} %s has edited land id %i price to %s", GetAdminRank1(playerid), GetPlayerRPName(playerid), landid, FormatNumber(value));
		SendClientMessageEx(playerid, COLOR_AQUA, "** You set land %i's price to %i.", landid, value);
		ReloadLand(landid);
	}
	else if(!strcmp(option, "level", true))
	{
	    new value;
		if(sscanf(param, "i", value))
	    {
			return SendClientMessageEx(playerid, COLOR_SYNTAX, "USAGE: /editland [%i] [%s] [value]", landid, option);
		}
		if(!(1 <= value <= 6))
		{
		    return SendClientMessage(playerid, COLOR_SYNTAX, "Land levels cannot be below 0 or more than 6");
		}
	    LandInfo[landid][lLevel] = value;
	    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE lands SET level = %i WHERE id = %i", value, LandInfo[landid][lID]);
		mysql_tquery(connectionID, queryBuffer);
		SendAdminMessage(COLOR_LIGHTRED, "> %s{FF6347} %s has set land id %i level to %d", GetAdminRank1(playerid), GetPlayerRPName(playerid), landid, value);

		SendClientMessageEx(playerid, COLOR_AQUA, "** You set land %i's level to %i.", landid, value);
		ReloadLand(landid);
	}
	else if(!strcmp(option, "areaphase", true))
	{
	    new value;
		if(sscanf(param, "i", value))
	    {
			return SendClientMessageEx(playerid, COLOR_SYNTAX, "USAGE: /editland [%i] [%s] [value]", landid, option);
		}
		if(!(0 <= value <= 1))
		{
		    return SendClientMessage(playerid, COLOR_SYNTAX, "Areaphase cannot be below 0 or more than 1");
		}
	    LandInfo[landid][lStreamType] = value;
	    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE lands SET streamtype = %i WHERE id = %i", value, LandInfo[landid][lID]);
		mysql_tquery(connectionID, queryBuffer);
		SendAdminMessage(COLOR_LIGHTRED, "> %s{FF6347} %s has set land id %i areaphase to %d", GetAdminRank1(playerid), GetPlayerRPName(playerid), landid, value);

		SendClientMessageEx(playerid, COLOR_AQUA, "** You set land %i's areaphase to %i.", landid, value);
		ReloadLand(landid);
	}
	else if(!strcmp(option, "maxobjects", true))
	{
	    new value;
		if(sscanf(param, "i", value))
	    {
			return SendClientMessageEx(playerid, COLOR_SYNTAX, "USAGE: /editland [%i] [%s] [value]", landid, option);
		}
		if(!(0 <= value <= 10000))
		{
		    return SendClientMessage(playerid, COLOR_SYNTAX, "Custom object limit cannot be below 0 or more than 10000");
		}
	    LandInfo[landid][lCustomObjectLimit] = value;
	    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE lands SET objectlimit = %i WHERE id = %i", value, LandInfo[landid][lID]);
		mysql_tquery(connectionID, queryBuffer);
		SendAdminMessage(COLOR_LIGHTRED, "> %s{FF6347} %s has set land id %i custom object limit to %d", GetAdminRank1(playerid), GetPlayerRPName(playerid), landid, value);

		SendClientMessageEx(playerid, COLOR_AQUA, "** You set land %i's custom object limit to %i.", landid, value);
		ReloadLand(landid);
	}
	else if(!strcmp(option, "togperms", true))
	{
	    new value;
		if(sscanf(param, "i", value))
	    {
			return SendClientMessageEx(playerid, COLOR_SYNTAX, "USAGE: /editland [%i] [%s] [value]", landid, option);
		}
		if(!(0 <= value <= 1))
		{
		    return SendClientMessage(playerid, COLOR_SYNTAX, "Togperms cannot be below 0 or more than 1");
		}
	    LandInfo[landid][lTogPerms] = value;
	    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE lands SET togperms = %i WHERE id = %i", value, LandInfo[landid][lID]);
		mysql_tquery(connectionID, queryBuffer);
		SendAdminMessage(COLOR_LIGHTRED, "> %s{FF6347} %s has set land id %i togperms to %d", GetAdminRank1(playerid), GetPlayerRPName(playerid), landid, value);

		SendClientMessageEx(playerid, COLOR_AQUA, "** You set land %i's togperms to %i.", landid, value);
		ReloadLand(landid);
	}
	else if(!strcmp(option, "height", true))
	{
	    if(sscanf(param, "s", "confirm"))
	    {
			return SendClientMessageEx(playerid, COLOR_SYNTAX, "USAGE: /editland [%i] [%s] [confirm]", landid, option);
		}
        new Float:zCoord[2];
		GetPlayerPos(playerid, zCoord[0], zCoord[0], zCoord[1]);
	    LandInfo[landid][lHeight] = zCoord[1] + 1.0;
	  //  LandInfo[landid][lPickup] = zCoord[1]; We need this, land pickup, when you create a land at height it will create a pickup like house pickup.
	    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE lands SET height = %f WHERE id = %i", zCoord[1], LandInfo[landid][lID]);
		mysql_tquery(connectionID, queryBuffer);

		SendClientMessageEx(playerid, COLOR_AQUA, "** You have land %i's Z (height) pos to your current Z (height) Pos (%f).", landid, zCoord[1]);
		ReloadLand(landid);
	}
	else if(!strcmp(option, "owner", true))
	{
	    new targetid, type;
		if(sscanf(param, "ii", type, targetid))
	    {
			SendClientMessageEx(playerid, COLOR_SYNTAX, "USAGE: /editland [%i] [%s] [type] [id]", landid, option);
			SendClientMessage(playerid, COLOR_SYNTAX, "Available Types: (-1) - None, (0) - Player, (1) - Gang, (2) - Faction");
			return 1;
		}
		switch(type)
		{
		    case E_LAND_NONE:
		    {
		        targetid = INVALID_PLAYER_ID;
		    }
		    case E_LAND_PLAYER:
			{
			    if(!IsPlayerConnected(targetid))
			        return SendClientMessage(playerid, COLOR_GREY, "Invalid player ID.");
			}
			case E_LAND_GANG:
			{
			 	if(!(0 <= targetid < MAX_GANGS) || !GangInfo[targetid][gSetup])
			        return SendClientMessage(playerid, COLOR_GREY, "Invalid gang!");
			}
			case E_LAND_FACTION:
		    {
		     	if(!(0 <= targetid < MAX_FACTIONS) || FactionInfo[targetid][fType] == FACTION_NONE)
			        return SendClientMessage(playerid, COLOR_GREY, "Invalid faction!");
		    }
		}
	   	SetLandOwner(landid, type, targetid);
		format(param, sizeof(param), "%s (uid: %i)", PlayerInfo[targetid][pUsername], PlayerInfo[targetid][pID]);
		SendAdminMessage(COLOR_LIGHTRED, "> %s{FF6347} %s has set land id %i owner to %s", GetAdminRank1(playerid), GetPlayerRPName(playerid), landid, LandInfo[landid][lOwner]);

		SendClientMessageEx(playerid, COLOR_AQUA, "** You set land %i's owner to %s.", landid, LandInfo[landid][lOwner]);
		ReloadLand(landid);
	}
	else
	{
	    return 0;
	}
	Log_Write("log_dynamic", "%s (uid: %i) has edited land %i's (LID: %i) %s to %s", GetPlayerNameEx(playerid), PlayerInfo[playerid][pID], landid, LandInfo[landid][lID], option, param);
	return 1;
}

CMD:createland(playerid, params[])
{
	new price;

    if(PlayerInfo[playerid][pAdmin] < 7 && !PlayerInfo[playerid][pDynamicAdmin])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	if(sscanf(params, "i", price))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /createland [price]");
	}
	if(price < 1)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "The price can't be below $1.");
	}
	if(GetNearbyLand(playerid) >= 0)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "There is a land in range. Find somewhere else to create this one.");
	}
	if(GetPlayerInterior(playerid) > 0 || GetPlayerVirtualWorld(playerid) > 0)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You cannot create lands indoors.");
	}

	PlayerInfo[playerid][pLandCost] = price;
	PlayerInfo[playerid][pZoneType] = ZONETYPE_LAND;
	ShowPlayerDialog(playerid, DIALOG_CREATEZONE, DIALOG_STYLE_MSGBOX, "Land creation system", "You have entered land creation mode. In order to create a land you need\nto mark four points around the area you want your land to be in, forming\na square. You must make a square or your outcome won't be as expected.\n\nPress {00AA00}Confirm{A9C4E4} to begin land creation.", "Confirm", "Cancel");
	return 1;
}

CMD:removelandobjects(playerid, params[])
{
	new landid;

	if(PlayerInfo[playerid][pAdmin] < 5)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	if(sscanf(params, "i", landid))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /removelandobjects [landid]");
	}
	if(!(0 <= landid < MAX_LANDS) || !LandInfo[landid][lExists])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "Invalid land.");
	}

	RemoveAllLandObjects(landid);
    SendClientMessageEx(playerid, COLOR_AQUA, "** You have removed all land objects for land %i.", landid);
    SendAdminMessage(COLOR_LIGHTRED, "> %s{FF6347} %s has removed all land objects for land %i.", GetAdminRank1(playerid), GetPlayerRPName(playerid), landid);
	return 1;
}

CMD:removeland(playerid, params[])
{
	new landid;

	if(PlayerInfo[playerid][pAdmin] < 7 && !PlayerInfo[playerid][pDynamicAdmin])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	if(sscanf(params, "i", landid))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /removeland [landid]");
	}
	if(!(0 <= landid < MAX_LANDS) || !LandInfo[landid][lExists])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "Invalid land.");
	}

	RemoveAllLandObjects(landid);

	GangZoneDestroyEx(LandInfo[landid][lGangZone]);
	DestroyDynamicArea(LandInfo[landid][lArea]);
	DestroyDynamic3DTextLabel(LandInfo[landid][lTextdraw]);

	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "DELETE FROM lands WHERE id = %i", LandInfo[landid][lID]);
	mysql_tquery(connectionID, queryBuffer);

	Log_Write("log_dynamic", "%s (uid: %i) has deleted land %i (LID: %i).", GetPlayerNameEx(playerid), PlayerInfo[playerid][pID], landid, LandInfo[landid][lID]);

	LandInfo[landid][lID] = 0;
	LandInfo[landid][lExists] = 0;
	LandInfo[landid][lOwnerID] = 0;
	LandInfo[landid][lOwnerType] = E_LAND_NONE;
	LandInfo[landid][lStreamType] = 0;
	LandInfo[landid][lCustomObjectLimit] = 0;
	LandInfo[landid][lTogPerms] = 0;
	Iter_Remove(Land, landid);

    SendClientMessageEx(playerid, COLOR_AQUA, "** You have removed land %i.", landid);
    SendAdminMessage(COLOR_LIGHTRED, "> %s{FF6347} %s has removed land %i.", GetAdminRank1(playerid), GetPlayerRPName(playerid), landid);
	return 1;
}

CMD:gotoland(playerid, params[])
{
	new landid;

	if(PlayerInfo[playerid][pAdmin] < 2)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	if(!PlayerInfo[playerid][pAdminDuty] && PlayerInfo[playerid][pAdmin] < 6)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "This command requires you to be on admin duty. /aduty to go on duty.");
	}
	if(sscanf(params, "i", landid))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /gotoland [landid]");
	}
	if(!(0 <= landid < MAX_LANDS) || !LandInfo[landid][lExists])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "Invalid land.");
	}

	GameTextForPlayer(playerid, "~w~Teleported", 5000, 1);

	SetPlayerPos(playerid, LandInfo[landid][lMinX], LandInfo[landid][lMinY], LandInfo[landid][lHeight]);
	SetPlayerInterior(playerid, 0);
	SetPlayerVirtualWorld(playerid, 0);
	SetCameraBehindPlayer(playerid);
	return 1;
}