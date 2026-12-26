#define TABLE_CONTACTS "`phone_contacts`"


/*

	CREATE TABLE `phone_contacts` (
		`ID` INT(10) NOT NULL AUTO_INCREMENT,
		`Phone` INT(10) NULL DEFAULT '0',
		`Contact` VARCHAR(24) NULL DEFAULT NULL COLLATE 'latin1_swedish_ci',
		`Number` INT(10) NULL DEFAULT '0',
		PRIMARY KEY (`ID`) USING BTREE
	)
	COLLATE='latin1_swedish_ci'
	ENGINE=InnoDB
	AUTO_INCREMENT=0
	;

*/

IsCallIncoming(playerid)
{
	return (PlayerInfo[playerid][pCalling] == 1 && PlayerInfo[playerid][pCaller] != INVALID_PLAYER_ID);
}

PlayNearbySound(playerid, soundid)
{
	new
		Float:x,
		Float:y,
		Float:z;

	GetPlayerPos(playerid, x, y, z);

	foreach (new i : Player)
	{
		if (i == playerid || IsPlayerStreamedIn(playerid, i))
		{
			PlayerPlaySound(i, soundid, x, y, z);
		}
	}
}

forward HandlePhoneRing(playerid);
public HandlePhoneRing(playerid)
{
	if (PlayerInfo[playerid][pCalling] != 1)
	{
		return 0;
	}

	PlayNearbySound(playerid, 20600);
	SetTimerEx("HandlePhoneRing", 4000, false, "i", playerid);

	return 1;
}

forward HandlePhoneDial(playerid);
public HandlePhoneDial(playerid)
{
	if (PlayerInfo[playerid][pCalling] != 1)
	{
		return 0;
	}

	PlayerPlaySound(playerid, 16001, 0.0, 0.0, 0.0);
	SetTimerEx("HandlePhoneDial", 4000, false, "i", playerid);

	return 1;
}


SetPlayerCellphoneAction(playerid, enable)
{
	if (PlayerInfo[playerid][pInjured] != 0 || PlayerInfo[playerid][pCuffed])
	{
		return 0;
	}
	else
	{
		if (enable)
		{
			if (VehicleHasDoors(GetPlayerVehicleID(playerid)))
			{
				ApplyAnimation(playerid, "CAR_CHAT", "carfone_in", 4.1, 0, 0, 0, 1, 0, 1);
			}
			else
			{
				SetPlayerSpecialAction(playerid, SPECIAL_ACTION_USECELLPHONE);
				SetPlayerAttachedObject(playerid, 5, 330, 6);
			}
		}
		else
		{
			if (VehicleHasDoors(GetPlayerVehicleID(playerid)))
			{
				ApplyAnimation(playerid, "CAR_CHAT", "carfone_out", 4.1, 0, 0, 0, 0, 0, 1);
			}
			else
			{
				SetPlayerSpecialAction(playerid, SPECIAL_ACTION_STOPUSECELLPHONE);
				RemovePlayerAttachedObject(playerid, 5);
			}
		}
	}
	return 1;
}

HangupCall(playerid)
{
	if (PlayerInfo[playerid][pCalling] > 0)
	{
		for (new i = 0; i < MAX_PAYPHONES; i ++)
		{
			if (IsValidPayphoneID(i) && Payphones[i][phCaller] == playerid)
			{
				Payphones[i][phCaller] = INVALID_PLAYER_ID;

				UpdatePayphoneText(i);
			}
		}
		if (PlayerInfo[playerid][pCaller] != INVALID_PLAYER_ID)
		{
			SetPlayerCellphoneAction(PlayerInfo[playerid][pCaller], false);

			SendClientMessageEx(PlayerInfo[playerid][pCaller], COLOR_GREY, "The other line has ended the call.");
			PlayerPlaySound(PlayerInfo[playerid][pCaller], 20601, 0.0, 0.0, 0.0);

			if (PlayerInfo[PlayerInfo[playerid][pCaller]][pPayphone] != -1)
			{
				ResetPayphone(PlayerInfo[playerid][pCaller]);
				ShowActionBubble(PlayerInfo[playerid][pCaller], "* %s hangs up the payphone.", GetPlayerRPName(PlayerInfo[playerid][pCaller]));
			}
			else
			{
				ShowActionBubble(PlayerInfo[playerid][pCaller], "* %s hangs up the phone and puts it in their pocket.", GetPlayerRPName(PlayerInfo[playerid][pCaller]));
			}

			PlayerInfo[PlayerInfo[playerid][pCaller]][pCalling] = 0;
			PlayerInfo[PlayerInfo[playerid][pCaller]][pCaller] = INVALID_PLAYER_ID;
		}
		SetPlayerCellphoneAction(playerid, false);
		PlayerPlaySound(playerid, 20601, 0.0, 0.0, 0.0);
		PlayerInfo[playerid][pCalling] = 0;
		PlayerInfo[playerid][pCaller] = INVALID_PLAYER_ID;

		if (PlayerInfo[playerid][pPayphone] != -1)
		{
			ResetPayphone(playerid);
			ShowActionBubble(playerid, "* %s hangs up the payphone.", GetPlayerRPName(playerid));
		}
		else
		{
			ShowActionBubble(playerid, "* %s hangs up the phone and puts it in their pocket.", GetPlayerRPName(playerid));
		}
	}
}

