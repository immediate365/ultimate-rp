

static 
    sDropMission[MAX_PLAYERS] = -1,
    sDropType[MAX_PLAYERS],
    sDropEntity[MAX_PLAYERS] = INVALID_STREAMER_ID;

enum {
    GDROP_CRATE,
    GDROP_PERSON,
    GDROP_AIR,
};

enum ICrateDropPts {
    Float: dpPosX,
    Float: dpPosY,
    Float: dpPosZ,
    Float: dpAngle,
    dpType
};


static const dropPoints[][ICrateDropPts] = {

    { 373.9166,-2078.3181,0.0,184.4643, GDROP_CRATE}, // ocean_1
    { 277.8464,-2371.9478,0.0,75.2144, GDROP_CRATE}, // ocean_2
    { 73.7120,-2626.2212,0.0,161.0684, GDROP_CRATE}, // ocean_3
    { -40.6188,-2874.1443,0.0,127.9593, GDROP_CRATE}, // ocean_5
    { -182.2878,-2927.8254,0.0,87.4345, GDROP_CRATE}, // ocean_7
    { -401.4791,-2866.0754,0.0,77.5122, GDROP_CRATE}, // ocean_8
    { -1155.2009,-2666.7905,0.0,26.2296, GDROP_CRATE}, // ocean_9
    { -1233.7821,-2469.5459,0.0,353.6427, GDROP_CRATE}, // ocean_10
    { -1643.5707,-1687.4033,0.0,90.2548, GDROP_CRATE}, // ocean_11
    { -2161.5825,-1096.7620,0.0,32.7055, GDROP_CRATE}, // ocean_12
    { -2867.0593,-1031.0160,0.0,111.8750, GDROP_CRATE}, // ocean_13
    { -2428.3140,1579.6149,0.0,275.3072, GDROP_CRATE}, // ocean_14
    { -1202.4587,1108.1061,0.0,184.4401, GDROP_CRATE}, // ocean_15
    { -1199.7667,818.9075,0.0,178.4867, GDROP_CRATE}, // ocean_16
    { -672.3636,457.7825,0.0,263.7146, GDROP_CRATE}, // ocean_17
    { -174.1061,369.7242,0.0,253.6877, GDROP_CRATE}, // ocean_18
    { 524.2609,448.0527,0.0,306.7466, GDROP_CRATE}, // ocean_19
    { 1711.4637,511.7666,0.0,255.9859, GDROP_CRATE}, // ocean_20


    { 2468.1960,675.8347,10.8190,266.4536, GDROP_PERSON}, // man_1
    { 2218.7236,1048.7993,10.8203,108.4915, GDROP_PERSON}, // man_2
    { 1715.6797,1314.4116,10.8203,89.7320, GDROP_PERSON}, // man_3
    { 1616.5929,1913.9718,10.8203,354.2458, GDROP_PERSON}, // man_4
    { 1124.2983,2331.3577,16.7188,187.7830, GDROP_PERSON}, // man_5
    { 923.5318,2059.1824,10.8203,105.5844, GDROP_PERSON}, // man_6
    { 1459.5979,740.8816,11.0234,118.0778, GDROP_PERSON}, // man_7
    { 1544.8544,676.2785,11.3281,82.8156, GDROP_PERSON}, // man_8
    { 1928.4371,169.1655,37.2813,335.4052, GDROP_PERSON}, // man_9
    { -388.4309,-1149.7184,69.4244,356.3588, GDROP_PERSON} // man_10
};

enum IGDropTypes {
    gName[64],
    gRPCost,
    Materials: gMaterials,
    GunParts: gGunParts,
    Weed: gWeed,
    Cocaine: gCocaine,
    Meth: gMeth,
    Crack: gCrack,
    Painkillers: gPainkillers
};

static const sDropTypes[][IGDropTypes] = {
    { "25,000 materials", 10, Materials: 25000, GunParts: 0, Weed: 0, Cocaine: 0,  Meth: 0, Crack: 0, Painkillers: 0 },
    { "20 gun parts", 10, Materials: 0,  GunParts: 20, Weed: 0, Cocaine: 0,  Meth: 0, Crack: 0, Painkillers: 0 },
    { "45x weed", 10, Materials: 0, GunParts: 0, Weed: 45, Cocaine: 0,  Meth: 0, Crack: 0, Painkillers: 0 },
    { "45x cocaine", 10, Materials: 0, GunParts: 0, Weed: 0, Cocaine: 45,  Meth: 0, Crack: 0, Painkillers: 0 },
    { "45x meth", 10, Materials: 0, GunParts: 0, Weed: 0, Cocaine: 0,  Meth: 45, Crack: 0, Painkillers: 0 },
    { "15x crack", 10, Materials: 0, GunParts: 0, Weed: 0, Cocaine: 0,  Meth: 0, Crack: 15, Painkillers: 0 },
    { "25 painkillers", 10, Materials: 0, GunParts: 0, Weed: 0, Cocaine: 0,  Meth: 0, Crack: 0, Painkillers: 25 }
};

