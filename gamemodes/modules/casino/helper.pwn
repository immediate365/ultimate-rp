#include <YSI\y_hooks>
new
	p_HideHelpDialogTimer[MAX_PLAYERS] = {-1, ...},
    PlayerText:p_HelpBoxTD[MAX_PLAYERS][2] = {PlayerText: INVALID_TEXT_DRAW, ...};

stock ShowPlayerHelpDialog(playerid, timeout, header[], const format[], va_args<>)
{
    static
		out[255]
	;

	if (!IsPlayerConnected(playerid))
		return 0;

    va_format(out, sizeof(out), format, va_start<3>);

    PlayerTextDrawSetString(playerid, p_HelpBoxTD[playerid][1], out);
	PlayerTextDrawSetString(playerid, p_HelpBoxTD[playerid][0], header);
    PlayerTextDrawShow(playerid, p_HelpBoxTD[playerid][0]);
    PlayerTextDrawShow(playerid, p_HelpBoxTD[playerid][1]);

    KillTimer(p_HideHelpDialogTimer[playerid]);
    p_HideHelpDialogTimer[playerid] = -1;

   	if (timeout != 0) {
   		p_HideHelpDialogTimer[playerid] = SetTimerEx("HidePlayerHelpDialog", timeout, false, "d", playerid);
   	}
	return 1;
}

forward HidePlayerHelpDialog(playerid);
public HidePlayerHelpDialog(playerid)
{
	p_HideHelpDialogTimer[playerid] = -1;
	PlayerTextDrawHide(playerid, p_HelpBoxTD[playerid][0]);
	PlayerTextDrawHide(playerid, p_HelpBoxTD[playerid][1]);
}


hook OnPlayerConnect(playerid)
{
	p_HelpBoxTD[playerid][0] = CreatePlayerTextDraw(playerid, 577.203491, 152.083297, "Casino_Helper");
	PlayerTextDrawLetterSize(playerid, p_HelpBoxTD[playerid][0], 0.230863, 1.232500);
	PlayerTextDrawTextSize(playerid, p_HelpBoxTD[playerid][0], 0.000000, 112.000000);
	PlayerTextDrawAlignment(playerid, p_HelpBoxTD[playerid][0], 2);
	PlayerTextDrawColor(playerid, p_HelpBoxTD[playerid][0], -1);
	PlayerTextDrawUseBox(playerid, p_HelpBoxTD[playerid][0], 1);
	PlayerTextDrawBoxColor(playerid, p_HelpBoxTD[playerid][0], -2139062017);
	PlayerTextDrawSetShadow(playerid, p_HelpBoxTD[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, p_HelpBoxTD[playerid][0], 1);
	PlayerTextDrawBackgroundColor(playerid, p_HelpBoxTD[playerid][0], 255);
	PlayerTextDrawFont(playerid, p_HelpBoxTD[playerid][0], 2);
	PlayerTextDrawSetProportional(playerid, p_HelpBoxTD[playerid][0], 1);

	p_HelpBoxTD[playerid][1] = CreatePlayerTextDraw(playerid, 577.203491, 167.784255, "... Loading Help ...");
	PlayerTextDrawLetterSize(playerid, p_HelpBoxTD[playerid][1], 0.230863, 1.232500);
	PlayerTextDrawTextSize(playerid, p_HelpBoxTD[playerid][1], 0.000000, 112.000000);
	PlayerTextDrawAlignment(playerid, p_HelpBoxTD[playerid][1], 2);
	PlayerTextDrawColor(playerid, p_HelpBoxTD[playerid][1], -1);
	PlayerTextDrawUseBox(playerid, p_HelpBoxTD[playerid][1], 1);
	PlayerTextDrawBoxColor(playerid, p_HelpBoxTD[playerid][1], 255);
	PlayerTextDrawSetShadow(playerid, p_HelpBoxTD[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, p_HelpBoxTD[playerid][1], 1);
	PlayerTextDrawBackgroundColor(playerid, p_HelpBoxTD[playerid][1], 255);
	PlayerTextDrawFont(playerid, p_HelpBoxTD[playerid][1], 2);
	PlayerTextDrawSetProportional(playerid, p_HelpBoxTD[playerid][1], 1);

    return 1;
}