SendTextMessage(playerid, number, const text[])
{
	foreach (new i : Player)
	{
		if (number != 0 && PlayerInfo[i][pPhone] == number)
		{
			if (PlayerInfo[i][pTogglePhone])
			{
				return SendClientMessageEx(playerid, COLOR_GREY, "That player's phone is turned off.");
			}
			else
			{

				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO phone_logs (caller_number, receiver_number, text, created_at) VALUES ('%d', '%d', '%e', NOW())", PlayerInfo[playerid][pPhone], number, text);
				mysql_tquery(connectionID, queryBuffer);

				SendClientMessageEx(i, COLOR_YELLOW, "* Text from %i: %s", PlayerInfo[playerid][pPhone], text);
				SendClientMessageEx(playerid, COLOR_YELLOW, "* Text to %i: %s",  number, text);
				return 1;
			}
		}
	}
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT username, jailtype, togglephone FROM users WHERE phone = %i", number);
	mysql_tquery(connectionID, queryBuffer, "OnPlayerSendTextMessage", "iis", playerid, number, text);
	return 1;
}

CallNumber(playerid, number, payphone = -1)
{
	if (PlayerInfo[playerid][pCalling] > 0)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You are already on a call.");
	}
	else if (PlayerInfo[playerid][pPhone] == number)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You can't dial your own number.");
	}
	else
	{
		new targetid = GetPhonePlayerID(number);

		if (IsValidPayphoneID(payphone))
		{
			ShowActionBubble(playerid, "* %s inserts a coin and picks up the payphone.", GetPlayerRPName(playerid));
			AssignPayphone(playerid, payphone);
		}
		else
		{
			ShowActionBubble(playerid, "* %s takes out their phone and dials a number.", GetPlayerRPName(playerid));
		}

		if (IsPlayerConnected(targetid))
		{
			if (PlayerInfo[targetid][pTogglePhone])
			{
				return SendClientMessage(playerid, COLOR_GREY, "** The phone is switched off. The number would automatically forward to voicemail. **");
			}
			else if (PlayerInfo[targetid][pCalling] > 0)
			{
				return SendClientMessage(playerid, COLOR_GREY, "** The other line is currently busy. **");
			}
			else
			{
				PlayerInfo[playerid][pCalling] = 1;
				PlayerInfo[playerid][pCaller] = targetid;

				PlayerInfo[targetid][pCalling] = 1;
				PlayerInfo[targetid][pCaller] = playerid;

				if (IsValidPayphoneID(payphone))
				{
					SendClientMessageEx(targetid, COLOR_YELLOW, "Payphone (%i) is attempting to call you (use /answer to answer).", Payphones[payphone][phNumber]);
				}
				else
				{
					SendClientMessageEx(targetid, COLOR_YELLOW, "Number %i is attempting to call you (use /answer to answer).", PlayerInfo[playerid][pPhone]);
				}
				ShowActionBubble(targetid, "* %s's phone starts to ring.", GetPlayerRPName(targetid));
				HandlePhoneRing(targetid);
			}
		}
		else
		{
			new id = GetPhonePayphoneID(number);

			if (IsValidPayphoneID(id) && !Payphones[id][phOccupied])
			{
				CallPayphone(playerid, id);
			}
			else
			{
				SetTimerEx("OnPhoneResponse", 3000, false, "ii", playerid, number);
			}
			PlayerInfo[playerid][pCalling] = 1;
		}

		SetPlayerCellphoneAction(playerid, true);
		HandlePhoneDial(playerid);

		SendClientMessageEx(playerid, COLOR_GREY, "You have dialed number: %i. Please wait for a connection...", number);
		PlayerPlaySound(playerid, 16001, 0.0, 0.0, 0.0);
	}
	return 1;
}

