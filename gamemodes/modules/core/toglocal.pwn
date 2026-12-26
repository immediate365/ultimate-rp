
#include <YSI_Coding\y_hooks>
new ToggleLocal[MAX_PLAYERS];

hook OnPlayerConnect(playerid)
{
    ToggleLocal[playerid] = 0;
    return 1;
}


CMD:toglocal(playerid, params[])
{
    new range;
    if(PlayerInfo[playerid][pAdmin] < 3)
    {
        return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
    }
    if(sscanf(params, "i", range) || !(-1 <= range <= 50))
    {
        return SendClientMessage(playerid, COLOR_GREY, "USAGE: /toglocal [range (1 - 50)] | Type 0 to disable.");
    }

    ToggleLocal[playerid] = range;
    SendClientMessageEx(playerid, COLOR_GREY, "You have disabled OOC chatting within %i meters of you.", range);
    return 1;
}