JudgeOnlineCheck()
{
	foreach(new i: Player)
	{
		if(IsAJudge(i))	return 1;
	}
	return 0;
}

IsAJudge(playerid)
{
	if(PlayerInfo[playerid][pFaction] != -1 && GetFactionType(playerid) == FACTION_JUDICIAL) return 1;
	return 0;
}
CMD:present(playerid, params[])
{
  	if(IsAJudge(playerid))
	{
		new giveplayerid;
		if(sscanf(params, "u", giveplayerid)) return SendClientMessage(playerid, COLOR_GREY, "Usage: /present [player]");
		if(IsPlayerConnected(giveplayerid))
		{
			if(giveplayerid == playerid) return SendClientMessageEx(playerid, COLOR_GREY, "You can't use this command on yourself!");
			if(PlayerInfo[giveplayerid][pBeingSentenced] == 0) return SendClientMessageEx(playerid, COLOR_GREY, "That person isn't pending a sentence!");
			if(courtjail[giveplayerid] == 0) return SendClientMessageEx(playerid, COLOR_GREY, "That person isn't in the courthouse jail!");
			if(courtjail[giveplayerid] > 0)
			{
				SetPlayerPos(giveplayerid, 1406.145, -1774.3, 7308.95);
		    	SetPlayerFacingAngle(giveplayerid, 93.34);
			}
			courtjail[giveplayerid] = 0;
		    SetCameraBehindPlayer(giveplayerid);
		}
	}
	else
	{
	    return SendClientMessageEx(playerid, COLOR_GREY, "You are not a part of the Judicial System!");
	}
	return 1;
}

CMD:checkjudgements(playerid, params[])
{
    if(IsLawEnforcement(playerid) || IsAJudge(playerid))
    {

    	if(JudgeOnlineCheck() == 0) return SendClientMessageEx(playerid, COLOR_GREY, "There must be at least one judge online to use this command!");
		SendClientMessageEx(playerid, COLOR_YELLOW, "Pending Judgements List:");

		new
			string[128],
			fCounter;

		foreach(new i: Player)
		{
			if(PlayerInfo[i][pJudgeJailType] == 1)
			{
	  			if(PlayerInfo[i][pJailTime] > 1)
		    	{
					format(string, sizeof(string), "Sentenced: %s - jail (transport completed) - time: %d.",GetPlayerRPName(i),PlayerInfo[i][pJudgeJailTime]);
					SendClientMessageEx(playerid, COLOR_GREY, string);
					++fCounter;
				}
				else
				{
    				format(string, sizeof(string), "Sentenced: %s - jail (being transported) - time: %d.",GetPlayerRPName(i),PlayerInfo[i][pJudgeJailTime]);
					SendClientMessageEx(playerid, COLOR_GREY, string);
					++fCounter;
				}
			}
			else if(PlayerInfo[i][pJudgeJailType] == 2)
			{
				if(PlayerInfo[i][pJailTime] > 1)
    			{
					format(string, sizeof(string), "Sentenced: %s - prison (transport completed) - time: %d.",GetPlayerRPName(i),PlayerInfo[i][pJudgeJailTime]);
					SendClientMessageEx(playerid, COLOR_GREY, string);
					++fCounter;
				}
				else
				{
    				format(string, sizeof(string), "Sentenced: %s - prison (being transported) - time: %d.",GetPlayerRPName(i),PlayerInfo[i][pJudgeJailTime]);
					SendClientMessageEx(playerid, COLOR_GREY, string);
					++fCounter;
				}
			}
		}
		if(fCounter == 0)
		{
  			SendClientMessageEx(playerid, COLOR_GREY, "Nobody is pending judgement.");
		}
  	}
	return 1;
}