Dialog:ContactNumber(playerid, response, listitem, inputtext[])
{
	if (response)
	{
		new number;

		if (sscanf(inputtext, "i", number))
		{
			return Dialog_Show(playerid, ContactNumber, DIALOG_STYLE_INPUT, "{FFFFFF}Contact number", "Please input the number for the contact '%s':", "Submit", "Cancel", gTargetName[playerid]);
		}
		else if (number < 1)
		{
			return Dialog_Show(playerid, ContactNumber, DIALOG_STYLE_INPUT, "{FFFFFF}Contact number", "You have entered an invalid number.\n\nPlease input the number for the contact '%s':", "Submit", "Cancel", gTargetName[playerid]);
		}
		else
		{
			mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO "#TABLE_CONTACTS" (Phone, Contact, Number) VALUES(%i, '%s', %i)", PlayerInfo[playerid][pPhone], mysql_escaped(gTargetName[playerid]), number);
			mysql_tquery(connectionID, queryBuffer);

			ListContacts(playerid);
			SendClientMessageEx(playerid, COLOR_SYNTAX, "You have added a contact: %s (%i).", gTargetName[playerid], number);
		}
	}
	return 1;
}

Dialog:AddContact(playerid, response, listitem, inputtext[])
{
	if (response)
	{
		if (isnull(inputtext))
		{
			return Dialog_Show(playerid, AddContact, DIALOG_STYLE_INPUT, "{FFFFFF}Add contact", "Please input the name of the contact to add below:", "Submit", "Cancel");
		}
		else if (strlen(inputtext) > 24)
		{
			return Dialog_Show(playerid, AddContact, DIALOG_STYLE_INPUT, "{FFFFFF}Add contact", "The contact name must be below 24 characters.\n\nPlease input the name of the contact to add below:", "Submit", "Cancel");
		}
		else
		{
			strcpy(gTargetName[playerid], inputtext, MAX_PLAYER_NAME);

			Dialog_Show(playerid, ContactNumber, DIALOG_STYLE_INPUT, "{FFFFFF}Contact number", "Please input the number for the contact '%s':", "Submit", "Cancel", gTargetName[playerid]);
		}
	}
	else
	{
		ListContacts(playerid);
	}
	return 1;
}

Dialog:ContactOptions(playerid, response, listitem, inputtext[])
{
	if (response)
	{
		switch (listitem)
		{
			case 0:
			{
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT Contact, Number FROM "#TABLE_CONTACTS" WHERE ID = %i", PlayerInfo[playerid][pSelected]);
				mysql_tquery(connectionID, queryBuffer, "OnPlayerCallContact", "i", playerid);
			}
			case 1:
			{
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT Contact, Number FROM "#TABLE_CONTACTS" WHERE ID = %i", PlayerInfo[playerid][pSelected]);
				mysql_tquery(connectionID, queryBuffer, "OnPlayerTextContact", "i", playerid);
			}
			case 2:
			{
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "DELETE FROM "#TABLE_CONTACTS" WHERE ID = %i", PlayerInfo[playerid][pSelected]);
				mysql_tquery(connectionID, queryBuffer);

				ListContacts(playerid);
				SendClientMessageEx(playerid, COLOR_SYNTAX, "You have deleted the selected contact.");
			}
		}
	}
	else
	{
		ListContacts(playerid);
	}
	return 1;
}

Dialog:Contacts(playerid, response, listitem, inputtext[])
{
	if (response)
	{
		if (listitem == 0)
		{
			Dialog_Show(playerid, AddContact, DIALOG_STYLE_INPUT, "{FFFFFF}Add contact", "Please input the name of the contact to add below:", "Submit", "Cancel");
		}
		else
		{
			PlayerInfo[playerid][pSelected] = gListedItems[playerid][--listitem];

			Dialog_Show(playerid, ContactOptions, DIALOG_STYLE_LIST, "{FFFFFF}Contact options", "Call contact\nText Message\nDelete contact", "Select", "Cancel");
		}
	}
	return 1;
}


