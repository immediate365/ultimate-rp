/* Smart phone script by Lee#5538 (Jason Lance */

/*CMD:phone(playerid, params[])
{
	if(!PlayerInfo[playerid][pPhone])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You don't own a cellphone, buy one from a 24/7 store.");
	}
	if(PlayerInfo[playerid][pTazedTime] > 0 || PlayerInfo[playerid][pHospital] > 0 || PlayerInfo[playerid][pCuffed] > 0 || PlayerInfo[playerid][pTied] > 0 || PlayerInfo[playerid][pJailTime] > 0)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are unable to use your cellphone at the moment.");
	}
    MobilePhone(playerid);
	return 1;
}
CMD:menutest(playerid, params[])
{
	if(PlayerInfo[playerid][pPhoneActive])
	{
		CloseApplications(playerid);
		for(new i = 0; i < sizeof(newSmartPhone_Menu); i ++)
		{
			TextDrawShowForPlayer(playerid, newSmartPhone_Menu[i]);
		}
	}
	return 1;
}
CMD:infotest(playerid, params[])
{
	if(PlayerInfo[playerid][pPhoneActive])
	{
		CloseApplications(playerid);
		for(new i = 0; i < sizeof(newSmartPhone_Info); i ++)
		{
			TextDrawShowForPlayer(playerid, newSmartPhone_Info[i]);
		}
	}
	return 1;
}
CMD:calltest(playerid, params[])
{

	if(PlayerInfo[playerid][pPhoneActive])
	{
		//CloseApplications(playerid);
		for(new i = 0; i < sizeof(newSmartPhone_Call); i ++)
		{
			TextDrawShowForPlayer(playerid, newSmartPhone_Call[i]);

		}
	}
	return 1;
}*/

forward CloseApplications(playerid);
public CloseApplications(playerid) //using this to close all applications.
{
	for(new i = 0; i < sizeof(newSmartPhone_Menu); i ++)
	{
		TextDrawHideForPlayer(playerid, newSmartPhone_Menu[i]);
	}
	for(new i = 0; i < sizeof(newSmartPhone_Info); i ++)
	{
		TextDrawHideForPlayer(playerid, newSmartPhone_Info[i]);
	}
	for(new i = 0; i < sizeof(newSmartPhone_Call); i ++)
	{
		TextDrawHideForPlayer(playerid, newSmartPhone_Call[i]);
	}
	return 1;
}

forward MobilePhone(playerid);
public MobilePhone(playerid)
{
	SendClientMessage(playerid, COLOR_GREY, "Please remember this feature is still in beta.");
	if(PlayerInfo[playerid][pPhoneActive])
	{
		for(new i = 0; i < sizeof(newSmartPhone); i ++)
		{
			TextDrawHideForPlayer(playerid, newSmartPhone[i]);
		}
		CloseApplications(playerid);
		PlayerInfo[playerid][pPhoneActive] = 0;
		SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "** %s place their mobile phone in their pocket.", GetPlayerRPName(playerid, 1));
	}
	else
	{
		for(new i = 0; i < sizeof(newSmartPhone); i ++)
		{
			TextDrawShowForPlayer(playerid, newSmartPhone[i]);
		}
		PlayerInfo[playerid][pPhoneActive] = 1;
		SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "** %s withdraws their mobile phone.", GetPlayerRPName(playerid, 1));
	}
	return 1;
}
