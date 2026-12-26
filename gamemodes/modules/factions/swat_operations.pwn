#define     MAX_SWAT_OPERATIONS     2
#define     MAX_OPERATION_NAME      42
#define     MAX_SWAT_OP_CASEFILES   2
#define     MAX_SWAT_OP_MEMBERS     10

enum swatOperations
{
    op_Exists,
    op_Name[MAX_OPERATION_NAME] 
    op_Id, 
    op_CreatedBy[MAX_PLAYER_NAME], 
    op_Members[MAX_SWAT_OP_MEMBERS],
    op_Schedule
}
new SwatOperations[MAX_SWAT_OPERATIONS][swatOperations];


enum opCaseFiles
{
    cf_Exists,
    cf_Status,
    cf_Criminals,
}
new CaseFiles[MAX_SWAT_OP_CASEFILES][opCaseFiles];

enum
{
    CASE_FILE_STATUS_NONE = 0,
    CASE_FILE_STATUS_ACTIVE,
    CASE_FILE_STATUS_SUSPENDED,
    CASE_FILE_STATUS_ARCHIVED,
    CASE_FILE_STATUS_DELETED
}


//------------------------------------------------
isValidOperationID(id) {
    return (id >= 0 && id < MAX_SWAT_OPERATIONS) && swatOperations[id][op_Exists];
}

isValidCasefile(id) {
    return (id >= 0 && id < MAX_SWAT_OP_CASEFILES) && CaseFiles[id][cf_Exists];
}

getNextAvailableOperation()
{
    for(new i = 0; i< MAX_SWAT_OPERATIONS; i++) {
        if(!SwatOperations[i][op_Exists]) return i;
    }
    return -1;
}

getNextAvailableCaseFile()
{
    for(new i = 0; i < MAX_SWAT_OP_CASEFILES; i++) { 
        if(!CaseFiles[i][cf_Exists]) return i;
    }
    return -1;
}

op_purgeCache(id) return SwatOperations[id] = SwatOperations[MAX_SWAT_OPERATIONS];
cf_purgeCache(id) return CaseFiles[id] = CaseFiles[MAX_SWAT_OP_CASEFILES];

//---------------------------
CreateOperation(playerid, name[]) {
    new id = getNextAvailableOperation();
    if(id != -1)
    {
        SwatOperations[id][op_Exists] = 1;
        SwatOperations[id][op_CreatedBy] = GetPlayerNameEx(playerid);
        SwatOperations[id][op_Members] = 1;
        SwatOperations[id][op_Name] = name;
    }
}
//-----------------------------
ShowCasefileDialog(playerid)
{
	new string[156], CasefileName[MAX_PLAYER_NAME];
	queryBuffer[0] = 0;

	if(!GetPVarType(playerid, "CasefileName")) format(CasefileName, sizeof(CasefileName), "Nobody");
	else GetPVarString(playerid, "CasefileName", CasefileName, sizeof(CasefileName));

	format(string, 156, "%s - Casefile", FactionInfo[PlayerInfo[playerid][pFaction]][fName]);
	format(queryBuffer, sizeof(queryBuffer), "Name: %s\n\
		Information\n\
		Submit", CasefileName);

	return Dialog_Show(playerid, DIALOG_CASEFILE, DIALOG_STYLE_LIST, string, queryBuffer, "Select", "Cancel");
}

ListCasefiles(playerid, fac)
{
	queryBuffer[0] = 0;
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM `casefiles` WHERE `active` = 1 AND `faction` = '%d'", fac);
	mysql_tquery(connectionID, queryBuffer, "OnCasefileList", "i", playerid);
	return 1;
}

forward OnApplyFile(playerid);
public OnApplyFile(playerid)
{
	if(IsPlayerConnected(playerid))
	{
		if(cache_get_row_count(connectionID))
			return ShowDialogToPlayer(playerid, DIALOG_POST_APPLICATION);
		else
		{
			return SendClientMessageEx(playerid, COLOR_WHITE, "That is not your name.");
		}
	}
	return 1;
}

forward OnCasefileName(playerid);
public OnCasefileName(playerid)
{
	if(IsPlayerConnected(playerid))
	{

		if(cache_get_row_count(connectionID))
			 return ShowCasefileDialog(playerid);
		else
		{
			DeletePVar(playerid, "CasefileName");
			return SendClientMessageEx(playerid, COLOR_WHITE, "This name does not exist.");
		}
	}
	else DeletePVar(playerid, "CasefileName");
	return 1;
}