hook OnPlayerDisconnect(playerid, reason) {
    if(sDropMission[playerid] != -1) 
    {
        ResetDropEntity(playerid);
    }
    return 1;
}

static ResetDropEntity(playerid) {
    if(dropPoints[sDropMission[playerid]][dpType] == GDROP_CRATE) {
        DestroyDynamicObject(sDropEntity[playerid]);
    }
    if(dropPoints[sDropMission[playerid]][dpType] == GDROP_PERSON) {
        DestroyDynamicActor(sDropEntity[playerid]);
    }

    return 1;
}

hook OnPlayerConnect(playerid) {
    sDropMission[playerid] = -1;
    sDropType[playerid] = -1;
    sDropEntity[playerid] = INVALID_STREAMER_ID;
    return 1;
}

stock GiveGangRep(gangid, amount)
{
	if(GangInfo[gangid][gSetup])
	{
	    if(amount > 0 && GangInfo[gangid][gRepPoints] > 120)
			return 0;

        GangInfo[gangid][gRepPoints] = GangInfo[gangid][gRepPoints] + amount;

        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE gangs SET gang_rep = %i WHERE id = %i", GangInfo[gangid][gRepPoints], gangid);
        mysql_tquery(connectionID, queryBuffer);
		return 1;
	}
	return 0;
}

CMD:gorder(playerid, const params[]) {
    if(PlayerInfo[playerid][pGang] == -1)
    {
        return SendClientMessage(playerid, COLOR_GREY, "You need to be apart of a group to use this function.");
    }
    if(PlayerInfo[playerid][pGangRank] < 5)
    {
        return SendClientMessage(playerid, COLOR_GREY, "You need to be at least rank 5+ to use this command.");
    }
    if(sDropMission[playerid] != -1) {
        ResetDropEntity(playerid);
        DisablePlayerCheckpoint(playerid);
        sDropMission[playerid] = -1;
        sDropType[playerid] = -1;
        SendClientMessage(playerid, COLOR_GREY, "Your last mission was cancelled.");
    }
    new string[1024] = "Name\tRP Cost";

    for(new i = 0; i < sizeof(sDropTypes); i ++) {
        format(string, sizeof string, "%s\n%s\t%i RP", string, sDropTypes[i][gName], sDropTypes[i][gRPCost]);
    }

    Dialog_Show(playerid, GangOrderMenu, DIALOG_STYLE_TABLIST_HEADERS, "Select order type", string, "Select", "Cancel");
    return 1;
}

static GenerateDrop(playerid, gangid, droptype) {
    if(GangInfo[gangid][gRepPoints] < sDropTypes[droptype][gRPCost]) {
        return SendClientMessage(playerid, COLOR_GREY, "Your gang does not have enough turf RP to start this job.");
    } 

    GiveGangRep(gangid, -sDropTypes[droptype][gRPCost]);

    new ra = sDropMission[playerid] = random(sizeof dropPoints);

    if(dropPoints[ra][dpType] == GDROP_PERSON) {
        // Create actor. random skinid
        sDropEntity[playerid] = CreateDynamicActor(random(300), dropPoints[ra][dpPosX], dropPoints[ra][dpPosY], dropPoints[ra][dpPosZ], dropPoints[ra][dpAngle], .worldid = 0);
        SendClientMessage(playerid, COLOR_AQUA, "A checkpoint has been set to the location of your items.");

    } else if (dropPoints[ra][dpType] == GDROP_CRATE) {
        // Create crate. 3577
        sDropEntity[playerid] = CreateDynamicObject(3577, dropPoints[ra][dpPosX], dropPoints[ra][dpPosY], dropPoints[ra][dpPosZ], 0.0, 0.0, dropPoints[ra][dpAngle]);
        SendClientMessage(playerid, COLOR_AQUA, "A checkpoint has been set to the location of your items. You may need a boat.");
    }


    sDropType[playerid] = droptype;
    PlayerInfo[playerid][pCP] = CHECKPOINT_MISC;
    SetPlayerCheckpoint(playerid, dropPoints[ra][dpPosX], dropPoints[ra][dpPosY], dropPoints[ra][dpPosZ], 5.0);

    SendGangMessage(PlayerInfo[playerid][pGang], COLOR_YELLOW, "%s has started a %s gang order.", GetPlayerRPName(playerid), sDropTypes[droptype][gName]);

    return 1;
}