LoadSMSLogs(playerid)
{
	Dialog_Show(playerid, SMS_LOGS, DIALOG_STYLE_LIST, "SMS Logs", "Sent Messages\nReceived Messages", "Select", "<<");
}
Dialog:SMS_LOGS(playerid, response, listitem, inputtext[])
{
 
	switch(listitem)
	{
		case 0:
		{
			mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM phone_logs WHERE caller_number = %i", PlayerInfo[playerid][pPhone]);
			mysql_tquery(connectionID, queryBuffer, "OnPlayerCheckSMSLogs", "ii", playerid, 0);
		}
		case 1:
		{
			mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM phone_logs WHERE receiver_number = %i", PlayerInfo[playerid][pPhone]);
			mysql_tquery(connectionID, queryBuffer, "OnPlayerCheckSMSLogs", "ii", playerid, 1);
		}
	}
 
	return 1;
}
forward OnPlayerCheckSMSLogs(playerid, type);
public OnPlayerCheckSMSLogs(playerid, type)
{
 
	switch(type)
	{
		case 0:
		{
			new rows;
			cache_get_row_count(rows);
			if(rows)
			{
				for (new i = 0; rows < i; i++) {

				}
			}
			else {
				return SendClientMessageEx(playerid, COLOR_GREY, "You haven't sent any message lately.");
			}
		}
		case 1: {
			new rows;
			cache_get_row_count(rows);
			if(rows)
			{
				for (new i = 0; rows < i; i++) {

				}
			}
			else {
				return SendClientMessageEx(playerid, COLOR_GREY, "You haven't received any message lately.");
			}
		}
	}
	 
	return 1;
}
ListContacts(playerid)
{
 
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM "#TABLE_CONTACTS" WHERE Phone = %i", PlayerInfo[playerid][pPhone]);
	mysql_tquery(connectionID, queryBuffer, "OnPlayerListContacts", "i", playerid);
	 
}

OpenPhone(playerid)
{
	new strHead[128];
 
	format(strHead,sizeof(strHead),"{FFFFFF}Phone: %i",PlayerInfo[playerid][pPhone]);
	Dialog_Show(playerid, PhoneMenu, DIALOG_STYLE_LIST, strHead, "Call a number\nSend a message\nContact list\nPhone Music\nBank Info\nSettings", "Select", "Cancel");
 
}

Dialog:PhoneMenu(playerid, response, listitem, inputtext[])
{
	if (response)
	{
		switch (listitem)
		{
			case 0:
			{
				Dialog_Show(playerid, PhoneCall, DIALOG_STYLE_INPUT, "{6688FF}Call Number", "Please specify the number you would like to call:", "Call", "Cancel");
			}
			case 1:
			{
				Dialog_Show(playerid, PhoneSMS, DIALOG_STYLE_INPUT, "{6688FF}SMS Number", "Please specify the number you would like to SMS:", "Call", "Cancel");
			}
			case 2:
			{
				ListContacts(playerid);
			}
			case 3:
			{
				SendClientMessageEx(playerid, COLOR_GREY, "This feature is still being developed.");
			}
			case 4:
			{
				SendClientMessageEx(playerid, COLOR_YELLOW, "Your bank balance is: {00AA00}%s", FormatNumber(PlayerInfo[playerid][pBank]));
			}
			case 5:
			{
				Dialog_Show(playerid, PhoneSettings, DIALOG_STYLE_LIST, "{6688FF}Phone Settings", "Power %s", "Select", "Cancel", (PlayerInfo[playerid][pTogglePhone]) ? ("Off") : ("On"));
			}
			case 6:
			{
				LoadSMSLogs(playerid);
			}
		}
	}
	return 1;
}

Dialog:PhoneSettings(playerid, response, listitem, inputtext[])
{
	if (response)
	{
		switch (listitem)
		{
			case 0:
			{
				callcmd::toggle(playerid, "phone");
			}
		}
	}
	return 1;
}

Dialog:PhoneSMS(playerid, response, listitem, inputtext[])
{
	new number;

	if (response)
	{
		if (sscanf(inputtext, "i", number))
		{
			return Dialog_Show(playerid, PhoneSMS, DIALOG_STYLE_INPUT, "{6688FF}SMS Number", "Please specify the number you would like to SMS:", "Call", "Cancel");
		}
		else if (PlayerInfo[playerid][pPhone] == number)
		{
			return Dialog_Show(playerid, PhoneSMS, DIALOG_STYLE_INPUT, "{6688FF}SMS Number", "You can't text your own number.\n\nPlease specify the number you would like to SMS:", "Call", "Cancel");
		}
		else if (number < 1)
		{
			return Dialog_Show(playerid, PhoneSMS, DIALOG_STYLE_INPUT, "{6688FF}SMS Number", "Please specify the number you would like to SMS:", "Call", "Cancel");
		}
		else
		{
			new strHead[64];
			format(strHead, sizeof(strHead), "{6688FF}SMS to %i", number);

			PlayerInfo[playerid][pPhoneSMS] = number;

			Dialog_Show(playerid, PhoneSMStext, DIALOG_STYLE_INPUT, strHead, "Please type your message:", "Send", "Cancel");
		}
	}
	return 1;
}

