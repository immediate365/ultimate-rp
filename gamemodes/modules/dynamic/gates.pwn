
#define TABLE_GATES "`gates`"

enum e_Gates
{
	gID,
	gExists,
	gModel, gPassword[64],
	Float:gSpeed,
	Float:gRadius,
	gFactionID, gLinkID,
	Float:gSpawn[6],
	Float:gMove[6], gInterior, gWorld, gOpened, gObject
};

new Gates[MAX_GATES][e_Gates];



IsValidGateID(id)
{
	return (id >= 0 && id < MAX_GATES) && Gates[id][gExists];
}

GetNextGateID()
{
	for (new i = 0; i < MAX_GATES; i ++)
	{
		if (!Gates[i][gExists])
		{
			return i;
		}
	}
	return -1;
}

ShowGateEditMenu(playerid, gate)
{
	new
		string[32];

	if (IsValidGateID(gate))
	{
		PlayerInfo[playerid][pSelected] = gate;

		format(string, sizeof(string), "{FFFFFF}Edit gate: %i", gate);

        new factionName[32];
        if(Gates[gate][gFactionID] == -1) 
        {
            factionName = "None";
        } 
        else
        {
            strcpy(factionName, FactionInfo[Gates[gate][gFactionID]][fName]);
        }
		if (Gates[gate][gLinkID])
		{
			Dialog_Show(playerid, EditGate, DIALOG_STYLE_LIST, string, "Gate Location\nGate Position\nGate Destination\nGate Password\t\t%s\nGate Faction\t\t%s\nGate Speed\t\t%.1f\nGate Radius\t\t%.1f\nGate Linker\t\tID: %i", "Select", "Cancel", Gates[gate][gPassword], factionName, Gates[gate][gSpeed], Gates[gate][gRadius], GetGateID(Gates[gate][gLinkID]));
		}
		else
		{
			Dialog_Show(playerid, EditGate, DIALOG_STYLE_LIST, string, "Gate Location\nGate Position\nGate Destination\nGate Password\t\t%s\nGate Faction\t\t%s\nGate Speed\t\t%.1f\nGate Radius\t\t%.1f\nGate Linker\t\tNot Specified", "Select", "Cancel", Gates[gate][gPassword], factionName, Gates[gate][gSpeed], Gates[gate][gRadius]);
		}
	}
	return 1;
}

OpenGate(playerid, gate)
{
	if (IsValidGateID(gate))
	{
		GateHandler(gate);

		if (Gates[gate][gLinkID] > 0) GateHandler(GetGateID(Gates[gate][gLinkID]));

		if (Gates[gate][gOpened])
		{
			SendClientMessageEx(playerid, COLOR_GREY, "You have opened the gate.");
		}
		else
		{
			SendClientMessageEx(playerid, COLOR_GREY, "You have closed the gate.");
		}
	}
}

GateHandler(gate)
{
	if (IsValidGateID(gate))
	{
		Gates[gate][gOpened] = !Gates[gate][gOpened];

		if (Gates[gate][gOpened])
		{
			MoveDynamicObject(Gates[gate][gObject], Gates[gate][gMove][0], Gates[gate][gMove][1], Gates[gate][gMove][2], Gates[gate][gSpeed], Gates[gate][gMove][3], Gates[gate][gMove][4], Gates[gate][gMove][5]);
		}
		else
		{
			MoveDynamicObject(Gates[gate][gObject], Gates[gate][gSpawn][0], Gates[gate][gSpawn][1], Gates[gate][gSpawn][2], Gates[gate][gSpeed], Gates[gate][gSpawn][3], Gates[gate][gSpawn][4], Gates[gate][gSpawn][5]);
		}
	}
}

UpdateGate(gate)
{
	if (!Gates[gate][gExists]) return 0;

	DestroyDynamicObject(Gates[gate][gObject]);

	Gates[gate][gObject] = CreateDynamicObject(Gates[gate][gModel], Gates[gate][gSpawn][0], Gates[gate][gSpawn][1], Gates[gate][gSpawn][2], Gates[gate][gSpawn][3], Gates[gate][gSpawn][4], Gates[gate][gSpawn][5], Gates[gate][gWorld], Gates[gate][gInterior]);
	Gates[gate][gOpened] = 0;

	if (Gates[gate][gLinkID] > 0)
	{
		UpdateGate(GetGateID(Gates[gate][gLinkID]));
	}

	return 1;
}

