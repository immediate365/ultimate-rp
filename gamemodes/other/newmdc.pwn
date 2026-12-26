#include <YSI\y_dialog>
#include <YSI\y_inline>


MDC_Lookup_List(pid, dialogid, response, listitem, inputtext[])
{
    #pragma unused MDC_Lookup_List, pid, dialogid, response, listitem, inputtext
	return
}
MDC_Lookup(pid, dialogid, response, listitem, inputtext[])
{
    #pragma unused MDC_Lookup, pid, dialogid, response, listitem, inputtext
	// Search Player
	if(response && !isnull(inputtext))
	{
		foreach(new i : Player)
		{
			if(!strcmp(GetPlayerRPName(playerid), inputtext))
			{
				return Dialog_ShowCallback(playerid, MDC_Lookup_List, DIALOG_STYLE_LIST, "LSPD CAD - Lookup", "Check for warrants\nCheck Record\nAttempt to Locate\nLookup Properties\nLookup Vehicles", "Enter", "Back");
			}
		}
	}
	return callcmd::mdc(playerid, params);
}
MDC_Main(pid, dialogid, response, listitem, inputtext[])
{
    #pragma unused MDC_Main, pid, dialogid, response, listitem, inputtext
	if(response)
	{
		switch(listitem)
		{
			case 0:
			{
				// New Dialog with wanted players
			}
			case 1:
			{
				mysql_format(connectionID, queryBuffer, sizeof queryBuffer, "SELECT * FROM warrants");
				mysql_tquery(connectionID, queryBuffer);
			}
			case 2:
			{
				mysql_format(connectionID, queryBuffer, sizeof queryBuffer, "SELECT * FROM bolos");
				mysql_tquery(connectionID, queryBuffer);
			}
			case 2:
			{
				callcmd::911(playerid, "");
			}
			case 3:
			{

			}
		}
	}
	return 1;
}


CMD:mdc(playerid, params[])
{
	return Dialog_ShowCallback(playerid, MDC_Main, DIALOG_STYLE_LIST, "LSPD CAD - CrimeStar MDC", "List wanted\nList warrants\nList BOLOs\nList 911s\nLookup Individual\nRun Plate (id)", "Enter", "Close");
}