CMD:freezebank(playerid, params[])
{
  	if(!IsAJudge(playerid)) return SendClientMessageEx(playerid, COLOR_GREY, "You are not part of the Judicial System!");

	if(PlayerInfo[playerid][pFactionRank] < 4) return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use that command - only rank 4+ can do this.");
	new giveplayerid;

	if(sscanf(params, "u", giveplayerid)) return SendClientMessage(playerid, COLOR_GREY, "Usage: /freezebank [player]");

	if(giveplayerid == playerid) return SendClientMessageEx(playerid, COLOR_GREY, "You can't use this command on yourself!");

	if(!IsPlayerConnected(giveplayerid)) return SendClientMessageEx(playerid, COLOR_GREY, "Invalid player specified.");

	if(PlayerInfo[giveplayerid][pFreezeBank] == 0)
    {
        PlayerInfo[giveplayerid][pFreezeBank] = 1;
	   	SendAdminMessage(COLOR_LIGHTRED, "AdmWarning: %s has froze %s bank account.", GetPlayerRPName(playerid), GetPlayerRPName(giveplayerid));
    	SendClientMessageEx(playerid, COLOR_WHITE, "You have frozen %s's bank account.", GetPlayerRPName(giveplayerid));
   	 	SendClientMessageEx(playerid, COLOR_WHITE, "Your bank account has been frozen by %s", GetPlayerRPName(playerid));
    }
    else
    {
		PlayerInfo[giveplayerid][pFreezeBank] = 0;
		SendAdminMessage(COLOR_LIGHTRED, "AdmWarning: %s has unfrozen %s bank account.", GetPlayerRPName(playerid), GetPlayerRPName(giveplayerid));
		SendClientMessageEx(playerid, COLOR_WHITE, "You have unfrozen %s's bank account.", GetPlayerRPName(giveplayerid));
   	 	SendClientMessageEx(playerid, COLOR_WHITE, "Your bank account has been unfrozen by %s", GetPlayerRPName(playerid));
	}
	return 1;
}

CMD:reward(playerid, params[])
{

    if(!IsAJudge(playerid)) return SendClientMessageEx(playerid, COLOR_GREY, "You are not part of the Judicial System!");
	if(PlayerInfo[playerid][pFactionRank] < 4) return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use that command - only rank 4+ can do this.");

	new
		giveplayerid,
		money;

	if(sscanf(params, "ud", giveplayerid, money)) return SendClientMessage(playerid, COLOR_GREY, "Usage: /reward [player] [money(max of $50,000)]");
	if(giveplayerid == playerid) return SendClientMessageEx(playerid, COLOR_GREY, "You can't use this command on yourself!");
	if(IsPlayerConnected(giveplayerid))
	{
  		if(money < 1 || money > 50000) return SendClientMessageEx(playerid, COLOR_GREY, "Reward amount cannot be lower than $1 or higher than $50,000!");
	    SendAdminMessage(COLOR_LIGHTRED, "AdmWarning: %s has just rewarded %s $%d.", GetPlayerRPName(playerid), GetPlayerRPName(giveplayerid), money);
  		GivePlayerCash(giveplayerid, money);
    	SendClientMessageEx(playerid, COLOR_WHITE, "You have given a reward of $%d to %s.", money, GetPlayerRPName(giveplayerid));
	    SendClientMessageEx(playerid, COLOR_WHITE, "You have recieved a reward of $%d from %s.", money, GetPlayerRPName(playerid));
	}
	return 1;
}

CMD:reversejudgement(playerid, params[])
{

    if(!IsAJudge(playerid)) return SendClientMessageEx(playerid, COLOR_GREY, "You are not part of the Judicial System!");
	if(PlayerInfo[playerid][pFactionRank] < 4) return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use that command - only rank 4+ can do this.");

	new
		giveplayerid; // For future reference - sscanf plugin is 3 times as fast as ReturnUser, even when used on only one argument

	if(sscanf(params, "u", giveplayerid)) return SendClientMessage(playerid, COLOR_GREY, "Usage: /reversejudgement [player]");

	if(giveplayerid == playerid) return SendClientMessageEx(playerid, COLOR_GREY, "You can't use this command on yourself!");

	if(IsPlayerConnected(giveplayerid))
	{
 		if(PlayerInfo[giveplayerid][pJudgeJailTime] != 0)
   		{
     		new string[52 + (MAX_PLAYER_NAME * 2)];

			if(PlayerInfo[giveplayerid][pJailTime] != 0) PlayerInfo[giveplayerid][pJailTime] = 0;
			PlayerInfo[giveplayerid][pJudgeJailTime] = 0;
   			switch(PlayerInfo[playerid][pGender])
			{
			    case 1: format(string, sizeof(string), "%s %s has reversed %s's judgement, he is free to go.", FactionRanks[PlayerInfo[playerid][pFaction]][PlayerInfo[playerid][pFactionRank]], GetPlayerRPName(playerid), GetPlayerRPName(giveplayerid));
			    case 2: format(string, sizeof(string), "%s %s has reversed %s's judgement, she is free to go.", FactionRanks[PlayerInfo[playerid][pFaction]][PlayerInfo[playerid][pFactionRank]], GetPlayerRPName(playerid), GetPlayerRPName(giveplayerid));
			}
            for(new y = 0; y < MAX_FACTIONS; y++)
            {
                if(FactionInfo[y][fType] == FACTION_POLICE || FactionInfo[y][fType] == FACTION_JUDICIAL || FactionInfo[y][fType] == FACTION_FEDERAL)
                {
                    SendFactionMessage(y, COLOR_BLUE, string);
                }
            }
        }
	    else
   		{
        	SendClientMessageEx(playerid, COLOR_GREY, "That person doesn't have a jail/prison sentence.");
   		}
	}
	return 1;
}


