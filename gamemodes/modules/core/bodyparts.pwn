#include <YSI_Coding\y_hooks>

new ChoppingBody[MAX_PLAYERS];
new Float: choppingAmtLeft[MAX_PLAYERS];

hook OnPlayerConnect(playerid) 
{
    ChoppingBody[playerid] = INVALID_STREAMER_ID;
    choppingAmtLeft[playerid] = 100.0;
    return 1;
}
stock IsPlayerInRangeOfDynamicActor(playerid, actorid, Float: radii = 5.0)
{
    new Float: x, Float: y, Float: z;
    GetDynamicActorPos(actorid, x, y, z);

    return IsPlayerInRangeOfPoint(playerid, radii, x, y, z);
}

CMD:chopbody(playerid, params[])
{
    new targetid;
    if(ChoppingBody[playerid] != INVALID_STREAMER_ID)
    {
        ChoppingBody[playerid] = INVALID_STREAMER_ID;
        DestroyPlayerProgressBar(playerid, PlayerInfo[playerid][pProgressBar]);

        SendClientMessage(playerid, COLOR_GREY, "No longer chopping a body.");
        return 1;
    }
    if(sscanf(params, "u", targetid) || !(0 <= targetid < MAX_PLAYERS))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "USAGE: /chopbody [targetid]");
	}
    if(IsPlayerConnected(PlayerInfo[targetid][pAcceptedEMS])) 
    {
        return SendClientMessage(playerid, COLOR_GREY, "You may not chop this body as a medic responding.");
    }
    if(gettime() - PlayerInfo[targetid][pLastDeath] < 10) 
    {
        return SendClientMessage(playerid, COLOR_GREY, "You need to wait atleast 10 seconds before you can chop this body.");
    }
	if(!IsValidDynamicActor(playerCorpses[targetid][corpseActor]) || !IsPlayerInRangeOfDynamicActor(playerid, playerCorpses[targetid][corpseActor]))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not near that corpse.");
	}
    if(!IsValidPlayerProgressBar(playerid, PlayerInfo[playerid][pProgressBar]))
	{
  		PlayerInfo[playerid][pProgressBar] = PlayerBar:CreatePlayerProgressBar(playerid, 258.00, 137.00, 131.50, 8.20, COLOR_ORANGE, 100.0, BAR_DIRECTION_RIGHT);
  		SetPlayerProgressBarValue(playerid, PlayerInfo[playerid][pProgressBar], 100.0);
        ShowPlayerProgressBar(playerid, PlayerInfo[playerid][pProgressBar]);
        choppingAmtLeft[playerid] = 100.0;
        ChoppingBody[playerid] = playerCorpses[targetid][corpseActor];
        SetDynamicActorInvulnerable(playerCorpses[targetid][corpseActor], 0);
        SendClientMessageEx(playerid, COLOR_AQUA, "You are now chopping the corpse (%i).", playerCorpses[targetid][corpseActor]);
    }
    else
    {
        SendClientMessage(playerid, COLOR_GREY, "You already have an active progress bar.");
    }

    return 1;
}

public OnPlayerGiveDamageDynamicActor(playerid, actorid, Float: amount, weaponid, bodypart)
{
    if(ChoppingBody[playerid] == actorid)
    {
        if(weaponid == WEAPON_KATANA || weaponid == 4)
        {
            choppingAmtLeft[playerid] -= 20.0;
            SetPlayerProgressBarValue(playerid, PlayerInfo[playerid][pProgressBar], choppingAmtLeft[playerid] <= 0 ? 0.0 : choppingAmtLeft[playerid]);
            ShowPlayerProgressBar(playerid, PlayerInfo[playerid][pProgressBar]);
        }
        if(choppingAmtLeft[playerid] <= 0)
        {
            DestroyDynamicActor(ChoppingBody[playerid]);
            DestroyPlayerProgressBar(playerid, PlayerInfo[playerid][pProgressBar]);

            if(IsValidDynamic3DTextLabel(playerCorpses[ChoppingBody[playerid]][corpseText]))
            {
                DestroyDynamic3DTextLabel(playerCorpses[ChoppingBody[playerid]][corpseText]);
            }
            ChoppingBody[playerid] = INVALID_STREAMER_ID;
            SendClientMessage(playerid, COLOR_ORANGE, "You chopped up that corpse real nice.");
            // Give body parts.
            switch(Random(1, 3)) {
                case 2: {
                    if(PlayerInfo[playerid][pOrgans] >= 5)
                    {
                        return SendClientMessage(playerid, COLOR_GREY, "You have no equipment to carry another organ.");
                    }
                    SendClientMessage(playerid, COLOR_AQUA, "You received +1 human organ.");
                    PlayerInfo[playerid][pOrgans] ++;
                }
                default: {
                    if(PlayerInfo[playerid][pLimbs] >= 5)
                    {
                        return SendClientMessage(playerid, COLOR_GREY, "You have no equipment to carry another limb.");
                    }
                    SendClientMessage(playerid, COLOR_AQUA, "You received +1 human limb.");
                    PlayerInfo[playerid][pLimbs] ++;
                }
            }
            //#define tquery(%0,%1,%3) mysql_format(%0,%1,%3);mysql_tquery(%0,%1);
            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET organs = %i, limbs = %i  WHERE uid = %i", PlayerInfo[playerid][pOrgans], PlayerInfo[playerid][pLimbs], PlayerInfo[playerid][pID]);
            mysql_tquery(connectionID, queryBuffer);
        }
    }
    return 1;
}
CMD:debugchop(playerid, params[])
{
    SendClientMessageEx(playerid, COLOR_AQUA, "ACTORID: %i | AMOUNT: %.1f", ChoppingBody[playerid], choppingAmtLeft[playerid]);
    return 1;
}

CMD:bagbody(playerid, params[])
{
	if(GetFactionType(playerid) != FACTION_MEDIC)
    {
        return SendClientMessage(playerid, COLOR_GREY, "You are not a medic!");
    }
    new targetid;
    if(sscanf(params, "u", targetid))
    {
        return SendClientMessage(playerid, COLOR_WHITE, "USAGE: /bagbody [playerid]");
    }
    if(PlayerInfo[targetid][pAcceptedEMS] == playerid)
    {
        if(!IsValidDynamicActor(playerCorpses[targetid][corpseActor]) || !IsPlayerInRangeOfDynamicActor(playerid, playerCorpses[targetid][corpseActor]))
        {
            return SendClientMessage(playerid, COLOR_GREY, "You are not near that corpse.");
        }

        SendClientMessage(playerid, COLOR_AQUA, "You received a $200 payslip for bagging the body.");
        GivePlayerCash(playerid, 200);
  
        DestroyCorpse(targetid);
        if(Random(0, 2) == 1)
        {
            SendClientMessage(playerid, COLOR_AQUA, "You received an additional +$150 as the organs recovered were usable.");
            GivePlayerCash(playerid, 150);
        }
        PlayerInfo[targetid][pAcceptedEMS] = INVALID_PLAYER_ID;
    }
    else
    {
        return SendClientMessage(playerid, COLOR_GREY, "You can only bag patients you were responding to.");
    }
    
    return 1;
}