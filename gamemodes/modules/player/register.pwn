/*
    New registration system

*/

#undef 		INVALID_TEXT_DRAW
#define 	INVALID_TEXT_DRAW (Text:0xFFFF)


displayWelcomeMessage(playerid) {
	new msgstring[2048]; //2048
	new name[] = "name";
	format(msgstring, sizeof(msgstring), "{FFFFFF}Welcome to {FFFF00}Ultimate Roleplay{FFFFFF}.\nPlease take the time to briefly read over the rules to ensure that you have an enjoyable experience.", name);
	format(msgstring, sizeof(msgstring), "%s\n\n{FFFF91}Server Information:{FFFFFF}\nThis server is a roleplay server, which means you must be in character at all times.\nYour success in joining factions or gangs may be determined by your ability to roleplay. If you are new to\nthe concept be sure to visit our website for RP guides, tutorials and other useful information.", msgstring);
	format(msgstring, sizeof(msgstring), "%s\n\n{FFFF91}Rules:{FFFFFF}", msgstring);
	format(msgstring, sizeof(msgstring), "%s\nWe try encourage a healthy roleplay environment, please take the following rules into consideration:", msgstring);
	format(msgstring, sizeof(msgstring), "%s\n   - No deathmatching or shooting other players without in-character justification.", msgstring);
	format(msgstring, sizeof(msgstring), "%s\n   - No server advertising.", msgstring);
	format(msgstring, sizeof(msgstring), "%s\n   - No driver shooting or killing with vehicles (including helicopters).", msgstring);
	format(msgstring, sizeof(msgstring), "%s\n   - This server has a zero tolerance policy for hacking, by doing it you risk being permanently banned.", msgstring);
	format(msgstring, sizeof(msgstring), "%s\n\n{FFFF91}Joining the community:{FFFFFF}", msgstring);
	format(msgstring, sizeof(msgstring), "%s\nWe openly invite you to join our community at {8D8DFF}www.ultimaterp.net{FFFFFF}. Registering on the forum will allow you to", msgstring);
	format(msgstring, sizeof(msgstring), "%s\nsubmit official faction, gang and radio station applications as well as keep you informed of any future updates\nand events.", msgstring);
	format(msgstring, sizeof(msgstring), "%s\nIf this is your first time playing here, it is highly recommended that you take the tutorial as it will\ngive you a brief overview of some of the key features and help you get up to speed quickly.", msgstring);
	Dialog_Show(playerid, WELCOME_DIALOG, DIALOG_STYLE_MSGBOX, "Information", msgstring, "Play", "");
}
 


forward SetupConfirmed(playerid);
public SetupConfirmed(playerid)
{
	if (!PlayerInfo[playerid][pSetup])
	{
	    SetPlayerInterior(playerid, 0);
	    SetCameraBehindPlayer(playerid);
	    TogglePlayerControllable(playerid, 1);
		StopAudioStreamForPlayer(playerid);
		PlayerInfo[playerid][pSetup] = 0;
        SetPlayerSkin(playerid, PlayerInfo[playerid][pSkin]);
	    SetFreezePos(playerid, 1579.2798,-2332.3757,13.5890);
	    SetPlayerFacingAngle(playerid, 91.6708);
        SetPlayerVirtualWorld(playerid, 0);
        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET setup = 0, gender = %i, age = %i, skin = %i WHERE uid = %i", PlayerInfo[playerid][pGender], PlayerInfo[playerid][pAge], PlayerInfo[playerid][pSkin], PlayerInfo[playerid][pID]);
        mysql_tquery(connectionID, queryBuffer);
        ClearChat(playerid);
        SendClientMessage(playerid, COLOR_WHITE, "Welcome to {FF1AFF}Ultimate Roleplay{FFFFFF}. Make sure to visit ultimaterp.net for news and updates.");
        SendClientMessage(playerid, COLOR_WHITE, "Use the {FFFF90}/locate{FFFFFF} command to point to locations of jobs, businesses, and common places.");
        SendStaffMessage(COLOR_YELLOW, "OnPlayerSpawn: %s[%d] has just spawned on Ultimate Roleplay for the first time!", GetPlayerRPName(playerid), playerid);
		SendClientMessage(playerid, COLOR_AQUA, "You need a driver's license, the DMV has been marked on your map. Navigate to the marker to begin your drivers test.");
		PlayerInfo[playerid][pCP] = CHECKPOINT_MISC;
        SetPlayerCheckpoint(playerid, 1219.2590, -1812.1093, 16.5938, 3.0);
		CancelSelectTextDraw(playerid);
		SavePlayerVariables(playerid);
		ShowDialogToPlayer(playerid, DIALOG_REFERRAL);
		//neger
	}
}

