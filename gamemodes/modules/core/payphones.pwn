#define TABLE_PAYPHONES "`payphones`"

/*


*/

enum e_Payphones {
	phID,
	phExists,
	phNumber,
	phOccupied,
	phCaller,
	Float:phX,
	Float:phY,
	Float:phZ,
	Float:phA,
	phInterior,
	phWorld,
	phObject,
	Text3D:phText
};

new Payphones[MAX_PAYPHONES][e_Payphones];



IsValidPayphoneID(id)
{
	return (id >= 0 && id < MAX_PAYPHONES) && Payphones[id][phExists];
}

GetNextPayphoneID()
{
	for (new i = 0; i < MAX_PAYPHONES; i ++)
	{
		if (!Payphones[i][phExists])
		{
			return i;
		}
	}
	return -1;
}


SavePayphone(id)
{
	static
		queryString[512];

	if (!Payphones[id][phExists]) return 0;

	format(queryString, sizeof(queryString), "UPDATE "#TABLE_PAYPHONES" SET phNumber = %i, phX = %.4f, phY = %.4f, phZ = %.4f, phA = %.4f, phInterior = %i, phWorld = %i WHERE phID = %i",
		Payphones[id][phNumber],
		Payphones[id][phX],
		Payphones[id][phY],
		Payphones[id][phZ],
		Payphones[id][phA],
		Payphones[id][phInterior],
		Payphones[id][phWorld],
		Payphones[id][phID]
	);

	return mysql_tquery(connectionID, queryString);
}

IsPlayerNearPayPhone(playerid, Float:range, Float:x, Float:y, Float:z, interior = -1, world = -1)
{
	if (interior == -1)
		interior = GetPlayerInterior(playerid);

	if (world == -1)
		world = GetPlayerVirtualWorld(playerid);

	return (IsPlayerInRangeOfPoint(playerid, range, x, y, z)) && (GetPlayerInterior(playerid) == interior && GetPlayerVirtualWorld(playerid) == world);
}

CallPayphone(playerid, payphone)
{
	foreach (new i : Player)
	{
		if (IsPlayerNearPayPhone(i, 20.0, Payphones[payphone][phX], Payphones[payphone][phY], Payphones[payphone][phZ], Payphones[payphone][phInterior], Payphones[payphone][phWorld]))
		{
			SendClientMessage(i, COLOR_PURPLE, "* The payphone is ringing. ((/answer))");
		}
	}

	Payphones[payphone][phCaller] = playerid;

	UpdatePayphoneText(payphone);
}

AssignPayphone(playerid, payphone)
{
	if (IsValidPayphoneID(payphone))
	{
		PlayerInfo[playerid][pPayphone] = payphone;

		Payphones[payphone][phOccupied] = true;
		Payphones[payphone][phCaller] = INVALID_PLAYER_ID;

		UpdatePayphoneText(payphone);
	}
}

UpdatePayphoneText(id)
{
	new
		string[64];

	if (!Payphones[id][phExists]) return 0;

	if (IsPlayerConnected(Payphones[id][phCaller])) {
		format(string, sizeof(string), "ID: %i\nNumber: %i\n{FFD000}Ringing (/answer)", id, Payphones[id][phNumber]);
	}
	else if (Payphones[id][phOccupied]) {
		format(string, sizeof(string), "ID: %i\nNumber: %i\n{FF5030}Occupied", id, Payphones[id][phNumber]);
	}
	else {
		format(string, sizeof(string), "ID: %i\nNumber: %i\n{33CC33}Available (/call)", id, Payphones[id][phNumber]);
	}

	UpdateDynamic3DTextLabelText(Payphones[id][phText], COLOR_GREY, string);
	return 1;
}

UpdatePayphone(id)
{
	if (!Payphones[id][phExists]) return 0;

	DestroyDynamicObject(Payphones[id][phObject]);
	DestroyDynamic3DTextLabel(Payphones[id][phText]);

	Payphones[id][phObject] = CreateDynamicObject(1216, Payphones[id][phX], Payphones[id][phY], Payphones[id][phZ], 0.0, 0.0, Payphones[id][phA], Payphones[id][phWorld], Payphones[id][phInterior]);
	Payphones[id][phText] = CreateDynamic3DTextLabel("Payphone", COLOR_GREY, Payphones[id][phX], Payphones[id][phY], Payphones[id][phZ] + 0.5, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, Payphones[id][phWorld], Payphones[id][phInterior]);

	UpdatePayphoneText(id);
	return 1;
}