GetGateID(id) // id = SQL id
{
	for (new i = 0; i < MAX_GATES; i ++)
	{
		if (IsValidGateID(i) && Gates[i][gID] == id)
		{
			return i;
		}
	}

	return -1;
}
mysql_escaped(const string[])
{
	new
		retString[300];

	mysql_escape_string(string, retString);

	return retString;
}
SaveGate(gate)
{
	static
		queryString[1024];

	if (!Gates[gate][gExists]) return 0;

	format(queryString, sizeof(queryString), "UPDATE "#TABLE_GATES" SET gModel = %i, gPassword = '%s', gSpeed = %.4f, gRadius = %.4f, gFactionID = %i, gLinkID = %i, gX = %.4f, gY = %.4f, gZ = %.4f, gRX = %.4f, gRY = %.4f, gRZ = %.4f",
		Gates[gate][gModel],
		mysql_escaped(Gates[gate][gPassword]),
		Gates[gate][gSpeed],
		Gates[gate][gRadius],
		Gates[gate][gFactionID],
		Gates[gate][gLinkID],
		Gates[gate][gSpawn][0],
		Gates[gate][gSpawn][1],
		Gates[gate][gSpawn][2],
		Gates[gate][gSpawn][3],
		Gates[gate][gSpawn][4],
		Gates[gate][gSpawn][5]
	);

	format(queryString, sizeof(queryString), "%s, gMoveX = %.4f, gMoveY = %.4f, gMoveZ = %.4f, gMoveRX = %.4f, gMoveRY = %.4f, gMoveRZ = %.4f, gInterior = %i, gWorld = %i WHERE gID = %i",
		queryString,
		Gates[gate][gMove][0],
		Gates[gate][gMove][1],
		Gates[gate][gMove][2],
		Gates[gate][gMove][3],
		Gates[gate][gMove][4],
		Gates[gate][gMove][5],
		Gates[gate][gInterior],
		Gates[gate][gWorld],
		Gates[gate][gID]
	);

	return mysql_tquery(connectionID, queryString);
}

IsPlayerNearGate(playerid, Float:range, Float:x, Float:y, Float:z, interior = -1, world = -1)
{
	if (interior == -1)
		interior = GetPlayerInterior(playerid);

	if (world == -1)
		world = GetPlayerVirtualWorld(playerid);

	return (IsPlayerInRangeOfPoint(playerid, range, x, y, z)) && (GetPlayerInterior(playerid) == interior && GetPlayerVirtualWorld(playerid) == world);
}
GetClosestGate(playerid)
{
	for (new i = 0; i < MAX_GATES; i ++)
	{
		if (Gates[i][gExists] && IsPlayerNearGate(playerid, Gates[i][gRadius], Gates[i][gSpawn][0], Gates[i][gSpawn][1], Gates[i][gSpawn][2], Gates[i][gInterior], Gates[i][gWorld]))
		{
			return i;
		}
	}
	return -1;
}


ClearFactionGates(faction)
{
	for (new i = 0; i < MAX_GATES; i ++)
	{
		if (IsValidGateID(i) && Gates[i][gFactionID] == faction)
		{
			DestroyDynamicObject(Gates[i][gObject]);

			Gates[i][gExists] = 0;
			Gates[i][gObject] = INVALID_STREAMER_ID;
		}
	}

	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "DELETE FROM "#TABLE_GATES" WHERE gFactionID = %i", faction);
	mysql_tquery(connectionID, queryBuffer);
}


forward OnGateAdded(gate);
public OnGateAdded(gate)
{
	Gates[gate][gID] = cache_insert_id();

	SaveGate(gate);
}