Dialog:SetupConfirm(playerid, response, listitem, inputtext[])
{
	if (response)
	{
		PlayerInfo[playerid][pSetup] = 0;
		ApplyAnimation(playerid, "FREEWEIGHTS", "gym_free_celebrate", 4.0, 0, 0, 0, 0, 0, 1);
		PlayerPlaySound(playerid, 1058, 0.0, 0.0, 0.0);
		SendClientMessageEx(playerid, COLOR_WHITE, "You have completed character setup! Your character will spawn in a moment.");
		for (new i = 0; i < 19; i ++) {
			PlayerTextDrawHide(playerid, CharTextdraw[playerid][i]);
		}
		CancelSelectTextDraw(playerid);
		SetTimerEx("SetupConfirmed", 3000, false, "i", playerid);
	}
	return 1;
}

UpdateSkinSelection(playerid, index)
{
	new size;

	if (PlayerInfo[playerid][pGender] == GENDER_MALE) {
		size = sizeof(g_MaleSkins);
	} else if (PlayerInfo[playerid][pGender] == GENDER_FEMALE) {
		size = sizeof(g_FemaleSkins);
	}

	if (index < 0) {
		index = --size;
	} else if (index >= size) {
		index = 0;
	}

	PlayerInfo[playerid][pSkin] = index;

	if (PlayerInfo[playerid][pGender] == GENDER_MALE) {
		PlayerInfo[playerid][pSkin] = g_MaleSkins[index];
	} else if (PlayerInfo[playerid][pGender] == GENDER_FEMALE) {
		PlayerInfo[playerid][pSkin] = g_FemaleSkins[index];
	}

	SetPlayerSkin(playerid, PlayerInfo[playerid][pSkin]);
}

ResetCharacterSetup(playerid)
{
	if (PlayerInfo[playerid][pSetup])
	{
		PlayerInfo[playerid][pSkin] = g_MaleSkins[0];
		PlayerInfo[playerid][pAge] = 15;
		PlayerInfo[playerid][pGender] = GENDER_MALE;
		PlayerInfo[playerid][pSkin] = 1;

		SetPlayerSkin(playerid, PlayerInfo[playerid][pSkin]);
		UpdateCharacterSetup(playerid);
	}
}

