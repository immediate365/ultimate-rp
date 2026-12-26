CMD:passport(playerid, params[])
{
    if(PlayerInfo[playerid][pPassport])
	{
  		Namechange(playerid, GetPlayerNameEx(playerid), PlayerInfo[playerid][pPassportName]);
  		SetScriptSkin(playerid, PlayerInfo[playerid][pPassportSkin]);
		SendClientMessage(playerid, COLOR_AQUA, "You have burned your passport and received your old name, clothes, level and number back.");

		PlayerInfo[playerid][pLevel] = PlayerInfo[playerid][pPassportLevel];
		PlayerInfo[playerid][pPhone] = PlayerInfo[playerid][pPassportPhone];
		PlayerInfo[playerid][pPassport] = 0;

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET passport = 0, passportname = 'None', passportlevel = 0, passportskin = 0, passportphone = 0, level = %i, phone = %i WHERE uid = %i", PlayerInfo[playerid][pLevel], PlayerInfo[playerid][pPhone], PlayerInfo[playerid][pID]);
		mysql_tquery(connectionID, queryBuffer);
		return 1;
	}
	if(PlayerInfo[playerid][pFaction] == -1 || !FactionInfo[PlayerInfo[playerid][pFaction]][fPassport])
	{
		return SendClientMessage(playerid, COLOR_GREY, "Your faction is not authorized to use /passport");
	}
	if(!IsPlayerInRangeOfLocker(playerid, PlayerInfo[playerid][pFaction]))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not in range of any of your faction lockers.");
	}

    ShowPassportDialog(playerid);

	return 1;
}

ApprovePassport(targetid) 
{
    GetPlayerName(targetid, PlayerInfo[targetid][pPassportName], MAX_PLAYER_NAME);

    PlayerInfo[targetid][pPassport] = 1;
    PlayerInfo[targetid][pPassportLevel] = PlayerInfo[targetid][pLevel];
    PlayerInfo[targetid][pPassportSkin] = PlayerInfo[targetid][pSkin];
    PlayerInfo[targetid][pPassportPhone] = PlayerInfo[targetid][pPhone];
    PlayerInfo[targetid][pLevel] = PlayerInfo[targetid][pChosenLevel];
    PlayerInfo[targetid][pSkin] = PlayerInfo[targetid][pChosenSkin];
    PlayerInfo[targetid][pPhone] = PlayerInfo[targetid][pChosenNumber];

    SetPlayerSkin(targetid, PlayerInfo[targetid][pSkin]);
    Log_Write("log_faction", "%s (uid: %i) used the /passport command to change their name to %s, level to %i and skin to %i.", GetPlayerNameEx(targetid), PlayerInfo[targetid][pID], PlayerInfo[targetid][pNameChange], PlayerInfo[targetid][pLevel], PlayerInfo[targetid][pSkin]);

    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET level = %i, skin = %i, phone = %i, passport = 1, passportname = '%s', passportlevel = %i, passportskin = %i, passportphone = %i WHERE uid = %i", PlayerInfo[targetid][pLevel], PlayerInfo[targetid][pSkin], PlayerInfo[targetid][pPhone], PlayerInfo[targetid][pPassportName], PlayerInfo[targetid][pPassportLevel], PlayerInfo[targetid][pPassportSkin], PlayerInfo[targetid][pPassportPhone], PlayerInfo[targetid][pID]);
    mysql_tquery(connectionID, queryBuffer);

    SendClientMessage(targetid, COLOR_WHITE, "** You can use /passport again to return to your old name and stats.");
}

new PassportEdit[MAX_PLAYERS] = { -1, ... };

ShowPassportDialog(playerid) 
{
    new szMenu[512];
    PassportEdit[playerid] = -1;
    sfmt(szMenu, "Name: %s\nSkinID: %i\nLevel: %i\nPhone: %i\nRandomize\nConfirm", PlayerInfo[playerid][pChosenName], PlayerInfo[playerid][pChosenSkin], PlayerInfo[playerid][pChosenLevel], PlayerInfo[playerid][pChosenNumber]);
    Dialog_Show(playerid, PassportDialog, DIALOG_STYLE_LIST, "{9999FF}PASSPORT{FFFFFF} | SELECT TO EDIT:", szMenu, "Select", "Cancel");
    return 1;
}