CMD:wants(playerid, params[])
{
    if(IsLawEnforcement(playerid) || IsAJudge(playerid))
    {
    	if(JudgeOnlineCheck() == 0) return SendClientMessageEx(playerid, COLOR_GREY, "There must be at least one judge online to use this command!");
		SendClientMessageEx(playerid, COLOR_YELLOW, "Outstanding Warrants List:");

		new
			fCounter,
			string[128];

		foreach(new i: Player)
		{
			if(!isnull(PlayerInfo[i][pWarrant]) || PlayerInfo[i][pWarrant] != 0)
			{
				format(string, sizeof(string), "%s (%d) - reason: %s.",GetPlayerRPName(i), i, PlayerInfo[i][pWarrant]);
				SendClientMessageEx(playerid, COLOR_GREY, string);
				++fCounter;
			}
		}
		if(fCounter <= 0)
		{
		    SendClientMessageEx(playerid, COLOR_GREY, "Nobody has any pending warrants.");
		}
  	}
	return 1;
}

CMD:mywarrants(playerid, params[])
{
    if(IsPlayerInRangeOfPoint(playerid, 3.0, 361.8299,173.7117,1008.3828))
    {
		if(!isnull(PlayerInfo[playerid][pWarrant]))
  		{
			SendClientMessageEx(playerid, COLOR_WHITE, "You do have active warrants for your arrest. Please considering calling 911 to turn yourself in.");
   		}
     	else
      	{
       		SendClientMessageEx(playerid, COLOR_WHITE, "You do not have active warrants.");
      	}
   	}
    else
    {
    	SendClientMessageEx(playerid, COLOR_GREY, "You need to be at the point in City Hall to check if you have active warrants.");
    }
	return 1;
}



CMD:warrant(playerid, params[])
{
	if(!IsAJudge(playerid))
	{
  		SendClientMessageEx(playerid, COLOR_GREY, "You are not part of the Judicial System!");
  		return 1;
	}
	if(PlayerInfo[playerid][pFactionRank] < 3)
	{
  		SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use that command - only rank 3+ can do this.");
  		return 1;
	}

	new crime[64], giveplayerid;

	if(sscanf(params, "us[64]", giveplayerid, crime)) return SendClientMessage(playerid, COLOR_GREY, "Usage: /warrant [player] [crime]");

	if(giveplayerid == playerid) return SendClientMessageEx(playerid, COLOR_GREY, "You can't place warrants on yourself!");
	if(IsPlayerConnected(giveplayerid))
	{
		PlayerInfo[giveplayerid][pCrimes]++;
		SendClientMessageEx(giveplayerid, COLOR_WHITE, "You are hereby commanded to apprehend and present to the court %s to answer the charges of:", GetPlayerRPName(giveplayerid));
		SendClientMessageEx(giveplayerid, COLOR_WHITE, "%s", crime);
		return 1;
	}
	return 1;
}