LoadRegistrationMappings()
{
	new urp_spawn;
	urp_spawn = CreateDynamicObjectEx(19379,1676.096,199.299,1275.370,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14569, "traidman", "darkgrey_carpet_256", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19463,1680.049,199.300,1277.111,0.000,0.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19463,1671.319,199.300,1277.111,0.000,0.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19463,1676.101,203.990,1277.111,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19463,1676.101,194.540,1277.111,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19456,1671.339,199.394,1273.965,0.000,0.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19456,1676.210,194.564,1273.965,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19456,1676.210,203.964,1273.965,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.514,195.088,1275.679,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.514,195.088,1276.119,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.514,196.088,1276.119,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.514,196.088,1275.679,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.514,197.088,1275.679,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.514,197.088,1276.119,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,195.521,1276.349,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,196.421,1276.349,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,196.421,1275.869,90.000,0.000,180.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,197.551,1276.329,90.000,0.000,180.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.514,203.428,1275.679,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.514,203.428,1276.099,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.514,202.458,1276.099,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.514,202.458,1275.659,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.514,201.458,1275.659,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.514,201.458,1276.099,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,204.451,1275.869,90.000,0.000,180.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,202.941,1276.329,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,203.421,1276.329,90.000,0.000,180.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,204.451,1275.468,90.000,0.000,180.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,202.001,1276.329,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1680.004,200.968,1275.659,0.000,90.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1680.004,200.968,1276.089,0.000,90.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,200.981,1276.329,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,197.561,1276.329,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,195.101,1276.329,90.000,0.000,180.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,205.871,1276.329,90.000,0.000,180.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,203.891,1276.309,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,197.551,1275.468,90.000,0.000,180.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,194.641,1276.339,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.774,200.498,1275.829,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.774,199.498,1275.829,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.774,198.498,1275.829,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.774,197.508,1275.829,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.774,197.508,1276.119,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.774,198.508,1276.119,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.774,199.508,1276.119,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.774,200.508,1276.119,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.944,198.048,1276.099,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.944,199.038,1276.099,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.944,200.038,1276.099,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.944,201.037,1276.099,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.944,201.037,1275.659,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.944,200.037,1275.659,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.944,199.047,1275.659,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.944,198.057,1275.659,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.744,200.508,1276.319,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.744,199.508,1276.319,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.744,198.508,1276.319,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.744,197.508,1276.319,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.744,201.508,1276.319,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.744,202.508,1276.319,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.744,203.508,1276.319,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.744,196.508,1276.319,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.744,195.528,1276.319,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.754,194.528,1276.319,360.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,202.941,1278.720,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.724,201.998,1276.569,450.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.724,201.998,1277.560,450.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.724,201.998,1278.540,450.000,180.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,203.891,1278.750,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,202.001,1278.790,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,204.471,1278.729,90.000,0.000,180.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,194.641,1278.770,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,196.421,1278.781,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,196.411,1278.750,90.000,0.000,180.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.724,196.428,1276.569,450.000,180.000,180.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.724,196.428,1277.550,450.000,180.000,180.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19939,1679.724,196.428,1278.550,450.000,180.000,180.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,195.521,1278.720,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.770,204.461,1277.760,90.000,0.000,180.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19377,1676.533,190.914,1278.829,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18646, "matcolours", "grey-70-percent", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19377,1684.725,200.374,1278.829,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18646, "matcolours", "grey-70-percent", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19377,1676.533,207.754,1278.829,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18646, "matcolours", "grey-70-percent", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19377,1667.826,200.374,1278.829,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18646, "matcolours", "grey-70-percent", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19463,1672.991,199.300,1280.504,0.000,0.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19463,1676.101,195.660,1280.511,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19463,1679.552,199.300,1280.504,0.000,0.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19463,1676.101,203.000,1280.511,0.000,0.000,90.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19375,1676.687,199.147,1279.056,0.000,90.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.479,196.561,1275.869,90.000,0.000,270.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.479,195.981,1276.079,90.000,0.000,270.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.479,195.041,1276.079,90.000,0.000,270.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.479,195.041,1275.648,90.000,0.000,270.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.479,195.981,1275.638,90.000,0.000,270.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.479,203.471,1275.638,90.000,0.000,270.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.479,203.471,1276.098,90.000,0.000,270.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.479,202.471,1276.098,90.000,0.000,270.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.479,202.471,1275.648,90.000,0.000,270.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.495,201.901,1275.898,90.000,0.000,270.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(2189,1676.418,199.162,1275.482,0.000,0.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	SetDynamicObjectMaterial(urp_spawn, 1, -1, "none", "none", 0xFF666666);
	urp_spawn = CreateDynamicObjectEx(2092,1676.661,199.389,1274.133,0.000,0.000,0.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,203.431,1275.468,90.000,0.000,180.000,300.000,300.000);
	SetDynamicObjectMaterial(urp_spawn, 0, 18835, "mickytextures", "whiteforletters", 0x00000000);
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	urp_spawn = CreateDynamicObjectEx(19087,1679.510,196.421,1275.468,90.000,0.000,180.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(19939,1680.004,197.578,1276.109,0.000,90.000,270.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(19939,1680.004,197.578,1275.689,0.000,90.000,270.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(19325,1679.510,205.307,1277.383,0.000,0.000,0.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(19325,1679.510,193.087,1277.383,0.000,0.000,0.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(19786,1680.050,199.228,1277.764,0.000,0.000,270.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2383,1679.791,196.046,1277.697,0.000,0.000,180.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2383,1679.791,195.086,1277.697,0.000,0.000,180.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2386,1679.757,196.160,1276.434,0.000,0.000,0.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2401,1679.832,202.304,1277.306,0.000,0.000,-90.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2398,1679.824,202.886,1277.315,0.000,0.000,-90.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2384,1679.755,202.327,1276.407,0.000,0.000,0.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2384,1679.755,203.397,1276.407,0.000,0.000,0.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(14793,1674.600,199.600,1278.857,0.000,0.000,0.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2372,1678.148,203.681,1275.453,0.000,0.000,90.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2382,1677.950,203.480,1276.122,0.000,0.000,90.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2704,1677.354,203.462,1276.162,0.000,0.000,-90.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2689,1677.100,203.461,1276.158,0.000,0.000,-90.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2704,1676.814,203.462,1276.162,0.000,0.000,-90.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2654,1677.088,203.391,1275.447,0.000,0.000,-84.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2654,1677.931,203.278,1275.447,0.000,0.000,-120.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2398,1679.824,203.476,1277.315,0.000,0.000,-90.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2010,1675.810,203.418,1275.450,0.000,0.000,0.000,300.000,300.000);
	urp_spawn = CreateDynamicObjectEx(2010,1679.311,195.428,1275.499,0.000,0.000,0.000,300.000,300.000);
    return 1;
}

stock SetupCharacterTextdraws(playerid)
{
	
	CharTextdraw[playerid][0] = CreatePlayerTextDraw(playerid,90.000000, 161.000000, "_");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][0], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][0], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][0], 0);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][0], 0.500000, 6.000000);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][0], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][0], 0);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][0], 1);
	PlayerTextDrawSetShadow(playerid,CharTextdraw[playerid][0], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][0], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][0], -106);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][0], 190.000000, 140.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][0], 0);

	CharTextdraw[playerid][1] = CreatePlayerTextDraw(playerid,40.000000, 163.000000, "mdl-1000:site_logo");
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][1], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][1], 4);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][1], 0.500000, 1.000000);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][1], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][1], 0);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][1], 1);
	PlayerTextDrawSetShadow(playerid,CharTextdraw[playerid][1], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][1], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][1], 255);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][1], 110.000000, 50.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][1], 0);

	CharTextdraw[playerid][2] = CreatePlayerTextDraw(playerid,90.000000, 144.000000, "Character Creation");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][2], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][2], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][2], 1);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][2], 0.180000, 1.299998);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][2], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][2], 1);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][2], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][2], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][2], 150);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][2], 190.000000, 140.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][2], 0);

	CharTextdraw[playerid][3] = CreatePlayerTextDraw(playerid,90.000000, 219.000000, "_");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][3], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][3], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][3], 1);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][3], 0.189998, 22.600000);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][3], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][3], 1);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][3], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][3], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][3], 150);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][3], 190.000000, 140.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][3], 0);

	CharTextdraw[playerid][4] = CreatePlayerTextDraw(playerid,90.000000, 228.000000, "FIRSTNAME_LASTNAME");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][4], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][4], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][4], 2);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][4], 0.180000, 1.299998);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][4], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][4], 1);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][4], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][4], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][4], 150);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][4], 190.000000, 130.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][4], 0);

	CharTextdraw[playerid][5] = CreatePlayerTextDraw(playerid,90.000000, 258.000000, "Gender");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][5], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][5], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][5], 2);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][5], 0.180000, 1.299998);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][5], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][5], 1);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][5], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][5], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][5], 150);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][5], 190.000000, 130.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][5], 0);

	CharTextdraw[playerid][6] = CreatePlayerTextDraw(playerid,55.000000, 276.000000, "Male");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][6], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][6], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][6], 2);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][6], 0.180000, 1.299998);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][6], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][6], 1);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][6], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][6], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][6], 2139094894);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][6], 10.000000, 60.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][6], 1);

	CharTextdraw[playerid][7] = CreatePlayerTextDraw(playerid,125.000000, 276.000000, "Female");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][7], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][7], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][7], 2);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][7], 0.180000, 1.299998);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][7], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][7], 1);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][7], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][7], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][7], -8421522);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][7], 10.000000, 60.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][7], 1);

	CharTextdraw[playerid][8] = CreatePlayerTextDraw(playerid,90.000000, 306.000000, "Age");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][8], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][8], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][8], 2);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][8], 0.180000, 1.299998);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][8], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][8], 1);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][8], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][8], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][8], 150);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][8], 190.000000, 130.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][8], 0);

	CharTextdraw[playerid][9] = CreatePlayerTextDraw(playerid,90.000000, 324.000000, "99");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][9], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][9], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][9], 2);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][9], 0.180000, 1.299998);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][9], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][9], 1);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][9], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][9], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][9], 150);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][9], 190.000000, 130.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][9], 0);

	CharTextdraw[playerid][10] = CreatePlayerTextDraw(playerid,145.000000, 324.000000, "+");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][10], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][10], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][10], 2);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][10], 0.180000, 1.299998);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][10], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][10], 1);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][10], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][10], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][10], 150);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][10], 10.000000, 20.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][10], 1);

	CharTextdraw[playerid][11] = CreatePlayerTextDraw(playerid,35.000000, 324.000000, "-");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][11], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][11], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][11], 2);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][11], 0.180000, 1.299998);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][11], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][11], 1);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][11], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][11], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][11], 150);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][11], 10.000000, 20.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][11], 1);

	CharTextdraw[playerid][12] = CreatePlayerTextDraw(playerid,90.000000, 354.000000, "Skin");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][12], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][12], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][12], 2);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][12], 0.180000, 1.299998);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][12], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][12], 1);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][12], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][12], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][12], 150);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][12], 190.000000, 130.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][12], 0);

	CharTextdraw[playerid][13] = CreatePlayerTextDraw(playerid,90.000000, 372.000000, "00");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][13], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][13], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][13], 2);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][13], 0.180000, 1.299998);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][13], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][13], 1);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][13], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][13], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][13], 150);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][13], 190.000000, 130.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][13], 0);

	CharTextdraw[playerid][14] = CreatePlayerTextDraw(playerid,145.000000, 372.000000, "+");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][14], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][14], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][14], 2);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][14], 0.180000, 1.299998);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][14], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][14], 1);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][14], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][14], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][14], 150);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][14], 10.000000, 20.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][14], 1);

	CharTextdraw[playerid][15] = CreatePlayerTextDraw(playerid,35.000000, 372.000000, "-");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][15], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][15], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][15], 2);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][15], 0.180000, 1.299998);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][15], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][15], 1);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][15], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][15], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][15], 150);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][15], 10.000000, 20.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][15], 1);

	CharTextdraw[playerid][16] = CreatePlayerTextDraw(playerid,90.000000, 402.000000, "Spawn");
	PlayerTextDrawAlignment(playerid,CharTextdraw[playerid][16], 2);
	PlayerTextDrawBackgroundColor(playerid,CharTextdraw[playerid][16], 255);
	PlayerTextDrawFont(playerid,CharTextdraw[playerid][16], 2);
	PlayerTextDrawLetterSize(playerid,CharTextdraw[playerid][16], 0.180000, 1.299998);
	PlayerTextDrawColor(playerid,CharTextdraw[playerid][16], -1);
	PlayerTextDrawSetOutline(playerid,CharTextdraw[playerid][16], 1);
	PlayerTextDrawSetProportional(playerid,CharTextdraw[playerid][16], 1);
	PlayerTextDrawUseBox(playerid,CharTextdraw[playerid][16], 1);
	PlayerTextDrawBoxColor(playerid,CharTextdraw[playerid][16], 16711830);
	PlayerTextDrawTextSize(playerid,CharTextdraw[playerid][16], 10.000000, 130.000000);
	PlayerTextDrawSetSelectable(playerid,CharTextdraw[playerid][16], 1);

	CharTextdraw[playerid][17] = CreatePlayerTextDraw(playerid, 37.922161, 164.517822, "Ultimate");
	PlayerTextDrawLetterSize(playerid, CharTextdraw[playerid][17], 0.544444, 2.296888);
	PlayerTextDrawAlignment(playerid, CharTextdraw[playerid][17], 1);
	PlayerTextDrawColor(playerid, CharTextdraw[playerid][17], 255);
	PlayerTextDrawSetShadow(playerid, CharTextdraw[playerid][17], 0);
	PlayerTextDrawSetOutline(playerid, CharTextdraw[playerid][17], 1);
	PlayerTextDrawBackgroundColor(playerid, CharTextdraw[playerid][17], -1378294017);
	PlayerTextDrawFont(playerid, CharTextdraw[playerid][17], 3);
	PlayerTextDrawSetProportional(playerid, CharTextdraw[playerid][17], 1);

	CharTextdraw[playerid][18] = CreatePlayerTextDraw(playerid, 64.388893, 181.937728, "Roleplay");
	PlayerTextDrawLetterSize(playerid, CharTextdraw[playerid][18], 0.544444, 2.296888);
	PlayerTextDrawAlignment(playerid, CharTextdraw[playerid][18], 1);
	PlayerTextDrawColor(playerid, CharTextdraw[playerid][18], -1);
	PlayerTextDrawSetShadow(playerid, CharTextdraw[playerid][18], 0);
	PlayerTextDrawSetOutline(playerid, CharTextdraw[playerid][18], 1);
	PlayerTextDrawBackgroundColor(playerid, CharTextdraw[playerid][18], 255);
	PlayerTextDrawFont(playerid, CharTextdraw[playerid][18], 3);
	PlayerTextDrawSetProportional(playerid, CharTextdraw[playerid][18], 1);
	return 1;
}