forward OnLoadGates();
public OnLoadGates()
{
	new
		rows;
	cache_get_row_count(rows);

	for (new i = 0; i < rows; i ++)
	{
		cache_get_value_name(i, "gPassword", Gates[i][gPassword]);

		Gates[i][gExists] = 1;
		cache_get_value_name_int(i, "gID", Gates[i][gID]);
		cache_get_value_name_int(i, "gModel", Gates[i][gModel]);
		cache_get_value_name_float(i, "gSpeed", Gates[i][gSpeed]);
		cache_get_value_name_float(i, "gRadius", Gates[i][gRadius]);
		cache_get_value_name_int(i, "gFactionID", Gates[i][gFactionID]);
		cache_get_value_name_int(i, "gLinkID", Gates[i][gLinkID]);
		cache_get_value_name_float(i, "gX", Gates[i][gSpawn][0]);
		cache_get_value_name_float(i, "gY", Gates[i][gSpawn][1]);
		cache_get_value_name_float(i, "gZ", Gates[i][gSpawn][2]);
		cache_get_value_name_float(i, "gRX", Gates[i][gSpawn][3]);
		cache_get_value_name_float(i, "gRY", Gates[i][gSpawn][4]);
		cache_get_value_name_float(i, "gRZ", Gates[i][gSpawn][5]);
		cache_get_value_name_float(i, "gMoveX", Gates[i][gMove][0]);
		cache_get_value_name_float(i, "gMoveY", Gates[i][gMove][1]);
		cache_get_value_name_float(i, "gMoveZ", Gates[i][gMove][2]);
		cache_get_value_name_float(i, "gMoveRX", Gates[i][gMove][3]);
		cache_get_value_name_float(i, "gMoveRY", Gates[i][gMove][4]);
		cache_get_value_name_float(i, "gMoveRZ", Gates[i][gMove][5]);
		cache_get_value_name_int(i, "gInterior", Gates[i][gInterior]);
		cache_get_value_name_int(i, "gWorld", Gates[i][gWorld]);
		Gates[i][gObject] = INVALID_STREAMER_ID;
		Gates[i][gOpened] = 0;

		UpdateGate(i);
	}
}


Dialog:OpenGate(playerid, response, listitem, inputtext[])
{
	new gate = GetClosestGate(playerid);

	if (!IsValidGateID(gate))
	{
		return 0;
	}
	if (response)
	{
		if (isnull(inputtext))
		{
			return Dialog_Show(playerid, OpenGate, DIALOG_STYLE_INPUT, "{FFFFFF}Gate Password", "Please input the password of this gate:", "Submit", "Cancel");
		}
		else if (strcmp(Gates[gate][gPassword], inputtext) != 0)
		{
			return Dialog_Show(playerid, OpenGate, DIALOG_STYLE_INPUT, "{FFFFFF}Gate Password", "You have specified the incorrect password.\n\nPlease input the password of this gate:", "Submit", "Cancel");
		}
		else
		{
			OpenGate(playerid, gate);
		}
	}
	return 1;
}

Dialog:GatePassword(playerid, response, listitem, inputtext[])
{
	new
		gate = PlayerInfo[playerid][pSelected];

	if (!IsValidGateID(gate))
	{
		return 0;
	}
	if (response)
	{
		if (isnull(inputtext) || strlen(inputtext) > 64)
		{
			return Dialog_Show(playerid, GatePassword, DIALOG_STYLE_INPUT, "{FFFFFF}Gate Password", "Please input the password for this gate (use 'none' to reset):", "Submit", "Back");
		}
		else
		{
			if (!strcmp(inputtext, "none", true)) {
				Gates[gate][gPassword][0] = 0;
			} else {
				strcpy(Gates[gate][gPassword], inputtext, 64);
			}
			SaveGate(gate);
			SendClientMessageEx(playerid, COLOR_GREY, "You have set the password of gate %i to '%s'.", gate, inputtext);
		}
	}
	else
	{
		ShowGateEditMenu(playerid, gate);
	}
	return 1;
}

