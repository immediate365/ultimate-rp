ExperienceConfig(playerid)
{
    new exp = (PlayerInfo[playerid][pLevel] * 9);
    if(IsValidPlayerProgressBar(playerid, PlayerInfo[playerid][pExperienceBar]))
    {
        if(PlayerInfo[playerid][pPassport] == 0 && PlayerInfo[playerid][pUndercover][0] == 0)
        {
            SetPlayerProgressBarMaxValue(playerid, PlayerInfo[playerid][pExperienceBar], PlayerInfo[playerid][pLevel] * 7);
            SetPlayerProgressBarValue(playerid, PlayerInfo[playerid][pExperienceBar], PlayerInfo[playerid][pEXP]);
            if(PlayerInfo[playerid][pEXP] >= exp)
            {
                PlayerInfo[playerid][pLevel] ++;
                PlayerInfo[playerid][pUpgradePoints] += 2;
                PlayerInfo[playerid][pEXP] = 0;
                SendClientMessageEx(playerid, COLOR_YELLOW, "Congratulations you've reached level %i!..", PlayerInfo[playerid][pLevel]);
                DestroyPlayerProgressBar(playerid, PlayerInfo[playerid][pExperienceBar]);
                PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);

                AchievementCheck(playerid);

                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET level = %i, exp = %i WHERE uid = %i", PlayerInfo[playerid][pLevel], PlayerInfo[playerid][pEXP], PlayerInfo[playerid][pID]);
                mysql_tquery(connectionID, queryBuffer);

                if(PlayerInfo[playerid][pLevel] < 10)
                {
                    SendClientMessage(playerid,COLOR_GREY, "[TIP] For more information type /levelhelp");
                }
            }
        }
    }
    else
    {
        if(PlayerInfo[playerid][pLogged])
        {
            PlayerInfo[playerid][pExperienceBar] = PlayerBar:CreatePlayerProgressBar(playerid, 501.00, 17.00, 105.50, 2.50, -9849601, PlayerInfo[playerid][pLevel] * 7, BAR_DIRECTION_RIGHT);
            SetPlayerProgressBarValue(playerid, PlayerInfo[playerid][pExperienceBar], PlayerInfo[playerid][pEXP]);
            ShowPlayerProgressBar(playerid, PlayerInfo[playerid][pExperienceBar]);
        }
    }
}

CMD:levelhelp(playerid, params[])
{
	new exp = (PlayerInfo[playerid][pLevel] * 9);
	SendClientMessageEx(playerid, COLOR_WHITE, "You're level %i, you need %i more experience to level up.", PlayerInfo[playerid][pLevel], exp - PlayerInfo[playerid][pEXP]);
	ShowPlayerDialog(playerid, DIALOG_NONE, DIALOG_STYLE_MSGBOX, "Level information", "The following activities give experience.\nLegal jobs, Achievements, Bank Robberies, Robbing a house, Exporting stolen vehicles\nArresting Suspects, Delivering patients, Paychecks & Admin rewards\nYour experience bar is in the top right corner, when the bar is full you'll automatically level up.", "Close", "");
	return 1;
}

CMD:xpallamount(playerid, params[])
{
	new amount;
	if(PlayerInfo[playerid][pAdmin] < 7)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	if(sscanf(params, "i", amount))
	{
		return SendClientMessage(playerid, COLOR_GREY3, "[Usage]: /xpallamount [amount]");
	}
	if(amount > 5)
	{
		return SendClientMessage(playerid, COLOR_GREY3, "You can't give more than 5 experience a time.");
	}
	foreach(new i : Player)
	{
	    if(PlayerInfo[i][pLogged] && !PlayerInfo[i][pAFK])
		{
		    PlayerInfo[i][pEXP] += amount;
		}
	}

	SendClientMessageToAllEx(COLOR_LIGHTRED, "[AdmCmd] %s has given %i {089DCE}experience{FF6347} to every player online.", GetPlayerRPName(playerid), amount);
	Log_Write("log_givecookie", "%s (uid: %i) has given %i experience to every player online", GetPlayerNameEx(playerid), PlayerInfo[playerid][pID], amount);

	return 1;
}


CMD:giveexp(playerid, params[])
{
	new targetid, reason[128], amount;

	if(PlayerInfo[playerid][pAdmin] < 7)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	if(sscanf(params, "uis[64]", targetid, amount, reason))
	{
	    return SendClientMessage(playerid, COLOR_GREY3, "[Usage]: /giveexp [playerid] [amount] [reason]");
	}
	if(!IsPlayerConnected(targetid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "The player specified is disconnected.");
	}
	if(!PlayerInfo[targetid][pLogged])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "That player hasn't logged in yet.");
	}
	if(amount < 1 || amount > 20)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "Amount cannot be below 1 or above 20.");
	}
	if(amount > 1)
	{
		SendAdminMessage(COLOR_LIGHTRED, "> %s{FF6347} %s has given %i {089DCE}experience{FF6347} to %s, reason: %s", GetAdminRank1(playerid), GetPlayerRPName(playerid), amount, GetPlayerRPName(targetid), reason);
 		SendClientMessageEx(targetid, COLOR_LIGHTRED, "You have been awarded %i {089DCE}experience{FF6347} by %s for %s", amount, GetPlayerRPName(playerid), reason);
 		PlayerInfo[targetid][pEXP]+= amount;
	}
	else
	{
 		SendAdminMessage(COLOR_LIGHTRED, "> %s{FF6347} %s has given 1 {089DCE}experience{FF6347} to %s, reason: %s", GetAdminRank1(playerid), GetPlayerRPName(playerid), GetPlayerRPName(targetid), reason);
 		SendClientMessageEx(targetid, COLOR_LIGHTRED, "You have been awarded 1 {089DCE}experience{FF6347} by %s for %s", GetPlayerRPName(playerid), reason);
 		PlayerInfo[targetid][pEXP]++;
	}
	/*
 	if(PlayerInfo[targetid][pExperience] >= 5)
 	{
 		AwardAchievement(targetid, "Cookie jar");
 	}*/
  	Log_Write("log_givecookie", "%s (uid: %i) has given %i experience to %s (uid: %i) for reason %s", GetPlayerNameEx(playerid), PlayerInfo[playerid][pID], amount, GetPlayerNameEx(targetid), PlayerInfo[targetid][pID], reason);
	return 1;
}

