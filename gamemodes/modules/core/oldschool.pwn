#include <YSI\y_hooks>
//https://ultimaterp.net/forum/index.php?threads/old-school-recognition-v2-last-one-was-closed-for-w-e-reason.13509/
// Old school
new pOldSchool[MAX_PLAYERS], pOSToggle[MAX_PLAYERS];

/*hook OnPlayerLogin(playerid) {
	cache_get_value_name_int(0, "oldschool", pOldSchool[playerid]);
	cache_get_value_name_int(0, "ostoggle", pOSToggle[playerid]);
	return 1;
}*/

CMD:toggleos(playerid, params[])
{
    pOSToggle[playerid] = !pOSToggle[playerid];
    
    if(!pOSToggle[playerid])
    {
        SendClientMessage(playerid, COLOR_GREY, "You have toggled on Old School chat.");
    }
    else
    {
        SendClientMessage(playerid, COLOR_GREY, "You have toggled off Old School chat.");
    }
    
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET ostoggle = %i WHERE uid = %i", pOSToggle[playerid], PlayerInfo[playerid][pID]);
	mysql_tquery(connectionID, queryBuffer);

	return 1;
}

alias:oldschool("os")
CMD:oldschool(playerid, params[])
{
	new string[180];
    if(!pOldSchool[playerid] && !PlayerInfo[playerid][pAdmin])
    {
        return SendClientMessage(playerid, COLOR_GREY, "You're not authorised to use this command.");
	}
	if(pOSToggle[playerid])
	{
		return SendClientMessage(playerid, COLOR_GREY, "You have Old School chat toggled off.");
	}
	if(isnull(params))
	{
		return SendClientMessage(playerid, COLOR_GREY, "USAGE: /oldschool [message] | /toggleos to turn off this chat.");
	}
	if(strlen(params) > 100)
	{
		return SendClientMessage(playerid, COLOR_GREY, "Your message is too long! Please make sure it is [1 -> 100] characters.");
	}
	if(PlayerInfo[playerid][pAdmin] > 1) {
	   format(string, sizeof(string), "%s{9ACD32}", GetAdminRank1(playerid));
    }
	else if(pOldSchool[playerid]) {
	   string = "{0BB15C}Old School{9ACD32}";
    }
	
	foreach(new i : Player)
	{
		if(PlayerInfo[i][pAdmin] > 1 || pOldSchool[i] && !pOSToggle[i])
		{
			 SendClientMessageEx(i, COLOR_LIGHTGREEN, "** [%s] %s: %s **", string, GetPlayerRPName(playerid), params);
		}
  	}
	return 1;
}

CMD:setoldschool(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] < HEAD_ADMIN && !PlayerInfo[playerid][pDynamicAdmin])
	{
		return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}

	new targetid;
	if(sscanf(params, "u", targetid) || !IsPlayerConnected(targetid))
	{
		return SendClientMessage(playerid, COLOR_GREY, "USAGE: /setoldschool [playerid]");
	}
	if((pOldSchool[targetid] = !pOldSchool[targetid]))
	{
		SendClientMessage(targetid, COLOR_GREEN, "You are now a Old School player! Thank you for your dedication to the server.");
		SendClientMessageEx(playerid, COLOR_AQUA, "You have made %s an Old School player.", GetPlayerRPName(targetid));
		SendAdminMessage(COLOR_LIGHTRED, "> %s has made %s an old school player.", GetPlayerRPName(playerid), GetPlayerRPName(targetid));
	}
	else
	{
		SendClientMessage(targetid, COLOR_GREEN, "You are no longer an Old School player.");
		SendClientMessageEx(playerid, COLOR_AQUA, "You have removed %s's Old School player status.", GetPlayerRPName(targetid));
		SendAdminMessage(COLOR_LIGHTRED, "> %s has removed %s's old school player status.", GetPlayerRPName(playerid), GetPlayerRPName(targetid));
	}	

	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET oldschool = %i WHERE uid = %i", pOldSchool[targetid], PlayerInfo[targetid][pID]);
	mysql_tquery(connectionID, queryBuffer);

    ForceUpdateTag(targetid);

	return 1;
}