CMD:warrantwd(playerid, params[])
{
    if(!IsAJudge(playerid))
	{
  		SendClientMessageEx(playerid, COLOR_GREY, "You are not part of the Judicial System!");
  		return 1;
 	}
	if(PlayerInfo[playerid][pFactionRank] < 3)
	{
  		SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use that command - only rank 3+ can do this.");
  		return 1;
  	}

  	new giveplayerid;
  	if(sscanf(params, "u", giveplayerid)) return SendClientMessage(playerid, COLOR_GREY, "Usage: /warrantwd [player]");

	if(giveplayerid == playerid) return SendClientMessageEx(playerid, COLOR_GREY, "You can't remove warrants on yourself!");

	if(IsPlayerConnected(giveplayerid))
	{
 		if(strlen(PlayerInfo[giveplayerid][pWarrant]) == 0) return SendClientMessageEx(playerid, COLOR_GREY, "That person doesn't have any active warrants.");
		format(PlayerInfo[giveplayerid][pWarrant], 128, "");
		SendClientMessageEx(playerid, COLOR_GREY, "You have successfully recalled %s's warrant.", GetPlayerRPName(giveplayerid));
		return 1;
	}
	return 1;
}

CMD:adjourn(playerid, params[])
{
	new string[128], giveplayerid;

    if(!IsAJudge(playerid)) return SendClientMessageEx(playerid, COLOR_GREY, "You are not part of the Judicial System!");
	if(PlayerInfo[playerid][pFactionRank] < 3) return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use that command - only rank 3+ can do this.");
	if(sscanf(params, "u", giveplayerid)) return SendClientMessage(playerid, COLOR_GREY, "Usage: /adjourn [player]");
	if(giveplayerid == playerid) return SendClientMessageEx(playerid, COLOR_GREY, "You can't use this command on yourself!");
	if(IsPlayerConnected(giveplayerid))
	{
	    if(PlayerInfo[giveplayerid][pBeingSentenced])
	    {
	    	PlayerInfo[giveplayerid][pBeingSentenced] = 0;
	    	TogglePlayerControllable(giveplayerid, 1);
	    	DeletePVar(giveplayerid, "IsFrozen");
			format(PlayerInfo[giveplayerid][pWarrant], 128, "");
	    	format(string, sizeof(string), "You have released %s from the courtroom.", GetPlayerRPName(giveplayerid));
	    	SendClientMessageEx(playerid, COLOR_WHITE, string);
	    	format(string, sizeof(string), "%s has released you from the courtroom, you can now leave.", GetPlayerRPName(playerid));
	    	SendClientMessageEx(giveplayerid, COLOR_WHITE, string);
		}
		else SendClientMessageEx(playerid, COLOR_GREY, "The person needs to be on the courtroom being sentenced");
	}
	return 1;
}

CMD:sentence(playerid, params[]) {

	new giveplayerid;

    if(!IsAJudge(playerid)) {
		SendClientMessageEx(playerid, COLOR_GREY, "You are not part of the Judicial System!");
	}
	else if(PlayerInfo[playerid][pFactionRank] < 3) {
		SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use that command - only rank 3+ can do this.");
	}
	else if(sscanf(params, "u", giveplayerid)) {
		SendClientMessage(playerid, COLOR_GREY, "Usage: /sentence [player]");
	}
	else if(IsPlayerConnected(giveplayerid)) {
		if(giveplayerid == playerid) {
			SendClientMessageEx(playerid, COLOR_GREY, "You can't use this command on yourself!");
		}
 		else if(PlayerInfo[giveplayerid][pBeingSentenced]) {
			PlayerInfo[giveplayerid][pBeingSentenced] = 0;
	    	TogglePlayerControllable(giveplayerid, 0);
	    	SetPVarInt(giveplayerid, "IsFrozen", 1);
			PlayerInfo[giveplayerid][pWarrant][0] = 0;
			SetPlayerPos(giveplayerid, 1384.0507,-1688.8254,13.5341);
			SetPlayerInterior(giveplayerid, 0);
			PlayerInfo[giveplayerid][pInterior] = 0;
			SetPlayerVirtualWorld(giveplayerid, 0);
			PlayerInfo[giveplayerid][pWorld] = 0;
			new string[58 + MAX_PLAYER_NAME];
  			format(string, sizeof(string), "You have released %s from the courtroom.", GetPlayerRPName(giveplayerid));
    		SendClientMessageEx(playerid, COLOR_WHITE, string);
	    	format(string, sizeof(string), "%s has released you from the courtroom, you can now leave.", GetPlayerRPName(playerid));
	    	SendClientMessageEx(giveplayerid, COLOR_WHITE, string);
		}
		else SendClientMessageEx(playerid, COLOR_GREY, "The person needs to be in the courtroom being sentenced.");
	}
	else SendClientMessageEx(playerid, COLOR_GREY, "Invalid player specified.");
	return 1;
}