UpdateCharacterSetup(playerid)
{
	new string[64];
	format(string, sizeof(string), "%s", GetPlayerRPName(playerid, 0));
	PlayerTextDrawSetString(playerid, CharTextdraw[playerid][4], string);

	if (PlayerInfo[playerid][pGender] == GENDER_MALE) {
		PlayerTextDrawSetString(playerid, CharTextdraw[playerid][6], "Male");
		PlayerTextDrawSetString(playerid, CharTextdraw[playerid][7], "Female");
	} else if (PlayerInfo[playerid][pGender] == GENDER_FEMALE) {
		PlayerTextDrawSetString(playerid, CharTextdraw[playerid][6], "Male");
		PlayerTextDrawSetString(playerid, CharTextdraw[playerid][7], "Female");
	}

	format(string, sizeof(string), "%i", PlayerInfo[playerid][pAge]);
	PlayerTextDrawSetString(playerid, CharTextdraw[playerid][9], string);

	format(string, sizeof(string), "%i/%i", PlayerInfo[playerid][pSkin] + 1, (PlayerInfo[playerid][pGender] == GENDER_MALE ? sizeof(g_MaleSkins) : sizeof(g_FemaleSkins)));
	PlayerTextDrawSetString(playerid, CharTextdraw[playerid][13], string);
}

