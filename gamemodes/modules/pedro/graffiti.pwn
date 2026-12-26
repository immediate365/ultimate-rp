#include <YSI\y_hooks>

#define MAX_GRAFFITI 50


enum graffitiEnum
{
    GraffitiID,
    GraffitiExists,
    GraffitiText[128],
    GraffitiPlacedBy[MAX_PLAYER_NAME],
    GraffitiPlaceTime,
    Float:GraffitiX,
    Float:GraffitiY,
    Float:GraffitiZ,
    Float:GraffitiA,
}

new playerGraffitiTimer[MAX_PLAYERS];
new GraffitiInfo[MAX_GRAFFITI][graffitiEnum];
new GraffitiObject[MAX_GRAFFITI];



SaveGraffiti(graffiti)
{
    new query[512];
    mysql_format(connectionID, query, sizeof query, "UPDATE `graffiti` SET \
    Text = '%e',\
    PlacedBy = '%e',\
    PlaceTime = %d,\
    X = %f,\
    Y = %f,\
    Z = %f,\
    A = %f WHERE ID = %d",
    GraffitiInfo[graffiti][GraffitiText],
    GraffitiInfo[graffiti][GraffitiPlacedBy],
    GraffitiInfo[graffiti][GraffitiPlaceTime],
    GraffitiInfo[graffiti][GraffitiX],
    GraffitiInfo[graffiti][GraffitiY],
    GraffitiInfo[graffiti][GraffitiZ],
    GraffitiInfo[graffiti][GraffitiA],
    GraffitiInfo[graffiti][GraffitiID]);
    mysql_tquery(connectionID, query);
}

stock strreplace(string[], const search[], const replacement[], bool:ignorecase = false, pos = 0, limit = -1, maxlength = sizeof(string)){
    // No need to do anything if the limit is 0.
    if (limit == 0) return 0;
    new
             sublen = strlen(search),
             replen = strlen(replacement),
        bool:packed = ispacked(string),
             maxlen = maxlength,
             len = strlen(string),
             count = 0
    ;
    // "maxlen" holds the max string length (not to be confused with "maxlength", which holds the max. array size).
    // Since packed strings hold 4 characters per array slot, we multiply "maxlen" by 4.
    if (packed) maxlen *= 4;

    // If the length of the substring is 0, we have nothing to look for..
    if (!sublen) return 0;

    // In this line we both assign the return value from "strfind" to "pos" then check if it's -1.
    while (-1 != (pos = strfind(string, search, ignorecase, pos))) {
        // Delete the string we found
        strdel(string, pos, pos + sublen);

        len -= sublen;

        // If there's anything to put as replacement, insert it. Make sure there's enough room first.
        if (replen && len + replen < maxlen) {
            strins(string, replacement, pos, maxlength);

            pos += replen;
            len += replen;
        }

        // Is there a limit of number of replacements, if so, did we break it?
        if (limit != -1 && ++count >= limit)
            break;
    }
    return count;
}

IsValidGraffitiPoint(id) {
    if(GraffitiInfo[id][GraffitiExists]) {
        return 1;
    }
    return 0;
}

GetNearbyGraffiti(playerid) {
    for(new i; i < MAX_GRAFFITI; i++)
    {
        if(IsPlayerInRangeOfPoint(playerid, 5.0, GraffitiInfo[i][GraffitiX], GraffitiInfo[i][GraffitiY], GraffitiInfo[i][GraffitiZ]))
        {
            return i;
        }
    }
    return -1;
}
UpdateGraffiti(graffiti)
{
    if(IsValidDynamicObject(GraffitiObject[graffiti]))
    {
        DestroyDynamicObject(GraffitiObject[graffiti]);
    }

    if(GraffitiInfo[graffiti][GraffitiID])
    {
        GraffitiObject[graffiti] = CreateDynamicObject(18666, GraffitiInfo[graffiti][GraffitiX], GraffitiInfo[graffiti][GraffitiY], GraffitiInfo[graffiti][GraffitiZ], 0.0, 0.0, GraffitiInfo[graffiti][GraffitiA], .worldid = 0, .interiorid = 0);
        new string[128];
        format(string, sizeof string, "%s", GraffitiInfo[graffiti][GraffitiText]);
        if(strlen(GraffitiInfo[graffiti][GraffitiText]) > 0)
        {
            strreplace(string, "(n)", "\n");
            strreplace(string, "(r)", "{FF0000}");
            strreplace(string, "(g)", "{00FF00}");
            strreplace(string, "(b)", "{0000FF}");
            strreplace(string, "(y)", "{FFFF00}");
            strreplace(string, "(p)", "{FF00FF}");
            strreplace(string, "(lb)", "{00FFFF}");
            strreplace(string, "(w)", "{FFFFFF}");

            SetDynamicObjectMaterialText(GraffitiObject[graffiti], 0, string, OBJECT_MATERIAL_SIZE_256x256, "Comic Sans MS", 27, 1, 0xFFFFFFFF, 0, 1);
        }
    }
}