static AwardDrop(playerid, droptype) 
{
    if(sDropTypes[droptype][gMaterials] > Materials: 0) {
        PlayerInfo[playerid][pMaterials] += _:sDropTypes[droptype][gMaterials];

        SendClientMessageEx(playerid, COLOR_YELLOW, "You received %i materials.", _:sDropTypes[droptype][gMaterials]);
        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET materials = %i WHERE uid = %i", PlayerInfo[playerid][pMaterials], PlayerInfo[playerid][pID]);
        mysql_tquery(connectionID, queryBuffer);
    }
    if(sDropTypes[droptype][gGunParts] > GunParts: 0) {
        PlayerInfo[playerid][pBarrel] += _:sDropTypes[droptype][gGunParts];
        PlayerInfo[playerid][pChamber] += _:sDropTypes[droptype][gGunParts];
        PlayerInfo[playerid][pMagazine] += _:sDropTypes[droptype][gGunParts];
        PlayerInfo[playerid][pSight] += _:sDropTypes[droptype][gGunParts];

        SendClientMessageEx(playerid, COLOR_YELLOW, "You received %i each of barrels, chambers, magazines and sights.", _:sDropTypes[droptype][gGunParts]);
        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET barrels = %i, chambers = %i, magazines = %i, sights = %i WHERE uid = %i",
            PlayerInfo[playerid][pBarrel], PlayerInfo[playerid][pChamber], PlayerInfo[playerid][pMagazine], PlayerInfo[playerid][pSight],
            PlayerInfo[playerid][pID]
        );
        mysql_tquery(connectionID, queryBuffer);
    }
    if(sDropTypes[droptype][gWeed] > Weed: 0) {
        PlayerInfo[playerid][pWeed] += _:sDropTypes[droptype][gWeed];

        SendClientMessageEx(playerid, COLOR_YELLOW, "You received %i weed.", _:sDropTypes[droptype][gWeed]);
        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET weed = %i WHERE uid = %i", PlayerInfo[playerid][pWeed], PlayerInfo[playerid][pID]);
        mysql_tquery(connectionID, queryBuffer);
    }
    if(sDropTypes[droptype][gCocaine] > Cocaine: 0) {
        PlayerInfo[playerid][pCocaine] += _:sDropTypes[droptype][gCocaine];

        SendClientMessageEx(playerid, COLOR_YELLOW, "You received %i cocaine.", _:sDropTypes[droptype][gCocaine]);
        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET cocaine = %i WHERE uid = %i", PlayerInfo[playerid][pCocaine], PlayerInfo[playerid][pID]);
        mysql_tquery(connectionID, queryBuffer);
    }
    if(sDropTypes[droptype][gMeth] > Meth: 0) {
        PlayerInfo[playerid][pMeth] += _:sDropTypes[droptype][gMeth];

        SendClientMessageEx(playerid, COLOR_YELLOW, "You received %i meth.", _:sDropTypes[droptype][gMeth]);
        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET meth = %i WHERE uid = %i", PlayerInfo[playerid][pMeth], PlayerInfo[playerid][pID]);
        mysql_tquery(connectionID, queryBuffer);
    }
    if(sDropTypes[droptype][gCrack] > Crack: 0) {
        PlayerInfo[playerid][pCrack] += _:sDropTypes[droptype][gCrack];

        SendClientMessageEx(playerid, COLOR_YELLOW, "You received %i crack.", _:sDropTypes[droptype][gCrack]);
        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET crack = %i WHERE uid = %i", PlayerInfo[playerid][pCrack], PlayerInfo[playerid][pID]);
        mysql_tquery(connectionID, queryBuffer);
    }
    if(sDropTypes[droptype][gPainkillers] > Painkillers: 0) {
        PlayerInfo[playerid][pPainkillers] += _:sDropTypes[droptype][gPainkillers];

        SendClientMessageEx(playerid, COLOR_YELLOW, "You received %i painkillers.",  _:sDropTypes[droptype][gPainkillers]);
        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET materials = %i WHERE uid = %i", PlayerInfo[playerid][pPainkillers], PlayerInfo[playerid][pID]);
        mysql_tquery(connectionID, queryBuffer);
    }
    return 1;
}

Dialog:GangOrderMenu(playerid, response, listitem, inputtext[]) {
    if(response) 
    {
        if(PlayerInfo[playerid][pGang] == -1)
        {
            return SendClientMessage(playerid, COLOR_GREY, "You need to be a part of gang to access this feature.");
        }
        if(PlayerInfo[playerid][pGangRank] < 5)
        {
            return SendClientMessage(playerid, COLOR_GREY, "You need to be at least rank 5+ to use this command.");
        }
        GenerateDrop(playerid, PlayerInfo[playerid][pGang], listitem);
    }
    return 1;
}

hook OnPlayerEnterCheckpoint(playerid) {

    if(PlayerInfo[playerid][pCP] == CHECKPOINT_MISC) 
    {
        if(sDropMission[playerid] >= 0) {
            AwardDrop(playerid, sDropType[playerid]);
            ResetDropEntity(playerid);
            sDropMission[playerid] = -1;
            sDropType[playerid] = -1;
            SendClientMessage(playerid, COLOR_GREY, "You have completed the gang order. Items should be in your inventory.");
        }
    }
    return 1;
}