HideSKTD(playerid) {
	PlayerTextDrawHide(playerid, SK0[playerid]);
	PlayerTextDrawHide(playerid, SK1[playerid]);
	PlayerTextDrawHide(playerid, SK2[playerid]);
	PlayerTextDrawHide(playerid, SK3[playerid]);
	PlayerTextDrawHide(playerid, SK5[playerid]);
	PlayerTextDrawHide(playerid, SK6[playerid]);
	PlayerTextDrawHide(playerid, SK7[playerid]);
	PlayerTextDrawHide(playerid, SK8[playerid]);
	PlayerTextDrawHide(playerid, SK9[playerid]);
	PlayerTextDrawHide(playerid, SK10[playerid]);
	PlayerTextDrawHide(playerid, SK11[playerid]);
	PlayerTextDrawHide(playerid, SK12[playerid]);
	PlayerTextDrawHide(playerid, SK13[playerid]); 
	PlayerTextDrawHide(playerid, SK14[playerid]);
	PlayerTextDrawHide(playerid, SK15[playerid]); 
	PlayerTextDrawHide(playerid, SK16[playerid]);
	PlayerTextDrawHide(playerid, SK17[playerid]); 
	PlayerTextDrawHide(playerid, SK18[playerid]);

	return 1;
}

public OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid) 
{
	if (PlayerInfo[playerid][pSetup])
	{
		if (playertextid == CharTextdraw[playerid][6]) {
			PlayerInfo[playerid][pGender] = GENDER_MALE;
			UpdateSkinSelection(playerid, 0);
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		} else if (playertextid == CharTextdraw[playerid][7]) {
			PlayerInfo[playerid][pGender] = GENDER_FEMALE;
			UpdateSkinSelection(playerid, 0);
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		} else if (playertextid == CharTextdraw[playerid][11] && PlayerInfo[playerid][pAge] > 13) {
			PlayerInfo[playerid][pAge]--;
			PlayerPlaySound(playerid, 1053, 0.0, 0.0, 0.0);
		} else if (playertextid == CharTextdraw[playerid][10] && PlayerInfo[playerid][pAge] < 99) {
			PlayerInfo[playerid][pAge]++;
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		} else if (playertextid == CharTextdraw[playerid][15]) {
			UpdateSkinSelection(playerid, PlayerInfo[playerid][pSkin] - 1);
			PlayerPlaySound(playerid, 1053, 0.0, 0.0, 0.0);
		} else if (playertextid == CharTextdraw[playerid][14]) {
			UpdateSkinSelection(playerid, PlayerInfo[playerid][pSkin] + 1);
			PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
		} else if (playertextid == CharTextdraw[playerid][16]) {
			Dialog_Show(playerid, SetupConfirm, DIALOG_STYLE_MSGBOX, "Confirmation", "Are you sure you would like to save your character?", "Yes", "No");
		}
		UpdateCharacterSetup(playerid);
	}

    if(playertextid == SK3[playerid])
    {
        if(PlayerInfo[playerid][pSelected] == 1)
        {
                
			PlayerInfo[playerid][pSelected] = -1;
			CancelSelectTextDraw(playerid);
			SetScriptSkin(playerid, PlayerInfo[playerid][pSkins][0]);           
        }
		else {
			if(PlayerInfo[playerid][pSkins][0] == PlayerInfo[playerid][pSkin])
			{
				return SendClientMessage(playerid, COLOR_GREY, "You can't throw a skin that you are wearing.");
			}
			else {
				PlayerInfo[playerid][pSkins][0] = -1;
				SendClientMessage(playerid, COLOR_AQUA, "You have removed skin slot 1");
			}

		}
		HideSKTD(playerid);  
        return 1;
    }
    else if(playertextid == SK5[playerid])
    {
        if(PlayerInfo[playerid][pSelected] == 1)
        {
                
			PlayerInfo[playerid][pSelected] = -1;
			CancelSelectTextDraw(playerid);
			SetScriptSkin(playerid, PlayerInfo[playerid][pSkins][1]);           
        }
		else {
			if(PlayerInfo[playerid][pSkins][1] == PlayerInfo[playerid][pSkin])
			{
				return SendClientMessage(playerid, COLOR_GREY, "You can't throw a skin that you are wearing.");
			}
			else {
				PlayerInfo[playerid][pSkins][1] = -1;
				SendClientMessage(playerid, COLOR_AQUA, "You have removed skin slot 2");
			}

		}
		HideSKTD(playerid);  
        return 1;
    }
    else if(playertextid == SK7[playerid])
    {
        if(PlayerInfo[playerid][pSelected] == 1)
        {
                
			PlayerInfo[playerid][pSelected] = -1;
			CancelSelectTextDraw(playerid);
			SetScriptSkin(playerid, PlayerInfo[playerid][pSkins][2]);           
        }
		else {
			if(PlayerInfo[playerid][pSkins][2] == PlayerInfo[playerid][pSkin])
			{
				return SendClientMessage(playerid, COLOR_GREY, "You can't throw a skin that you are wearing.");
			}
			else {
				PlayerInfo[playerid][pSkins][2] = -1;
				SendClientMessage(playerid, COLOR_AQUA, "You have removed skin slot 3");
			}

		}
		HideSKTD(playerid);  
        return 1;
    }
    else if(playertextid == SK9[playerid])
    {
        if(PlayerInfo[playerid][pSelected] == 1)
        {
                
			PlayerInfo[playerid][pSelected] = -1;
			CancelSelectTextDraw(playerid);
			SetScriptSkin(playerid, PlayerInfo[playerid][pSkins][3]);           
        }
		else {
			if(PlayerInfo[playerid][pSkins][3] == PlayerInfo[playerid][pSkin])
			{
				return SendClientMessage(playerid, COLOR_GREY, "You can't throw a skin that you are wearing.");
			}
			else {
				PlayerInfo[playerid][pSkins][3] = -1;
				SendClientMessage(playerid, COLOR_AQUA, "You have removed skin slot 4");
			}

		}
		HideSKTD(playerid);  
        return 1;
    }
    else if(playertextid == SK11[playerid])
    {
        if(PlayerInfo[playerid][pSelected] == 1)
        {
                
			PlayerInfo[playerid][pSelected] = -1;
			CancelSelectTextDraw(playerid);
			SetScriptSkin(playerid, PlayerInfo[playerid][pSkins][4]);           
        }
		else {
			if(PlayerInfo[playerid][pSkins][4] == PlayerInfo[playerid][pSkin])
			{
				return SendClientMessage(playerid, COLOR_GREY, "You can't throw a skin that you are wearing.");
			}
			else {
				PlayerInfo[playerid][pSkins][4] = -1;
				SendClientMessage(playerid, COLOR_AQUA, "You have removed skin slot 5");
			}

		}
		HideSKTD(playerid);  
        return 1;
    }
    else if(playertextid == SK13[playerid])
    {
        if(PlayerInfo[playerid][pSelected] == 1)
        {
                
			PlayerInfo[playerid][pSelected] = -1;
			CancelSelectTextDraw(playerid);
			SetScriptSkin(playerid, PlayerInfo[playerid][pSkins][5]);           
        }
		else {
			if(PlayerInfo[playerid][pSkins][5] == PlayerInfo[playerid][pSkin])
			{
				return SendClientMessage(playerid, COLOR_GREY, "You can't throw a skin that you are wearing.");
			}
			else {
				PlayerInfo[playerid][pSkins][5] = -1;
				SendClientMessage(playerid, COLOR_AQUA, "You have removed skin slot 6");
			}

		}
		HideSKTD(playerid);  
        return 1;
    }
    else if(playertextid == SK15[playerid])
    {
        if(PlayerInfo[playerid][pSelected] == 1)
        {
                
			PlayerInfo[playerid][pSelected] = -1;
			CancelSelectTextDraw(playerid);
			SetScriptSkin(playerid, PlayerInfo[playerid][pSkins][6]);           
        }
		else {
			if(PlayerInfo[playerid][pSkins][6] == PlayerInfo[playerid][pSkin])
			{
				return SendClientMessage(playerid, COLOR_GREY, "You can't throw a skin that you are wearing.");
			}
			else {
				PlayerInfo[playerid][pSkins][6] = -1;
				SendClientMessage(playerid, COLOR_AQUA, "You have removed skin slot 7");
			}

		}
		HideSKTD(playerid);  
        return 1;
    }
    else if(playertextid == SK17[playerid])
    {
        if(PlayerInfo[playerid][pSelected] == 1)
        {
			PlayerInfo[playerid][pSelected] = -1;
			CancelSelectTextDraw(playerid);
			SetScriptSkin(playerid, PlayerInfo[playerid][pSkins][7]);           
        }
		else {
			if(PlayerInfo[playerid][pSkins][7] == PlayerInfo[playerid][pSkin])
			{
				return SendClientMessage(playerid, COLOR_GREY, "You can't throw a skin that you are wearing.");
			}
			else {

				PlayerInfo[playerid][pSkins][7] = -1;
				SendClientMessage(playerid, COLOR_AQUA, "You have removed skin slot 8");
			}
		}
		HideSKTD(playerid);  
        return 1;
    }
    else if(playertextid == SK2[playerid]) // X button
    {
        PlayerInfo[playerid][pSelected] = -1, CancelSelectTextDraw(playerid), PlayerTextDrawHide(playerid, SK0[playerid]), PlayerTextDrawHide(playerid, SK1[playerid]), PlayerTextDrawHide(playerid, SK2[playerid]),
        PlayerTextDrawHide(playerid, SK3[playerid]), PlayerTextDrawHide(playerid, SK5[playerid]),
        PlayerTextDrawHide(playerid, SK6[playerid]), PlayerTextDrawHide(playerid, SK7[playerid]), PlayerTextDrawHide(playerid, SK8[playerid]),
        PlayerTextDrawHide(playerid, SK9[playerid]), PlayerTextDrawHide(playerid, SK10[playerid]), PlayerTextDrawHide(playerid, SK11[playerid]),
        PlayerTextDrawHide(playerid, SK12[playerid]), PlayerTextDrawHide(playerid, SK13[playerid]), PlayerTextDrawHide(playerid, SK14[playerid]),
        PlayerTextDrawHide(playerid, SK15[playerid]), PlayerTextDrawHide(playerid, SK16[playerid]), PlayerTextDrawHide(playerid, SK17[playerid]), PlayerTextDrawHide(playerid, SK18[playerid]);
        return 1;
    }
    return 1;
}