forward OnPlayerSpraying(playerid);
public OnPlayerSpraying(playerid)
{
	new sprayCounter, sprayingGraffiti;
	new counter[60], graffitiText[128];

	sprayCounter = GetPVarInt(playerid, "GraffitiLength");
	sprayingGraffiti = GetPVarInt(playerid, "GraffitiID");

	GetPVarString(playerid, "GraffitiTag", graffitiText, sizeof graffitiText);

	if(IsPlayerInRangeOfPoint(playerid, 5.0, GraffitiInfo[sprayingGraffiti][GraffitiX], GraffitiInfo[sprayingGraffiti][GraffitiY], GraffitiInfo[sprayingGraffiti][GraffitiZ]))
	{
		sprayCounter--;
		SetPVarInt(playerid, "GraffitiLength", sprayCounter);

		format(counter, sizeof counter, "~w~Spraying~n~~r~%d", sprayCounter);
		GameTextForPlayer(playerid, counter, 5000, 3);
		if(sprayCounter <= 0)
		{
            format(GraffitiInfo[sprayingGraffiti][GraffitiText], 128, "%s", graffitiText);
			UpdateGraffiti(sprayingGraffiti);
			GameTextForPlayer(playerid, "~g~Sprayed", 5000, 3);
			DeletePVar(playerid, "GraffitiID");
            DeletePVar(playerid, "GraffitiTag");
            DeletePVar(playerid, "GraffitiLength");
			KillTimer(playerGraffitiTimer[playerid]);
		}
	}
	else
	{
		DeletePVar(playerid, "GraffitiID");
        DeletePVar(playerid, "GraffitiTag");
        DeletePVar(playerid, "GraffitiLength");
		KillTimer(playerGraffitiTimer[playerid]);
	}
	return 1;
}


forward OnCreateGraffiti(playerid);
public OnCreateGraffiti(playerid)
{
    new Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);
    for(new i; i < sizeof(GraffitiInfo); i++)
    {
        if(!GraffitiInfo[i][GraffitiID])
        {
            GraffitiInfo[i][GraffitiID] = cache_insert_id();
            GraffitiInfo[i][GraffitiX] = x;
            GraffitiInfo[i][GraffitiY] = y;
            GraffitiInfo[i][GraffitiZ] = z;
            GraffitiInfo[i][GraffitiText][0] = 0;
            GraffitiInfo[i][GraffitiPlacedBy][0] = 0;
            GraffitiInfo[i][GraffitiPlaceTime] = 0;

            UpdateGraffiti(i);
            SendClientMessageEx(playerid, COLOR_AQUA, "* Created graffiti with ID %d (DatabaseID: %d).", i, GraffitiInfo[i][GraffitiID]);
            EditDynamicObject(playerid, GraffitiObject[i]);
            SetPVarInt(playerid, "GraffitiID", i);
            PlayerInfo[playerid][pEditType] = EDIT_TYPE_GRAFFITI;
            break;
        }
    }
    return 1;
}

//hooks
hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys) {
    new graffitiText[128];
    GetPVarString(playerid, "GraffitiTag", graffitiText, sizeof graffitiText);
    if(strlen(graffitiText) > 0)
    {
        if(PRESSED(KEY_FIRE) && GetPlayerWeapon(playerid) == WEAPON_SPRAYCAN && GetPVarInt(playerid, "GraffitiID") != -1)
        {
            new
                bool: nearGraffiti;

            for(new i; i < sizeof(GraffitiInfo); i++)
            {
                if(IsPlayerInRangeOfPoint(playerid, 5.0, GraffitiInfo[i][GraffitiX], GraffitiInfo[i][GraffitiY], GraffitiInfo[i][GraffitiZ]))
                {
                    nearGraffiti = true;

                    SetPVarInt(playerid, "GraffitiID", i);
                    SetPVarInt(playerid, "GraffitiLength", 10);
                }
            }
            if(nearGraffiti)
            {
                playerGraffitiTimer [playerid] = SetTimerEx("OnPlayerSpraying", 1000, true, "i", playerid);
            }
        }

        if(RELEASED(KEY_FIRE) && GetPlayerWeapon(playerid) == WEAPON_SPRAYCAN && GetPVarInt(playerid, "GraffitiID") != -1)
        {
            KillTimer(playerGraffitiTimer[playerid]);
            DeletePVar(playerid, "GraffitiID");
            DeletePVar(playerid, "GraffitiTag");
            DeletePVar(playerid, "GraffitiLength");
            GameTextForPlayer(playerid, "~w~Spraying ~n~~r~Stopped", 5000, 3);
        }
    }
    return 1;
}