forward OnCasefileList(playerid);
public OnCasefileList(playerid)
{
	if(IsPlayerConnected(playerid))
	{
		new rows;
        cache_get_row_count(rows);

		if(rows)
		{
			new PlayerNamee[MAX_PLAYER_NAME], suspect[MAX_PLAYER_NAME], issuer[MAX_PLAYER_NAME], information[256];
			for(new i; i < rows; i++)
			{
				cache_get_value_name(i, "suspect", suspect);
			 	cache_get_value_name(i, "issuer", issuer);
				cache_get_value_name(i, "information", information);

				foreach(new d: Player)
				{
					GetPlayerName(d, PlayerNamee, sizeof(PlayerNamee));
					if(strfind(PlayerNamee, suspect, true) != -1)
					{
						SendClientMessageEx(playerid, COLOR_GREEN, "%s (ID: %d) | Issuer: %s | Information: %s", GetPlayerNameEx(d), d, issuer, information);
					}
				}
			}
			for(new i; i < rows; i++)
			{
				cache_get_value_name(i, "suspect", suspect);
			 	cache_get_value_name(i, "issuer", issuer);
				cache_get_value_name(i, "information", information);
				SendClientMessageEx(playerid, COLOR_GREY, "%s | Issuer: %s | Information: %s",suspect, issuer, information);
			}
		}
		else return SendClientMessageEx(playerid, COLOR_WHITE, "Your group does not have any casefiles.");
	}
	return 1;
}


Dialog:DIALOG_CASEFILE(playerid, response, listitem, inputtext[])
{
    if(!response) return Dialog_Show(playerid, DIALOG_CASEFILE_QUIT, DIALOG_STYLE_MSGBOX, "Casefile - Cancel", "Are you sure you would like to exit out of the casefile creation?\n(Note: This will reset all of your work)", "Yes", "No");
    switch(listitem)
    {
        case 0: return Dialog_Show(playerid, DIALOG_CASEFILE_NAME, DIALOG_STYLE_INPUT, "Casefile - Name", "Please enter the name of the suspect. (( Firstname_Lastname ))", "Select", "Cancel");
        case 1: return Dialog_Show(playerid, DIALOG_CASEFILE_INFO, DIALOG_STYLE_INPUT, "Casefile - Information", "Please enter a description of the casefile. (( Maximum 256 characters. ))", "Select", "Cancel");
        case 2:
        {
            if(!GetPVarType(playerid, "CasefileName")) return Dialog_Show(playerid, DIALOG_CASEFILE_NAME, DIALOG_STYLE_INPUT, "Casefile - Name", "Please enter the name of the suspect. (( Firstname_Lastname ))", "Select", "Cancel");
            else if(!GetPVarType(playerid, "CasefileInfo")) return Dialog_Show(playerid, DIALOG_CASEFILE_INFO, DIALOG_STYLE_INPUT, "Casefile - Information", "Please enter a description for the casefile. (( Maximum 256 characters. ))", "Select", "Cancel");
            else
            {
                new CasefileName[MAX_PLAYER_NAME], CasefileInfo[256];
                queryBuffer[0] = 0;

                GetPVarString(playerid, "CasefileName", CasefileName, sizeof(CasefileName));
                GetPVarString(playerid, "CasefileInfo", CasefileInfo, sizeof(CasefileInfo));

                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO casefiles (suspect, issuer, information, faction, active) VALUES ('%s', '%s', '%s', %d, 1)", CasefileName, GetPlayerNameEx(playerid), CasefileInfo, PlayerInfo[playerid][pFaction]);
                mysql_tquery(connectionID, queryBuffer);
            }
        }
    }
    return 1;
}
Dialog:DIALOG_CASEFILE_NAME(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowCasefileDialog(playerid);
    else
    {
        if(strlen(inputtext) == 0)
        {
            SendClientMessage(playerid, -1, "You have reset the casefile name.");
            DeletePVar(playerid, "CasefileName");
        }
        queryBuffer[0] = 0;

        new escapeName[MAX_PLAYER_NAME];
        mysql_escape_string(inputtext, escapeName);
        SetPVarString(playerid, "CasefileName", escapeName);

        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT `username` FROM `users` WHERE `username` = '%e'", inputtext);
        mysql_tquery(connectionID, queryBuffer, "OnCasefileName", "i", playerid);
    }
    return 1;
}
Dialog:DIALOG_CASEFILE_INFO(playerid, response, listitem, inputtext[])
{
    if(!response) return ShowCasefileDialog(playerid);
    else
    {
        if(strlen(inputtext) == 0)
        {
            DeletePVar(playerid, "CasefileInfo");
            return SendClientMessage(playerid, -1, "You have reset the casefile information.");
        }
        else if(strlen(inputtext) < 257)
        {
            new escapeName[MAX_PLAYER_NAME];
            mysql_escape_string(inputtext, escapeName);
            SetPVarString(playerid, "CasefileInfo", escapeName);
            ShowCasefileDialog(playerid);
        }
    }
    return 1;
}
Dialog:DIALOG_CASEFILE_QUIT(playerid, response, listitem, inputtext[])
{
    if(!response) ShowCasefileDialog(playerid);
    else
    {
        DeletePVar(playerid, "CasefileName");
        DeletePVar(playerid, "CasefileInfo");
    }
    return 1;
}


CMD:casefile(playerid, params[])
{
	if(IsLawEnforcement(playerid))
	{
		ShowCasefileDialog(playerid);
	}
	return 1;
}

CMD:casefiles(playerid, params[])
{
	if(IsLawEnforcement(playerid))
	{
		ListCasefiles(playerid, PlayerInfo[playerid][pFaction]);
	}
	return 1;
}