Dialog:PassportDialog(playerid, response, listitem, inputtext[]) {

    if(response) 
    {
        switch(listitem) 
        {
            case 0: {
                // Edit Name
                PassportEdit[playerid] = 0;
                Dialog_Show(playerid, PassportDialogEdit, DIALOG_STYLE_INPUT, "{9999FF}PASSPORT{FFFFFF} | Edit Name", "Enter a valid name", "Select", "Cancel");
            }
            case 1: {
                // Edit SkinID
                PassportEdit[playerid] = 1;
                Dialog_Show(playerid, PassportDialogEdit, DIALOG_STYLE_INPUT, "{9999FF}PASSPORT{FFFFFF} | Edit Skin", "Enter a valid skin ID", "Select", "Cancel");
            }
            case 2: {
                // Edit Level
                PassportEdit[playerid] = 2;
                Dialog_Show(playerid, PassportDialogEdit, DIALOG_STYLE_INPUT, "{9999FF}PASSPORT{FFFFFF} | Edit Level", "Enter a valid Level", "Select", "Cancel");
            }
            case 3:
            {
                // Edit Phone
                PassportEdit[playerid] = 3;
                Dialog_Show(playerid, PassportDialogEdit, DIALOG_STYLE_INPUT, "{9999FF}PASSPORT{FFFFFF} | Edit Phone", "Enter a valid phone number", "Select", "Cancel");
            }
            case 4:
            {
                // Randomize
                strcpy(PlayerInfo[playerid][pChosenName], getRandomRPName(), MAX_PLAYER_NAME);
                PlayerInfo[playerid][pChosenLevel] = Random(0, 10);
                PlayerInfo[playerid][pChosenSkin] = Random(0, 311);    
                PlayerInfo[playerid][pChosenNumber] = Random(10000, 690000);       
                ShowPassportDialog(playerid);
            }
            case 5:
            {
                // Confirm
                mysql_format(connectionID, queryBuffer, sizeof queryBuffer, "SELECT uid FROM users WHERE username = '%e' LIMIT 1", PlayerInfo[playerid][pChosenName]);
                mysql_tquery(connectionID, queryBuffer, "PassportConfirmName", "i", playerid);
            }
        }
    }
    return 1;
}

Dialog:PassportDialogEdit(playerid, response, listitem, inputtext[]) 
{
    if(response) 
    {
        if(isnull(inputtext))
        {
            return SendClientMessage(playerid, COLOR_GREY, "Response cannot be empty.");
        }
        switch(PassportEdit[playerid])
        {
            case 0:
            {
                if(!(3 <= strlen(inputtext) <= 20))
                {
                    return SendClientMessage(playerid, COLOR_GREY, "Your name must range from 3 to 20 characters.");
                }
                if(strfind(inputtext, "_") == -1)
                {
                    return SendClientMessage(playerid, COLOR_GREY, "Your name needs to contain at least one underscore.");
                }
                if(!IsValidName(inputtext))
                {
                    return SendClientMessage(playerid, COLOR_GREY, "Invalid characters. Your name may only contain letters and underscores.");
                } 
                strcpy(PlayerInfo[playerid][pChosenName], inputtext);        
            }
            case 1:
            {
                new skinid = strval(inputtext);
                if(!(0 <= skinid <= 311))
                {
                    return SendClientMessage(playerid, COLOR_GREY, "SkinID must be between 0 and 311.");
                }
                PlayerInfo[playerid][pChosenSkin] = skinid;
            }
            case 2:
            {
                new level = strval(inputtext);
                if(!(1 <= level <= 25))
                {
                    return SendClientMessage(playerid, COLOR_GREY, "Level must be between 1 and 25.");
                }
                PlayerInfo[playerid][pChosenLevel] = level;
            }
            case 3:
            {
                PlayerInfo[playerid][pChosenNumber] = strval(inputtext);
            }
        }
        ShowPassportDialog(playerid);
    }
    return 1;
}


forward PassportConfirmName(playerid);
public PassportConfirmName(playerid) {
    if(cache_num_rows()) {
        SendClientMessage(playerid, COLOR_GREY, "Username is already registered. Please choose another one.");
    }
    else 
    {
        mysql_format(connectionID, queryBuffer, sizeof queryBuffer, "SELECT uid FROM users WHERE phone = %i LIMIT 1", PlayerInfo[playerid][pChosenNumber]);
        mysql_tquery(connectionID, queryBuffer, "PassportConfirmPhone", "i", playerid);        
    }
    return 1;
}


forward PassportConfirmPhone(playerid);
public PassportConfirmPhone(playerid) 
{
    if(cache_num_rows()) {
        SendClientMessage(playerid, COLOR_GREY, "Phone number is already registered. Please choose another one.");
    }
    else 
    {
        strcpy(PlayerInfo[playerid][pNameChange], PlayerInfo[playerid][pChosenName], MAX_PLAYER_NAME);
		PlayerInfo[playerid][pFreeNamechange] = 2;

        SendClientMessageEx(playerid, COLOR_AQUA, "You have requested a passport for {00AA00}%s{33CCFF}, please wait for admin approval.", PlayerInfo[playerid][pChosenName]);
		SendClientMessageEx(playerid, COLOR_AQUA, "Once the namechange has been approved, you will receive your chosen name, level and skin.");
		SendAdminMessage(COLOR_YELLOW, "[AdmWarn] %s[%i] is requesting a namechange to %s. (/acceptname %i or /denyname %i)", GetPlayerRPName(playerid), playerid, PlayerInfo[playerid][pChosenName], playerid, playerid);
		new szMessage[128];
		format(szMessage, sizeof(szMessage), "[AdmWarn] %s[%i] is requesting a namechange to %s. (/acceptname %i or /denyname %i)", GetPlayerRPName(playerid), playerid, PlayerInfo[playerid][pChosenName], playerid, playerid);
		foreach(new i : Player)
		{
			if(PlayerInfo[i][pLogged] && PlayerInfo[i][pModerator]) // Another call for Moderators to check
			{
				SendClientMessageEx(i, COLOR_YELLOW, szMessage);
			}
		}
    }
    return 1;
}