#define MAX_LISTED_BANS 10
new gListedItems[MAX_PLAYERS][100];
//functions
ClearListedItems(playerid)
{
	for (new i = 0; i < sizeof(gListedItems[]); i ++)
	{
		gListedItems[playerid][i] = -1;
	}
}
cache_fetch_string(row, field_name[])
{
	new
		retString[128];

	cache_get_value_name(row, field_name, retString);

	return retString;
}
mysql_isnull(const string[])
{
	return (!strcmp(string, "NULL"));
}

ShowBanList(playerid, page = 1)
{
	PlayerInfo[playerid][pBanPage] = page;

	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM `bans` ORDER BY id DESC LIMIT %i, %i", (page - 1) * MAX_LISTED_BANS, MAX_LISTED_BANS);
	mysql_tquery(connectionID, queryBuffer, "OnViewBanList", "i", playerid);
}
//callbacks

forward OnPlayerUnbanPlayer(playerid);
public OnPlayerUnbanPlayer(playerid)
{
	new rows, fields;
	cache_get_row_count(rows);
	cache_get_field_count(fields);

	if (!rows)
	{
		SendClientMessageEx(playerid, COLOR_GREY, "There was an error unbanning the player.");
	}
	else
	{
		new player[MAX_PLAYER_NAME], ip[16];

		cache_get_value_name(0, "username", player);
		cache_get_value_name(0, "ip", ip);

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "DELETE FROM `bans` WHERE id = %i", PlayerInfo[playerid][pSelected]);
		mysql_tquery(connectionID, queryBuffer);

		if (mysql_isnull(player))
		{
			SendAdminMessage(COLOR_LIGHTRED, "AdmCmd: %s has unbanned IP: %s.", GetPlayerRPName(playerid, 0), ip);
		}
		else
		{
			SendAdminMessage(COLOR_LIGHTRED, "AdmCmd: %s has unbanned %s.", GetPlayerRPName(playerid, 0), player);
		}
	}
	return 1;
}
forward OnSelectBan(playerid);
public OnSelectBan(playerid)
{
	new
		rows;

	cache_get_row_count(rows);

	if (rows)
	{
		new
			banPlayer[MAX_PLAYER_NAME];

		cache_get_value_name(0, "username", banPlayer);

		if (mysql_isnull(banPlayer))
		{
			Dialog_Show(playerid, UnbanPlayer, DIALOG_STYLE_MSGBOX, "{FFFFFF}Unban player", "{6688FF}IP:{FFFFFF}\n%s\n\n{6688FF}Banned By:{FFFFFF}\n%s\n\n{6688FF}Date:{FFFFFF}\n%s\n\n{6688FF}Reason:{FFFFFF}\n%s\n\nClick 'Unban' to unban this IP.", "Unban", "Back", cache_fetch_string(0, "ip"), cache_fetch_string(0, "bannedby"), cache_fetch_string(0, "date"), cache_fetch_string(0, "reason"));
		}
		else
		{
			Dialog_Show(playerid, UnbanPlayer, DIALOG_STYLE_MSGBOX, "{FFFFFF}Unban player", "{6688FF}Player:{FFFFFF}\n%s\n\n{6688FF}IP:{FFFFFF}\n%s\n\n{6688FF}Banned By:{FFFFFF}\n%s\n\n{6688FF}Date:{FFFFFF}\n%s\n\n{6688FF}Reason:{FFFFFF}\n%s\n\nClick 'Unban' to unban this player.", "Unban", "Back", banPlayer, cache_fetch_string(0, "ip"), cache_fetch_string(0, "bannedby"), cache_fetch_string(0, "date"), cache_fetch_string(0, "reason"));
		}
	}
	else
	{
		SendClientMessageEx(playerid, COLOR_GREY, "The selected player is no longer in the ban list.");
	}
}

forward OnViewBanList(playerid);
public OnViewBanList(playerid)
{
	new
		rows,
		fields,
		player[MAX_PLAYER_NAME],
		buffer[MAX_LISTED_BANS * 64],
		bannedby[MAX_PLAYER_NAME];

	cache_get_row_count(rows);
	cache_get_field_count(fields);
	buffer = "Player\tBanned By\tReason";
	for (new i = 0; i < rows; i ++)
	{
		cache_get_value_name_int(i, "id", gListedItems[playerid][i]);
		cache_get_value_name(i, "username", player);
		cache_get_value_name(i, "bannedby", bannedby);

		if (mysql_isnull(player))
		{
			format(buffer, sizeof(buffer), "%s\n%s\t%s\t%s", buffer, cache_fetch_string(i, "ip"), bannedby, cache_fetch_string(i, "reason"));
		}
		else
		{
			format(buffer, sizeof(buffer), "%s\n%s\t%s\t%s", buffer, player, bannedby, cache_fetch_string(i, "reason"));
		}
	}

	if (PlayerInfo[playerid][pBanPage] > 1)
	{
		strcat(buffer, "\n<< Go Back");
	}
	if (rows == MAX_LISTED_BANS)
	{
		strcat(buffer, "\n>> Next Page");
	}
	if (!strlen(buffer))
	{
		SendClientMessageEx(playerid, COLOR_GREY, "There are no banned players to display.");
	}
	else
	{
		Dialog_Show(playerid, BanList, DIALOG_STYLE_TABLIST_HEADERS, "{FFFFFF}Select player to unban", buffer, "Select", "Cancel");
	}
	return 1;
}

//dialogs
Dialog:UnbanPlayer(playerid, response, listitem, inputtext[])
{
	if (PlayerInfo[playerid][pAdmin] < JUNIOR_ADMIN) return 0;

	if (response)
	{
		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT username, ip FROM `bans` WHERE id = %i", PlayerInfo[playerid][pSelected]);
		mysql_tquery(connectionID, queryBuffer, "OnPlayerUnbanPlayer", "i", playerid);
	}
	else
	{
		ShowBanList(playerid, PlayerInfo[playerid][pBanPage]);
	}
	return 1;
}

Dialog:BanList(playerid, response, listitem, inputtext[])
{
	if (PlayerInfo[playerid][pAdmin] < JUNIOR_ADMIN) return 0;

	if (response)
	{
		if (!strcmp(inputtext, ">> Next Page"))
		{
			ShowBanList(playerid, PlayerInfo[playerid][pBanPage] + 1);
		}
		else if (!strcmp(inputtext, "<< Go Back"))
		{
			ShowBanList(playerid, PlayerInfo[playerid][pBanPage] - 1);
		}
		else
		{
			new
				id = gListedItems[playerid][listitem];

			PlayerInfo[playerid][pSelected] = id;

			mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM `bans` WHERE id = %i", id);
			mysql_tquery(connectionID, queryBuffer, "OnSelectBan", "i", playerid);
		}
	}
	return 1;
}


CMD:banlist(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] < 7 && !PlayerInfo[playerid][pBanAppealer])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	ShowBanList(playerid);
    return 1;
}