IsPhoneBusy(number)
{
	new targetid = GetPhonePlayerID(number);

	return (targetid != INVALID_PLAYER_ID && PlayerInfo[targetid][pCalling] > 0);
}

GetPhonePayphoneID(number)
{
	for (new i = 0; i < MAX_PAYPHONES; i ++)
	{
		if (IsValidPayphoneID(i) && Payphones[i][phNumber] == number)
		{
			return i;
		}
	}

	return -1;
}

GetPhonePlayerID(number)
{
	foreach (new i : Player)
	{
		if (PlayerInfo[i][pPhone] == number)
		{
			return i;
		}
	}

	return INVALID_PLAYER_ID;
}

IsPlayerNearRingingPayphone(playerid)
{
	new payphone = GetClosestPayphone(playerid);

	return (IsValidPayphoneID(payphone) && Payphones[payphone][phCaller] != INVALID_PLAYER_ID);
}


GetClosestPayphone(playerid)
{
	for (new i = 0; i < MAX_PAYPHONES; i ++)
	{
		if (Payphones[i][phExists] && IsPlayerNearPayPhone(playerid, 2.0, Payphones[i][phX], Payphones[i][phY], Payphones[i][phZ], Payphones[i][phInterior], Payphones[i][phWorld]))
		{
			return i;
		}
	}
	return -1;
}

AddPayphone(Float:x, Float:y, Float:z, Float:angle, interior, world)
{
	new
		id = GetNextPayphoneID();

	if (id != -1)
	{
		Payphones[id][phExists] = 1;
		Payphones[id][phNumber] = Random(1000000, 9999999);
		Payphones[id][phOccupied] = 0;
		Payphones[id][phCaller] = INVALID_PLAYER_ID;
		Payphones[id][phX] = x;
		Payphones[id][phY] = y;
		Payphones[id][phZ] = z;
		Payphones[id][phA] = angle;
		Payphones[id][phInterior] = interior;
		Payphones[id][phWorld] = world;
		Payphones[id][phObject] = INVALID_STREAMER_ID;
		Payphones[id][phText] = Text3D:INVALID_3DTEXT_ID;

		UpdatePayphone(id);

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO "#TABLE_PAYPHONES" (phInterior) VALUES(%i)", interior);
		mysql_tquery(connectionID, queryBuffer, "OnPayphoneAdded", "i", id);
	}
	return id;
}

ResetPayphone(playerid)
{
	if (PlayerInfo[playerid][pPayphone] != -1)
	{
		Payphones[PlayerInfo[playerid][pPayphone]][phOccupied] = 0;
		UpdatePayphoneText(PlayerInfo[playerid][pPayphone]);
	}
	PlayerInfo[playerid][pPayphone] = -1;
}
forward OnPayphoneAdded(id);
public OnPayphoneAdded(id)
{
	Payphones[id][phID] = cache_insert_id();

	SavePayphone(id);
}
forward OnLoadPayphones();
public OnLoadPayphones()
{
	new
		rows;

	cache_get_row_count(rows);
	for (new i = 0; i < rows; i ++)
	{
		Payphones[i][phExists] = 1;
		cache_get_value_name_int(i, "phID", Payphones[i][phID]);
		cache_get_value_name_int(i, "phNumber", Payphones[i][phNumber]);
		cache_get_value_name_float(i, "phX", Payphones[i][phX]);
		cache_get_value_name_float(i, "phY", Payphones[i][phY]);
		cache_get_value_name_float(i, "phZ", Payphones[i][phZ]);
		cache_get_value_name_float(i, "phA", Payphones[i][phA]);
		cache_get_value_name_int(i, "phInterior", Payphones[i][phInterior]);
		cache_get_value_name_int(i, "phWorld", Payphones[i][phWorld]);
		Payphones[i][phCaller] = INVALID_PLAYER_ID;
		Payphones[i][phObject] = INVALID_STREAMER_ID;
		Payphones[i][phText] = Text3D:INVALID_3DTEXT_ID;

		UpdatePayphone(i);
	}
	printf("["#SERVER_REVISION"] %d payphones loaded.", rows);
}


CMD:createpayphone(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] < 7 && !PlayerInfo[playerid][pDynamicAdmin])
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	else if (GetClosestPayphone(playerid) != -1)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "There is another payphone nearby.");
	}
	else
	{
		new
			Float:x,
			Float:y,
			Float:z,
			Float:angle,
			id = -1;

		GetPlayerPos(playerid, x, y, z);
		GetPlayerFacingAngle(playerid, angle);

		x += 2.0 * floatsin(-angle, degrees);
		y += 2.0 * floatcos(-angle, degrees);

		id = AddPayphone(x, y, z, angle, GetPlayerInterior(playerid), GetPlayerVirtualWorld(playerid));

		if (id == -1)
		{
			return SendClientMessageEx(playerid, COLOR_GREY, "There are no available payphone slots.");
		}
		else
		{
			EditDynamicObjectEx(playerid, EDIT_TYPE_PAYPHONE, Payphones[id][phObject], id);
			SendClientMessageEx(playerid, COLOR_SYNTAX, "You have added payphone %i (/editpayphone).", id);
		}
	}
	return 1;
}