//commands
CMD:creategraffiti(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] >= 7 || PlayerInfo[playerid][pGangMod] || PlayerInfo[playerid][pDynamicAdmin])
    {
        new query[256], Float:x, Float:y, Float:z;
        GetPlayerPos(playerid, x, y, z);
        mysql_format(connectionID, query, sizeof query, "INSERT INTO `graffiti` (`X`, `Y`, `Z`) VALUES (%f, %f, %f)", x, y, z);
        mysql_tquery(connectionID, query, "OnCreateGraffiti", "d", playerid);
    }
    return 1;
}

CMD:gotograffiti(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] < 7 && (!PlayerInfo[playerid][pGangMod] || !PlayerInfo[playerid][pDynamicAdmin])) {
        return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
    }
    new graffiti_id;

    if(sscanf(params, "i", graffiti_id)) {
        return SendClientMessage(playerid, COLOR_SYNTAX, "Usage: /gotograffiti [id]");
    }
    new graffiti = IsValidGraffitiPoint(graffiti_id);
    if(graffiti == -1) return SendClientMessage(playerid, COLOR_GREY, "Invalid graffiti ID");
    
    SetPlayerPos(playerid, GraffitiInfo[graffiti][GraffitiX], GraffitiInfo[graffiti][GraffitiY], GraffitiInfo[graffiti][GraffitiZ]);
    
    return 1;
}

CMD:deletegraffiti(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] >= 7 || PlayerInfo[playerid][pGangMod] || PlayerInfo[playerid][pDynamicAdmin])
    {
        new graffiti;
        if(sscanf(params, "d", graffiti))
            return SendClientMessage(playerid, COLOR_GREY, "USAGE:/deletegraffiti [Graffiti ID]");

        if(graffiti < 0 || graffiti > MAX_GRAFFITI)
            return SendClientMessageEx(playerid, COLOR_GREY, "Invalid Graffiti specified.");

        if(!GraffitiInfo[graffiti][GraffitiID])
            return SendClientMessageEx(playerid, COLOR_GREY, "Invalid Graffiti specified.");

        GraffitiInfo[graffiti][GraffitiID] = 0;
        GraffitiInfo[graffiti][GraffitiText][0] = 0;
        GraffitiInfo[graffiti][GraffitiPlacedBy][0] = 0;
        GraffitiInfo[graffiti][GraffitiPlaceTime] = 0;
        GraffitiInfo[graffiti][GraffitiX] = 0.0;
        GraffitiInfo[graffiti][GraffitiY] = 0.0;
        GraffitiInfo[graffiti][GraffitiZ] = 0.0;
        DestroyDynamicObject(GraffitiObject[graffiti]);
        GraffitiInfo[graffiti][GraffitiExists] = 0;
        SendClientMessageEx(playerid, COLOR_AQUA, "* Graffiti %d deleted.", graffiti);
        new query[128];
        mysql_format(connectionID, query, sizeof query, "DELETE FROM `graffiti` WHERE ID = %d", GraffitiInfo[graffiti][GraffitiID]);
        mysql_tquery(connectionID, query);
    }
    return 1;
}

CMD:cleargraffiti(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] >= 7 || PlayerInfo[playerid][pGangMod] || PlayerInfo[playerid][pDynamicAdmin])
    {
        new graffiti;
        if(sscanf(params, "d", graffiti))
            return SendClientMessage(playerid, COLOR_GREY, "USAGE:/cleargraffiti [Graffiti ID]");

        if(graffiti < 0 || graffiti > MAX_GRAFFITI)
            return SendClientMessageEx(playerid, COLOR_GREY, "Invalid Graffiti specified.");

        if(!GraffitiInfo[graffiti][GraffitiID])
            return SendClientMessageEx(playerid, COLOR_GREY, "Invalid Graffiti specified.");

        GraffitiInfo[graffiti][GraffitiText][0] = 0;
        UpdateGraffiti(graffiti);
    }
    return 1;
}