Dialog:DIALOG_OSLOCKER(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        switch(listitem)
        {
            case 0: Dialog_Show(playerid, DIALOG_OS_MISC, DIALOG_STYLE_LIST, "Old School - Misc", "Painkillers ({228B22}Full health{FFFFFF})\nKevlar Vest ({00FFFF}75 Armor{FFFFFF})", "Select", "Return");
            case 1: Dialog_Show(playerid, DIALOG_OS_JOBS, DIALOG_STYLE_LIST, "Old School - Jobs", "Pizzaman\nCourier\nFisherman\nBodyguard\nWeapon Dealer\nMechanic\nMiner\nSweeper\nTaxi Driver\nDrug Dealer\nLawyer\nDetective\nThief", "Select", "Return");
            case 2: 
            {
                new skins[311], index;
                for(new i = 0; i < 312; i ++)
                {
                    if(i != 74)
                    {
                        skins[index++] = i;
                    }
                }

                ShowPlayerSelectionMenu(playerid, MODEL_SELECTION_OLDSCHOOL, COLOR_GREEN, "Old School Clothes", skins);
            }
        }
    }
    return 1;
}
Dialog:DIALOG_OS_MISC(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        switch(listitem)
        {
            case 0:
            {
                new Float:health;
                GetPlayerHealth(playerid, health);
                if(health >= 100)
                {
                    return SendClientMessage(playerid, COLOR_WHITE, "There's no point taking painkillers as you won't feel the benefits of it right now.");
                }
                SetPlayerHealth(playerid, 100);
                SendClientMessage(playerid, COLOR_WHITE, "You take some of the painkillers found in the locker.");
            }
            case 1:
            {
                new Float:armour;
                GetPlayerArmour(playerid, armour);
                if(armour >= 75)
                {
                    return SendClientMessage(playerid, COLOR_WHITE, "There's no point replacing your current kevlar vest right now.");
                }
                SetScriptArmour(playerid, 75);
                SendClientMessage(playerid, COLOR_WHITE, "Complementary kevlar vest has been equipped.");
            }
        }
    }
    else
    {
        Dialog_Show(playerid, DIALOG_OSLOCKER, DIALOG_STYLE_LIST, "Old School Locker", "Miscellaneous\nJob Recruitment\nClothing Storage\n", "Select", "Close");
    }
    return 1;
}
Dialog:DIALOG_OS_JOBS(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        if(PlayerInfo[playerid][pJob] == JOB_NONE)
        {
            PlayerInfo[playerid][pJob] = listitem;
            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET job = %i WHERE uid = %i", listitem, PlayerInfo[playerid][pID]);
            mysql_tquery(connectionID, queryBuffer);
        }
        else if(PlayerInfo[playerid][pSecondJob]  == JOB_NONE && (PlayerInfo[playerid][pVIPPackage] >= 2 || PlayerInfo[playerid][pLevel] >= 25))
        {
            PlayerInfo[playerid][pSecondJob] = listitem;
            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET secondjob = %i WHERE uid = %i", listitem, PlayerInfo[playerid][pID]);
            mysql_tquery(connectionID, queryBuffer);
        }
        else {
            return SendClientMessage(playerid, COLOR_GREY, "You already have a job.");
        }
        SendClientMessageEx(playerid, COLOR_AQUA, "You are now a {FF6347}%s{33CCFF}. Use /jobhelp for a list of commands related to your new job.", jobLocations[listitem][jobName]);
    }
    else
    {
        Dialog_Show(playerid, DIALOG_OSLOCKER, DIALOG_STYLE_LIST, "Old School Locker", "Miscellaneous\nJob Recruitment\nClothing Storage\n", "Select", "Close");
    }
    return 1;
}
Dialog:DIALOG_OS_CLOTHES(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new skins[311], index;

        for(new i = 0; i < 312; i ++)
        {
            if(i != 74)
            {
                skins[index++] = i;
            }
        }
        ShowPlayerSelectionMenu(playerid, MODEL_SELECTION_OLDSCHOOL, COLOR_GREEN, "Old School Clothes", skins);
    }
    else
    {
        Dialog_Show(playerid, DIALOG_OSLOCKER, DIALOG_STYLE_LIST, "Old School Locker", "Miscellaneous\nJob Recruitment\nClothing Storage\n", "Select", "Close");
    }
    return 1;
}

CMD:oslocker(playerid, params[])
{
    if(!pOldSchool[playerid])
    {
        return SendClientMessage(playerid, COLOR_GREY, "You're not authorised to use this command.");
	}
    
	//SendClientMessage(playerid, COLOR_WHITE, "Beware: This command is in development, you may experience bugs.");
	// this command will only function correctly when the lockers have been established - lance
    if(!IsPlayerInRangeOfPoint(playerid, 3.0, -219.85, 1403.82, 27.77) && GetPlayerVirtualWorld(playerid) != 1002196)
	{
        return SendClientMessage(playerid, COLOR_GREY, "You are not in range of the Old School locker.");
	}
	Dialog_Show(playerid, DIALOG_OSLOCKER, DIALOG_STYLE_LIST, "Old School Locker", "Miscellaneous\nJob Recruitment\nClothing Storage\n", "Select", "Close");
	return 1;
}

hook OnGameModeInit()
{
    CreateDynamic3DTextLabel("Old School Locker\n/oslocker to get started", COLOR_YELLOW, -219.85, 1403.82, 27.77, 10.0, .worldid = 1002196);
	CreateDynamicPickup(1277, 1, -219.85, 1403.82, 27.77, .worldid = 1002196);
}