CMD:gotopayphone(playerid, params[])
{
	new id;

	if(PlayerInfo[playerid][pAdmin] < 7 && !PlayerInfo[playerid][pDynamicAdmin])
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	else if (sscanf(params, "i", id))
	{
		return SendClientMessageEx(playerid, COLOR_SYNTAX, "Usage: /gotopayphone (payphone ID)");
	}
	else if (!IsValidPayphoneID(id))
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You have specified an invalid payphone ID.");
	}
	else
	{
		SetPlayerPos(playerid, Payphones[id][phX], Payphones[id][phY], Payphones[id][phZ]);
        SetPlayerVirtualWorld(playerid, Payphones[id][phWorld]);
        SetPlayerInterior(playerid, Payphones[id][phInterior]);
 
		SendClientMessageEx(playerid, COLOR_SYNTAX, "You have teleported to payphone %i.", id);
	}
	return 1;
}

CMD:editpayphone(playerid, params[])
{
	new id;

	if(PlayerInfo[playerid][pAdmin] < 7 && !PlayerInfo[playerid][pDynamicAdmin])
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	else if (sscanf(params, "i", id))
	{
		return SendClientMessageEx(playerid, COLOR_SYNTAX, "Usage: /editpayphone (payphone ID)");
	}
	else if (!IsValidPayphoneID(id))
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You have specified an invalid payphone ID.");
	}
	else
	{
		EditDynamicObjectEx(playerid, EDIT_TYPE_PAYPHONE, Payphones[id][phObject], id);
		SendClientMessageEx(playerid, COLOR_SYNTAX, "Click on the disk icon to save changes.");
	}
	return 1;
}

CMD:deletepayphone(playerid, params[])
{
	new id;

	if(PlayerInfo[playerid][pAdmin] < 7 && !PlayerInfo[playerid][pDynamicAdmin])
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	else if (sscanf(params, "i", id))
	{
		return SendClientMessageEx(playerid, COLOR_SYNTAX, "Usage: /deletepayphone (payphone ID)");
	}
	else if (!IsValidPayphoneID(id))
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You have specified an invalid payphone ID.");
	}
	else
	{
		if (Payphones[id][phCaller] != INVALID_PLAYER_ID)
		{
			HangupCall(Payphones[id][phCaller]);
		}

		DestroyDynamic3DTextLabel(Payphones[id][phText]);
		DestroyDynamicObject(Payphones[id][phObject]);

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "DELETE FROM "#TABLE_PAYPHONES" WHERE `phID` = %i", Payphones[id][phID]);
		mysql_tquery(connectionID, queryBuffer);

		Payphones[id][phExists] = 0;
		SendClientMessageEx(playerid, COLOR_SYNTAX, "You have deleted payphone %i.", id);
	}
	return 1;
}