Dialog:PhoneSMStext(playerid, response, listitem, inputtext[])
{
	new text[512];
	new number = PlayerInfo[playerid][pPhoneSMS];
	new strHead[64];
	if (response)
	{
		format(strHead, sizeof(strHead), "{6688FF}SMS to %i", number);

		if (sscanf(inputtext, "s[512]", text))
		{
			Dialog_Show(playerid, PhoneSMStext, DIALOG_STYLE_INPUT, strHead, "Please type your message:", "Send", "Cancel");
		}
		else
		{
			SendTextMessage(playerid, number, text);
		}
	}
	return 1;
}

Dialog:PhoneCall(playerid, response, listitem, inputtext[])
{
	if (response)
	{
		new number;

		if (sscanf(inputtext, "i", number))
		{
			return Dialog_Show(playerid, PhoneCall, DIALOG_STYLE_INPUT, "{6688FF}Call Number", "Please specify the number you would like to call:", "Call", "Cancel");
		}
		else if (PlayerInfo[playerid][pCalling] > 0)
		{
			return Dialog_Show(playerid, PhoneCall, DIALOG_STYLE_INPUT, "{6688FF}Call Number", "You are already on a call. Use {6688FF}/hangup{FFFFFF} to end it.\n\nPlease specify the number you would like to call:", "Call", "Cancel");
		}
		else if (PlayerInfo[playerid][pPhone] == number)
		{
			return Dialog_Show(playerid, PhoneCall, DIALOG_STYLE_INPUT, "{6688FF}Call Number", "You can't dial your own number.\n\nPlease specify the number you would like to call:", "Call", "Cancel");
		}
		else if (number == 0)
		{
			return Dialog_Show(playerid, PhoneCall, DIALOG_STYLE_INPUT, "{6688FF}Call Number", "You have entered an invalid phone number.\n\nPlease specify the number you would like to call:", "Call", "Cancel");
		}
		else
		{
			CallNumber(playerid, number);
		}
	}
	return 1;
}
Dialog:PhoneCallPP(playerid, response, listitem, inputtext[])
{
	if (response)
	{
		new number, payphone = GetClosestPayphone(playerid);

		if (sscanf(inputtext, "i", number))
		{
			return Dialog_Show(playerid, PhoneCall, DIALOG_STYLE_INPUT, "{6688FF}Call Number", "Please specify the number you would like to call:", "Call", "Cancel");
		}
		else if (PlayerInfo[playerid][pCalling] > 0)
		{
			return Dialog_Show(playerid, PhoneCall, DIALOG_STYLE_INPUT, "{6688FF}Call Number", "You are already on a call. Use {6688FF}/hangup{FFFFFF} to end it.\n\nPlease specify the number you would like to call:", "Call", "Cancel");
		}
		else if (PlayerInfo[playerid][pPhone] == number)
		{
			return Dialog_Show(playerid, PhoneCall, DIALOG_STYLE_INPUT, "{6688FF}Call Number", "You can't dial your own number.\n\nPlease specify the number you would like to call:", "Call", "Cancel");
		}
		else if (number < 1)
		{
			return Dialog_Show(playerid, PhoneCall, DIALOG_STYLE_INPUT, "{6688FF}Call Number", "You have entered an invalid phone number.\n\nPlease specify the number you would like to call:", "Call", "Cancel");
		}
		else if (IsValidPayphoneID(payphone) && number == Payphones[payphone][phNumber])
		{
			return Dialog_Show(playerid, PhoneCall, DIALOG_STYLE_INPUT, "{6688FF}Call Number", "You can't call this number as it belongs to this payphone.\n\nPlease specify the number you would like to call:", "Call", "Cancel");
		}
		else if (IsValidPayphoneID(payphone) && (Payphones[payphone][phOccupied] || Payphones[payphone][phCaller] != INVALID_PLAYER_ID))
		{
			return Dialog_Show(playerid, PhoneCall, DIALOG_STYLE_INPUT, "{6688FF}Call Number", "This payphone is already in use.\n\nPlease specify the number you would like to call:", "Call", "Cancel");
		}
		else
		{
			CallNumber(playerid, number, payphone);
		}
	}
	return 1;
}


CMD:contacts(playerid, params[])
{
	if (!PlayerInfo[playerid][pPhone])
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You don't have any phone setup.");
	}
	else
	{
		ListContacts(playerid);
		ShowActionBubble(playerid, "* %s looks at the contacts in their phone.", GetPlayerRPName(playerid));
	}
	return 1;
}