Dialog:GateFaction(playerid, response, listitem, inputtext[])
{
	new
		gate = PlayerInfo[playerid][pSelected];

	if (!IsValidGateID(gate))
	{
		return 0;
	}
	if (response)
	{
		new faction;

		if (sscanf(inputtext, "i", faction))
		{
			return Dialog_Show(playerid, GateFaction, DIALOG_STYLE_INPUT, "{FFFFFF}Gate Faction", "Please input the faction ID for this gate (use -1 to reset):", "Submit", "Back");
		}
		else
		{
            if(!(-1 <= faction < MAX_FACTIONS) || (faction >= 0 && FactionInfo[faction][fType] == FACTION_NONE))
            {
				return Dialog_Show(playerid, GateFaction, DIALOG_STYLE_INPUT, "{FFFFFF}Gate Faction", "You have specified an invalid faction ID.\n\nPlease input the faction ID for this gate (use -1 to reset):", "Submit", "Back");
            }
			else
			{
				if (faction == -1)
				{
					Gates[gate][gFactionID] = -1;

					SaveGate(gate);
					SendClientMessageEx(playerid, COLOR_GREY, "You have reset the faction of gate %i.", gate);
				}
				else
				{
					Gates[gate][gFactionID] = faction;

					SaveGate(gate);
					SendClientMessageEx(playerid, COLOR_GREY, "You have set the faction of gate %i to %s.", gate, FactionInfo[faction][fName]);
				}
			}
		}
	}
	else
	{
		ShowGateEditMenu(playerid, gate);
	}
	return 1;
}

Dialog:GateSpeed(playerid, response, listitem, inputtext[])
{
	new
		gate = PlayerInfo[playerid][pSelected];

	if (!IsValidGateID(gate))
	{
		return 0;
	}
	if (response)
	{
		new Float:speed;

		if (sscanf(inputtext, "f", speed))
		{
			return Dialog_Show(playerid, GateSpeed, DIALOG_STYLE_INPUT, "{FFFFFF}Gate Speed", "Please input the speed to set for this gate below:", "Submit", "Cancel");
		}
		else if (speed < 0.0 || speed > 20.0)
		{
			return Dialog_Show(playerid, GateSpeed, DIALOG_STYLE_INPUT, "{FFFFFF}Gate Speed", "The speed must be between 0.0 and 20.0.\n\nPlease input the speed to set for this gate below:", "Submit", "Cancel");
		}
		else
		{
			Gates[gate][gSpeed] = speed;

			SaveGate(gate);
			SendClientMessageEx(playerid, COLOR_GREY, "You have set the speed of gate %i to %.1f.", gate, speed);
		}
	}
	else
	{
		ShowGateEditMenu(playerid, gate);
	}
	return 1;
}

Dialog:GateLink(playerid, response, listitem, inputtext[])
{
    //soon for houses
	return 1;
}

Dialog:GateRadius(playerid, response, listitem, inputtext[])
{
	new
		gate = PlayerInfo[playerid][pSelected];

	if (!IsValidGateID(gate))
	{
		return 0;
	}
	if (response)
	{
		new Float:radius;

		if (sscanf(inputtext, "f", radius))
		{
			return Dialog_Show(playerid, GateRadius, DIALOG_STYLE_INPUT, "{FFFFFF}Gate Radius", "Please input the radius to set for this gate below:", "Submit", "Cancel");
		}
		else if (radius < 0.0 || radius > 15.0)
		{
			return Dialog_Show(playerid, GateRadius, DIALOG_STYLE_INPUT, "{FFFFFF}Gate Radius", "The radius must be between 0.0 and 15.0.\n\nPlease input the radius to set for this gate below:", "Submit", "Cancel");
		}
		else
		{
			Gates[gate][gRadius] = radius;

			SaveGate(gate);
			SendClientMessageEx(playerid, COLOR_GREY, "You have set the radius of gate %i to %.1f.", gate, radius);
		}
	}
	else
	{
		ShowGateEditMenu(playerid, gate);
	}
	return 1;
}