CMD:trial(playerid, params[])
{
	new string[128], giveplayerid;

    if(!IsAJudge(playerid)) return SendClientMessageEx(playerid, COLOR_GREY, "You are not part of the Judicial System!");
	if(PlayerInfo[playerid][pFactionRank] < 3) return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use that command - only rank 3+ can do this.");
	if(sscanf(params, "u", giveplayerid)) return SendClientMessage(playerid, COLOR_GREY, "Usage: /trial [player]");
	if(giveplayerid == playerid) return SendClientMessageEx(playerid, COLOR_GREY, "You can't use this command on yourself!");
	if(IsPlayerConnected(giveplayerid))
	{
	    if(PlayerInfo[giveplayerid][pBeingSentenced])
	    {
	    	PlayerInfo[giveplayerid][pBeingSentenced] += 10;
	    	format(string, sizeof(string), "You have extended %s's courtroom time by 10 minutes, courtroom time: %d", GetPlayerRPName(giveplayerid), PlayerInfo[giveplayerid][pBeingSentenced]);
	    	SendClientMessageEx(playerid, COLOR_WHITE, string);
	    	format(string, sizeof(string), "%s has extended your courtroom time by 10 minutes, courtroom time: %d", GetPlayerRPName(playerid), PlayerInfo[giveplayerid][pBeingSentenced]);
	    	SendClientMessageEx(giveplayerid, COLOR_WHITE, string);
		}
		else SendClientMessageEx(playerid, COLOR_GREY, "The person needs to be in the courtroom being sentenced");
	}
	return 1;
}

CMD:subpoena(playerid, params[])
{
	new string[128], dates[32], message[64], giveplayerid;

    if(!IsAJudge(playerid)) return SendClientMessageEx(playerid, COLOR_GREY, "You are not part of the Judicial System!");
	if(PlayerInfo[playerid][pFactionRank] < 1) return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use that command - only rank 1+ can do this.");
	if(sscanf(params, "us[32]s[64]", giveplayerid, dates, message)) return SendClientMessage(playerid, COLOR_GREY, "Usage: /subpoena [player] [date] [message]");
	if(giveplayerid == playerid) return SendClientMessageEx(playerid, COLOR_GREY, "You can't use this command on yourself!");
	if(IsPlayerConnected(giveplayerid))
	{
	    SendClientMessageEx(giveplayerid, COLOR_WHITE, "|___________ Important Message from the Courts ___________|");
	    format(string, sizeof(string), "You have been summoned for a Court Appearance on the day of %s for the following reason(s): %s", dates, message);
		SendClientMessageEx(giveplayerid, COLOR_YELLOW, string);
		SendClientMessageEx(giveplayerid, COLOR_WHITE, "|_________________________________________________________|");
		format(string, sizeof(string), "You have summoned %s for a Court Appearance", GetPlayerRPName(giveplayerid));
		SendClientMessageEx(playerid, COLOR_WHITE, string);
	}
	return 1;
}