CMD:phone(playerid, params[])
{

	if (PlayerInfo[playerid][pPhone] == 0)
		return SendClientMessageEx(playerid, COLOR_GREY, "You don't have any phone setup.");

	if(PlayerInfo[playerid][pTazedTime] > 0 || PlayerInfo[playerid][pHospital] > 0 || PlayerInfo[playerid][pCuffed] > 0 || PlayerInfo[playerid][pTied] > 0 || PlayerInfo[playerid][pJailTime] > 0)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are unable to use your cellphone at the moment.");
	}
	OpenPhone(playerid);
	ShowActionBubble(playerid, "* %s takes out their phone.", GetPlayerRPName(playerid));
	return 1;
}


CMD:call(playerid, params[])
{
	new nam1[64], payphone = GetClosestPayphone(playerid);

	if (!PlayerInfo[playerid][pPhone] && payphone == -1)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You don't have any phone setup.");
	}
	else if (PlayerInfo[playerid][pMuted])
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You cannot use this command since you're muted.");
	}
	else if (PlayerInfo[playerid][pJailType] > 0)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You cannot use your phone in jail.");
	}
	else if (PlayerInfo[playerid][pTogglePhone] && payphone == -1)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "Your phone is turned off. Use /phone to turn it on.");
	}
	else if (sscanf(params, "s[64]", nam1))
	{
		SendClientMessageEx(playerid, COLOR_SYNTAX, "Usage: /call [number/contact name]");
		SendClientMessage(playerid, COLOR_SYNTAX, "Special numbers: 911 (emergency), 991 (non-emergency), 6397 (News), 6324 (Mechanic), 8294 (Taxi)");
		return 1;
	}
	else
	{
		if(IsNumeric(nam1))
		{
			new tmpNumber = strval(nam1);
		    CallNumber(playerid, tmpNumber, payphone);
		}
		else
		{
			mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT Contact, Number FROM "#TABLE_CONTACTS" WHERE Contact LIKE '%%%e%%'", nam1);
			mysql_tquery(connectionID, queryBuffer, "OnPlayerCallContact", "d", playerid);
		}
	}
	return 1;
}

CMD:speaker(playerid, params[])
{
	return callcmd::speakerphone(playerid, params);
}
CMD:speakerphone(playerid, params[])
{
	if (!PlayerInfo[playerid][pCalling])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not on the phone with anyone right now.");
	}

    if(PlayerInfo[playerid][pTazedTime] > 0 || PlayerInfo[playerid][pInjured] > 0 || PlayerInfo[playerid][pHospital] > 0 || PlayerInfo[playerid][pCuffed] > 0 || PlayerInfo[playerid][pTied] > 0 || PlayerInfo[playerid][pJailTime] > 0)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are unable to use your cellphone at the moment.");
	}

	SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "** %s presses a button on their phone to turn on speaker.", GetPlayerRPName(playerid, 1));
	SetPlayerSpecialAction(playerid, SPECIAL_ACTION_USECELLPHONE);

	PlayerInfo[playerid][pCallStage] = 3;

	SendClientMessage(playerid, COLOR_WHITE, "You have turned on speakerphone. People in your vicinity can hear the phone call.");
	return 1;
}

forward OnPhoneResponse(playerid, number);
public OnPhoneResponse(playerid, number)
{
	if ((PlayerInfo[playerid][pPayphone] != -1 && GetClosestPayphone(playerid) != PlayerInfo[playerid][pPayphone]) || PlayerInfo[playerid][pTogglePhone] || !PlayerInfo[playerid][pCalling])
	{
		return 0;
	}

	switch (number)
	{
		case 911:
		{
			PlayerInfo[playerid][pCalling] = 911;
			SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "** %s dials a number on their keypad and begins a call.", GetPlayerRPName(playerid, 1));
			SendClientMessage(playerid, COLOR_YELLOW, "Dispatch: 911, what is your emergency? Enter 'police' or 'medic'.");
			return 1;
		}
		case 991:
		{
			PlayerInfo[playerid][pCalling] = 991;

			SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "** %s dials a number on their keypad and begins a call.", GetPlayerRPName(playerid, 1));
			SendClientMessage(playerid, COLOR_YELLOW, "Dispatch: 991, how can we help you?");
			return 1;
		}
		case 6397:
		{
			PlayerInfo[playerid][pCalling] = 6397;
			SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "** %s dials a number on their keypad and begins a call.", GetPlayerRPName(playerid, 1));
			SendClientMessage(playerid, COLOR_NAVYBLUE, "News Team: This is SANews here. Leave a message and we'll get back to you! *BEEP*");
			return 1;
		}
		case 6324:
		{
			PlayerInfo[playerid][pCalling] = 6324;
			SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "** %s dials a number on their keypad and begins a call.", GetPlayerRPName(playerid, 1));
			SendClientMessage(playerid, COLOR_LIGHTORANGE, "Dispatch: This is the mechanic hotline. Please explain your situation to us.");
			return 1;
		}
		case 8294:
		{
			PlayerInfo[playerid][pCalling] = 8294;
			SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "** %s dials a number on their keypad and begins a call.", GetPlayerRPName(playerid, 1));
			SendClientMessage(playerid, COLOR_YELLOW, "Dispatch: This is the cab company. Please state your location and destination.");
			return 1;
		}
		default:
		{
			new targetid = GetPhonePlayerID(number);

			if (targetid == INVALID_PLAYER_ID)
			{
				SendClientMessage(playerid, COLOR_GREY, "** This cellphone number is currently not in service. **");
				HangupCall(playerid);
			}
			else if (IsPhoneBusy(number))
			{
				SendClientMessage(playerid, COLOR_GREY, "** You would hear a busy tone. **");
				HangupCall(playerid);
			}
		}
	}
	return 1;
}