Dialog:EditGate(playerid, response, listitem, inputtext[])
{
	new
		gate = PlayerInfo[playerid][pSelected];

	if (!IsValidGateID(gate))
	{
		return 0;
	}
	if (response)
	{
		switch (listitem)
		{
			case 0:
			{
				GetPlayerPos(playerid, Gates[gate][gSpawn][0], Gates[gate][gSpawn][1], Gates[gate][gSpawn][2]);
				GetPlayerFacingAngle(playerid, Gates[gate][gSpawn][5]);

				Gates[gate][gSpawn][3] = 0.0;
				Gates[gate][gSpawn][4] = 0.0;

				Gates[gate][gInterior] = GetPlayerInterior(playerid);
				Gates[gate][gWorld] = GetPlayerVirtualWorld(playerid);

				UpdateGate(gate);
				SaveGate(gate);
	            SendAdminMessage(COLOR_LIGHTRED, "> %s{FF6347} %s has edited the location of gate %i.", GetAdminRank1(playerid), GetPlayerRPName(playerid), gate);

 			}
			case 1:
			{
				EditDynamicObjectEx(playerid, EDIT_TYPE_GATE, Gates[gate][gObject], gate);
				SendClientMessageEx(playerid, COLOR_GREY, "Click on the disk icon to save changes.");
			}
			case 2:
			{
				EditDynamicObjectEx(playerid, EDIT_TYPE_GATE_MOVE, Gates[gate][gObject], gate);
				SendClientMessageEx(playerid, COLOR_GREY, "Click on the disk icon to save changes.");
			}
			case 3:
			{
				Dialog_Show(playerid, GatePassword, DIALOG_STYLE_INPUT, "{FFFFFF}Gate Password", "Please input the password to set for this gate below (use 'none' to reset):", "Submit", "Back");
			}
			case 4:
			{
				Dialog_Show(playerid, GateFaction, DIALOG_STYLE_INPUT, "{FFFFFF}Gate Faction", "Please input the faction ID to set for this gate below (use -1 to reset):", "Submit", "Back");
			}
			case 5:
			{
				Dialog_Show(playerid, GateSpeed, DIALOG_STYLE_INPUT, "{FFFFFF}Gate Speed", "Please input the speed to set for this gate below:", "Submit", "Cancel");
			}
			case 6:
			{
				Dialog_Show(playerid, GateRadius, DIALOG_STYLE_INPUT, "{FFFFFF}Gate Radius", "Please input the radius to set for this gate below:", "Submit", "Cancel");
			}
			case 7:
			{
				Dialog_Show(playerid, GateLink, DIALOG_STYLE_INPUT, "{FFFFFF}Gate Linker", "Please input the ID of the gate to link to this one (use -1 to reset):", "Submit", "Cancel");
			}
		}
	}
	return 1;
}



CMD:creategate(playerid, params[])
{
	new modelid;

	if(PlayerInfo[playerid][pAdmin] < 8 && !PlayerInfo[playerid][pDynamicAdmin])
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	else if (sscanf(params, "i", modelid))
	{
		return SendClientMessageEx(playerid, COLOR_SYNTAX, "/creategate (model ID)");
	}
	else if (!IsGateModel(modelid))
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You have specified an invalid model ID.");
	}
	else if (modelid == 17951 || modelid == 3294)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "That model can't be used as it causes problems in SA-MP.");
	}
	else
	{
		new id = GetNextGateID();

		if (id == -1)
		{
			SendClientMessageEx(playerid, COLOR_GREY, "There are no available gate slots.");
		}
		else
		{
			GetPlayerPos(playerid, Gates[id][gSpawn][0], Gates[id][gSpawn][1], Gates[id][gSpawn][2]);
			GetPlayerFacingAngle(playerid, Gates[id][gSpawn][5]);

			Gates[id][gExists] = 1;
			Gates[id][gModel] = modelid;
			Gates[id][gPassword] = 0;
			Gates[id][gSpeed] = 2.0;
			Gates[id][gRadius] = 5.0;
			Gates[id][gFactionID] = -1;
			Gates[id][gLinkID] = 0;
			Gates[id][gSpawn][0] += 3.0 * floatsin(-Gates[id][gSpawn][5], degrees);
			Gates[id][gSpawn][1] += 3.0 * floatcos(-Gates[id][gSpawn][5], degrees);
			Gates[id][gMove][0] = Gates[id][gSpawn][0];
			Gates[id][gMove][1] = Gates[id][gSpawn][1];
			Gates[id][gMove][2] = Gates[id][gSpawn][2];
			Gates[id][gMove][3] = -1000.0;
			Gates[id][gMove][4] = -1000.0;
			Gates[id][gMove][5] = -1000.0;
			Gates[id][gInterior] = GetPlayerInterior(playerid);
			Gates[id][gWorld] = GetPlayerVirtualWorld(playerid);
			Gates[id][gObject] = INVALID_STREAMER_ID;
			Gates[id][gOpened] = 0;
			UpdateGate(id);
			mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO "#TABLE_GATES" (gModel) VALUES(%i)", modelid);
			mysql_tquery(connectionID, queryBuffer, "OnGateAdded", "i", id);
			SendClientMessageEx(playerid, COLOR_GREY, "You have created gate %i (/editgate).", id);
			EditDynamicObjectEx(playerid, EDIT_TYPE_GATE, Gates[id][gObject], id);
		}
	}
	return 1;
}