CMD:giveexpall(playerid, params[])
{
	if(PlayerInfo[playerid][pAdmin] < 5)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}

	foreach(new i : Player)
	{
	    if(PlayerInfo[i][pLogged] && !PlayerInfo[i][pAFK])
		{
		    PlayerInfo[i][pEXP]++;
		}
	}

	SendClientMessageToAllEx(COLOR_LIGHTRED, "[AdmCmd] %s has given 1 {089DCE}experience{FF6347} to every player online.", GetPlayerRPName(playerid));
	Log_Write("log_givecookie", "%s (uid: %i) has given 1 experience to every player online", GetPlayerNameEx(playerid), PlayerInfo[playerid][pID]);

	return 1;
}

AchievementCheck(playerid)
{
	if(PlayerInfo[playerid][pLevel] == 3 && PlayerInfo[playerid][pReferralUID] > 0)
	{
	    ReferralCheck(playerid);
	}
	if(PlayerInfo[playerid][pLevel] >= 5)
	{
	    AwardAchievement(playerid, "Five stars");
	}
	if(PlayerInfo[playerid][pLevel] >= 10)
	{
	    AwardAchievement(playerid, "Top tier");
	}
    if(PlayerInfo[playerid][pLevel] == 2)
	{
		SendClientMessage(playerid, COLOR_WHITE, "You've reached your first level up! Well done, $5,000 has been deposited to your bank as a reward.");
		PlayerInfo[playerid][pCash] += 5000;
	}
	if(PlayerInfo[playerid][pLevel] == 10)
	{
		SendClientMessage(playerid, COLOR_WHITE, "You've reached level 10! As a reward for this milestone you've been awarded with $25,000.");
		PlayerInfo[playerid][pBank] += 25000;
	}
	if(PlayerInfo[playerid][pLevel] == 20)
	{
		SendClientMessage(playerid, COLOR_WHITE, "You've reached level 20! As a thank you for playing you can redeem a vehicle up to $50,000 from the dealership.");
		SendClientMessage(playerid, COLOR_WHITE, "Please /report to claim the vehicle.");

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Reward System', NOW(), 'Free dealership vehicle MAX 50k (LEVEL 20)')", PlayerInfo[playerid][pID]);
		mysql_tquery(connectionID, queryBuffer);
	}
	if(PlayerInfo[playerid][pLevel] == 30)
	{
		SendClientMessage(playerid, COLOR_WHITE, "You've reached level 30! As a thank you for playing you can redeem a house up to $250,000 that's for sale.");
		SendClientMessage(playerid, COLOR_WHITE, "Please /report to claim the vehicle.");

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Reward System', NOW(), 'Free house token MAX $250k (LEVEL 30)')", PlayerInfo[playerid][pID]);
		mysql_tquery(connectionID, queryBuffer);
	}
	if(PlayerInfo[playerid][pLevel] == 40)
	{
		SendClientMessage(playerid, COLOR_WHITE, "You've reached level 40! As a thank you for playing you can redeem a business up to $500,000 that's for sale.");
		SendClientMessage(playerid, COLOR_WHITE, "Please /report to claim the vehicle.");

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Reward System', NOW(), 'Free business token MAX $500K (LEVEL 40)')", PlayerInfo[playerid][pID]);
		mysql_tquery(connectionID, queryBuffer);
	}
	/*
	if(PlayerInfo[playerid][pLevel] == 50)
	{
		
		SendClientMessage(playerid, COLOR_WHITE, "You've reached level 50! As a reward for this milestone you've been awarded a free land creation.");
		SendClientMessage(playerid, COLOR_WHITE, "Please /report to claim the vehicle.");

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Reward System', NOW(), 'Free land creation (LEVEL 50)')", PlayerInfo[playerid][pID]);
		mysql_tquery(connectionID, queryBuffer);
	}
	*/
}

forward AddExperience(playerid, amount);
public AddExperience(playerid, amount)
{
	if(gettime() - PlayerInfo[playerid][pXPCooldown] < 60)
		return 0;

	PlayerInfo[playerid][pXPCooldown] = gettime();

	if((gDoubleXP) || PlayerInfo[playerid][pDoubleXP] > 0)
	{
		SendClientMessageEx(playerid, COLOR_GREY, "Completing this activity has given you %i experience due to double experience.", amount *2);
		PlayerInfo[playerid][pEXP] += amount * 2;
	}
	else
	{
		SendClientMessageEx(playerid, COLOR_GREY, "Completing this activity has given you %i experience.", amount);
		PlayerInfo[playerid][pEXP] += amount;
	}
	PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET level = %i, exp = %i WHERE uid = %i", PlayerInfo[playerid][pLevel], PlayerInfo[playerid][pEXP], PlayerInfo[playerid][pID]);
	mysql_tquery(connectionID, queryBuffer);
	return 1;
}