CMD:t(playerid, params[]) return callcmd::sms(playerid, params);
CMD:sms(playerid, params[]) return callcmd::stext(playerid,params);
CMD:stext(playerid, params[])
{
	new number[32], text[128];

	if (!PlayerInfo[playerid][pPhone])
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You don't have any phone setup.");
	}
	else if (PlayerInfo[playerid][pMuted])
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You cannot use this command since you're muted.");
	}
	else if (PlayerInfo[playerid][pJailType] > 0)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You cannot use your phone in jail.");
	}
	if(PlayerInfo[playerid][pInjured] > 0 || PlayerInfo[playerid][pTazedTime] > 0 || PlayerInfo[playerid][pCuffed] > 0 || PlayerInfo[playerid][pDueling] != INVALID_PLAYER_ID)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't use this command at the moment.");
	}
	else if (PlayerInfo[playerid][pTogglePhone])
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "Your phone is turned off. Use /phone to turn it on.");
	}
	else if (sscanf(params, "s[32]s[128]", number, text))
	{
		return SendClientMessageEx(playerid, COLOR_SYNTAX, "Usage: /sms (contact/number) (message)");
	}
	else
	{
		if(IsNumeric(number))
		{
			new tmpNumber = strval(number);
		    SendTextMessage(playerid, tmpNumber, text);
		}
		else
		{
			mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT Contact, Number FROM "#TABLE_CONTACTS" WHERE Contact LIKE '%%%e%%'", number);
			mysql_tquery(connectionID, queryBuffer, "OnPlayerTextPlayer", "ds", playerid, number);
		}
	}
	return 1;
}

forward OnPlayerTextPlayer(playerid, text[]);
public OnPlayerTextPlayer(playerid, text[])
{
	new
		contact[MAX_PLAYER_NAME];
	new rows, fields;
	cache_get_row_count(rows);
	cache_get_field_count(fields);
	if (!rows)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You don't have that name in your contacts");
	}
	else
	{
		new
			number;
		cache_get_value_name_int(0, "Number", number);
		cache_get_value_name(0, "Contact", contact);
		SendTextMessage(playerid, number, text);
	}
	return 1;
}

forward OnPlayerCallContact(playerid);
public OnPlayerCallContact(playerid)
{
	new
		contact[MAX_PLAYER_NAME];
	new rows, fields;
	cache_get_row_count(rows);
	cache_get_field_count(fields);

	if (!rows)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You don't have that name in your contacts");
	}
	else
	{
		new
			number;
		cache_get_value_name_int(0, "Number", number);
		cache_get_value_name(0, "Contact", contact);
		CallNumber(playerid, number);
	}
	return 1;
}//Dialog_Show(playerid, PhoneSMStext, DIALOG_STYLE_INPUT, strHead, "Please type your message:", "Send", "Cancel");

forward OnPlayerTextContact(playerid);
public OnPlayerTextContact(playerid)
{
	new
		contact[MAX_PLAYER_NAME];

	new rows, fields;
	cache_get_row_count(rows);
	cache_get_field_count(fields);

	if (!rows)
	{
		return 0;
	}
	else
	{
		new
			number;

		cache_get_value_name_int(0, "Number", number);
		cache_get_value_name(0, "Contact", contact);

		PlayerInfo[playerid][pPhoneSMS] = number;

		new strHead[64];
		format(strHead, sizeof(strHead), "{FFFFFF}SMS to %i", number);

		Dialog_Show(playerid, PhoneSMStext, DIALOG_STYLE_INPUT, strHead, "Please type your message:", "Send", "Cancel");
	}
	return 1;
}

