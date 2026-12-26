#include <YSI_Coding\Y_hooks>

new 
    Mechanic_Calls[MAX_PLAYERS] = INVALID_PLAYER_ID,
    Mechanic_Calls_Accepted[MAX_PLAYERS] = INVALID_PLAYER_ID;

enum
{
    CHECKPOINT_MCALL = CHECKPOINT_DELIVERYAPI + 1,
}

Dialog:DIALOG_MECHANIC_CALL(playerid, response, listitem, inputtext[])
{
    new service[24];

    if(response)
    {
        switch(listitem)
        {
            case 0: service = "Repair";
            case 1: service = "Refuel";
            case 2: service = "Tow";
        }
        foreach(new i : Player)
        {
            if(PlayerHasJob(i, JOB_MECHANIC))
            {
                SendClientMessageEx(i, COLOR_YELLOW,  "____________ RR DISPATCH PANEL _____________", PlayerInfo[playerid][pPhone]);
                SendClientMessageEx(i, COLOR_YELLOW, "REQUESTING: {FFFFFF}%s", service);
                SendClientMessageEx(i, COLOR_YELLOW, "DESTINATION: {FFFFFF}%s",  GetPlayerZoneName(playerid));
                SendClientMessageEx(i, COLOR_YELLOW, "PHONE NUMBER: {FFFFFF}%i", PlayerInfo[playerid][pPhone]);
                SendClientMessageEx(i, COLOR_YELLOW, "____________________________________________", PlayerInfo[playerid][pPhone]);
                SendClientMessageEx(i, COLOR_YELLOW, "To accept this service request; (type /acceptservice %d)", playerid);
         
            }
        }
        DeletePVar(playerid, "mechanicService");
        SetPVarInt(playerid, "RRCaller", 1);
        Mechanic_Calls[playerid] = playerid;
        SendClientMessage(playerid, COLOR_WHITE, "A mechanic worker will be dispatched to your current location within a few minutes");
	}
	else
	{
	    DeletePVar(playerid, "mechanicService");
	}
    return 1;
}


CMD:amc(playerid, params[]) return callcmd::acceptservice(playerid, params);
CMD:acceptservice(playerid, params[])
{
    if(!PlayerHasJob(playerid, JOB_MECHANIC)) return SendClientMessageEx(playerid, COLOR_GREY, "You are not a mechanic!");
    new target, Float:X, Float:Y, Float:Z;

    if(sscanf(params, "i", target)) return SendClientMessageEx(playerid, COLOR_SYNTAX, "/amc [playerid]");
    if(!IsPlayerConnected(target)) return SendClientMessageEx(playerid, COLOR_GREY, "Invalid player specified.");
    if(target == playerid) return SendClientMessageEx(playerid, COLOR_GREY, "You can't accept your own service call.");
    if(!GetPVarType(target, "RRCaller")) return SendClientMessageEx(playerid, COLOR_GREY, "That person has not called for a service.");

    foreach(new i : Player)
    {
        if(PlayerHasJob(i, JOB_MECHANIC))
        {
            SendClientMessageEx(i, COLOR_YELLOW, "** Mechanic %s has accepted the service call from %s(%d)" , GetPlayerRPName(playerid, 1), GetPlayerRPName(target, 1), target);
        }
    }
    SendClientMessageEx(target, COLOR_WHITE, "* Mechanic %s has accepted your service call; please wait at your current position.", GetPlayerRPName(playerid, 1));
    GameTextForPlayer(playerid, "~w~RR Caller~n~~r~Go to the red marker.", 5000, 1);
    PlayerInfo[playerid][pCP] = CHECKPOINT_MCALL;
    Mechanic_Calls_Accepted[playerid] = target;
    GetPlayerPos(target, X, Y, Z);
    SetPlayerCheckpoint(playerid, X, Y, Z, 5);
    DeletePVar(target, "RRCaller");
	return 1;
}


hook OnPlayerEnterCheckpoint(playerid)
{
    switch(PlayerInfo[playerid][pCP])
    {
        case CHECKPOINT_MCALL:
		{
			Mechanic_Calls_Accepted[playerid] = INVALID_PLAYER_ID;
			PlayerPlaySound(playerid, 1058, 0.0, 0.0, 0.0);
			DisablePlayerCheckpoint(playerid);
			PlayerInfo[playerid][pCP] = CHECKPOINT_NONE;
			SendClientMessage(playerid, COLOR_YELLOW, "You have arrived to your destination, please assist as much as possible!");
		}
    }
    return 1;
}