CMD:gotogate(playerid, params[])
{
	new gate;

	if(PlayerInfo[playerid][pAdmin] < 8 && !PlayerInfo[playerid][pDynamicAdmin])
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	else if (sscanf(params, "i", gate))
	{
		return SendClientMessageEx(playerid, COLOR_SYNTAX, "Usage: /gotogate (gate ID)");
	}
	else if (!IsValidGateID(gate))
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You have specified an invalid gate ID.");
	}
	else
	{
		SetPlayerPos(playerid, Gates[gate][gSpawn][0], Gates[gate][gSpawn][1], Gates[gate][gSpawn][2]);
        SetPlayerInterior(playerid, Gates[gate][gInterior]);
        SetPlayerVirtualWorld(playerid, Gates[gate][gWorld]);
		SendClientMessageEx(playerid, COLOR_GREY, "You have teleported to gate %i.", gate);
	}
	return 1;
}

CMD:deletegate(playerid, params[])
{
	new gate;

	if(PlayerInfo[playerid][pAdmin] < 8 && !PlayerInfo[playerid][pDynamicAdmin])
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	else if (sscanf(params, "i", gate))
	{
		return SendClientMessageEx(playerid, COLOR_SYNTAX, "Usage: /deletegate (gate ID)");
	}
	else if (!IsValidGateID(gate))
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You have specified an invalid gate ID.");
	}
	else
	{
		DestroyDynamicObject(Gates[gate][gObject]);

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "DELETE FROM "#TABLE_GATES" WHERE gID = %i", Gates[gate][gID]);
		mysql_tquery(connectionID, queryBuffer);

		Gates[gate][gExists] = 0;
		SendClientMessageEx(playerid, COLOR_GREY, "You have deleted gate %i.", gate);
	}
	return 1;
}

CMD:checkgate(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] < 8 && !PlayerInfo[playerid][pDynamicAdmin])
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	else
	{
		new gate = GetClosestGate(playerid);

		if (gate == -1)
		{
			SendClientMessageEx(playerid, COLOR_GREY, "There is no gate nearby.");
		}
		else
		{
			SendClientMessageEx(playerid, COLOR_GREY, "The gate ID is: %i. Use /editgate to edit the gate.", gate);
		}
	}
	return 1;
}

CMD:editgate(playerid, params[])
{
	new gate;

	if(PlayerInfo[playerid][pAdmin] < 8 && !PlayerInfo[playerid][pDynamicAdmin])
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	else if (sscanf(params, "i", gate))
	{
		return SendClientMessageEx(playerid, COLOR_SYNTAX, "Usage: /editgate (gate ID)");
	}
	else if (!IsValidGateID(gate))
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You have specified an invalid gate ID.");
	}
	else
	{
		ShowGateEditMenu(playerid, gate);
	}
	return 1;
}