forward OnPlayerListContacts(playerid);
public OnPlayerListContacts(playerid)
{
	new
		contact[MAX_PLAYER_NAME],
		string[1024],
		number;

	new rows, fields;
	cache_get_row_count(rows);
	cache_get_field_count(fields);

	strcat(string, "Add Contact");

	for (new i = 0; i < rows; i ++)
	{
		cache_get_value_name(i, "Contact", contact);
		cache_get_value_name_int(i, "Number", number);
		format(string, sizeof(string), "%s\n%s (%i)", string, contact, number);

		cache_get_value_name_int(i, "ID", gListedItems[playerid][i]);
	}
	Dialog_Show(playerid, Contacts, DIALOG_STYLE_LIST, "{FFFFFF}My contacts", string, "Select", "Cancel");
}

CMD:p(playerid, params[]) return callcmd::answer(playerid, params);
CMD:pickup(playerid, params[]) return callcmd::answer(playerid, params);
CMD:answer(playerid, params[])
{
	if (!IsCallIncoming(playerid) && !IsPlayerNearRingingPayphone(playerid))
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "There are no incoming calls to answer.");
	}
	else
	{
		new payphone = GetClosestPayphone(playerid);

		if (IsValidPayphoneID(payphone) && Payphones[payphone][phCaller] != INVALID_PLAYER_ID)
		{
			PlayerInfo[playerid][pCalling] = 2;
			PlayerInfo[playerid][pCaller] = Payphones[payphone][phCaller];

			PlayerInfo[Payphones[payphone][phCaller]][pCalling] = 2;
			PlayerInfo[Payphones[payphone][phCaller]][pCaller] = playerid;

			PlayerPlaySound(Payphones[payphone][phCaller], 20601, 0.0, 0.0, 0.0);
			AssignPayphone(playerid, payphone);

			SendClientMessageEx(playerid, COLOR_YELLOW, "You have answered the call. Use /hangup to hang up.");
			SendClientMessageEx(PlayerInfo[playerid][pCaller], COLOR_YELLOW, "The other line has picked up the call. Use /hangup to hang up.");
		}
		else
		{
			PlayerInfo[playerid][pCalling] = 2;
			PlayerInfo[PlayerInfo[playerid][pCaller]][pCalling] = 2;

			SendClientMessageEx(playerid, COLOR_YELLOW, "You have answered the call from %s. Use /hangup to hang up.", GetPlayerRPName(PlayerInfo[playerid][pCaller]));
			SendClientMessageEx(PlayerInfo[playerid][pCaller], COLOR_YELLOW, "The other line has picked up the call. Use /hangup to hang up.");
		}

		SetPlayerCellphoneAction(playerid, true);
		PlayerPlaySound(playerid, 20601, 0.0, 0.0, 0.0);
	}
	return 1;
}

CMD:h(playerid, params[])
{
	return callcmd::hangup(playerid, params);
}
CMD:hangup(playerid, params[])
{
	if (!PlayerInfo[playerid][pCalling])
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "There are no calls to hangup.");
	}
	else
	{
		HangupCall(playerid);
		SendClientMessageEx(playerid, COLOR_GREY, "You have ended the call.");
	}
	return 1;
}

ShowActionBubble(playerid, text[], {Float, _}:...)
{
	static
		args,
		str[192];

	/*
	 *  Custom function that uses #emit to format variables into a string.
	 *  This code is very fragile; touching any code here will cause crashing!
	*/
	if ((args = numargs()) <= 2)
	{
		SetPlayerChatBubble(playerid, text, COLOR_PURPLE, 25.0, 6000);
	}
	else
	{
		while (--args >= 2)
		{
			#emit LCTRL 5
			#emit LOAD.alt args
			#emit SHL.C.alt 2
			#emit ADD.C 12
			#emit ADD
			#emit LOAD.I
			#emit PUSH.pri
		}
		#emit PUSH.S text
		#emit PUSH.C 192
		#emit PUSH.C str
		#emit LOAD.S.pri 8
		#emit ADD.C 4
		#emit PUSH.pri
		#emit SYSREQ.C format
		#emit LCTRL 5
		#emit SCTRL 4

		SetPlayerChatBubble(playerid, str, COLOR_PURPLE, 25.0, 6000);

		#emit RETN
	}
	return 1;
}