CMD:checkgraffiti(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] >= 7 || PlayerInfo[playerid][pGangMod] || PlayerInfo[playerid][pDynamicAdmin])
    {
        new graffiti;
        if(sscanf(params, "d", graffiti))
            return SendClientMessage(playerid, COLOR_GREY, "USAGE:/checkgraffiti [Graffiti ID]");

        if(graffiti < 0 || graffiti > MAX_GRAFFITI)
            return SendClientMessageEx(playerid, COLOR_GREY, "Invalid Graffiti specified.");

        if(!GraffitiInfo[graffiti][GraffitiID])
            return SendClientMessageEx(playerid, COLOR_GREY, "Invalid Graffiti specified.");

        SendClientMessage(playerid, -1, "Graffiti Info:");
        if(strlen(GraffitiInfo[graffiti][GraffitiText]) > 70)
        {
            SendClientMessageEx(playerid, COLOR_GREY, "Text: %.70s ...", GraffitiInfo[graffiti][GraffitiText]);
            SendClientMessageEx(playerid, COLOR_GREY, "Text: ... %.70s", GraffitiInfo[graffiti][GraffitiText][70]);
        }
        else SendClientMessageEx(playerid, COLOR_GREY, "Text: %s", GraffitiInfo[graffiti][GraffitiText]);
        SendClientMessageEx(playerid, COLOR_GREY, "Placed By: %s", GraffitiInfo[graffiti][GraffitiPlacedBy]);
    }
    return 1;
}

CMD:editgraffiti(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] >= 7 || PlayerInfo[playerid][pGangMod] || PlayerInfo[playerid][pDynamicAdmin])
    {
        new graffiti;
        if(sscanf(params, "d", graffiti))
            return SendClientMessage(playerid, COLOR_GREY, "USAGE:/editgraffiti [Graffiti ID]");

        if(graffiti < 0 || graffiti > MAX_GRAFFITI)
            return SendClientMessageEx(playerid, COLOR_GREY, "Invalid Graffiti specified.");

        if(!GraffitiInfo[graffiti][GraffitiID])
            return SendClientMessageEx(playerid, COLOR_GREY, "Invalid Graffiti specified.");

        SetPVarInt(playerid, "GraffitiID", graffiti);
        PlayerInfo[playerid][pEditType] = EDIT_TYPE_GRAFFITI;
        EditDynamicObject(playerid, GraffitiObject[graffiti]);
    }
    return 1;
}

CMD:graffiti(playerid, params[])
{
    if(PlayerInfo[playerid][pGang] == -1)
        return SendClientMessageEx(playerid, COLOR_GREY, "You do not have access to this.");

    if(GetPlayerInterior(playerid) != 0 || GetPlayerVirtualWorld(playerid) != 0)
        return SendClientMessageEx(playerid, COLOR_GREY, "You need to be outside.");

    for(new i; i < sizeof(GraffitiInfo); i++)
    {
        if(IsPlayerInRangeOfPoint(playerid, 5.0, GraffitiInfo[i][GraffitiX], GraffitiInfo[i][GraffitiY], GraffitiInfo[i][GraffitiZ]))
        {
            SetPVarInt(playerid, "GraffitiID", i);
            Dialog_Show(playerid, Graffiti, DIALOG_STYLE_INPUT, "Graffiti", "{FFFFFF}Type in a message for the graffiti.\n\n\
            BBCode:\n\
            {AFAFAF}(n) New Line\n\
            {AFAFAF}(r) {FF0000}Red{FFFFFF}\n\
            {AFAFAF}(g) {00FF00}Green{FFFFFF}\n\
            {AFAFAF}(b) {0000FF}Blue{FFFFFF}\n\
            {AFAFAF}(y) {FFFF00}Yellow{FFFFFF}\n\
            {AFAFAF}(p) {FF00FF}Pink{FFFFFF}\n\
            {AFAFAF}(lb) {00FFFF}Lightblue{FFFFFF}\n\
            {AFAFAF}(w) {FFFFFF}White", "Write", "Exit");
        }
    }
    return 1;
}


//dialogs
Dialog:Graffiti(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        if(strlen(inputtext) > 60 || strlen(inputtext) < 2)
            return callcmd::graffiti(playerid, "");

        SetPVarInt(playerid, "GraffitiLength", strlen(inputtext));
        SetPVarString(playerid, "GraffitiTag", inputtext);
        SendClientMessage(playerid, COLOR_AQUA, "* You set your graffiti tag. You can now spray at the graffiti.");
        SendClientMessageEx(playerid, COLOR_WHITE, "Tag: %s", inputtext);
    }
    DeletePVar(playerid, "GraffitiID");
    return 1;
}