CMD:judgefine(playerid, params[])
{
    if(!IsAJudge(playerid))
	{
		SendClientMessageEx(playerid, COLOR_GREY, "You are not part of the Judicial System!");
  		return 1;
	}
	if(PlayerInfo[playerid][pFactionRank] < 3)
	{
  		SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use that command - only rank 3+ can do this.");
  		return 1;
	}

	new giveplayerid, judgefine, reason[64], totalwealth;

	if(sscanf(params, "uds[64]", giveplayerid, judgefine, reason)) return SendClientMessage(playerid, COLOR_GREY, "Usage: /judgefine [player] [amount] [reason]");
	totalwealth = PlayerInfo[giveplayerid][pCash] + PlayerInfo[giveplayerid][pBank];
	if(giveplayerid == playerid) return SendClientMessageEx(playerid, COLOR_GREY, "You can't use this command on yourself!");
	if(!(1 <= judgefine <= 2000000)) return SendClientMessageEx(playerid, COLOR_GREY, "Fine amount cannot be lower than $1 or higher than $2,000,000!");
	if(totalwealth < 0) return SendClientMessageEx(playerid, COLOR_GREY, "That person is already in debt - contact an administrator.");
	if(IsPlayerConnected(giveplayerid))
	{
	    if(!PlayerInfo[giveplayerid][pBeingSentenced]) return SendClientMessageEx(playerid, COLOR_GREY, "That person isn't being sentenced!");
		SetPVarInt(playerid, "judgefine", judgefine);
		SetPVarInt(playerid, "jfined", giveplayerid);
		SetPVarString(playerid, "jreason", reason);
		new string[120+MAX_PLAYER_NAME];
        format(string, sizeof(string), "Are you sure you want to send a portion of the fine to %s?", GetPlayerRPName(giveplayerid));
        Dialog_Show(playerid, DIALOG_JFINE, DIALOG_STYLE_MSGBOX, "Judge Fine - Confirm", string, "Confirm", "Cancel"); 
	}
	return 1;
}
Dialog:DIALOG_JFINE(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new giveplayerid = GetPVarInt(playerid, "jfined");
        new judgefine = GetPVarInt(playerid, "judgefine");
        new reason[64];
        GetPVarString(playerid, "jreason", reason, 64);
        GivePlayerCash(giveplayerid, -judgefine);
        SendClientMessageEx(playerid, COLOR_WHITE, "You have fined %s %s, reason: %s", GetPlayerRPName(giveplayerid), FormatNumber(judgefine), reason);
        SendClientMessageEx(playerid, COLOR_WHITE, "You have been fined %s by %s, reason: %s", FormatNumber(judgefine), GetPlayerRPName(playerid), reason);
        SendAdminMessage(COLOR_LIGHTRED, "AdmWarn: %s has been fined %s by Judge %s. Commission has been sent to the PD.", GetPlayerRPName(giveplayerid), FormatNumber(judgefine), GetPlayerRPName(playerid));

    }
    else {
        DeletePVar(playerid, "jGroup");
        DeletePVar(playerid, "jfined");
        DeletePVar(playerid, "judgefine");
        DeletePVar(playerid, "jreason");
        SendClientMessageEx(playerid, COLOR_GREY, "Fine Cancelled - retype the judge fine command to start again.");
    }
    return 1;
}
 
CMD:probation(playerid, params[])
{
    if(!IsAJudge(playerid))
	{
        SendClientMessageEx(playerid, COLOR_GREY, "You are not part of the Judicial System!");
        return 1;
    }
    if(PlayerInfo[playerid][pFactionRank] < 3)
	{
        SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use that command - only rank 3+ can do this.");
        return 1;
    }

	new string[128], giveplayerid, probtime, reason[64];
	if(sscanf(params, "uds[64]", giveplayerid, probtime, reason)) return SendClientMessage(playerid, COLOR_GREY, "Usage: /probation [player] [time 1-360 Minutes] [reason and terms]");

    if(giveplayerid == playerid) return SendClientMessageEx(playerid, COLOR_GREY, "You can't use this command on yourself!");
    if(IsPlayerConnected(giveplayerid))
	{
        if(!PlayerInfo[giveplayerid][pBeingSentenced]) return SendClientMessageEx(playerid, COLOR_GREY, "That person isn't being sentenced!");
        if(probtime < 1 && probtime > 360) return SendClientMessageEx(playerid, COLOR_GREY, "Time cannot be lower 1 minute or higher than 360 minutes!");
        PlayerInfo[giveplayerid][pProbationTime] = probtime;
        format(string, sizeof(string), "You have set %s in probation for %d minutes, reason and terms: %s", GetPlayerRPName(giveplayerid), probtime, reason);
        SendClientMessageEx(playerid, COLOR_WHITE, string);
        format(string, sizeof(string), "You have been set in probation for %d minutes by %s, reason and terms: %s", probtime, GetPlayerRPName(playerid), reason);
        SendClientMessageEx(giveplayerid, COLOR_WHITE, string);
    }
    return 1;
}