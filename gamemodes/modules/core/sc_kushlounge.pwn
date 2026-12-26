#include <YSI_Coding\y_hooks>

new const Float:KushPos[] = {1944.1385, -1813.2733, 14.6181};

hook OnGameModeInit()
{
    CreateDynamic3DTextLabel("Kush Lounge\n/joint to smoke a joint\n{00FF00}$150.", COLOR_DARKGREEN, KushPos[0], KushPos[1], KushPos[2], 10.0);
    return 1;
}


CMD:joint(playerid, params[])
{
    if(!IsPlayerInRangeOfPoint(playerid, 5.0, KushPos[0], KushPos[1], KushPos[2]))
    {
        return SendClientMessage(playerid, COLOR_GREY, "You need to be at the Kush Lounge!");
    }
    if(PlayerInfo[playerid][pCash] < 150)
    {
        return SendClientMessage(playerid, COLOR_GREY, "You need at least $15 to purchase a joint.");
    }
    SendClientMessage(playerid, COLOR_DARKGREEN, "You purchased a joint from the kush lounge for $15!");
    
    /* USE */
    SetPlayerSpecialAction(playerid, SPECIAL_ACTION_SMOKE_CIGGY);
    GivePlayerCash(playerid, -15);
    SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "** %s lights up a premium kush joint.", GetPlayerRPName(playerid, 1));
    return 1;
}
