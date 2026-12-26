#include <YSI_Coding\y_hooks>
#define MAX_DRUG_LABS 10
/*
	pEphedrine,
	pMuriaticAcid,
	pBakingSoda,
*/

static
    inDrugLab[MAX_PLAYERS] = -1,
    druglabChosenDSlot[MAX_PLAYERS],
	druglabChosenASlot[MAX_PLAYERS];

static stock 
	drugLabString[2048];

enum drugLabs {
	dlSqlID,
	Float:dlEntPos[3],
	Float:dlExitPos[3],
	dlPrice,
	dlOrgOwnerSqlID,
	dlOrgOwner,
	dlInt,
	dlVW,
	dlType,
	dlSafeDrug[4],
	dlSeeds,
	dlPickup,
	Text3D:dlLabel,
	dlStoragePickup,
	Text3D:dlStorageText,
	Float:dlStoragePos[3],
	dlActor[10],
	dlActorsUpgLevel[10]
};

new DrugLabs[MAX_DRUG_LABS][drugLabs];

enum
{
    DRUG_LAB_TYPE_WEED,
    DRUG_LAB_TYPE_COKE,
    DRUG_LAB_TYPE_ECSTASY,
    DRUG_LAB_TYPE_METH
}

enum labInt
{
	lab_Type,
	Float:lab_posX,
	Float:lab_posY,
	Float:lab_posZ,
}

new const druglabInteriors[][labInt] =
{
    {DRUG_LAB_TYPE_WEED,    -1719.1786, -1377.3666, 5874.8721}, //finished
	{DRUG_LAB_TYPE_COKE,	2566.5615, -1273.2924, 1143.7203}, //finished
	{DRUG_LAB_TYPE_ECSTASY,	2040.5305, 1011.3551, 1513.2777}, //finished
	{DRUG_LAB_TYPE_METH,	2040.5305, 1011.3551, 1513.2777} //finished
};

enum druglabActors
{
	actorID,
	actorType,
	Float:actorposX,
	Float:actorposY,
	Float:actorposZ,
	Float:actorposA
};

//actor positions based on drug lab type
new const 
	actorPositions[][druglabActors] =
	{
		{0, DRUG_LAB_TYPE_WEED, -1727.4417,-1365.6736,5874.1333,85.3927},
		{1, DRUG_LAB_TYPE_WEED, -1727.5701,-1367.1235,5874.1333,89.4923},
		{2, DRUG_LAB_TYPE_WEED, -1734.6421,-1368.4401,5874.1333,268.0343},
		{3, DRUG_LAB_TYPE_WEED, -1729.9468,-1373.3224,5874.1475,265.2249},
		{4, DRUG_LAB_TYPE_WEED, -1738.1545,-1380.6995,5874.1475,0.3773},
		{5, DRUG_LAB_TYPE_WEED, -1728.3433,-1380.0339,5874.1475,356.5936},
		{6, DRUG_LAB_TYPE_WEED, -1747.3761,-1372.9879,5874.1333,354.2842},
		{7, DRUG_LAB_TYPE_WEED, -1746.3678,-1377.1078,5874.1333,89.9302},
		{8, DRUG_LAB_TYPE_WEED, -1749.7698,-1378.3380,5874.1333,89.4367},
		{9, DRUG_LAB_TYPE_WEED, -1737.0433,-1359.9869,5874.1372,88.6849},

		{0, DRUG_LAB_TYPE_COKE, 2562.9226,-1287.2555,1143.7539,3.4666},
		{1, DRUG_LAB_TYPE_COKE, 2554.9014,-1287.2554,1143.7559,358.8606},
		{2, DRUG_LAB_TYPE_COKE, 2557.4915,-1294.3448,1143.7559,87.5911},
		{3, DRUG_LAB_TYPE_COKE, 2548.4299,-1297.6116,1143.7242,92.3616},
		{4, DRUG_LAB_TYPE_COKE, 2563.0588,-1295.2593,1143.7539,357.8669},
		{5, DRUG_LAB_TYPE_COKE, 2559.6121,-1306.9845,1143.7242,179.1475},
		{6, DRUG_LAB_TYPE_COKE, 2557.6313,-1306.9841,1143.7242,178.6540},
		{7, DRUG_LAB_TYPE_COKE, 2559.7493,-1311.8956,1143.7242,1.1569},
		{8, DRUG_LAB_TYPE_COKE, 2557.6492,-1311.9011,1143.7242,0.8279},
		{9, DRUG_LAB_TYPE_COKE, 2563.5725,-1311.2069,1143.7242,271.1747},

		{0, DRUG_LAB_TYPE_ECSTASY, 2033.9457,1001.6125,1510.2416,180.0408},
		{1, DRUG_LAB_TYPE_ECSTASY, 2023.7493,1001.6072,1510.2416,175.7638},
		{2, DRUG_LAB_TYPE_ECSTASY, 2019.5623,1001.6091,1510.2416,177.7378},
		{3, DRUG_LAB_TYPE_ECSTASY, 2017.3086,1003.7416,1510.2416,89.8940},
		{4, DRUG_LAB_TYPE_ECSTASY, 2017.2693,1008.4792,1510.2416,90.3875},
		{5, DRUG_LAB_TYPE_ECSTASY, 2017.2678,1011.1443,1510.2416,87.3677},
		{6, DRUG_LAB_TYPE_ECSTASY, 2023.0670,1008.1271,1510.2416,177.6791},
		{7, DRUG_LAB_TYPE_ECSTASY, 2026.4314,1007.8431,1510.2416,176.6922},
		{8, DRUG_LAB_TYPE_ECSTASY, 2038.0245,1010.6395,1510.2416,334.9426},
		{9, DRUG_LAB_TYPE_ECSTASY, 2029.1683,1005.8077,1510.2416,21.5672},

		{0, DRUG_LAB_TYPE_METH, 2033.9457,1001.6125,1510.2416,180.0408},
		{1, DRUG_LAB_TYPE_METH, 2023.7493,1001.6072,1510.2416,175.7638},
		{2, DRUG_LAB_TYPE_METH, 2019.5623,1001.6091,1510.2416,177.7378},
		{3, DRUG_LAB_TYPE_METH, 2017.3086,1003.7416,1510.2416,89.8940},
		{4, DRUG_LAB_TYPE_METH, 2017.2693,1008.4792,1510.2416,90.3875},
		{5, DRUG_LAB_TYPE_METH, 2017.2678,1011.1443,1510.2416,87.3677},
		{6, DRUG_LAB_TYPE_METH, 2023.0670,1008.1271,1510.2416,177.6791},
		{7, DRUG_LAB_TYPE_METH, 2026.4314,1007.8431,1510.2416,176.6922},
		{8, DRUG_LAB_TYPE_METH, 2038.0245,1010.6395,1510.2416,334.9426},
		{9, DRUG_LAB_TYPE_METH, 2029.1683,1005.8077,1510.2416,21.5672}
	}
;

stock getdruglabskin(number) {

	new skinID = 145;
	switch(number) {
		case 1: 
			skinID = 145;
		case 2: 
			skinID = 146;
		case 3: 
			skinID = 144;
		case 4: 
			skinID = 143;
	}
	return skinID;
}

stock getDrugLabType(dl) {
	switch(DrugLabs[dl][dlType]) {
		case DRUG_LAB_TYPE_WEED: 
			return "Weed";
		case DRUG_LAB_TYPE_COKE: 
			return "Cocaine";
		case DRUG_LAB_TYPE_ECSTASY: 
			return "Ecstasy";
		case DRUG_LAB_TYPE_METH:
			return "Meth";
	}
	return "None";
}

CreateDrugLabActor(dl, which) {
	new actor = INVALID_STREAMER_ID;

	for(new i = 0; i < sizeof(actorPositions); i++) {
		switch(DrugLabs[dl][dlType]) {
			case DRUG_LAB_TYPE_WEED:
			{
				if(actorPositions[i][actorType] == DRUG_LAB_TYPE_WEED)
				{
					if(actorPositions[i][actorID] == which) {
						actor = CreateDynamicActor(getdruglabskin(DrugLabs[dl][dlActorsUpgLevel][0]), actorPositions[i][actorposX], actorPositions[i][actorposY], actorPositions[i][actorposZ], actorPositions[i][actorposA], .worldid = DrugLabs[dl][dlVW]);
						break;
					}
				}
			}
			case DRUG_LAB_TYPE_COKE:
			{
				if(actorPositions[i][actorType] == DRUG_LAB_TYPE_COKE)
				{
					if(actorPositions[i][actorID] == which) {
						actor = CreateDynamicActor(getdruglabskin(DrugLabs[dl][dlActorsUpgLevel][0]), actorPositions[i][actorposX], actorPositions[i][actorposY], actorPositions[i][actorposZ], actorPositions[i][actorposA], .worldid = DrugLabs[dl][dlVW]);
						break;
					}
				}
			}
			case DRUG_LAB_TYPE_ECSTASY:
			{
				if(actorPositions[i][actorType] == DRUG_LAB_TYPE_ECSTASY)
				{
					if(actorPositions[i][actorID] == which) {
						actor = CreateDynamicActor(getdruglabskin(DrugLabs[dl][dlActorsUpgLevel][0]), actorPositions[i][actorposX], actorPositions[i][actorposY], actorPositions[i][actorposZ], actorPositions[i][actorposA], .worldid = DrugLabs[dl][dlVW]);
						break;
					}
				}
			}
			case DRUG_LAB_TYPE_METH:
			{
				if(actorPositions[i][actorType] == DRUG_LAB_TYPE_METH)
				{
					if(actorPositions[i][actorID] == which) {
						actor = CreateDynamicActor(getdruglabskin(DrugLabs[dl][dlActorsUpgLevel][0]), actorPositions[i][actorposX], actorPositions[i][actorposY], actorPositions[i][actorposZ], actorPositions[i][actorposA], .worldid = DrugLabs[dl][dlVW]);
						break;
					}
				}
			}
		}
	}
	return actor;
}

DrugLabs_ActorRefresh(dl, actorid = -1) {

	if(dl != -1) {

	    if(DrugLabs[dl][dlSqlID] > 0) {
	    	if(actorid != -1) {
	    		if(IsValidDynamicActor(DrugLabs[dl][dlActor][actorid]))	
	    			DestroyDynamicActor(DrugLabs[dl][dlActor][actorid]);

	    		DrugLabs[dl][dlActor][actorid] = INVALID_STREAMER_ID;
	    	}
	    	if(DrugLabs[dl][dlActorsUpgLevel][0] > 0) {

	    		if(!IsValidDynamicActor(DrugLabs[dl][dlActor][0])) {    	
		    		DrugLabs[dl][dlActor][0] = CreateDrugLabActor(dl, 0); 
				    if(IsValidDynamicActor(DrugLabs[dl][dlActor][0])) {    

				        SetActorHealth(DrugLabs[dl][dlActor][0], 100);
	    				SetActorVirtualWorld(DrugLabs[dl][dlActor][0], DrugLabs[dl][dlVW]);
	    				ApplyActorAnimation(DrugLabs[dl][dlActor][0], "GANGS", "hndshkda", 4.0, 1, 0, 0, 0, 0);
				    }
				}
	    	}
	    	if(DrugLabs[dl][dlActorsUpgLevel][1] > 0) {

	    		if(!IsValidDynamicActor(DrugLabs[dl][dlActor][1])) {   
		    		DrugLabs[dl][dlActor][1] = CreateDrugLabActor(dl, 1);  
				    if(IsValidDynamicActor(DrugLabs[dl][dlActor][1])) {    
				    	
				        SetActorHealth(DrugLabs[dl][dlActor][1] , 100);
	    				SetActorVirtualWorld(DrugLabs[dl][dlActor][1], DrugLabs[dl][dlVW]);
	    				ApplyActorAnimation(DrugLabs[dl][dlActor][1], "BAR", "Barserve_bottle", 4.0, 1, 0, 0, 0, 0);
				    }
				}
	    	}
	    	if(DrugLabs[dl][dlActorsUpgLevel][2] > 0) {

				if(!IsValidDynamicActor(DrugLabs[dl][dlActor][2])) {   
		    		DrugLabs[dl][dlActor][2] = CreateDrugLabActor(dl, 2); 
				    if(IsValidDynamicActor(DrugLabs[dl][dlActor][2])) {    
				    	
				        SetActorHealth(DrugLabs[dl][dlActor][2] , 100);
	    				SetActorVirtualWorld(DrugLabs[dl][dlActor][2], DrugLabs[dl][dlVW]);
	    				ApplyActorAnimation(DrugLabs[dl][dlActor][2], "PED","IDLE_CHAT",4.1,1,1,1,1,1);
				    }
				}
	    	}
	    	if(DrugLabs[dl][dlActorsUpgLevel][3] > 0) {

				if(!IsValidDynamicActor(DrugLabs[dl][dlActor][3])) {   
		    		DrugLabs[dl][dlActor][3] = CreateDrugLabActor(dl, 3);  
				    if(IsValidDynamicActor(DrugLabs[dl][dlActor][3])) {    
				    	
				        SetActorHealth(DrugLabs[dl][dlActor][3] , 100);
	    				SetActorVirtualWorld(DrugLabs[dl][dlActor][3], DrugLabs[dl][dlVW]);
	    				ApplyActorAnimation(DrugLabs[dl][dlActor][3], "PED","IDLE_CHAT",4.1,1,1,1,1,1);
				    }
				}
	    	}
	    	if(DrugLabs[dl][dlActorsUpgLevel][4] > 0) {
				if(!IsValidDynamicActor(DrugLabs[dl][dlActor][4])) {   
		    		DrugLabs[dl][dlActor][4] = CreateDrugLabActor(dl, 4);
				    if(IsValidDynamicActor(DrugLabs[dl][dlActor][4])) {    
				
				        SetActorHealth(DrugLabs[dl][dlActor][4] , 100);
	    				SetActorVirtualWorld(DrugLabs[dl][dlActor][4], DrugLabs[dl][dlVW]);
	    				ApplyActorAnimation(DrugLabs[dl][dlActor][4], "WUZI","Wuzi_follow",4.0,1,0,0,0,0);
				    }
				}
	    	}
	    	if(DrugLabs[dl][dlActorsUpgLevel][5] > 0) {

				if(!IsValidDynamicActor(DrugLabs[dl][dlActor][5])) {   
		    		DrugLabs[dl][dlActor][5] = CreateDrugLabActor(dl, 5);
				    if(IsValidDynamicActor(DrugLabs[dl][dlActor][5])) {    
				    	
				        SetActorHealth(DrugLabs[dl][dlActor][5] , 100);
	    				SetActorVirtualWorld(DrugLabs[dl][dlActor][5], DrugLabs[dl][dlVW]);
	    				ApplyActorAnimation(DrugLabs[dl][dlActor][5], "CARRY", "liftup", 3.0, 1, 0, 0, 0, 0);
				    }
				}
	    	}
	    	if(DrugLabs[dl][dlActorsUpgLevel][6] > 0) {

				if(!IsValidDynamicActor(DrugLabs[dl][dlActor][6])) {   
		    		DrugLabs[dl][dlActor][6] = CreateDrugLabActor(dl, 6);
				    if(IsValidDynamicActor(DrugLabs[dl][dlActor][6])) {    
				    	
				        SetActorHealth(DrugLabs[dl][dlActor][6] , 100);
	    				SetActorVirtualWorld(DrugLabs[dl][dlActor][6], DrugLabs[dl][dlVW]);
	    				ApplyActorAnimation(DrugLabs[dl][dlActor][6], "GHANDS","gsign5",4.0,1,1,1,1,1);
				    }
				}	
	    	}
	    	if(DrugLabs[dl][dlActorsUpgLevel][7] > 0) {

				if(!IsValidDynamicActor(DrugLabs[dl][dlActor][7])) {   
		    		DrugLabs[dl][dlActor][7] = CreateDrugLabActor(dl, 7); 
				    if(IsValidDynamicActor(DrugLabs[dl][dlActor][7])) {    
				    	
				        SetActorHealth(DrugLabs[dl][dlActor][7] , 100);
	    				SetActorVirtualWorld(DrugLabs[dl][dlActor][7], DrugLabs[dl][dlVW]);
	    				ApplyActorAnimation(DrugLabs[dl][dlActor][7], "CARRY", "putdwn", 3.0, 1, 0, 0, 0, 0);
				    }
				}
	    	}
	    	if(DrugLabs[dl][dlActorsUpgLevel][8] > 0) {

				if(!IsValidDynamicActor(DrugLabs[dl][dlActor][8])) {   
		    		DrugLabs[dl][dlActor][8] = CreateDrugLabActor(dl, 8); 
				    if(IsValidDynamicActor(DrugLabs[dl][dlActor][8])) {    
				    	
				        SetActorHealth(DrugLabs[dl][dlActor][8] , 100);
	    				SetActorVirtualWorld(DrugLabs[dl][dlActor][8], DrugLabs[dl][dlVW]);
	    				ApplyActorAnimation(DrugLabs[dl][dlActor][8], "BOMBER", "BOM_Plant", 4.0, 1, 0, 0, 0, 0);
				    }
				}
	    	}

	    	if(DrugLabs[dl][dlActorsUpgLevel][9] > 0) {

				if(!IsValidDynamicActor(DrugLabs[dl][dlActor][9])) {   
		    		DrugLabs[dl][dlActor][9] = CreateDrugLabActor(dl, 9); 
				    if(IsValidDynamicActor(DrugLabs[dl][dlActor][9])) {    
				    	
				        SetActorHealth(DrugLabs[dl][dlActor][9] , 100);
	    				SetActorVirtualWorld(DrugLabs[dl][dlActor][9], DrugLabs[dl][dlVW]);
	    				ApplyActorAnimation(DrugLabs[dl][dlActor][9], "RAPPING","RAP_C_Loop",4.0,1,1,1,1,0);
				    }
				}
	    	}
	    }
	}
}

DrugLabs_Refresh(dl) {
	if(dl != -1) {
	    if(DrugLabs[dl][dlSqlID] > 0) {

			if(IsValidDynamic3DTextLabel(DrugLabs[dl][dlLabel]))
		    	DestroyDynamic3DTextLabel(DrugLabs[dl][dlLabel]);

	    	if(IsValidDynamicPickup(DrugLabs[dl][dlPickup]))
		    	DestroyDynamicPickup(DrugLabs[dl][dlPickup]);

		    if(IsValidDynamic3DTextLabel(DrugLabs[dl][dlStorageText]))
		    	DestroyDynamic3DTextLabel(DrugLabs[dl][dlStorageText]);

	    	if(IsValidDynamicPickup(DrugLabs[dl][dlStoragePickup]))
		    	DestroyDynamicPickup(DrugLabs[dl][dlStoragePickup]);
		    	
			new string[256];
			if(DrugLabs[dl][dlOrgOwner] != -1) {
			
			    DrugLabs[dl][dlPickup] = CreateDynamicPickup(1279, 1, DrugLabs[dl][dlEntPos][0], DrugLabs[dl][dlEntPos][1], DrugLabs[dl][dlEntPos][2], 0, 0);
			    format(string, sizeof(string), "[DRUG LAB (%d)]\nThe laboratory is owned by gang %s",  dl, GangInfo[DrugLabs[dl][dlOrgOwner]][gName]);
			    DrugLabs[dl][dlLabel] = CreateDynamic3DTextLabel(string, COLOR_YELLOW, DrugLabs[dl][dlEntPos][0], DrugLabs[dl][dlEntPos][1], DrugLabs[dl][dlEntPos][2], 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, 0, 0);
			}
			else {

			    DrugLabs[dl][dlPickup] = CreateDynamicPickup(1279, 1, DrugLabs[dl][dlEntPos][0], DrugLabs[dl][dlEntPos][1], DrugLabs[dl][dlEntPos][2], 0, 0);
			    format(string, sizeof(string), "[DRUG LAB(%d)]\nThe lab is for sale.\nPrice: %d$\nType '/buydruglab' to purchase",  dl, DrugLabs[dl][dlPrice]);
			    DrugLabs[dl][dlLabel] = CreateDynamic3DTextLabel(string, COLOR_YELLOW, DrugLabs[dl][dlEntPos][0], DrugLabs[dl][dlEntPos][1], DrugLabs[dl][dlEntPos][2], 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, 0, 0);
			}

			DrugLabs[dl][dlStoragePickup] = CreateDynamicPickup(1239, 1, DrugLabs[dl][dlStoragePos][0], DrugLabs[dl][dlStoragePos][1], DrugLabs[dl][dlStoragePos][2], DrugLabs[dl][dlVW], DrugLabs[dl][dlInt]);
		    format(string, sizeof(string), "[DRUG LAB STORAGE]\nThere is currently %d/1000\nType '/takeseeds' to withdraw seeds", DrugLabs[dl][dlSeeds]);
		    DrugLabs[dl][dlStorageText] = CreateDynamic3DTextLabel(string, COLOR_YELLOW, DrugLabs[dl][dlStoragePos][0], DrugLabs[dl][dlStoragePos][1], DrugLabs[dl][dlStoragePos][2], 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, DrugLabs[dl][dlVW], DrugLabs[dl][dlInt]);
			
		}
	}
}


DrugLabEnterExit(playerid) {
 
	for(new i= 0; i < MAX_DRUG_LABS; i++) {
		
		if(IsPlayerInRangeOfPoint(playerid, 3.0, DrugLabs[i][dlEntPos][0], DrugLabs[i][dlEntPos][1], DrugLabs[i][dlEntPos][2])) {
		
			SetFreezePos(playerid, DrugLabs[i][dlExitPos][0], DrugLabs[i][dlExitPos][1], DrugLabs[i][dlExitPos][2]);
			SetCameraBehindPlayer(playerid);
			SetPlayerInterior(playerid, DrugLabs[i][dlInt]);
			SetPlayerVirtualWorld(playerid, DrugLabs[i][dlVW]);
			// SetPlayerTime(playerid, 12, 0);
			inDrugLab[playerid] = i;
			return i;
		}
		else if(IsPlayerInRangeOfPoint(playerid, 2.0, DrugLabs[i][dlExitPos][0], DrugLabs[i][dlExitPos][1], DrugLabs[i][dlExitPos][2]) && GetPlayerVirtualWorld(playerid) == DrugLabs[i][dlVW]) {

			SetFreezePos(playerid, DrugLabs[i][dlEntPos][0], DrugLabs[i][dlEntPos][1], DrugLabs[i][dlEntPos][2]);
			SetCameraBehindPlayer(playerid);
			SetPlayerInterior(playerid, 0);
			SetPlayerVirtualWorld(playerid, 0);
			inDrugLab[playerid] = -1;
			return i;
		}
	}
	return 0;
}

forward DrugLabTimer();
public DrugLabTimer()
{
    for(new dl = 0; dl < MAX_DRUG_LABS; dl++)
    {
        if(DrugLabs[dl][dlSqlID] > 0) 
        {
			switch(DrugLabs[dl][dlType]) 
			{
				case DRUG_LAB_TYPE_WEED:
				{
						
				}
				case DRUG_LAB_TYPE_COKE:
				{

				}
				case DRUG_LAB_TYPE_ECSTASY:
				{

				}
				case DRUG_LAB_TYPE_METH:
				{

				}
			}
            SaveDrugLab(dl);
        }
    }	
    return 1;
}

stock AddDrugLab(dl) {
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer),
		"INSERT INTO `DrugLabss` (dl_ent_pos_x, dl_ent_pos_y, dl_ent_pos_z, dl_exit_pos_x, dl_exit_pos_y, dl_exit_pos_z, dl_price, dl_vw) VALUES('%f', '%f', '%f', '%f', '%f', '%f', '%d', '%d')",
        DrugLabs[dl][dlEntPos][0], DrugLabs[dl][dlEntPos][1], DrugLabs[dl][dlEntPos][2],
        DrugLabs[dl][dlExitPos][0], DrugLabs[dl][dlExitPos][1], DrugLabs[dl][dlExitPos][2],
        DrugLabs[dl][dlPrice], DrugLabs[dl][dlVW]
	);
	mysql_pquery(connectionID, queryBuffer, "OnDrugLabCreated", "i", dl);
    return (true);
}

stock sql_DrugLabs_sell(dl) {

	new query[384];
    mysql_format(connectionID, query, sizeof(query), 
		"UPDATE `DrugLabss` SET `dl_safe_drug_1` = '0', `dl_safe_drug_2` = '0', `dl_safe_drug_3` = '0', "\
		"`dl_safe_drug_4` = '0', `dl_actor_1` = '0', `dl_actor_2` = '0', `dl_actor_3` = '0', `dl_actor_4` = '0', "\
		"`dl_actor_5` = '0', `dl_actor_6` = '0', `dl_actor_7` = '0', `dl_actor_8` = '0', `dl_actor_9` = '0', `dl_actor_10` = '0', `dl_seeds` = '0'  WHERE `dl_sqlID` = '%d'",

    DrugLabs[dl][dlSqlID]);
	mysql_pquery(connectionID, query, "", "i");
	return (true);
}
stock SaveDrugLab(dl) {

	new q[192];
	mysql_format(connectionID, q, sizeof(q), "UPDATE `DrugLabss` SET `dl_safe_drug_1` = '%d', `dl_safe_drug_2` = '%d', `dl_safe_drug_3` = '%d', `dl_safe_drug_4` = '%d', `dl_seeds` = '%d' WHERE `dl_sqlID` = '%d'",
		DrugLabs[dl][dlSafeDrug][0],
		DrugLabs[dl][dlSafeDrug][1],
		DrugLabs[dl][dlSafeDrug][2],
		DrugLabs[dl][dlSafeDrug][3],
		DrugLabs[dl][dlSeeds], DrugLabs[dl][dlSqlID]);
	mysql_pquery(connectionID, q);

	return (true);
}

forward OnDrugLabCreated(dl);
public OnDrugLabCreated(dl)
{
	DrugLabs[dl][dlSqlID] = cache_insert_id();
	DrugLabs_Refresh(dl);
	return true;
}


stock LoadDrugLabs()
{
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM `DrugLabss`");
    mysql_pquery(connectionID, queryBuffer, "OnDrugLabsLoad");
}


forward OnDrugLabsLoad();
public OnDrugLabsLoad() {

    new rows, druglabID;
    cache_get_row_count(rows);
    
	if(rows) {
		for(new i = 0; i < rows; i ++) {

		    druglabID = i;
		    cache_get_value_name_int(i, "dl_sqlID", DrugLabs[druglabID][dlSqlID]);
	        cache_get_value_name_float(i, "dl_ent_pos_x", DrugLabs[druglabID][dlEntPos][0]);
	        cache_get_value_name_float(i, "dl_ent_pos_y", DrugLabs[druglabID][dlEntPos][1]);
	        cache_get_value_name_float(i, "dl_ent_pos_z", DrugLabs[druglabID][dlEntPos][2]);

            cache_get_value_name_float(i, "dl_exit_pos_x", DrugLabs[druglabID][dlExitPos][0]);
            cache_get_value_name_float(i, "dl_exit_pos_y", DrugLabs[druglabID][dlExitPos][1]);
            cache_get_value_name_float(i, "dl_exit_pos_z", DrugLabs[druglabID][dlExitPos][2]);

			cache_get_value_name_int(i, "dl_sqlID", DrugLabs[druglabID][dlPrice]); //todo

			DrugLabs[druglabID][dlOrgOwner] = -1;
			cache_get_value_name_int(i, "dl_org_sqlID", DrugLabs[druglabID][dlOrgOwnerSqlID]);

            /*
			if(DrugLabs[druglabID][dlOrgOwnerSqlID] != 0) {
	
                for(new j = 1; j < MAX_GANGS; j++) {
					if(!GangInfo[j][gSetup]) continue;
			        if(j == DrugLabs[druglabID][dlOrgOwnerSqlID]) {
			            DrugLabs[druglabID][dlOrgOwner] = j;
			            break;
			        }
			    }
			}*/
			
			DrugLabs[druglabID][dlInt] = 0;
			DrugLabs[druglabID][dlVW] = druglabID;
			cache_get_value_name_int(i, "dl_safe_drug_1", DrugLabs[druglabID][dlSafeDrug][0]);
			cache_get_value_name_int(i, "dl_safe_drug_2", DrugLabs[druglabID][dlSafeDrug][1]);
			cache_get_value_name_int(i, "dl_safe_drug_3", DrugLabs[druglabID][dlSafeDrug][2]);
			cache_get_value_name_int(i, "dl_safe_drug_4", DrugLabs[druglabID][dlSafeDrug][3]);
			cache_get_value_name_int(i, "dl_actor_1", DrugLabs[druglabID][dlActorsUpgLevel][0]);
			cache_get_value_name_int(i, "dl_actor_2", DrugLabs[druglabID][dlActorsUpgLevel][1]);
			cache_get_value_name_int(i, "dl_actor_3", DrugLabs[druglabID][dlActorsUpgLevel][2]);
			cache_get_value_name_int(i, "dl_actor_4", DrugLabs[druglabID][dlActorsUpgLevel][3]);
			cache_get_value_name_int(i, "dl_actor_5", DrugLabs[druglabID][dlActorsUpgLevel][4]);
			cache_get_value_name_int(i, "dl_actor_6", DrugLabs[druglabID][dlActorsUpgLevel][5]);
			cache_get_value_name_int(i, "dl_actor_7", DrugLabs[druglabID][dlActorsUpgLevel][6]);
			cache_get_value_name_int(i, "dl_actor_8", DrugLabs[druglabID][dlActorsUpgLevel][7]);
			cache_get_value_name_int(i, "dl_actor_9", DrugLabs[druglabID][dlActorsUpgLevel][8]);
			cache_get_value_name_int(i, "dl_actor_10", DrugLabs[druglabID][dlActorsUpgLevel][9]);
			cache_get_value_name_int(i, "dl_seeds", DrugLabs[druglabID][dlSeeds]);



			DrugLabs[druglabID][dlActor][0] = INVALID_STREAMER_ID;
		    DrugLabs[druglabID][dlActor][1] = INVALID_STREAMER_ID;
		    DrugLabs[druglabID][dlActor][2] = INVALID_STREAMER_ID;
		    DrugLabs[druglabID][dlActor][3] = INVALID_STREAMER_ID;
		    DrugLabs[druglabID][dlActor][4] = INVALID_STREAMER_ID;
		    DrugLabs[druglabID][dlActor][5] = INVALID_STREAMER_ID;
		    DrugLabs[druglabID][dlActor][6] = INVALID_STREAMER_ID;
		    DrugLabs[druglabID][dlActor][7] = INVALID_STREAMER_ID;
		    DrugLabs[druglabID][dlActor][8] = INVALID_STREAMER_ID;
		    DrugLabs[druglabID][dlActor][9] = INVALID_STREAMER_ID;
		    
		    DrugLabs_Refresh(druglabID);
		    DrugLabs_ActorRefresh(druglabID);
        }
        printf("["#SERVER_REVISION"] Loaded %d drug labs", rows);
	}
    return 1;
}


GetNearestDrugLab(playerid) {
    for(new i = 0; i < MAX_DRUG_LABS; i++) 
	{
        if(IsPlayerInRangeOfPoint(playerid, 3.0, DrugLabs[i][dlEntPos][0], DrugLabs[i][dlEntPos][1], DrugLabs[i][dlEntPos][2])) 
		{ 
			return i; 
		}
	}
	return -1;
}

CMD:resetdruglab(playerid, params[]) {

    if(PlayerInfo[playerid][pAdmin] >= 5) 
	{
		new gang;
	    if(sscanf(params, "i", gang)) 
		{
			SendClientMessage(playerid, COLOR_SYNTAX, "Usage: /resetdruglab [id]");
			return 1;
		}
		new dl = -1;
		for(new i = 0; i < MAX_DRUG_LABS; i++) 
		{
			if(DrugLabs[i][dlOrgOwner] == gang) 
			{
				dl = i;
				break;
			}
		}
		if(dl == -1) 
			return SendClientMessageEx(playerid, COLOR_WHITE, "This organization does not have a drug lab.");
		
		SendClientMessageEx(playerid, COLOR_WHITE, "You have successfully reset the organization's drug lab %s.", GangInfo[gang][gName]);
		
		for(new i = 0; i < 10; i++) 
		{

			if(IsValidDynamicActor(DrugLabs[dl][dlActor][i])) 
        		DestroyDynamicActor(DrugLabs[dl][dlActor][i]); 

        	DrugLabs[dl][dlActorsUpgLevel][i] = 0;
			DrugLabs[dl][dlActor][i] = INVALID_STREAMER_ID;
		}
		DrugLabs[dl][dlSafeDrug][0] = 0;
		DrugLabs[dl][dlSafeDrug][1] = 0;
		DrugLabs[dl][dlSafeDrug][2] = 0;
		DrugLabs[dl][dlSafeDrug][3] = 0;
		DrugLabs[dl][dlSeeds] = 0;

		sql_DrugLabs_sell(dl);
		DrugLabs_Refresh(dl);
	}
	else return SendClientMessageEx(playerid, COLOR_WHITE, "You do not have permission to use this command.");
	return 1;
}

Dialog:druglab(playerid, response, listitem, inputtext[]) 
{
    if(response) 
	{
        switch(listitem) 
		{
            case 0: 
			{
                
                new dl = -1;
                if(GetNearestDrugLab(playerid) != -1) dl = GetNearestDrugLab(playerid);
                else if(inDrugLab[playerid] != -1) dl = inDrugLab[playerid];

                if(dl == -1) return SendClientMessageEx(playerid, COLOR_WHITE, "You are not in a drug lab.");
                if(DrugLabs[dl][dlOrgOwner] != PlayerInfo[playerid][pGang]) return SendClientMessageEx(playerid, COLOR_WHITE, "This lab is not owned by your organization.");

                new str[128];

                strdel(drugLabString, 0, sizeof(drugLabString));
                format(str, sizeof(str), "Seeds for planting: %d\n\n\n", DrugLabs[dl][dlSeeds]);
                strcat(drugLabString, str);
                
                strcat(drugLabString, "____________________________________________________\n");
                format(str, sizeof(str), "Drugs of very poor quality: %dg\n", DrugLabs[dl][dlSafeDrug][0]);
                strcat(drugLabString, str);
                format(str, sizeof(str), "Poor quality drugs: %dg\n", DrugLabs[dl][dlSafeDrug][1]);
                strcat(drugLabString, str);
                format(str, sizeof(str), "Good quality drugs: %dg\n", DrugLabs[dl][dlSafeDrug][2]);
                strcat(drugLabString, str);
                format(str, sizeof(str), "Drugs of excellent quality: %dg\n", DrugLabs[dl][dlSafeDrug][3]);
                strcat(drugLabString, str);
                
                strcat(drugLabString, "\n____________________________________________________\n");
                new needed_seeds = 0;
                for(new a = 0; a < 10; a++) 
				{
                    if(DrugLabs[dl][dlActorsUpgLevel][a] > 0)
					{
                        needed_seeds += DrugLabs[dl][dlActorsUpgLevel][a];
                        format(str, sizeof(str), "Slot %d: Worker level %d\n", a+1, DrugLabs[dl][dlActorsUpgLevel][a]);
                        strcat(drugLabString, str);
                    }
                    else { 
						format(str, sizeof(str), "Slot %d: No workers\n", a+1); strcat(drugLabString, str); 
					}
                }

                format(str, sizeof(str), "\nSeeds needed per hour: %d", needed_seeds);
                strcat(drugLabString, str);


                format(str, sizeof(str), "Drug lab(ID:%d)", dl);
                ShowPlayerDialog(playerid, 0, DIALOG_STYLE_MSGBOX, str, drugLabString, "Alright", "");
                strdel(drugLabString, 0, sizeof(drugLabString));
            }
            case 1: { // prodaja
                new dl = -1;
                if(GetNearestDrugLab(playerid) != -1) 
					dl = GetNearestDrugLab(playerid);
                else if(inDrugLab[playerid] != -1) 
					dl = inDrugLab[playerid];

                if(dl == -1) 
					return SendClientMessageEx(playerid, COLOR_WHITE, "You are not in a drug lab.");
                if(DrugLabs[dl][dlOrgOwner] != PlayerInfo[playerid][pGang]) 
					return SendClientMessageEx(playerid, COLOR_WHITE, "This lab is not owned by your organization.");

                SendClientMessageEx(playerid, COLOR_WHITE, "The purchase of seeds now goes through / smuggling seeds, all members can, 100 seeds $ 2,000.");
            }
            case 2: { // sef
                new dl = inDrugLab[playerid];
                if(dl == -1) 
					return SendClientMessageEx(playerid, COLOR_WHITE, "You are not in any drug lab.");

                if(DrugLabs[dl][dlOrgOwner] != PlayerInfo[playerid][pGang]) 
					return SendClientMessageEx(playerid, COLOR_WHITE, "This lab is not owned by your organization.");

                if(!IsPlayerInRangeOfPoint(playerid, 3.0, 123.3121, 98.5356, 882.3671)) 
					return SendClientMessageEx(playerid, COLOR_WHITE, "You are not in a safe control pickup.");	

                new str[128];
                strdel(drugLabString, 0, sizeof(drugLabString));
                strcat(drugLabString, "Slot\tQuality\tAmount\n");
                format(str, sizeof(str), "1\tVery Bad\t%dg\n", DrugLabs[dl][dlSafeDrug][0]);
                strcat(drugLabString, str);
                format(str, sizeof(str), "2\tBad\t%dg\n", DrugLabs[dl][dlSafeDrug][1]);
                strcat(drugLabString, str);
                format(str, sizeof(str), "3\tGood\t%dg\n", DrugLabs[dl][dlSafeDrug][2]);
                strcat(drugLabString, str);
                format(str, sizeof(str), "4\tExcellent\t%dg", DrugLabs[dl][dlSafeDrug][3]);
                strcat(drugLabString, str);


                Dialog_Show(playerid, druglabSafe, DIALOG_STYLE_TABLIST_HEADERS, "Drug Lab", drugLabString, "Select", "Exit");
                strdel(drugLabString, 0, sizeof(drugLabString));
            }
            case 3: {

                new dl = -1;
                if(GetNearestDrugLab(playerid) != -1) 
					dl = GetNearestDrugLab(playerid);
                else if(inDrugLab[playerid] != -1)
				 	dl = inDrugLab[playerid];

                if(dl == -1) 
					return SendClientMessageEx(playerid, COLOR_WHITE, "You are not in a drug lab.");
                if(DrugLabs[dl][dlOrgOwner] != PlayerInfo[playerid][pGang]) 
					return SendClientMessageEx(playerid, COLOR_WHITE, "This lab is not owned by your organization.");

                new str[128];
                strdel(drugLabString, 0, sizeof(drugLabString));
                strcat(drugLabString, "Slot\tEmployed\tLevel\n");
                
                for(new a = 0; a < 10; a++) {
                    if(DrugLabs[dl][dlActorsUpgLevel][a] > 0) {
                        if(a == 9) format(str, sizeof(str), "%d\tYes\t%d", a+1, DrugLabs[dl][dlActorsUpgLevel][a]);
                        else format(str, sizeof(str), "%d\tYes\t%d\n", a+1, DrugLabs[dl][dlActorsUpgLevel][a]);
                        strcat(drugLabString, str);
                    }
                    else {
                    
                        if(a == 9) format(str, sizeof(str), "%d\tNo\t0", a+1);
                        else  format(str, sizeof(str), "%d\tNo\t0\n", a+1);
                        strcat(drugLabString, str);
                    }
                }
                
                Dialog_Show(playerid, druglabActors, DIALOG_STYLE_TABLIST_HEADERS, "Drug Lab", drugLabString, "Select", "Exit");
                strdel(drugLabString, 0, sizeof(drugLabString));
            }
        }
    }
    return 1;
}

setupDrugLab(playerid, type, dl)
{
    new Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);
    DrugLabs[dl][dlSqlID] = 0;
    DrugLabs[dl][dlEntPos][0] = x;
    DrugLabs[dl][dlEntPos][1] = y;
    DrugLabs[dl][dlEntPos][2] = z;
    DrugLabs[dl][dlType] = type;

	for(new i = 0; i < sizeof(druglabInteriors); i++) {
		if(druglabInteriors[i][lab_Type] == DrugLabs[dl][dlType]) {
			DrugLabs[dl][dlExitPos][0] = druglabInteriors[i][lab_posX];
			DrugLabs[dl][dlExitPos][1] = druglabInteriors[i][lab_posY];
			DrugLabs[dl][dlExitPos][2] = druglabInteriors[i][lab_posZ];
		}
	}
    DrugLabs[dl][dlOrgOwnerSqlID] = 0;
    DrugLabs[dl][dlOrgOwner] = -1;
    DrugLabs[dl][dlInt] = 0;
    DrugLabs[dl][dlVW] = dl;
    DrugLabs[dl][dlSafeDrug][0] = 0;
    DrugLabs[dl][dlSafeDrug][1] = 0;
    DrugLabs[dl][dlSafeDrug][2] = 0;
    DrugLabs[dl][dlSafeDrug][3] = 0;
    DrugLabs[dl][dlActorsUpgLevel][0] = 0;
    DrugLabs[dl][dlActorsUpgLevel][1] = 0;
    DrugLabs[dl][dlActorsUpgLevel][2] = 0;
    DrugLabs[dl][dlActorsUpgLevel][3] = 0;
    DrugLabs[dl][dlActorsUpgLevel][4] = 0;
    DrugLabs[dl][dlActorsUpgLevel][5] = 0;
    DrugLabs[dl][dlActorsUpgLevel][6] = 0;
    DrugLabs[dl][dlActorsUpgLevel][7] = 0;
    DrugLabs[dl][dlActorsUpgLevel][8] = 0;
    DrugLabs[dl][dlActorsUpgLevel][9] = 0;
    DrugLabs[dl][dlSeeds] = 0;
    DrugLabs[dl][dlActor][0] = INVALID_STREAMER_ID;
    DrugLabs[dl][dlActor][1] = INVALID_STREAMER_ID;
    DrugLabs[dl][dlActor][2] = INVALID_STREAMER_ID;
    DrugLabs[dl][dlActor][3] = INVALID_STREAMER_ID;
    DrugLabs[dl][dlActor][4] = INVALID_STREAMER_ID;
    DrugLabs[dl][dlActor][5] = INVALID_STREAMER_ID;
    DrugLabs[dl][dlActor][6] = INVALID_STREAMER_ID;
    DrugLabs[dl][dlActor][7] = INVALID_STREAMER_ID;
    DrugLabs[dl][dlActor][8] = INVALID_STREAMER_ID;
    DrugLabs[dl][dlActor][9] = INVALID_STREAMER_ID;
}

getNextDrugLab()
{
	for (new i = 0; i < MAX_DRUG_LABS; i ++)
	{
		if (DrugLabs[i][dlSqlID] == 0)
		{
			return i;
		}
	}
	return -1;
}

Dialog:druglabBuySeeds(playerid, response, listitem, inputtext[])
{
    if(response)
    {
		new dl = -1;
	    if(GetNearestDrugLab(playerid) != -1) 
			dl = GetNearestDrugLab(playerid);
	    else if(inDrugLab[playerid] != -1) 
			dl = inDrugLab[playerid];

		if(dl == -1) 
			return SendClientMessageEx(playerid, COLOR_WHITE, "You are not in a drug lab.");
		if(DrugLabs[dl][dlOrgOwner] != PlayerInfo[playerid][pGang]) 
			return SendClientMessageEx(playerid, COLOR_WHITE, "This lab is not owned by your organization.");

		new seeds;
		if(sscanf(inputtext, "i", seeds)) 
			return Dialog_Show(playerid, druglabBuySeeds, DIALOG_STYLE_INPUT, "Buy Seeds", "Enter how many seeds to plant you want to buy.\nThe price of one seed is $ 20.\nMaximum can be 1000 seeds in the laboratory.", "Confirm", "Exit");
		if(seeds < 1 || seeds > 1000) 
			return Dialog_Show(playerid, druglabBuySeeds, DIALOG_STYLE_INPUT, "Buy Seeds", "Enter how many seeds you want to buy for planting.\nThe price of one seed is $ 20.\nMaximum can be 1000 seeds in the laboratory.", "Confirm", "Exit");
		if((seeds + DrugLabs[dl][dlSeeds]) > 1000) 
			return SendClientMessageEx(playerid, COLOR_WHITE, "You can have a maximum of 1000 seeds in the laboratory.");
		if(PlayerInfo[playerid][pCash] < (seeds*20)) 
			return SendClientMessageEx(playerid, COLOR_WHITE, "You can't afford the cost, $%s.", (FormatNumber(seeds*20)));

		GivePlayerCash(playerid, -(seeds*20));
		DrugLabs[dl][dlSeeds] += seeds;

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `DrugLabss` SET `dl_seeds` = '%d' WHERE `dl_sqlID` = '%d'",  DrugLabs[dl][dlSeeds], DrugLabs[dl][dlSqlID]);
		mysql_tquery(connectionID, queryBuffer);

		DrugLabs_Refresh(dl);

		SendClientMessageEx(playerid, COLOR_WHITE, "You have successfully purchased %d seeds for $%s.", seeds, FormatNumber((seeds*20)));
    }
    return 1;
}
Dialog:druglabSell(playerid, response, listitem, inputtext[]) {
    if(response)
    {
        new dl = GetNearestDrugLab(playerid);

        if(dl == -1) 
			return SendClientMessageEx(playerid, COLOR_WHITE, "You are not at the entrance of any drug lab.");
        
		if(DrugLabs[dl][dlOrgOwner] != PlayerInfo[playerid][pGang]) 
			return SendClientMessageEx(playerid, COLOR_WHITE, "This lab is not owned by your gang.");

        GivePlayerCash(playerid, DrugLabs[dl][dlPrice]/2);
        DrugLabs[dl][dlOrgOwner] = -1;
        DrugLabs[dl][dlOrgOwnerSqlID] = 0;
        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `DrugLabss` SET `dl_org_sqlID` = '%d' WHERE `dl_sqlID` = '%d'",  DrugLabs[dl][dlOrgOwnerSqlID], DrugLabs[dl][dlSqlID]);
        mysql_tquery(connectionID, queryBuffer);
        SendClientMessageEx(playerid, COLOR_WHITE, "You have successfully sold the drug lab for $%s.", FormatNumber(DrugLabs[dl][dlPrice]/2));

        for(new i = 0; i < 10; i++) {
            if(IsValidDynamicActor(DrugLabs[dl][dlActor][i])) 
                DestroyDynamicActor(DrugLabs[dl][dlActor][i]); 

            DrugLabs[dl][dlActorsUpgLevel][i] = 0;
            DrugLabs[dl][dlActor][i] = INVALID_STREAMER_ID;
        }
        DrugLabs[dl][dlSafeDrug][0] = 0;
        DrugLabs[dl][dlSafeDrug][1] = 0;
        DrugLabs[dl][dlSafeDrug][2] = 0;
        DrugLabs[dl][dlSafeDrug][3] = 0;
        DrugLabs[dl][dlSeeds] = 0;
        sql_DrugLabs_sell(dl);
        DrugLabs_Refresh(dl);
    }
    return 1;
}

Dialog:druglabActors(playerid, response, listitem, inputtext[]) {
    if(response)
    {
        new dl = -1;

        if(GetNearestDrugLab(playerid) != -1) 
			dl = GetNearestDrugLab(playerid);

        else if(inDrugLab[playerid] != -1) 
			dl = inDrugLab[playerid];

        if(dl == -1) 
			return SendClientMessageEx(playerid, COLOR_WHITE, "You are not in a drug lab.");

        if(DrugLabs[dl][dlOrgOwner] != PlayerInfo[playerid][pGang])
			 return SendClientMessageEx(playerid, COLOR_WHITE, "This lab is not owned by your organization.");
        
        druglabChosenASlot[playerid] = listitem;
        if(DrugLabs[dl][dlActorsUpgLevel][listitem] > 0) { 
            new str[128];
            format(str, sizeof(str), "Worker level: %d", DrugLabs[dl][dlActorsUpgLevel][listitem]);
            Dialog_Show(playerid, druglabActorsList, DIALOG_STYLE_LIST, str, "Upgrade Level\nFire a worker", "Select", "Exit");
        }
        else {
            Dialog_Show(playerid, druglabActorsBuy, DIALOG_STYLE_MSGBOX, "Drug Lab", "You have no workers in this slot.\nThe cost of hiring workers is $200,000.\nDo you want to hire a worker? ", "Yes", "No");
        }
    }
    return 1;
}


Dialog:druglabActorsList(playerid, response, listitem, inputtext[]) 
{
    if(response) {
		new dl = -1;
		
	    if(GetNearestDrugLab(playerid) != -1) 
			dl = GetNearestDrugLab(playerid);
	    else if(inDrugLab[playerid] != -1) 
			dl = inDrugLab[playerid];

		if(dl == -1) return SendClientMessageEx(playerid, COLOR_WHITE, "You are not in a drug lab.");
		
        switch(listitem) {

        	case 0: {
				new actor_id = druglabChosenASlot[playerid];	
				new ac_level = DrugLabs[dl][dlActorsUpgLevel][actor_id], price = (ac_level+1)*100000;
				if(ac_level == 4) return SendClientMessageEx(playerid, COLOR_WHITE, "Your worker has the maximum level of work.");
        		new str[192];
				format(str, sizeof(str), "Your worker's current level is %d.\nUpgrade worker level to %d, cost $%s.\nDo you want to increase the level of your worker?", DrugLabs[dl][dlActorsUpgLevel][actor_id], (DrugLabs[dl][dlActorsUpgLevel][actor_id]+1), FormatNumber(price));
				Dialog_Show(playerid, druglabActorsUpgrade, DIALOG_STYLE_MSGBOX, "Level Upgrade", str, "Yes", "No");		
        	}
        	case 1 : {
				Dialog_Show(playerid, druglabActorsRemove, DIALOG_STYLE_MSGBOX, "Level Upgrade", "You have no profit by firing off workers.\nAre you sure you want to fire a worker?", "Yes", "No");	
        	}	
        }
    }
    return 1;
}

Dialog:druglabActorsBuy(playerid, response, listitem, inputtext[])  {
    if(response)
    {
		new dl = -1;
	    if(GetNearestDrugLab(playerid) != -1) dl = GetNearestDrugLab(playerid);
	    else if(inDrugLab[playerid] != -1) dl = inDrugLab[playerid];

		if(dl == -1) return SendClientMessageEx(playerid, COLOR_WHITE, "You are not in a drug lab.");
		//if(DrugLabs[dl][dlOrgOwner] != PlayerInfo[playerid][pGang]) return SendClientMessageEx(playerid, COLOR_WHITE, "This lab is not owned by your organization.");
		
        new actor_id = druglabChosenASlot[playerid];	
        if(PlayerInfo[playerid][pCash] < 200000) return SendClientMessageEx(playerid, COLOR_WHITE, "You don't have enough money ($200,000).");

        new number_of_employeez = 0, emp_lvl_2 = 0, emp_lvl_3 = 0, emp_lvl_4 = 0;
        for(new i = 0; i < 10; i++) {
        	if(DrugLabs[dl][dlActorsUpgLevel][i] != 0) {
        		number_of_employeez++;

        		if(DrugLabs[dl][dlActorsUpgLevel][i] == 2) emp_lvl_2++;
        		else if(DrugLabs[dl][dlActorsUpgLevel][i] == 3) { emp_lvl_2++; emp_lvl_3++; }
        		else if(DrugLabs[dl][dlActorsUpgLevel][i] == 4) { emp_lvl_2++; emp_lvl_3++; emp_lvl_4++; }
        	}
        }
        if(number_of_employeez > 2) {
        	switch(number_of_employeez+1) {
        		case 4: if(emp_lvl_2 < 3) return SendClientMessageEx(playerid, COLOR_WHITE, "To hire the 4th worker you must have 3 workers with level 2.");
        		case 5: if(emp_lvl_2 < 4) return SendClientMessageEx(playerid, COLOR_WHITE, "To hire the 5th worker you must have 4 workers with level 2.");
        		case 6: if(emp_lvl_3 < 4) return SendClientMessageEx(playerid, COLOR_WHITE, "To hire a 6th worker you must have 4 workers with level 3.");
        		case 7: if(emp_lvl_3 < 5) return SendClientMessageEx(playerid, COLOR_WHITE, "To hire the 7th worker you must have 5 workers with level 3.");
        		case 8: if(emp_lvl_4 < 5) return SendClientMessageEx(playerid, COLOR_WHITE, "To hire the 8th worker you must have 5 workers with level 4.");
        		case 9: if(emp_lvl_4 < 6) return SendClientMessageEx(playerid, COLOR_WHITE, "To hire the 9th worker you must have 6 workers with level 4.");
        		case 10: if(emp_lvl_4 < 7) return SendClientMessageEx(playerid, COLOR_WHITE, "To hire the 10th worker you have to have 7 workers with level 4.");
        	}
        }	

        GivePlayerCash(playerid, -200000);

        DrugLabs[dl][dlActorsUpgLevel][actor_id] = 1;
        DrugLabs_ActorRefresh(dl);
        SendClientMessageEx(playerid, COLOR_WHITE, "You have successfully hired another worker.");

        new sql_f_name[24];
        format(sql_f_name, sizeof(sql_f_name), "dl_actor_%d", actor_id+1);

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `DrugLabss` SET `%s` = '%d' WHERE `dl_sqlID` = '%d'", sql_f_name, DrugLabs[dl][dlActorsUpgLevel][actor_id], DrugLabs[dl][dlSqlID]);
		mysql_tquery(connectionID, queryBuffer);
    }
    return 1;
}

Dialog:druglabActorsRemove(playerid, response, listitem, inputtext[]) {
    if(response)
    {
		new dl = -1;
	    if(GetNearestDrugLab(playerid) != -1) dl = GetNearestDrugLab(playerid);
	    else if(inDrugLab[playerid] != -1) dl = inDrugLab[playerid];

		if(dl == -1) return SendClientMessageEx(playerid, COLOR_WHITE, "You are not in a drug lab.");
		if(DrugLabs[dl][dlOrgOwner] != PlayerInfo[playerid][pGang]) return SendClientMessageEx(playerid, COLOR_WHITE, "This lab is not owned by your organization.");
		
        new actor_id = druglabChosenASlot[playerid];	

        DrugLabs[dl][dlActorsUpgLevel][actor_id] = 0;
        SendClientMessageEx(playerid, COLOR_WHITE, "You have successfully fired a worker.");

        if(IsValidDynamicActor(DrugLabs[dl][dlActor][0])) 
        	DestroyDynamicActor(DrugLabs[dl][dlActor][0]); 

        new sql_f_name[24];
        format(sql_f_name, sizeof(sql_f_name), "dl_actor_%d", actor_id+1);

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `DrugLabss` SET `%s` = '%d' WHERE `dl_sqlID` = '%d'", sql_f_name, DrugLabs[dl][dlActorsUpgLevel][actor_id], DrugLabs[dl][dlSqlID]);
		mysql_tquery(connectionID, queryBuffer);
    }
    return 1;
}

Dialog:druglabActorsUpgrade(playerid, response, listitem, inputtext[]) {
    if(response)
    {
        new dl = -1;
        if(GetNearestDrugLab(playerid) != -1) dl = GetNearestDrugLab(playerid);
        else if(inDrugLab[playerid] != -1) dl = inDrugLab[playerid];

        if(dl == -1) return SendClientMessageEx(playerid, COLOR_WHITE, "You are not in a drug lab.");
        if(DrugLabs[dl][dlOrgOwner] != PlayerInfo[playerid][pGang]) return SendClientMessageEx(playerid, COLOR_WHITE, "This lab is not owned by your organization.");
        
        new actor_id = druglabChosenASlot[playerid];	
        new ac_level = DrugLabs[dl][dlActorsUpgLevel][actor_id], price = (ac_level+1)*100000;
        if(PlayerInfo[playerid][pCash] < price) return SendClientMessageEx(playerid, COLOR_WHITE, "You do not have enough money (%d$).", price);

        GivePlayerCash(playerid, -price);
        DrugLabs[dl][dlActorsUpgLevel][actor_id]++;

        DrugLabs_ActorRefresh(dl, actor_id);

        new sql_f_name[24];
        format(sql_f_name, sizeof(sql_f_name), "dl_actor_%d", actor_id+1);

        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `DrugLabss` SET `%s` = '%d' WHERE `dl_sqlID` = '%d'", sql_f_name, DrugLabs[dl][dlActorsUpgLevel][actor_id], DrugLabs[dl][dlSqlID]);
        mysql_tquery(connectionID, queryBuffer);

        SendClientMessageEx(playerid, COLOR_WHITE, "You have successfully increased the level of your slot worker %d, for %s.", actor_id+1, FormatNumber(price));
    }
    return 1;
}



Dialog:druglabSafe(playerid, response, listitem, inputtext[])
{
	if(response)
    {
		new dl = inDrugLab[playerid];
		if(dl == -1) return SendClientMessageEx(playerid, COLOR_WHITE, "You are not in any drug lab.");
		if(DrugLabs[dl][dlOrgOwner] != PlayerInfo[playerid][pGang]) return SendClientMessageEx(playerid, COLOR_WHITE, "This lab is not owned by your organization.");
		if(DrugLabs[dl][dlSafeDrug][listitem] <= 0) return SendClientMessageEx(playerid, COLOR_WHITE, "There are no drugs in this slot.");

		druglabChosenDSlot[playerid] = listitem;	
		new str[128];
		format(str, sizeof(str), "Enter how many grams you want to take.\nThere is a safe in this slot %dg.", DrugLabs[dl][dlSafeDrug][listitem]);
		Dialog_Show(playerid, druglabSafeTake, DIALOG_STYLE_INPUT, "Drug Lab", str, "Select", "Exit");
    }
    return 1;
}


Dialog:druglabSafeTake(playerid, response, listitem, inputtext[]) 
{
    //todo
    return 1;
}



CMD:druglab(playerid, params[]) {
	new dl = -1;

	if(GetNearestDrugLab(playerid) != -1) 
		dl = GetNearestDrugLab(playerid);
	else if(inDrugLab[playerid] != -1) 
		dl = inDrugLab[playerid];
		
	if(dl == -1) 
		return SendClientMessageEx(playerid, COLOR_WHITE, "You are not in a drug lab.");
	if(DrugLabs[dl][dlOrgOwner] != PlayerInfo[playerid][pGang]) 
		return SendClientMessageEx(playerid, COLOR_WHITE, "This lab is not owned by your organization.");
	if(PlayerInfo[playerid][pGangRank] < 6) 
		return SendClientMessageEx(playerid, COLOR_WHITE, "Only rank 6+ can access the druglab.");


	Dialog_Show(playerid, druglab, DIALOG_STYLE_LIST, "Drug Lab", "Information\nBuy seeds\nWithdraw Drugs\nWorkers", "Select", "Cancel");
	return 1;
}

stock LoadDrugInteriors()
{
    new tempvar;
    //cook drug vehicle interior
	CreateDynamicObject(14386, 2085.486328, 1236.411987, 415.166992, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2087.247070, 1230.036010, 413.911010, 0.000000, 90.000000, 90.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2088.577880, 1230.776000, 413.911010, 0.000000, 90.000000, 0.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2083.684082, 1230.036010, 413.911010, 0.000000, 90.000000, 90.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2087.247070, 1237.167968, 413.911010, 0.000000, 90.000000, 90.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2087.978027, 1236.508056, 413.911010, 0.000000, 90.000000, 0.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2087.146972, 1238.576049, 414.321014, 0.000000, 90.000000, 90.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2088.008056, 1237.494995, 414.321014, 0.000000, 90.000000, 0.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2083.434082, 1234.998046, 414.371002, 0.000000, 90.000000, 90.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2083.904052, 1238.348022, 414.371002, 0.000000, 90.000000, 90.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(19355, 2087.136962, 1237.114990, 414.740997, 0.000000, 0.000000, 90.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(19355, 2087.136962, 1236.823974, 414.740997, 0.000000, 0.000000, 90.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18763, 2088.666992, 1239.572021, 414.772003, 178.199996, 0.000000, 0.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2086.925048, 1242.206054, 414.740997, 0.000000, 0.000000, 90.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2083.812988, 1239.911010, 414.740997, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(19935, 2083.601074, 1233.038940, 415.360992, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(19935, 2083.601074, 1235.459960, 415.360992, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(19935, 2083.361083, 1234.229980, 415.360992, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(19935, 2084.000976, 1236.149047, 415.170989, 0.000000, 0.000000, 90.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2082.864013, 1242.566040, 414.740997, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2088.083984, 1242.566040, 414.740997, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2082.864013, 1242.566040, 417.390991, 0.000000, 90.000000, 0.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2083.812988, 1241.052001, 414.740997, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(11737, 2085.988037, 1235.224975, 414.670989, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 3643, "lachempipe", "Alumox64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(19939, 2085.478027, 1232.151977, 414.270996, 0.000000, 0.000000, 90.000000, -1, -1, -1), 0, 16150, "ufo_bar", "black32", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2081.424072, 1229.963989, 414.740997, 0.000000, 0.000000, 90.000000, -1, -1, -1), 0, 18981, "none", "none", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2082.956054, 1230.776000, 413.911010, 0.000000, 90.000000, 0.000000, -1, -1, -1), 0, 18762, "none", "none", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(19468, 2084.096435, 1235.632690, 413.841003, 0.000000, 0.000000, 18.999998, -1, -1, -1), 0, 19468, "none", "none", -13408513);
	SetDynamicObjectMaterial(CreateDynamicObject(1650, 2083.457031, 1233.649047, 416.441009, 0.000000, 0.000000, -80.699996, -1, -1, -1), 0, 1650, "none", "none", -1659904);
	CreateDynamicObject(18633, 2083.202880, 1235.536010, 415.300994, 0.000000, 0.000000, -90.000000, -1, -1, -1);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2083.415039, 1233.530029, 415.510986, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 3267, "milbase", "redmetal", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(1650, 2083.440917, 1234.192993, 416.441009, 0.000000, 0.000000, -101.900001, -1, -1, -1), 0, 1650, "none", "none", -1659904);
	SetDynamicObjectMaterial(CreateDynamicObject(19564, 2083.452880, 1233.415039, 414.740997, 0.000000, 0.000000, -102.400001, -1, -1, -1), 0, 10810, "ap_build4e", "airportdanger", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2083.354980, 1233.020019, 415.510986, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 3267, "milbase", "redmetal", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19468, 2083.584960, 1235.536010, 414.941009, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 19468, "none", "none", -13408513);
	tempvar = CreateDynamicObject(2767, 2083.686035, 1233.949951, 414.885986, 0.000000, 0.000000, 90.000000, -1, -1, -1);
	SetDynamicObjectMaterial(tempvar, 0, 1214, "metal", "Alumox64", 0);
	SetDynamicObjectMaterial(tempvar, 1, 0, "none", "none", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2084.091064, 1235.626953, 415.441009, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 3267, "milbase", "redmetal", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2084.097167, 1235.626953, 415.430999, 90.000000, 0.000000, 90.000000, -1, -1, -1), 0, 3267, "milbase", "redmetal", 0);
	CreateDynamicObject(19622, 2085.441894, 1237.779052, 414.442993, 8.800000, 0.000000, 65.699996, -1, -1, -1);
	SetDynamicObjectMaterial(CreateDynamicObject(2601, 2085.753906, 1234.939941, 414.700988, 0.000000, 0.000000, 82.400001, -1, -1, -1), 0, 1212, "dyn_cash", "money_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2601, 2085.844970, 1235.017944, 414.700988, 0.000000, 0.000000, 82.400001, -1, -1, -1), 0, 1212, "dyn_cash", "money_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2601, 2085.736083, 1235.042968, 414.700988, 0.000000, 0.000000, 82.400001, -1, -1, -1), 0, 1212, "dyn_cash", "money_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2601, 2085.791015, 1235.217041, 414.700988, 0.000000, 0.000000, 82.400001, -1, -1, -1), 0, 1212, "dyn_cash", "money_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2601, 2085.792968, 1235.005004, 414.872009, 0.000000, 0.000000, 82.400001, -1, -1, -1), 0, 1212, "dyn_cash", "money_128", -16);
	CreateDynamicObject(19624, 2085.903320, 1236.514404, 414.807067, -30.000000, 0.000000, -1.000156, -1, -1, -1);
	CreateDynamicObject(1550, 2083.967041, 1241.506958, 414.080993, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(1550, 2083.967041, 1239.935058, 414.080993, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(1550, 2083.967041, 1240.426025, 414.080993, 0.000000, 0.000000, -108.199996, -1, -1, -1);
	CreateDynamicObject(1550, 2083.967041, 1240.916015, 414.080993, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(1550, 2083.967041, 1240.625976, 414.740997, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(19893, 2086.310058, 1235.276977, 414.610992, 0.000000, 0.000000, 127.900001, -1, -1, -1);
	CreateDynamicObject(19835, 2086.145019, 1235.527954, 414.710998, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(2726, 2085.497070, 1232.113037, 414.610992, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(1485, 2085.472900, 1232.113037, 414.716003, 0.000000, -81.400001, 0.000000, -1, -1, -1);
	CreateDynamicObject(1510, 2085.487060, 1232.113037, 414.932006, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(1543, 2085.173095, 1232.147949, 414.281005, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(1544, 2085.702880, 1231.998046, 414.281005, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(1544, 2084.791992, 1231.796997, 413.730987, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(1543, 2085.873046, 1232.297973, 414.281005, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(19586, 2086.425048, 1237.036010, 415.571014, 90.000000, 0.000000, 180.000000, -1, -1, -1);
	CreateDynamicObject(19898, 2083.536132, 1239.337280, 414.735351, 0.000000, 0.000000, 2.800027, -1, -1, -1);
	CreateDynamicObject(11718, 2085.797119, 1237.354003, 414.832000, 0.000000, 0.000000, -147.600006, -1, -1, -1);
	CreateDynamicObject(11743, 2087.314941, 1239.745971, 414.790985, 0.000000, 0.000000, -85.300003, -1, -1, -1);
	CreateDynamicObject(18696, 2083.664062, 1232.989013, 413.321990, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	SetDynamicObjectMaterial(CreateDynamicObject(1644, 2083.743896, 1232.667968, 415.002014, 90.000000, 90.000000, 62.900001, -1, -1, -1), 0, 2923, "bottle_bank", "recycle", 0);
	tempvar = CreateDynamicObject(2711, 2083.544921, 1232.733032, 414.920989, 180.000000, 90.000000, -90.000000, -1, -1, -1);
	SetDynamicObjectMaterial(tempvar, 0, 4821, "union_las", "bluemetal03", -16);
	SetDynamicObjectMaterial(tempvar, 1, 4821, "union_las", "bluemetal03", -16);
	CreateDynamicObject(2711, 2083.514892, 1233.022949, 414.921997, 180.000000, 90.000000, 90.000000, -1, -1, -1);
	tempvar = CreateDynamicObject(19847, 2083.769042, 1233.052978, 415.092010, 90.000000, 0.000000, -142.100006, -1, -1, -1);
	SetDynamicObjectMaterial(tempvar, 0, 19847, "none", "none", -11403060);
	SetDynamicObjectMaterial(tempvar, 1, 19847, "none", "none", -10053223);
	SetDynamicObjectMaterial(CreateDynamicObject(19847, 2083.694091, 1232.819946, 415.092010, 90.000000, 0.000000, 180.000000, -1, -1, -1), 0, 19847, "none", "none", -11403060);
	CreateDynamicObject(18673, 2084.752929, 1231.767944, 415.190002, 90.000000, 0.000000, -142.100006, -1, -1, -1);
	CreateDynamicObject(18673, 2084.687988, 1231.526977, 415.190002, 90.000000, 0.000000, -142.100006, -1, -1, -1);
	CreateDynamicObject(18699, 2083.543945, 1232.878051, 416.592010, 0.000000, 180.000000, 0.000000, -1, -1, -1);
	SetDynamicObjectMaterial(CreateDynamicObject(2703, 2083.717041, 1235.213989, 414.881011, -90.599998, 1.500000, -21.100000, -1, -1, -1), 1, 16150, "ufo_bar", "GEwhite1_64", -16);
	CreateDynamicObject(2711, 2083.613037, 1235.055053, 414.903991, 180.000000, 108.500000, -129.699996, -1, -1, -1);
	SetDynamicObjectMaterialText(CreateDynamicObject(19998, 2083.759033, 1234.977050, 414.981994, 0.000000, 0.000000, 13.699999, -1, -1, -1), 0, "Caustic\nSoda", 130, "Arial", 80, 1, -1, -13400577, 1);
	SetDynamicObjectMaterialText(CreateDynamicObject(19998, 2083.686035, 1234.869018, 414.981994, 0.000000, 0.000000, -33.799999, -1, -1, -1), 0, "Caustic\nSoda", 130, "Arial", 80, 1, -1, -13400577, 1);
	SetDynamicObjectMaterialText(CreateDynamicObject(19573, 2083.489990, 1234.743041, 414.821014, 0.000000, 0.000000, 97.900001, -1, -1, -1), 0, "Caustic\nSoda", 130, "Arial", 80, 1, -1, -13400577, 1);
	CreateDynamicObject(918, 2083.545898, 1233.779052, 414.091003, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(2709, 2083.438964, 1233.334960, 415.641998, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(2709, 2083.438964, 1234.666015, 415.641998, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	SetDynamicObjectMaterialText(CreateDynamicObject(2709, 2083.581054, 1233.479003, 415.020996, 0.000000, 0.000000, 114.099998, -1, -1, -1), 0, "\nAcid", 130, "Arial", 60, 1, -1, -52429, 1);
	SetDynamicObjectMaterialText(CreateDynamicObject(19173, 2083.282958, 1234.025024, 415.428009, 0.000000, 0.000000, 90.000000, -1, -1, -1), 0, "Hydrogen Chloride", 120, "Cambria", 25, 1, -1659904, 0, 1);
	SetDynamicObjectMaterial(CreateDynamicObject(4251, 2091.709960, 1287.334960, 417.532012, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 16102, "des_cen", "sandgrnd128", -47);
	CreateDynamicObject(1501, 2087.672119, 1232.848999, 413.740997, 0.000000, 0.000000, 90.000000, -1, -1, -1);
	CreateDynamicObject(650, 2095.751953, 1233.462036, 414.432006, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(650, 2095.751953, 1239.457031, 413.170989, 0.000000, 0.000000, -177.899993, -1, -1, -1);
	CreateDynamicObject(650, 2093.300048, 1229.050048, 413.242004, 0.000000, 0.000000, 121.500000, -1, -1, -1);
	CreateDynamicObject(761, 2094.455078, 1232.761962, 414.190002, 0.000000, -17.399999, 0.000000, -1, -1, -1);
	CreateDynamicObject(761, 2094.968994, 1238.645996, 413.640014, 0.000000, -17.399999, 0.000000, -1, -1, -1);
	CreateDynamicObject(761, 2093.669921, 1228.869018, 413.996002, 0.000000, -17.399999, 0.000000, -1, -1, -1);
	SetDynamicObjectMaterial(CreateDynamicObject(2725, 2086.004882, 1235.267944, 414.180999, 0.000000, 0.000000, 0.000000, -1, -1, -1), 2, 1637, "od_beachstuff", "wood02", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(1805, 2085.501953, 1232.139038, 414.010986, 0.000000, 0.000000, 0.000000, -1, -1, -1), 1, 0, "none", "none", 0);
	SetDynamicObjectMaterialText(CreateDynamicObject(19816, 2083.188964, 1234.208007, 415.140991, 0.000000, 0.000000, 90.900001, -1, -1, -1), 1, "Hydrogen Chloride", 130, "Impact", 32, 1, -16777216, -3355648, 1);
	SetDynamicObjectMaterialText(CreateDynamicObject(19816, 2083.199951, 1234.027954, 415.147003, -13.300000, 8.500000, 50.799999, -1, -1, -1), 1, "Hydrogen Chloride", 130, "Impact", 32, 1, -16777216, -3355648, 1);
	SetDynamicObjectMaterialText(CreateDynamicObject(19816, 2083.290039, 1234.438964, 415.118011, -18.000000, -27.799999, 14.800000, -1, -1, -1), 1, "Hydrogen Chloride", 130, "Impact", 32, 1, -16777216, -3355648, 1);
	CreateDynamicObject(19813, 2083.179931, 1233.718017, 415.031005, 0.000000, 0.000000, 90.000000, -1, -1, -1);
	SetDynamicObjectMaterialText(CreateDynamicObject(2709, 2083.638916, 1233.254028, 415.020996, 0.000000, 0.000000, 125.300003, -1, -1, -1), 0, "\nAcid", 130, "Arial", 60, 1, -1, -52429, 1);
	CreateDynamicObject(19996, 2087.200195, 1241.644042, 413.744812, 0.000000, 0.000000, -71.600059, -1, -1, -1);
	CreateDynamicObject(935, 2087.174072, 1237.535034, 415.341003, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	tempvar = CreateDynamicObject(14385, 2085.448974, 1237.312988, 415.316986, 0.000000, 0.000000, 0.000000, -1, -1, -1, .priority = 9999);
	SetDynamicObjectMaterial(tempvar, 0, 8548, "traintrafficsign", "ws_greymetal", 0);
	SetDynamicObjectMaterial(tempvar, 5, 8548, "traintrafficsign", "ws_greymetal", 0);
	SetDynamicObjectMaterial(tempvar, 6, 8548, "traintrafficsign", "ws_greymetal", 0);
	SetDynamicObjectMaterial(tempvar, 8, 14385, "trailerkb", "tr_floor2", 0);
	SetDynamicObjectMaterial(tempvar, 9, 14385, "trailerkb", "tr_floor2", 0);
	SetDynamicObjectMaterial(tempvar, 1, 9292, "sfn_crashbar", "Metalox64", 0);
	SetDynamicObjectMaterial(tempvar, 2, 9292, "sfn_crashbar", "Metalox64", 0);
	SetDynamicObjectMaterial(tempvar, 3, 9292, "sfn_crashbar", "Metalox64", 0);
	SetDynamicObjectMaterial(tempvar, 4, 11631, "mp_ranchcut", "mpCJ_Black_metal", 0);
	SetDynamicObjectMaterial(tempvar, 7, 5418, "idlewood3_lae", "Bow_Abattoir_Conc2", 0);
	SetDynamicObjectMaterial(tempvar, 13, 5418, "idlewood3_lae", "Bow_Abattoir_Conc2", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19602, 2083.821044, 1234.562988, 414.915008, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	CreateDynamicObject(19585, 2083.819091, 1234.781982, 415.066009, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(18702, 2083.809082, 1232.973999, 414.815002, -90.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(18634, 2087.093017, 1239.150024, 414.825012, 0.000000, 90.000000, -62.099998, -1, -1, -1);
	CreateDynamicObject(2849, 2087.177978, 1238.572998, 414.795013, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(1575, 2086.356933, 1237.307983, 414.725006, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	SetDynamicObjectMaterial(CreateDynamicObject(19602, 2086.262939, 1237.764038, 414.785003, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19602, 2086.353027, 1237.813964, 414.785003, 0.000000, 0.000000, 0.000000, -1, -1, -1), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	CreateDynamicObject(935, 2083.721923, 1236.785034, 415.341003, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	SetDynamicObjectMaterial(CreateDynamicObject(14638, 2086.785888, 1242.120971, 413.684997, 0.000000, 0.000000, 90.000000, -1, -1, -1), 0, 13296, "sw_roadgas", "shitydoor1_256", 0);
	CreateDynamicObject(18981, 2081.406005, 1233.490356, 414.745422, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(918, 2083.564941, 1234.253784, 414.095031, 0.000000, 0.000000, 30.300241, -1, -1, -1);
	CreateDynamicObject(19871, 2083.577148, 1234.277709, 413.835052, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(19871, 2083.577148, 1233.787231, 413.835052, 0.000000, 0.000000, 0.000000, -1, -1, -1);
	CreateDynamicObject(19813, 2083.200195, 1233.699584, 415.045593, 0.000000, 0.000000, 90.000000, -1, -1, -1);
 
    //meth lab
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2028.689208, 1006.302368, 1508.741577, 0.000000, 90.000000, 0.000000), 0, 8954, "vgsespras", "sf_spray_floor2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2041.501098, 1011.145812, 1511.241577, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2041.487182, 1001.400817, 1498.609985, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2046.777465, 1013.397705, 1504.241577, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2045.787475, 1013.395141, 1498.609985, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2028.501098, 999.136352, 1500.741577, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2028.510009, 999.138793, 1498.609985, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2028.501098, 999.136352, 1516.243286, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2016.488647, 999.136352, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2022.738647, 999.136352, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2028.988647, 999.136352, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2035.238647, 999.136352, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2028.775390, 998.625549, 1503.342285, 0.000000, 0.000000, 90.000000), 0, 12814, "factorycunte", "inwindow1shdw", -272);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2040.499877, 999.136352, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2039.499877, 999.136352, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2029.988647, 999.136352, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2034.238647, 999.136352, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2027.988647, 999.136352, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2023.738647, 999.136352, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2017.488647, 999.136352, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2021.738647, 999.136352, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2046.780395, 1013.397155, 1497.609985, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2041.491088, 1001.396789, 1497.609985, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2028.510009, 999.136779, 1497.609985, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2039.319580, 1003.124084, 1520.325683, 0.000000, 45.000000, 90.000000), 0, 3925, "weemap", "corrRoof_64HV", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2039.319580, 1009.615722, 1520.099365, 0.000000, 45.000000, -90.000000), 0, 3925, "weemap", "corrRoof_64HV", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2029.709716, 1009.615722, 1520.099365, 0.000000, 45.000000, -90.000000), 0, 3925, "weemap", "corrRoof_64HV", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2020.109985, 1009.615722, 1520.099365, 0.000000, 45.000000, -90.000000), 0, 3925, "weemap", "corrRoof_64HV", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2029.729980, 1003.124084, 1520.325683, 0.000000, 45.000000, 90.000000), 0, 3925, "weemap", "corrRoof_64HV", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2020.110473, 1003.124084, 1520.325683, 0.000000, 45.000000, 90.000000), 0, 3925, "weemap", "corrRoof_64HV", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2015.801391, 1011.145812, 1511.241577, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2015.848388, 1001.400817, 1498.609985, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2015.848388, 1001.400817, 1498.609985, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2009.557617, 1012.937255, 1504.241577, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2010.479248, 1012.920593, 1498.609985, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2010.489257, 1012.911132, 1498.609985, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2026.576538, 1013.397705, 1525.533447, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2036.482177, 1007.254150, 1519.364746, 0.000000, 90.000000, 90.000000), 0, 3925, "weemap", "corrRoof_64HV", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2031.741943, 1006.733642, 1524.545288, 0.000000, 0.000000, 0.000000), 0, 3925, "weemap", "corrRoof_64HV", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2018.651000, 1007.254150, 1519.364746, 0.000000, 90.000000, 90.000000), 0, 3925, "weemap", "corrRoof_64HV", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2023.400512, 1006.733642, 1524.545288, 0.000000, 0.000000, 0.000000), 0, 3925, "weemap", "corrRoof_64HV", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2633, 2039.845214, 1011.752807, 1510.651977, 0.000000, 0.000000, 90.000000), 1, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2633, 2039.845214, 1007.493408, 1510.651977, 0.000000, 0.000000, 90.000000), 1, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(8615, 2036.733032, 1004.448486, 1510.541870, 0.000000, 0.000000, 0.000000), 2, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	CreateDynamicObject(1498, 2040.998657, 1010.675903, 1512.267456, 0.000000, 0.000000, 90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2033.787719, 1013.405700, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	CreateDynamicObject(5422, 2031.233154, 1013.463684, 1511.232543, 0.000000, 0.000000, 90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2028.626953, 1013.405700, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2027.656005, 1012.935852, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2022.476196, 1012.935852, 1504.234619, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	CreateDynamicObject(5422, 2025.063720, 1012.833129, 1511.232543, 0.000000, 0.000000, 90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2027.649414, 1012.931152, 1508.600219, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2027.669433, 1012.921142, 1508.600219, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2028.630371, 1013.401611, 1508.600219, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2028.630371, 1013.401611, 1508.600219, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2027.669433, 1012.921142, 1508.600219, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2027.649414, 1012.931152, 1508.600219, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2045.787475, 1013.395141, 1498.609985, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2031.568725, 1006.237304, 1521.089233, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2027.738891, 1006.237304, 1521.089233, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2370, 2020.419799, 1006.553833, 1509.180541, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2019.848999, 1006.237304, 1517.108154, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2035.568725, 1006.237304, 1517.066528, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2035.568725, 1006.237304, 1513.417602, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2370, 2020.419799, 1005.223205, 1509.182495, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2027.738891, 1006.237304, 1516.639160, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2027.738891, 1006.237304, 1513.399902, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2031.568725, 1006.237304, 1516.548217, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2031.568725, 1006.237304, 1513.419677, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2019.848999, 1006.237304, 1513.417846, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2031.567749, 1006.235168, 1508.798583, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2031.567749, 1006.235168, 1508.798583, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2031.567749, 1006.235168, 1508.798583, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2027.736206, 1006.235168, 1508.798583, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2027.736206, 1006.235168, 1508.798583, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2027.736206, 1006.235168, 1508.798583, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2019.848632, 1006.235168, 1508.798583, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2019.848632, 1006.235168, 1508.798583, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2019.848632, 1006.235168, 1508.798583, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2035.568237, 1006.235168, 1508.798583, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2035.568237, 1006.235168, 1508.798583, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2035.568237, 1006.235168, 1508.798583, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	CreateDynamicObject(14452, 2027.713989, 1010.086791, 1518.943359, 0.000000, 180.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(3675, 2040.018920, 999.878479, 1518.102905, 0.000000, 180.000000, 180.000000), 0, 12923, "sw_block05", "dustyconcrete", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(3675, 2034.767333, 999.878479, 1518.102905, 0.000000, 180.000000, 180.000000), 0, 12923, "sw_block05", "dustyconcrete", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(3675, 2028.936645, 999.878479, 1518.102905, 0.000000, 180.000000, 180.000000), 0, 12923, "sw_block05", "dustyconcrete", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(3675, 2022.636596, 999.878479, 1518.102905, 0.000000, 180.000000, 180.000000), 0, 12923, "sw_block05", "dustyconcrete", -16);
	CreateDynamicObject(2986, 2040.951293, 1002.149475, 1509.440795, 0.000000, 90.000000, 0.000000);
	CreateDynamicObject(2986, 2040.951293, 1000.698364, 1509.440795, 0.000000, 90.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2022.788330, 999.686401, 1513.438354, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2029.080688, 999.686401, 1513.438354, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2034.912719, 999.686401, 1513.438354, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2960, 2040.159057, 999.686401, 1513.438354, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2370, 2018.528930, 1000.043395, 1509.180541, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2370, 2019.999389, 1000.043395, 1509.182495, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2370, 2022.528808, 1000.043395, 1509.180541, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2370, 2023.988159, 1000.043395, 1509.180541, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1989, 2026.153198, 1000.084838, 1509.200561, 0.000000, 0.000000, 180.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(1989, 2027.003540, 1000.084838, 1509.200561, 0.000000, 0.000000, 180.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(1989, 2026.153198, 1000.084838, 1509.200561, 0.000000, 0.000000, 180.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(1989, 2027.003540, 1000.084838, 1509.200561, 0.000000, 0.000000, 180.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	CreateDynamicObject(925, 2040.148803, 1011.698486, 1510.211547, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(930, 2038.429809, 1012.073608, 1509.721069, 0.000000, 0.000000, 47.400001);
	CreateDynamicObject(925, 2036.187500, 1012.028625, 1510.211547, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1431, 2039.845825, 1009.433044, 1509.801269, 0.000000, 0.000000, 122.299980);
	CreateDynamicObject(19273, 2033.723510, 1012.949462, 1510.941528, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19273, 2022.542968, 1012.469055, 1510.941528, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(3633, 2039.767822, 1004.254272, 1509.751098, 0.000000, 0.000000, 43.399997);
	CreateDynamicObject(3630, 2044.180175, 1006.730957, 1510.732055, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1789, 2032.463989, 1006.492919, 1509.811157, 0.000000, 0.000000, 21.799999);
	CreateDynamicObject(2870, 2032.390869, 1006.539855, 1510.201538, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(918, 2033.457641, 1006.980041, 1509.600952, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2888, 2029.811645, 1006.631713, 1510.241577, -90.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(1347, 2027.982055, 1006.778320, 1509.761108, 0.000000, 0.000000, 0.000000), 0, 17934, "coochieghous", "aluminiumbands256", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1347, 2027.982788, 1006.778320, 1510.842163, 0.000000, 0.000000, 0.000000), 0, 17934, "coochieghous", "aluminiumbands256", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1347, 2027.982788, 1006.778320, 1511.932495, 0.000000, 0.000000, 0.000000), 0, 17934, "coochieghous", "aluminiumbands256", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1347, 2027.352172, 1006.778320, 1510.842163, 0.000000, 90.000000, 0.000000), 0, 17934, "coochieghous", "aluminiumbands256", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1347, 2026.261230, 1006.778320, 1510.842163, 0.000000, 90.000000, 0.000000), 0, 17934, "coochieghous", "aluminiumbands256", -16);
	CreateDynamicObject(18716, 2027.996582, 1006.854858, 1511.781860, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(1472, 2030.792358, 1007.928039, 1509.601318, 0.000000, 0.000000, 118.899833), 0, 16150, "ufo_bar", "GEwhite1_64", -272);
	SetDynamicObjectMaterial(CreateDynamicObject(2331, 2026.310668, 1006.221252, 1509.460937, 0.000000, 0.000000, 0.000000), 0, 3673, "xrf_refineryla", "Metal1_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2002, 2034.643188, 1009.691528, 1509.230834, 0.000000, 0.000000, 0.000000), 0, 16644, "a51_detailstuff", "aluminiumbands256", -16);
	CreateDynamicObject(3386, 2028.808349, 1006.571228, 1509.080444, 0.000000, 0.000000, 113.599983);
	CreateDynamicObject(1789, 2028.260375, 1000.051147, 1509.811157, 0.000000, 0.000000, -4.300001);
	SetDynamicObjectMaterial(CreateDynamicObject(1989, 2029.863769, 999.804565, 1509.200561, 0.000000, 0.000000, 180.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(1989, 2030.774047, 999.804565, 1509.200561, 0.000000, 0.000000, 180.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(1989, 2030.774047, 999.804565, 1509.200561, 0.000000, 0.000000, 180.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(1989, 2029.863769, 999.804565, 1509.200561, 0.000000, 0.000000, 180.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -264093111);
	SetDynamicObjectMaterial(CreateDynamicObject(2370, 2033.040527, 1000.043395, 1509.180541, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2370, 2034.491210, 1000.043395, 1509.180541, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2063, 2016.634399, 1011.011901, 1510.101440, 0.000000, 0.000000, 90.000000), 1, 1675, "wshxrefhse", "greygreensubuild_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2063, 2016.634399, 1005.931396, 1510.962280, 0.000000, 0.000000, 90.000000), 1, 1675, "wshxrefhse", "greygreensubuild_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2063, 2016.634399, 1005.931396, 1509.240600, 0.000000, 0.000000, 90.000000), 1, 1675, "wshxrefhse", "greygreensubuild_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2063, 2016.634399, 1008.472045, 1511.442382, 0.000000, 0.000000, 90.000000), 1, 1675, "wshxrefhse", "greygreensubuild_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2063, 2016.634399, 1008.472045, 1510.152221, 0.000000, 0.000000, 90.000000), 1, 1675, "wshxrefhse", "greygreensubuild_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2063, 2016.634399, 1003.391296, 1510.101440, 0.000000, 0.000000, 90.000000), 1, 1675, "wshxrefhse", "greygreensubuild_128", 0);
	CreateDynamicObject(11713, 2017.978271, 1012.397766, 1510.952270, 0.000000, 0.000000, -90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(18763, 2031.328369, 1012.220642, 1507.271972, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19737, 2030.654785, 1012.133544, 1508.013305, 0.000000, 90.000000, 0.000000), 0, 914, "industrialext", "cj_chromepipe", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19737, 2032.026000, 1012.133544, 1508.023315, 0.000000, 90.000000, 180.000000), 0, 914, "industrialext", "cj_chromepipe", -16);
	CreateDynamicObject(18735, 2031.451660, 1011.602539, 1510.832153, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(3675, 2027.663085, 1011.572937, 1510.077514, 0.000000, 0.000000, 0.000000), 0, 3643, "lachempipe", "Alumox64", -1009548);
	SetDynamicObjectMaterial(CreateDynamicObject(3675, 2032.550659, 1012.091064, 1513.807861, 0.000000, 180.000000, 109.099998), 0, 3643, "lachempipe", "Alumox64", -1009548);
	SetDynamicObjectMaterial(CreateDynamicObject(3675, 2028.145629, 1007.613464, 1519.326660, 0.000000, 0.000000, -9.999998), 0, 3643, "lachempipe", "Alumox64", -1009548);
	CreateDynamicObject(2479, 2033.403442, 999.951721, 1509.580932, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2479, 2033.823852, 1000.631835, 1509.580932, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19893, 2034.454589, 1000.704467, 1510.011352, 0.000000, 0.000000, -161.400039);
	CreateDynamicObject(2190, 2034.997924, 999.806823, 1510.011352, 0.000000, 0.000000, 180.000000);
	CreateDynamicObject(2983, 2031.308715, 1011.079772, 1510.581909, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2002, 2019.783203, 998.468200, 1510.361694, 0.000000, 90.000000, 90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(1370, 2022.496948, 999.997863, 1510.541870, 0.000000, 0.000000, 61.499996), 0, 1370, "CJ_GAS_CAN", "cj_exp_props", -251);
	SetDynamicObjectMaterial(CreateDynamicObject(1579, 2023.737915, 1000.853393, 1509.971313, 0.000000, 0.000000, 0.000000), 0, 1579, "dyn_drugs", "drugs6", -4012);
	CreateDynamicObject(2057, 2024.584838, 1000.845642, 1510.181518, 0.000000, 0.000000, 19.399999);
	SetDynamicObjectMaterial(CreateDynamicObject(1370, 2018.412719, 999.893798, 1510.541870, 0.000000, 0.000000, 61.499996), 0, 1370, "CJ_GAS_CAN", "cj_exp_props", -251);
	CreateDynamicObject(2870, 2020.933959, 1000.380249, 1510.011352, 0.000000, 0.000000, 70.900016);
	CreateDynamicObject(2742, 2019.374145, 999.767517, 1510.692016, 0.000000, 0.000000, 180.000000);
	CreateDynamicObject(19468, 2021.415039, 1000.554992, 1509.340698, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19087, 2021.058105, 1000.471679, 1510.241699, 21.800003, 0.000000, -83.400001);
	CreateDynamicObject(19816, 2020.968994, 1000.226745, 1510.281616, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2726, 2020.809326, 1000.448547, 1509.370971, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18693, 2020.947265, 1000.478393, 1508.249633, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18693, 2020.443237, 1000.286437, 1507.988769, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(1588, 2020.412719, 1000.177001, 1509.080566, 0.000000, 0.000000, 0.000000), 1, 16644, "a51_detailstuff", "aluminiumbands256", -16);
	CreateDynamicObject(1627, 2020.620971, 999.537536, 1510.481689, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(19893, 2018.422119, 1000.819335, 1510.031372, 0.000000, 0.000000, 149.799972);
	CreateDynamicObject(18633, 2020.741943, 1000.376220, 1510.471801, 0.000000, 0.000000, 121.400024);
	SetDynamicObjectMaterial(CreateDynamicObject(19621, 2019.945800, 1000.200317, 1510.241577, 0.000000, 0.000000, -77.899993), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	CreateDynamicObject(18702, 2019.846557, 1000.194030, 1508.620239, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2352, 2020.015991, 1000.193298, 1510.090820, 90.299888, 0.000000, -77.699935);
	CreateDynamicObject(2352, 2020.103759, 1000.213562, 1510.092407, 90.299888, 0.000000, 101.800079);
	CreateDynamicObject(2351, 2020.205322, 999.748840, 1510.011352, 0.000000, 0.000000, -90.200042);
	CreateDynamicObject(19919, 2019.899291, 999.834106, 1508.870483, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(2767, 2019.737670, 1000.850097, 1510.031372, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "metalic128", -16);
	CreateDynamicObject(18729, 2019.406005, 998.846069, 1509.031250, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(938, 2019.393798, 999.328918, 1510.101440, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(1319, 2018.953857, 999.799682, 1510.800781, 4.999997, 97.899978, -19.199998);
	CreateDynamicObject(2711, 2019.313232, 1000.285400, 1510.120849, 0.000000, -100.899955, 114.600051);
	CreateDynamicObject(1619, 2019.131591, 1000.530151, 1509.991333, 0.000000, 90.000000, 23.299993);
	CreateDynamicObject(2192, 2019.432861, 1000.140014, 1509.971313, 0.000000, 0.000000, -25.699949);
	CreateDynamicObject(18875, 2019.234375, 1000.768249, 1510.081420, 0.000000, 0.000000, 174.699890);
	CreateDynamicObject(18644, 2018.885253, 1000.630249, 1510.071411, 0.000000, 90.000000, 103.499961);
	CreateDynamicObject(2750, 2019.543334, 1000.080261, 1510.071411, 0.000000, 0.000000, 126.200027);
	CreateDynamicObject(2002, 2023.783203, 998.468200, 1510.361694, 0.000000, 90.000000, 90.000000);
	CreateDynamicObject(2870, 2024.933959, 1000.380249, 1510.011352, 0.000000, 0.000000, 70.900016);
	CreateDynamicObject(2742, 2023.374145, 999.767517, 1510.692016, 0.000000, 0.000000, 180.000000);
	CreateDynamicObject(19468, 2025.415039, 1000.554992, 1509.340698, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19087, 2025.058105, 1000.471679, 1510.241699, 21.800003, 0.000000, -83.400001);
	CreateDynamicObject(19816, 2024.968994, 1000.226745, 1510.281616, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2726, 2024.809326, 1000.448547, 1509.370971, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18693, 2024.947265, 1000.478393, 1508.249633, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18693, 2024.443237, 1000.286437, 1507.988769, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(1588, 2024.412719, 1000.177001, 1509.080566, 0.000000, 0.000000, 0.000000), 1, 16644, "a51_detailstuff", "aluminiumbands256", -16);
	CreateDynamicObject(1627, 2024.620971, 999.537536, 1510.481689, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(19893, 2022.422119, 1000.819335, 1510.031372, 0.000000, 0.000000, 149.799972);
	CreateDynamicObject(18633, 2024.741943, 1000.376220, 1510.471801, 0.000000, 0.000000, 121.400024);
	SetDynamicObjectMaterial(CreateDynamicObject(19621, 2023.945800, 1000.200317, 1510.241577, 0.000000, 0.000000, -77.899993), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	CreateDynamicObject(18702, 2023.846557, 1000.194030, 1508.620239, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2352, 2024.015991, 1000.193298, 1510.090820, 90.299888, 0.000000, -77.699935);
	CreateDynamicObject(2352, 2024.103759, 1000.213562, 1510.092407, 90.299888, 0.000000, 101.800079);
	CreateDynamicObject(2351, 2024.205322, 999.748840, 1510.011352, 0.000000, 0.000000, -90.200042);
	CreateDynamicObject(19919, 2023.899291, 999.834106, 1508.870483, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(2767, 2023.737670, 1000.850097, 1510.031372, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "metalic128", -16);
	CreateDynamicObject(18729, 2023.406005, 998.846069, 1509.031250, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(938, 2023.393798, 999.328918, 1510.101440, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(1319, 2022.953857, 999.799682, 1510.800781, 4.999997, 97.899978, -19.199998);
	CreateDynamicObject(2711, 2023.313232, 1000.285400, 1510.120849, 0.000000, -100.899955, 114.600051);
	CreateDynamicObject(1619, 2023.131591, 1000.530151, 1509.991333, 0.000000, 90.000000, 23.299993);
	CreateDynamicObject(2192, 2023.432861, 1000.140014, 1509.971313, 0.000000, 0.000000, -25.699949);
	CreateDynamicObject(18875, 2023.234375, 1000.768249, 1510.081420, 0.000000, 0.000000, 174.699890);
	CreateDynamicObject(18644, 2022.885253, 1000.630249, 1510.071411, 0.000000, 90.000000, 103.499961);
	CreateDynamicObject(2750, 2023.543334, 1000.080261, 1510.071411, 0.000000, 0.000000, 126.200027);
	CreateDynamicObject(2057, 2020.595703, 1000.850830, 1510.181518, 0.000000, 0.000000, 19.399999);
	CreateDynamicObject(1348, 2016.248046, 1003.853149, 1511.232543, 90.000000, 90.000000, 0.000000);
	CreateDynamicObject(1218, 2016.989746, 1000.806274, 1509.701049, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1218, 2016.789550, 1001.646606, 1509.701049, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2891, 2016.560424, 1005.011962, 1510.371704, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2891, 2016.642822, 1005.628051, 1510.371704, 0.000000, 0.000000, 140.100006);
	CreateDynamicObject(2891, 2017.157958, 1006.030456, 1509.268920, 0.000000, 0.000000, 23.399974);
	CreateDynamicObject(3026, 2016.382446, 1011.936401, 1510.871582, 0.000000, -90.000000, 90.000000);
	CreateDynamicObject(3026, 2016.382446, 1011.516357, 1510.871582, 0.000000, -90.000000, 90.000000);
	CreateDynamicObject(3026, 2016.382446, 1010.025268, 1510.871582, 0.000000, -90.000000, 90.000000);
	CreateDynamicObject(3026, 2016.382446, 1010.945983, 1510.871582, 0.000000, -90.000000, 90.000000);
	CreateDynamicObject(2192, 2016.811401, 1007.125305, 1512.213012, 0.000000, 0.000000, -123.399925);
	CreateDynamicObject(2192, 2016.916137, 1008.031982, 1512.213012, 0.000000, 0.000000, -42.799938);
	CreateDynamicObject(2192, 2016.980224, 1009.150146, 1512.213012, 0.000000, 0.000000, -93.299903);
	CreateDynamicObject(2192, 2016.935546, 1008.380554, 1512.213012, -0.800000, 0.000000, -99.799850);
	CreateDynamicObject(1370, 2017.311767, 1011.969665, 1509.741088, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2057, 2016.586425, 1002.620117, 1510.191528, 0.000000, 0.000000, -71.799987);
	CreateDynamicObject(2057, 2016.654663, 1004.074951, 1510.191528, 0.000000, 0.000000, -84.299995);
	SetDynamicObjectMaterial(CreateDynamicObject(2370, 2023.140502, 1005.223205, 1509.182495, 0.000000, 0.000000, 90.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2370, 2024.660522, 1005.223205, 1509.182495, 0.000000, 0.000000, 90.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2370, 2023.140502, 1006.633911, 1509.182495, 0.000000, 0.000000, 90.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2370, 2024.660766, 1006.633911, 1509.182495, 0.000000, 0.000000, 90.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2358, 2022.723632, 1007.184875, 1509.560913, 0.000000, 0.000000, 0.000000), 1, 1675, "wshxrefhse", "duskyblue_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2358, 2024.345092, 1007.184875, 1509.560913, 0.000000, 0.000000, 0.000000), 1, 1675, "wshxrefhse", "duskyblue_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2358, 2023.534423, 1006.574523, 1509.560913, 0.000000, 0.000000, 0.000000), 1, 1675, "wshxrefhse", "duskyblue_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2358, 2022.723632, 1005.393676, 1509.560913, 0.000000, 0.000000, 180.000000), 1, 1675, "wshxrefhse", "duskyblue_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2358, 2024.273803, 1005.393676, 1509.560913, 0.000000, 0.000000, 180.000000), 1, 1675, "wshxrefhse", "duskyblue_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2358, 2023.474365, 1005.994201, 1509.560913, 0.000000, 0.000000, 180.000000), 1, 1675, "wshxrefhse", "duskyblue_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2358, 2020.812622, 1005.242797, 1509.560913, 0.000000, 0.000000, 180.000000), 1, 1675, "wshxrefhse", "duskyblue_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2358, 2020.812622, 1005.913452, 1509.560913, 0.000000, 0.000000, 180.000000), 1, 1675, "wshxrefhse", "duskyblue_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2358, 2020.812622, 1005.593139, 1509.781127, 0.000000, 0.000000, 180.000000), 1, 1675, "wshxrefhse", "duskyblue_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2358, 2020.812622, 1006.312805, 1509.560913, 0.000000, 0.000000, 0.000000), 1, 1675, "wshxrefhse", "duskyblue_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2358, 2020.812622, 1006.963439, 1509.560913, 0.000000, 0.000000, 0.000000), 1, 1675, "wshxrefhse", "duskyblue_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(1327, 2024.163818, 1006.260375, 1510.021362, 0.000000, 90.000000, 0.000000), 1, 1675, "wshxrefhse", "greygreensubuild_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(1327, 2024.163818, 1006.260375, 1510.651977, 0.000000, 90.000000, 0.000000), 1, 1675, "wshxrefhse", "greygreensubuild_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(1327, 2024.163818, 1006.260375, 1511.282470, 0.000000, 90.000000, 0.000000), 1, 1675, "wshxrefhse", "greygreensubuild_128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(1327, 2024.163818, 1006.260375, 1511.912353, 0.000000, 90.000000, 0.000000), 1, 1675, "wshxrefhse", "greygreensubuild_128", 0);
	CreateDynamicObject(18673, 2023.655151, 1006.187194, 1510.817749, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18673, 2024.766235, 1006.187194, 1510.817749, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2023.667846, 1006.941467, 1511.252563, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2023.667846, 1005.590148, 1511.252563, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2023.667846, 1005.590148, 1511.102539, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2023.667846, 1006.941467, 1511.102539, 0.000000, 90.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1347, 2020.997314, 1006.918029, 1511.632934, 0.000000, 0.000000, 0.000000), 0, 3673, "xrf_refineryla", "Metal3_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1347, 2020.997314, 1006.918029, 1510.551879, 0.000000, 0.000000, 0.000000), 0, 3673, "xrf_refineryla", "Metal3_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1347, 2020.997314, 1005.578002, 1510.551879, 0.000000, 0.000000, 0.000000), 0, 3673, "xrf_refineryla", "Metal3_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1347, 2020.997314, 1005.578002, 1511.642700, 0.000000, 0.000000, 0.000000), 0, 3673, "xrf_refineryla", "Metal3_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1347, 2022.677001, 1006.258056, 1510.581665, 0.000000, 0.000000, 0.000000), 0, 3673, "xrf_refineryla", "Metal3_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1347, 2022.678955, 1006.260070, 1511.372436, 0.000000, 0.000000, 0.000000), 0, 3673, "xrf_refineryla", "Metal3_128", -16);
	CreateDynamicObject(18673, 2021.026245, 1006.909423, 1510.391113, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18673, 2021.026245, 1005.609008, 1510.391113, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1579, 2016.567504, 1007.569458, 1511.312622, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1579, 2016.567504, 1008.019775, 1511.312622, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1579, 2016.567504, 1009.259704, 1511.312622, 0.000000, 0.000000, 38.199989);
	CreateDynamicObject(1575, 2016.624389, 1007.599243, 1510.031372, 0.000000, 0.000000, -20.900003);
	CreateDynamicObject(1575, 2016.611083, 1008.213012, 1510.031372, 0.000000, 0.000000, 17.099996);
	CreateDynamicObject(1575, 2016.591796, 1008.720031, 1510.031372, 0.000000, 0.000000, -43.700000);
	SetDynamicObjectMaterial(CreateDynamicObject(1347, 2025.289550, 1006.638671, 1510.852172, 0.000000, 90.000000, 16.400001), 0, 17934, "coochieghous", "aluminiumbands256", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18763, 2031.166625, 1007.222534, 1507.609375, 0.000000, 0.000000, 36.799999), 0, 1676, "wshxrefpump", "metalic128", 1);
	CreateDynamicObject(11711, 2041.011230, 1011.489685, 1515.058959, 0.000000, 0.000000, 90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(19787, 2026.333496, 1006.432250, 1510.842041, 0.000000, 0.000000, 0.000000), 1, 9818, "ship_brijsfw", "ship_screen1sfw", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(3633, 2024.130004, 1006.212951, 1513.015136, 0.000000, 0.000000, 0.000000), 1, 1676, "wshxrefpump", "metalic128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19787, 2026.333496, 1007.152954, 1510.842041, 0.000000, 0.000000, 180.000000), 1, 9818, "ship_brijsfw", "ship_greenscreen1", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(18763, 2031.302856, 1012.281372, 1515.362548, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "of_key_256", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2024.347290, 1009.731811, 1501.046997, 14.499974, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "of_key_256", 1);
	CreateDynamicObject(19903, 2033.879882, 1010.754028, 1509.250610, 0.000000, 0.000000, -112.999984);
	CreateDynamicObject(2634, 2038.064453, 999.582336, 1510.692016, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(2002, 2020.286132, 1005.050476, 1508.800170, 0.000000, 0.000000, 0.000000), 0, 11081, "crackfacttanks_sfs", "cabin3", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(2002, 2020.286132, 1005.991394, 1508.800170, 0.000000, 0.000000, 0.000000), 0, 11081, "crackfacttanks_sfs", "cabin3", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(2002, 2020.286132, 1006.870666, 1508.800170, 0.000000, 0.000000, 0.000000), 0, 11081, "crackfacttanks_sfs", "cabin3", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18673, 2020.286132, 1007.140930, 1508.800170, 0.000000, 0.000000, 0.000000), 0, 11081, "crackfacttanks_sfs", "cabin3", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18673, 2020.286132, 1005.329833, 1508.800170, 0.000000, 0.000000, 0.000000), 0, 11081, "crackfacttanks_sfs", "cabin3", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18673, 2020.286132, 1006.270263, 1508.800170, 0.000000, 0.000000, 0.000000), 0, 11081, "crackfacttanks_sfs", "cabin3", 1);
	CreateDynamicObject(19816, 2023.468872, 1006.987060, 1510.261596, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19816, 2023.769165, 1007.127136, 1510.261596, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(918, 2022.314453, 1006.801879, 1510.381713, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1437, 2024.276489, 1008.314147, 1508.322021, -4.599997, 0.000000, 180.000000);
	CreateDynamicObject(3057, 2025.630249, 1007.336608, 1509.711059, 90.000000, 0.000000, 0.000000);
	CreateDynamicObject(19808, 2026.305664, 1006.058776, 1509.921264, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19273, 2019.488647, 1006.250244, 1510.912231, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(2057, 2022.987548, 1006.859375, 1510.191528, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19472, 2023.480468, 1007.599304, 1510.111450, 0.000000, 0.000000, 104.599990);
	CreateDynamicObject(19472, 2023.369018, 1007.353454, 1510.111450, 0.000000, 0.000000, 73.499992);
	CreateDynamicObject(2690, 2024.758178, 1005.125671, 1510.391723, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(918, 2023.214721, 1005.281005, 1510.381713, 0.000000, 0.000000, 0.000000), 0, 1370, "CJ_GAS_CAN", "cj_exp_props", -64512);
	SetDynamicObjectMaterial(CreateDynamicObject(918, 2022.844360, 1005.581298, 1510.381713, 0.000000, 0.000000, 0.000000), 0, 1370, "CJ_GAS_CAN", "cj_exp_props", -1032208);
	CreateDynamicObject(1279, 2022.414428, 1005.738098, 1510.299682, 0.000000, -53.499950, 63.300037);

	// Cocaine Lab
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2571.570312, -1274.891967, 1136.485595, 0.000000, 0.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, 2564.538330, -1279.412231, 1144.016235, 0.000000, 90.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2546.324218, -1292.352050, 1136.485595, 0.000000, 0.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2558.663574, -1292.306640, 1148.024291, 0.000000, 90.000000, 0.000000), 0, 916, "crates_n_stuffext", "CJ_SLATEDWOOD", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2551.663574, -1294.306640, 1142.224243, 0.000000, 0.000000, 0.000000), 0, 916, "crates_n_stuffext", "CJ_SLATEDWOOD", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2558.505126, -1279.406494, 1144.125000, 0.000000, 0.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2565.663574, -1294.306640, 1142.224243, 0.000000, 0.000000, 0.000000), 0, 916, "crates_n_stuffext", "CJ_SLATEDWOOD", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2555.701171, -1279.406494, 1144.125000, 0.000000, 0.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2552.897216, -1279.406494, 1144.125000, 0.000000, 0.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2550.093261, -1279.406494, 1144.125000, 0.000000, 0.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2547.289306, -1279.406494, 1144.125000, 0.000000, 0.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2553.640625, -1279.404541, 1147.677856, 0.000000, 90.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2554.551269, -1279.404541, 1143.155517, 0.000000, 90.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2544.812988, -1279.548095, 1144.064941, 0.000000, 0.000000, 90.000000), 0, 14412, "carter_block", "mp_carter_windows", -272);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2555.385986, -1279.548095, 1144.064941, 0.000000, 0.000000, 90.000000), 0, 14412, "carter_block", "mp_carter_windows", -272);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2558.200439, -1279.558105, 1144.064941, 0.000000, 0.000000, 90.000000), 0, 14412, "carter_block", "mp_carter_windows", -272);
	CreateDynamicObject(936, 2556.431884, -1286.327148, 1143.203735, 0.000000, 0.000000, 90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2560.392578, -1279.598144, 1144.064941, 0.000000, 0.000000, 90.000000), 0, 14412, "carter_block", "mp_carter_windows", -272);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2553.640625, -1279.402587, 1148.677856, 0.000000, 90.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	CreateDynamicObject(0, 2545.698974, -1287.666259, 1044.125000, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2558.663574, -1292.306640, 1142.224243, 0.000000, 90.000000, 0.000000), 0, 916, "crates_n_stuffext", "CJ_SLATEDWOOD", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2551.663574, -1286.306640, 1142.224243, 0.000000, 0.000000, 0.000000), 0, 916, "crates_n_stuffext", "CJ_SLATEDWOOD", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2565.663574, -1286.306640, 1142.224243, 0.000000, 0.000000, 0.000000), 0, 916, "crates_n_stuffext", "CJ_SLATEDWOOD", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2558.229492, -1303.827880, 1145.195678, 0.000000, 90.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2560.690185, -1303.827880, 1145.195678, 0.000000, 90.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2563.130615, -1303.827880, 1145.195678, 0.000000, 90.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2560.297851, -1303.827880, 1145.195678, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2557.275146, -1303.827880, 1145.195678, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19325, 2558.923339, -1303.833129, 1147.244384, 0.000000, 0.000000, 90.000000), 0, 5722, "sunrise01_lawn", "plainglass", -268435456);
	SetDynamicObjectMaterial(CreateDynamicObject(19325, 2555.202148, -1303.823120, 1141.902343, 90.000000, 0.000000, 90.000000), 0, 5722, "sunrise01_lawn", "plainglass", -268435456);
	SetDynamicObjectMaterial(CreateDynamicObject(19325, 2562.324707, -1303.833129, 1141.902343, 90.000000, 0.000000, 90.000000), 0, 5722, "sunrise01_lawn", "plainglass", -268435456);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2561.749267, -1303.827880, 1147.636718, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2555.815429, -1303.827880, 1147.636718, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2561.749267, -1303.827880, 1145.196289, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2555.815429, -1303.827880, 1145.195556, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2562.061523, -1303.827880, 1147.507812, 0.000000, 90.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2558.278808, -1303.827880, 1147.507812, 0.000000, 90.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2560.160644, -1303.827880, 1147.507812, 0.000000, 90.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2562.732177, -1303.827880, 1142.726074, 0.000000, 90.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2557.279541, -1303.827880, 1142.726074, 0.000000, 90.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2574.270996, -1304.294067, 1136.485595, 0.000000, 0.000000, 90.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2543.301025, -1304.294067, 1136.485595, 0.000000, 0.000000, 90.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	CreateDynamicObject(1499, 2557.276855, -1303.865844, 1142.693359, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1499, 2560.287841, -1303.865844, 1142.663330, 0.000000, 0.000000, 180.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2565.572021, -1316.311767, 1143.724243, 0.000000, 0.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2552.308837, -1316.311767, 1143.724243, 0.000000, 0.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2558.663574, -1317.306274, 1142.224243, 0.000000, 90.000000, 0.000000), 0, 916, "crates_n_stuffext", "CJ_SLATEDWOOD", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2558.663574, -1317.306274, 1148.034057, 0.000000, 90.000000, 0.000000), 0, 916, "crates_n_stuffext", "CJ_SLATEDWOOD", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2563.531982, -1315.052124, 1143.724243, 0.000000, 0.000000, 90.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, 2563.240234, -1279.408325, 1144.016235, 0.000000, 90.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2558.663574, -1282.306640, 1142.220336, 0.000000, 90.000000, 0.000000), 0, 916, "crates_n_stuffext", "CJ_SLATEDWOOD", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, 2562.496582, -1276.431396, 1144.016235, 0.000000, 90.000000, 90.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, 2562.496582, -1271.460449, 1144.016235, 0.000000, 90.000000, 90.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, 2565.468994, -1272.413330, 1144.016235, 0.000000, 90.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, 2570.440185, -1272.413330, 1144.016235, 0.000000, 90.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, 2571.575927, -1277.561889, 1144.016235, 0.000000, 90.000000, 90.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, 2571.575927, -1272.580810, 1144.016235, 0.000000, 90.000000, 90.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2575.417724, -1267.398315, 1146.289916, 0.000000, 90.000000, 0.000000), 0, 916, "crates_n_stuffext", "CJ_SLATEDWOOD", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, 2572.030517, -1279.408325, 1148.286499, 0.000000, 0.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, 2571.860351, -1279.406372, 1144.016235, 0.000000, 90.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	CreateDynamicObject(937, 2564.204589, -1286.319335, 1143.203735, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(937, 2553.091796, -1294.319213, 1143.203735, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(14439, 2563.472412, -1290.752319, 1149.026000, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(937, 2562.422851, -1286.319335, 1143.204223, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(937, 2553.091796, -1286.319335, 1143.203735, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(937, 2554.882812, -1286.319335, 1143.204223, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(936, 2560.905517, -1286.327148, 1143.203735, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(937, 2554.882812, -1294.319335, 1143.204223, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(936, 2556.431884, -1294.327148, 1143.203735, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(937, 2564.204589, -1294.319335, 1143.203735, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(937, 2562.422851, -1294.319335, 1143.204223, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(936, 2560.905517, -1294.327148, 1143.203735, 0.000000, 0.000000, -90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, 2571.570312, -1307.983520, 1136.485595, 0.000000, 0.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, 2571.571533, -1290.776367, 1144.064941, 0.000000, 0.000000, 0.000000), 0, 14412, "carter_block", "mp_carter_windows", -272);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2571.550292, -1292.773315, 1143.143554, 0.000000, 90.000000, 90.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2571.560302, -1292.773315, 1147.675659, 0.000000, 90.000000, 90.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18763, 2563.665771, -1294.337402, 1140.253906, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18763, 2561.165771, -1294.337402, 1140.255859, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18763, 2553.665283, -1294.337402, 1140.253906, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18763, 2556.165527, -1294.337402, 1140.255859, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18763, 2563.665771, -1286.356567, 1140.253906, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18763, 2561.193359, -1286.356567, 1140.255859, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18763, 2556.172363, -1286.356567, 1140.253906, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18763, 2553.656005, -1286.356567, 1140.255859, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	CreateDynamicObject(2063, 2563.649414, -1303.452758, 1143.584106, 0.000000, 0.000000, 180.000000);
	CreateDynamicObject(2063, 2566.649414, -1303.452758, 1143.584106, 0.000000, 0.000000, 180.000000);
	CreateDynamicObject(2063, 2569.721435, -1303.452758, 1143.584106, 0.000000, 0.000000, 180.000000);
	CreateDynamicObject(2063, 2553.907714, -1303.452758, 1143.584106, 0.000000, 0.000000, 180.000000);
	CreateDynamicObject(2063, 2551.077636, -1303.452758, 1143.584106, 0.000000, 0.000000, 180.000000);
	CreateDynamicObject(2063, 2548.218017, -1303.452758, 1143.584106, 0.000000, 0.000000, 180.000000);
	CreateDynamicObject(937, 2547.489501, -1297.378540, 1143.203735, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(937, 2547.489501, -1299.258300, 1143.203735, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(11709, 2570.638671, -1300.312255, 1143.403930, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(11709, 2570.638671, -1297.811279, 1143.403930, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(2063, 2547.105224, -1284.603027, 1143.584106, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2063, 2547.105224, -1281.681884, 1143.584106, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2063, 2547.105224, -1281.681884, 1144.444946, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2063, 2570.798828, -1284.603027, 1143.584106, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(2063, 2570.798828, -1281.742675, 1143.183715, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(923, 2564.985839, -1280.399902, 1143.614135, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(923, 2562.733398, -1280.599121, 1143.614135, 0.000000, 0.000000, -11.600000);
	CreateDynamicObject(1726, 2563.951904, -1277.548461, 1142.669311, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2311, 2565.420410, -1277.309204, 1142.699340, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(19814, 2563.007324, -1274.792724, 1143.890502, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(19317, 2563.971435, -1274.018676, 1143.457519, -14.600001, 0.000000, 0.000000);
	CreateDynamicObject(19616, 2564.276611, -1273.577148, 1142.699340, 0.000000, 0.000000, 17.899999);
	CreateDynamicObject(2230, 2571.271240, -1277.155273, 1142.719482, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(2010, 2563.348144, -1278.585449, 1142.699340, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(3014, 2564.642089, -1278.379516, 1142.919555, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(3014, 2564.728027, -1278.429565, 1143.380004, 0.000000, 0.000000, 60.000000);
	CreateDynamicObject(2359, 2564.728027, -1278.429565, 1143.820434, 0.000000, 0.000000, 174.600036);
	CreateDynamicObject(355, 2563.885498, -1276.230957, 1143.169311, 93.799934, 107.099967, -55.699985);
	CreateDynamicObject(1550, 2565.565185, -1275.118408, 1143.039672, 0.000000, 0.000000, 135.800018);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2565.343750, -1276.455688, 1143.249877, 90.000000, 128.300003, 0.000000), 0, 1212, "dyn_cash", "money_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2565.291259, -1277.238159, 1143.249877, 90.000000, 33.800003, 0.000000), 0, 1212, "dyn_cash", "money_128", -16);
	CreateDynamicObject(2726, 2565.264892, -1276.874389, 1143.550170, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1544, 2565.109375, -1275.921875, 1143.199829, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1543, 2565.299560, -1276.642578, 1143.199829, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(1580, 2565.575927, -1275.705078, 1143.119750, 0.000000, 0.000000, -58.400005), 0, 1279, "craigpackage", "drugs", 0);
	CreateDynamicObject(19820, 2565.542724, -1277.093994, 1143.189819, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19819, 2565.277343, -1276.084716, 1143.279907, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1727, 2570.201660, -1277.715454, 1142.659301, 0.000000, 0.000000, -126.899986);
	SetDynamicObjectMaterial(CreateDynamicObject(2167, 2562.894775, -1275.591918, 1143.359985, 0.000000, 0.000000, 90.000000), 0, 18202, "w_towncs_t", "concretebig4256128", 0);
	CreateDynamicObject(19787, 2571.039550, -1275.544067, 1144.278320, 5.299999, 0.000000, -90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(2167, 2569.057128, -1272.890380, 1142.729370, 0.000000, 0.000000, 0.000000), 0, 18202, "w_towncs_t", "concretebig4256128", 0);
	CreateDynamicObject(2169, 2570.625244, -1275.042358, 1142.719360, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(2332, 2570.612548, -1275.546508, 1143.029663, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(1808, 2570.734619, -1273.239257, 1142.729370, 0.000000, 0.000000, -47.400005);
	CreateDynamicObject(1510, 2565.261962, -1276.868774, 1143.880493, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18673, 2565.261962, -1276.868774, 1142.258911, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(3109, 2567.236083, -1272.848022, 1143.890502, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2350, 2567.889404, -1273.638305, 1143.109863, 0.000000, 0.000000, -28.800003);
	CreateDynamicObject(2479, 2547.434570, -1299.246582, 1143.413940, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2479, 2547.434570, -1299.246582, 1143.023559, 0.000000, 0.000000, 69.800003);
	CreateDynamicObject(2479, 2547.434570, -1297.446044, 1143.413940, 0.000000, 0.000000, 104.300003);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2555.600097, -1285.988891, 1143.684204, 0.000000, 0.000000, 40.899997), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	CreateDynamicObject(19809, 2553.874511, -1285.918334, 1143.724243, 0.000000, 0.000000, -81.699958);
	CreateDynamicObject(19468, 2556.592773, -1287.359252, 1142.843383, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19809, 2555.965820, -1286.582763, 1143.724243, 0.000000, 0.000000, -18.100000);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2555.837158, -1286.154785, 1143.684204, 0.000000, 0.000000, 0.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2555.184326, -1286.313842, 1143.674194, 0.000000, 0.000000, 90.000000), 0, 3914, "snow", "mp_snow", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2555.184326, -1294.286376, 1143.674194, 0.000000, 0.000000, 90.000000), 0, 3914, "snow", "mp_snow", 0);
	CreateDynamicObject(2709, 2552.514160, -1286.599121, 1143.814331, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2554.572265, -1286.284790, 1143.674194, 0.000000, 0.000000, -66.599983), 0, 3914, "snow", "mp_snow", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2553.143554, -1286.313842, 1143.674194, 0.000000, 0.000000, 127.300003), 0, 3914, "snow", "mp_snow", 0);
	CreateDynamicObject(2709, 2553.154785, -1285.888427, 1143.814331, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2553.835205, -1286.214843, 1143.684204, 0.000000, 0.000000, 0.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2553.574951, -1286.475097, 1143.684204, 0.000000, 0.000000, 20.799997), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	CreateDynamicObject(19468, 2556.192382, -1285.267944, 1142.843383, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1893, 2555.321044, -1286.324462, 1145.956054, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1893, 2552.968750, -1286.324462, 1145.956054, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1893, 2555.321044, -1294.324462, 1145.956054, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1893, 2552.968750, -1294.324462, 1145.956054, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1893, 2560.968750, -1286.324462, 1145.956054, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1893, 2563.321044, -1286.324462, 1145.956054, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1893, 2563.321044, -1294.324462, 1145.956054, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1893, 2560.968750, -1294.324462, 1145.956054, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2556.314208, -1294.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2555.393310, -1294.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2553.961914, -1294.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2553.051025, -1294.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2553.051025, -1286.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2561.051025, -1286.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2553.961914, -1286.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2561.961914, -1286.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2563.393310, -1286.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2556.314208, -1286.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2564.314208, -1286.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2555.393310, -1286.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2561.051025, -1294.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2561.961914, -1294.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2563.393310, -1294.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19087, 2564.314208, -1294.312744, 1147.781494, 0.000000, 0.000000, 0.000000), 0, 1676, "wshxrefpump", "black64", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2553.289062, -1294.250976, 1143.674194, 0.000000, 0.000000, -66.599983), 0, 3914, "snow", "mp_snow", 0);
	CreateDynamicObject(19809, 2552.548583, -1294.041870, 1143.724243, 0.000000, 0.000000, -18.100000);
	CreateDynamicObject(19809, 2554.766357, -1294.648559, 1143.724243, 0.000000, 0.000000, 67.199989);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2554.492919, -1293.958251, 1143.684204, 0.000000, 0.000000, 20.799997), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2554.263427, -1294.344726, 1143.684204, 0.000000, 0.000000, 76.199996), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2552.791992, -1294.604248, 1143.684204, 0.000000, 0.000000, 20.799997), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2553.138183, -1293.913940, 1143.684204, 0.000000, 0.000000, -10.200000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2564.419921, -1294.286376, 1143.674194, 0.000000, 0.000000, 90.000000), 0, 3914, "snow", "mp_snow", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2564.160156, -1294.308593, 1143.674194, 0.000000, 0.000000, -85.200042), 0, 3914, "snow", "mp_snow", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2562.726806, -1294.308471, 1143.674194, 0.000000, 0.000000, -85.200042), 0, 3914, "snow", "mp_snow", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2562.798339, -1294.286376, 1143.674194, 0.000000, 0.000000, 90.000000), 0, 3914, "snow", "mp_snow", 0);
	CreateDynamicObject(19809, 2561.986572, -1294.641601, 1143.724243, 0.000000, 0.000000, 67.199989);
	CreateDynamicObject(19809, 2563.542724, -1293.937622, 1143.724243, 0.000000, 0.000000, 112.799995);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2561.933105, -1294.309814, 1143.684204, 0.000000, 0.000000, 20.799997), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2561.979736, -1294.075317, 1143.684204, 0.000000, 0.000000, -10.900006), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2563.451660, -1294.333129, 1143.684204, 0.000000, 0.000000, 20.799997), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2564.686035, -1293.864990, 1143.684204, 0.000000, 0.000000, -32.900005), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2564.440429, -1286.313842, 1143.674194, 0.000000, 0.000000, 90.000000), 0, 3914, "snow", "mp_snow", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2563.963134, -1286.250122, 1143.634155, 0.000000, 0.000000, 4.499992), 0, 3914, "snow", "mp_snow", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2562.928955, -1286.313842, 1143.674194, 0.000000, 0.000000, 90.000000), 0, 3914, "snow", "mp_snow", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2562.449462, -1286.298583, 1143.674194, 0.000000, 0.000000, -63.199981), 0, 3914, "snow", "mp_snow", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2561.932128, -1286.682373, 1143.684204, 0.000000, 0.000000, 20.799997), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2561.770751, -1286.261108, 1143.684204, 0.000000, 0.000000, 94.299980), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2564.829833, -1285.914550, 1143.684204, 0.000000, 0.000000, 20.799997), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2564.132080, -1286.747924, 1143.684204, 0.000000, 0.000000, -23.700000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	CreateDynamicObject(19809, 2562.232421, -1285.860595, 1143.724243, 0.000000, 0.000000, -18.100000);
	CreateDynamicObject(19809, 2563.793212, -1286.644042, 1143.729614, 0.000000, 7.999997, -112.000000);
	CreateDynamicObject(18875, 2555.919189, -1285.707519, 1144.162109, 36.900012, 0.000000, 57.100006);
	CreateDynamicObject(19611, 2556.146240, -1285.903442, 1142.567504, 0.000000, -10.600000, -41.800006);
	SetDynamicObjectMaterial(CreateDynamicObject(1718, 2556.156250, -1285.896362, 1143.713867, 0.000000, 0.000000, 52.699993), 1, 1594, "chairsntable", "kb_canopybse64", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(18925, 2556.758544, -1286.496948, 1143.682983, -9.199998, -92.200027, -30.799995), 0, 3914, "snow", "mp_snow", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18925, 2556.734375, -1286.402832, 1143.669311, -9.199998, -92.200027, -30.799995), 0, 3914, "snow", "mp_snow", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18925, 2556.105224, -1285.824218, 1143.761840, -9.199998, -92.200027, -30.799995), 0, 3914, "snow", "mp_snow", -16);
	CreateDynamicObject(2479, 2554.868896, -1294.386840, 1143.433959, 0.000000, 0.000000, 12.699977);
	CreateDynamicObject(2479, 2553.015625, -1294.324584, 1143.433959, 0.000000, 0.000000, -20.000019);
	SetDynamicObjectMaterial(CreateDynamicObject(1621, 2556.667968, -1293.708740, 1143.724243, 0.000000, 90.000000, 0.000000), 0, 3902, "libertyhi3", "mp_snow", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1581, 2556.753173, -1294.344848, 1143.694213, 90.000000, 90.000000, 0.000000), 0, 1676, "wshxrefpump", "metalic128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2561.178955, -1293.624877, 1143.684204, 0.000000, 0.000000, 0.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	CreateDynamicObject(335, 2556.704345, -1293.985473, 1143.663818, 90.000000, 0.000000, -65.099975);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2561.178955, -1293.774902, 1143.684204, 0.000000, 0.000000, -10.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2059, 2556.320556, -1286.850341, 1143.695800, 0.000000, 0.000000, -131.099929), 1, 1575, "dyn_drugs", "drugs1", -16);
	CreateDynamicObject(335, 2556.704345, -1285.985473, 1143.663818, 90.000000, 0.000000, -65.099975);
	SetDynamicObjectMaterial(CreateDynamicObject(1581, 2556.753173, -1286.344848, 1143.694213, 90.000000, 90.000000, 0.000000), 0, 1676, "wshxrefpump", "metalic128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1621, 2556.667968, -1285.708740, 1143.724243, 0.000000, 90.000000, 0.000000), 0, 3902, "libertyhi3", "mp_snow", -16);
	CreateDynamicObject(2479, 2553.039550, -1286.258789, 1143.433959, 0.000000, 0.000000, -20.000019);
	CreateDynamicObject(2479, 2554.868896, -1286.386840, 1143.433959, 0.000000, 0.000000, 12.699977);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2561.178955, -1293.924926, 1143.684204, 0.000000, 0.000000, 0.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2561.178955, -1294.074951, 1143.684204, 0.000000, 0.000000, 10.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	CreateDynamicObject(1220, 2560.765625, -1292.870605, 1143.083618, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1220, 2560.725585, -1292.960693, 1143.804321, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1220, 2560.155029, -1295.671020, 1143.083618, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2560.132812, -1295.873413, 1143.423950, 0.000000, 0.000000, 10.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2559.877197, -1295.537841, 1143.484008, 90.000000, 90.000000, -18.500001), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2560.763183, -1294.474243, 1143.674194, 0.000000, 0.000000, -143.700027), 0, 3914, "snow", "mp_snow", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2560.378906, -1295.686035, 1141.134643, 0.000000, 0.000000, 0.000000), 0, 1594, "chairsntable", "kb_canopybse64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2560.749267, -1292.825195, 1141.645141, 0.000000, 0.000000, 0.000000), 0, 1594, "chairsntable", "kb_canopybse64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2560.849365, -1292.885253, 1141.665161, 0.000000, 0.000000, 0.000000), 0, 1594, "chairsntable", "kb_canopybse64", 1);
	CreateDynamicObject(1220, 2560.725585, -1284.960693, 1143.804321, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1220, 2560.765625, -1284.870605, 1143.083618, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2561.178955, -1286.074951, 1143.684204, 0.000000, 0.000000, 10.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2561.178955, -1285.924926, 1143.684204, 0.000000, 0.000000, 0.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2561.178955, -1285.774902, 1143.684204, 0.000000, 0.000000, -10.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2561.178955, -1285.624877, 1143.684204, 0.000000, 0.000000, 0.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	CreateDynamicObject(1220, 2560.155029, -1287.671020, 1143.083618, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(3387, 2564.606201, -1306.318847, 1142.703247, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(3387, 2564.606201, -1307.309814, 1142.703247, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2560.763183, -1286.474243, 1143.674194, 0.000000, 0.000000, -143.700027), 0, 3914, "snow", "mp_snow", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2560.398925, -1287.686035, 1141.284790, 0.000000, 0.000000, 0.000000), 0, 1594, "chairsntable", "kb_canopybse64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2560.749267, -1284.825195, 1141.645141, 0.000000, 0.000000, 0.000000), 0, 1594, "chairsntable", "kb_canopybse64", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2560.849365, -1284.885253, 1141.665161, 0.000000, 0.000000, 0.000000), 0, 1594, "chairsntable", "kb_canopybse64", 1);
	CreateDynamicObject(3389, 2564.606201, -1308.310668, 1142.703247, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(3389, 2553.309814, -1306.309692, 1142.703247, 0.000000, 0.000000, 180.000000);
	CreateDynamicObject(3387, 2553.309814, -1307.310546, 1142.703247, 0.000000, 0.000000, 180.000000);
	CreateDynamicObject(2057, 2565.827392, -1303.510620, 1143.654174, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(3386, 2563.625244, -1305.319824, 1142.703247, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(3386, 2563.101074, -1305.117675, 1142.703247, 0.000000, 0.000000, 46.699977);
	CreateDynamicObject(3386, 2554.303466, -1305.319824, 1142.703247, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(3386, 2554.869384, -1305.118896, 1142.703247, 0.000000, 0.000000, 129.799972);
	CreateDynamicObject(937, 2559.542968, -1310.959594, 1143.203735, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(937, 2557.653320, -1310.959594, 1143.203735, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(936, 2564.477783, -1310.617187, 1143.203735, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(936, 2564.477783, -1312.489013, 1143.203735, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(2479, 2563.093994, -1303.442749, 1144.074584, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2479, 2565.986572, -1303.442749, 1144.494995, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(937, 2559.542968, -1307.959594, 1143.203735, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(937, 2557.653320, -1307.959594, 1143.203735, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(2957, 2558.574462, -1314.618774, 1144.314819, 0.000000, 0.000000, 0.000000), 0, 8957, "vgsegarage", "garargeb2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19940, 2559.510009, -1307.947509, 1143.664184, 0.000000, 0.000000, 90.000000), 0, 3272, "ele_substation", "des_substa_bit2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19940, 2557.718261, -1307.947509, 1143.666137, 0.000000, 0.000000, 90.000000), 0, 3272, "ele_substation", "des_substa_bit2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19940, 2559.510009, -1310.948486, 1143.664184, 0.000000, 0.000000, 90.000000), 0, 3272, "ele_substation", "des_substa_bit2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19940, 2557.718261, -1310.948486, 1143.666137, 0.000000, 0.000000, 90.000000), 0, 3272, "ele_substation", "des_substa_bit2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2556.880615, -1307.918457, 1143.684204, 0.000000, 0.000000, 90.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2557.680664, -1307.918457, 1143.684204, 0.000000, 0.000000, 90.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2558.480712, -1307.918457, 1143.684204, 0.000000, 0.000000, 90.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2559.280761, -1307.918457, 1143.684204, 0.000000, 0.000000, 90.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2560.080810, -1307.918457, 1143.684204, 0.000000, 0.000000, 90.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2560.431152, -1310.949340, 1143.684204, 0.000000, 0.000000, 90.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2559.631103, -1310.949340, 1143.684204, 0.000000, 0.000000, 90.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2558.831054, -1310.949340, 1143.684204, 0.000000, 0.000000, 90.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2558.031005, -1310.949340, 1143.684204, 0.000000, 0.000000, 90.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2557.230957, -1310.949340, 1143.684204, 0.000000, 0.000000, 90.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	CreateDynamicObject(1448, 2557.119873, -1313.839233, 1142.793334, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1448, 2559.221191, -1313.839233, 1142.793334, 0.000000, 0.000000, -19.799997);
	CreateDynamicObject(1448, 2558.230957, -1313.839233, 1142.933471, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1220, 2556.270263, -1307.292724, 1143.053588, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1220, 2556.270263, -1307.292724, 1143.714233, 0.000000, 0.000000, -17.600000);
	CreateDynamicObject(2926, 2560.910156, -1307.983398, 1142.703247, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2926, 2560.838623, -1310.964111, 1142.703247, 0.000000, 0.000000, 90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2560.866699, -1311.412231, 1142.773315, 0.000000, 0.000000, 164.799957), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2560.860351, -1311.252075, 1142.773315, 0.000000, 0.000000, -177.600021), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2560.854248, -1311.111938, 1142.773315, 0.000000, 0.000000, -177.600021), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2560.763183, -1308.443359, 1142.773315, 0.000000, 0.000000, -177.600021), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2561.083496, -1308.430786, 1142.773315, 0.000000, 0.000000, 170.899963), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2561.083496, -1308.180541, 1142.773315, 0.000000, 0.000000, -179.699996), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2561.062988, -1307.920532, 1142.773315, 0.000000, 0.000000, 170.899963), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	CreateDynamicObject(1220, 2556.270263, -1311.453491, 1143.053588, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2556.286376, -1307.303588, 1141.564086, 0.000000, 0.000000, 0.000000), 0, 4981, "wiresetc2_las", "telewireslong2", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, 2556.286376, -1311.436767, 1140.943481, 0.000000, 0.000000, 0.000000), 0, 4981, "wiresetc2_las", "telewireslong2", 1);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2556.550537, -1307.357910, 1144.123413, -90.299858, 0.000000, 90.000000), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	CreateDynamicObject(2230, 2571.271240, -1274.553344, 1142.719482, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(918, 2562.821777, -1303.457031, 1144.735473, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(918, 2563.297119, -1303.468139, 1144.752807, 11.500000, 0.000000, -88.000007);
	SetDynamicObjectMaterial(CreateDynamicObject(1718, 2564.620605, -1311.013183, 1143.713867, 0.000000, 0.000000, -78.900001), 1, 1594, "chairsntable", "kb_canopybse64", -4368);
	CreateDynamicObject(19611, 2564.797363, -1310.989379, 1142.589721, 0.000000, 0.299997, -153.099945);
	CreateDynamicObject(18875, 2564.806152, -1310.999755, 1144.224243, 47.000000, 0.000000, -71.699974);
	CreateDynamicObject(1575, 2564.601074, -1311.042724, 1143.714233, 0.000000, 0.000000, -92.599990);
	SetDynamicObjectMaterial(CreateDynamicObject(18925, 2564.296875, -1312.052368, 1143.700683, -9.199998, -92.200027, -30.799995), 0, 3914, "snow", "mp_snow", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(918, 2564.680664, -1314.212890, 1143.083618, 0.000000, 0.000000, 0.000000), 0, 918, "externalext", "CJ_GAS_CAN", -1027021);
	SetDynamicObjectMaterial(CreateDynamicObject(918, 2564.110107, -1313.822509, 1143.083618, 0.000000, 0.000000, 0.000000), 0, 918, "externalext", "CJ_GAS_CAN", -1027021);
	SetDynamicObjectMaterial(CreateDynamicObject(19637, 2561.985107, -1314.209960, 1142.733276, 0.000000, 0.000000, 90.000000), 0, 3914, "snow", "mp_snow", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19637, 2563.013427, -1314.193725, 1142.733276, 0.000000, 0.000000, 83.600067), 0, 3914, "snow", "mp_snow", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19637, 2562.525634, -1314.209960, 1142.873413, 0.000000, 0.000000, 90.000000), 0, 3914, "snow", "mp_snow", -16);
	CreateDynamicObject(19586, 2562.809082, -1313.832763, 1143.289916, 53.000007, -29.299999, 0.000000);
	CreateDynamicObject(2057, 2566.928466, -1303.510620, 1143.654174, 0.000000, 0.000000, 15.699997);
	CreateDynamicObject(2057, 2570.187988, -1303.434814, 1143.173706, 0.000000, 0.000000, 15.699997);
	CreateDynamicObject(2057, 2568.946533, -1303.441162, 1143.173706, 0.000000, 0.000000, -11.999999);
	CreateDynamicObject(918, 2570.316650, -1303.420288, 1144.735473, 0.000000, 0.000000, -88.000007);
	CreateDynamicObject(1279, 2567.305908, -1303.510131, 1144.364868, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2479, 2570.298095, -1303.442749, 1143.604248, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1279, 2570.246582, -1303.510131, 1143.964477, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1279, 2569.155517, -1303.510131, 1143.534057, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1650, 2567.200439, -1303.537475, 1144.244750, 0.000000, 0.000000, -32.099998);
	CreateDynamicObject(1650, 2567.582031, -1303.387329, 1144.244750, 0.000000, 0.000000, -32.099998);
	CreateDynamicObject(2060, 2566.294921, -1303.523071, 1144.004516, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2060, 2564.373291, -1303.523071, 1144.434936, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2035, 2564.281494, -1303.374633, 1143.524047, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2036, 2563.139160, -1303.423828, 1143.524047, 0.000000, 0.000000, 10.600000);
	CreateDynamicObject(1576, 2564.489257, -1303.430908, 1143.003540, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1578, 2563.888671, -1303.430908, 1143.003540, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1575, 2564.198974, -1303.430908, 1143.103637, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2057, 2563.038818, -1303.430908, 1143.193725, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2057, 2547.638427, -1303.430908, 1143.193725, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1575, 2548.799072, -1303.430908, 1143.103637, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1578, 2548.488769, -1303.430908, 1143.003540, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1576, 2549.089355, -1303.430908, 1143.003540, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2036, 2547.739257, -1303.423828, 1143.524047, 0.000000, 0.000000, 10.600000);
	CreateDynamicObject(2035, 2548.881591, -1303.374633, 1143.524047, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2060, 2548.973388, -1303.523071, 1144.434936, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2060, 2550.895019, -1303.523071, 1144.004516, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1650, 2552.182128, -1303.387329, 1144.244750, 0.000000, 0.000000, -32.099998);
	CreateDynamicObject(1650, 2551.800537, -1303.537475, 1144.244750, 0.000000, 0.000000, -32.099998);
	CreateDynamicObject(1279, 2554.526367, -1303.510131, 1143.033569, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1279, 2554.496337, -1303.510131, 1143.964477, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2479, 2554.437744, -1303.442749, 1143.604248, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1279, 2551.435546, -1303.510131, 1144.364868, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(918, 2554.746582, -1303.426513, 1144.735473, 0.000000, 0.000000, -88.000007);
	CreateDynamicObject(2057, 2553.278564, -1303.496704, 1143.173706, 0.000000, 0.000000, -11.999999);
	CreateDynamicObject(19921, 2550.503906, -1303.255981, 1143.564086, 0.000000, 0.000000, 180.000000);
	CreateDynamicObject(19921, 2553.226562, -1303.255981, 1144.004516, 0.000000, 0.000000, 180.000000);
	CreateDynamicObject(2870, 2551.813964, -1303.490966, 1143.453979, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2571.560302, -1292.991577, 1147.675659, 0.000000, 0.000000, 90.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, 2571.570312, -1289.961425, 1147.675659, 0.000000, 0.000000, 90.000000), 0, 18202, "w_towncs_t", "concretebig4256128", -16);
	CreateDynamicObject(1448, 2564.455078, -1313.080444, 1143.754272, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1575, 2564.792480, -1313.426147, 1143.774291, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1575, 2564.792480, -1313.095825, 1143.774291, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1575, 2564.281982, -1313.095825, 1143.774291, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1575, 2564.281982, -1313.426147, 1143.774291, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1575, 2564.281982, -1313.426147, 1143.904418, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1575, 2564.802490, -1313.426147, 1143.904418, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1575, 2564.281982, -1312.755493, 1143.774291, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(19167, 2564.481689, -1310.070922, 1143.694213, 0.000000, 0.000000, -26.399997), 1, 1575, "dyn_drugs", "drugs1", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19167, 2564.352539, -1310.331176, 1143.724243, 0.000000, 0.000000, 30.400003), 1, 1575, "dyn_drugs", "drugs1", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19167, 2564.209716, -1309.948486, 1143.714233, 0.000000, 0.000000, -46.799976), 1, 1575, "dyn_drugs", "drugs1", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19167, 2564.317382, -1312.052490, 1143.714233, 0.000000, 0.000000, -46.799976), 1, 1575, "dyn_drugs", "drugs1", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19167, 2564.779785, -1311.798583, 1143.714233, 0.000000, 0.000000, -133.999954), 1, 1575, "dyn_drugs", "drugs1", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19167, 2564.750488, -1310.040527, 1143.704223, 0.000000, 0.000000, -83.499992), 1, 1575, "dyn_drugs", "drugs1", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2652, 2564.318603, -1309.210327, 1143.203735, 0.000000, 0.000000, -90.500045), 0, 1575, "dyn_drugs", "drugs1", -16);
	CreateDynamicObject(19583, 2564.278808, -1311.310058, 1143.694213, 0.000000, 0.000000, 62.999984);
	CreateDynamicObject(19468, 2562.541503, -1314.170166, 1143.011108, 0.000000, -70.799995, 0.000000);
	CreateDynamicObject(19468, 2562.982421, -1313.720214, 1142.812500, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(3761, 2553.099365, -1311.427124, 1143.974243, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(362, 2570.703125, -1281.108154, 1144.144531, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(361, 2570.687988, -1282.277954, 1144.164306, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(363, 2570.791259, -1283.440795, 1144.685180, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(363, 2570.791259, -1283.940795, 1144.685180, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(363, 2570.791259, -1284.440795, 1144.685180, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(363, 2570.791259, -1284.940795, 1144.685180, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(364, 2570.732910, -1285.468750, 1144.364868, 0.000000, 0.000000, 128.399948);
	CreateDynamicObject(360, 2570.671630, -1281.647216, 1143.574096, 85.900047, 0.000000, 90.000000);
	CreateDynamicObject(359, 2570.725585, -1281.693969, 1143.103759, 90.000000, 0.000000, 90.000000);
	CreateDynamicObject(351, 2570.859863, -1283.401367, 1144.010498, -71.300003, 23.999998, 270.000000);
	CreateDynamicObject(356, 2570.746826, -1284.105834, 1143.554077, 90.000000, 0.000000, 90.000000);
	CreateDynamicObject(351, 2570.831787, -1284.343872, 1144.002441, -71.300003, 23.999998, 270.000000);
	CreateDynamicObject(356, 2570.746826, -1285.186889, 1143.554077, 90.000000, 0.000000, 90.000000);
	CreateDynamicObject(2969, 2570.850341, -1281.694580, 1144.094604, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2358, 2570.741699, -1283.735839, 1143.153808, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(2358, 2570.741699, -1284.486083, 1143.153808, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(19832, 2570.857666, -1285.159545, 1143.003540, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(19832, 2570.637451, -1285.559936, 1143.003540, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2043, 2570.138427, -1280.351806, 1142.823486, 0.000000, 0.000000, -117.599983);
	CreateDynamicObject(923, 2547.427001, -1288.140991, 1143.614135, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(923, 2548.090820, -1289.780029, 1143.614135, 0.000000, 0.000000, 67.000000);
	CreateDynamicObject(930, 2547.482421, -1293.435302, 1144.585083, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(930, 2547.262207, -1292.325317, 1144.584350, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(944, 2547.621582, -1293.107299, 1143.574096, 0.000000, 0.000000, 90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2547.455078, -1297.016235, 1143.674194, 0.000000, 0.000000, -66.599983), 0, 3914, "snow", "mp_snow", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2547.435302, -1297.885620, 1143.674194, 0.000000, 0.000000, -66.599983), 0, 3914, "snow", "mp_snow", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2806, 2547.489257, -1299.441528, 1143.674194, 0.000000, 0.000000, -66.599983), 0, 3914, "snow", "mp_snow", 0);
	CreateDynamicObject(19809, 2547.741943, -1298.426391, 1143.724243, 0.000000, 0.000000, 67.199989);
	CreateDynamicObject(19809, 2547.391845, -1299.907470, 1143.724243, 0.000000, 0.000000, 99.799987);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2547.247802, -1296.709472, 1143.684204, 0.000000, 0.000000, 20.799997), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19561, 2547.356201, -1299.075317, 1143.684204, 0.000000, 0.000000, -13.400004), 0, 3193, "cxref_desert", "BIG_COCK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(1347, 2570.617675, -1299.065551, 1143.303833, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "duskyblue_128", -16);
	CreateDynamicObject(3119, 2571.298095, -1275.576538, 1143.814331, 0.000000, 0.000000, -6.599997);

	// Weed interior
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1731.232177, -1374.036499, 5872.633300, 0.000000, -90.000000, 0.000000), 0, 12938, "sw_apartments", "sw_warewall2", -69904);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1724.247680, -1382.234497, 5874.133300, 0.000000, 0.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1741.040161, -1359.962890, 5879.979003, 0.000000, 0.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1749.532226, -1364.473999, 5877.138671, 0.000000, 0.000000, 90.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1734.554077, -1382.983520, 5877.138671, 0.000000, 0.000000, 90.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1736.275512, -1374.036499, 5877.718750, 0.000000, -90.000000, 0.000000), 0, 12963, "sw_apartflatx", "wallbeigenew256", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1741.040161, -1387.942749, 5879.979003, 0.000000, 0.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18764, -1723.550903, -1367.234497, 5870.872070, 0.000000, -13.199995, 0.000000), 0, 10977, "mission_sfse", "Was_scrpyd_floor_hangar", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1741.050170, -1371.773315, 5888.132324, 0.000000, 0.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19355, -1728.221191, -1379.311035, 5873.061523, 0.000000, 90.000000, 0.000000), 0, 16387, "des_gunclub", "woodenpanels256", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18764, -1719.199951, -1367.234497, 5871.381347, 0.000000, 0.000000, 0.000000), 0, 10977, "mission_sfse", "Was_scrpyd_floor_hangar", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1722.247314, -1370.234130, 5876.692871, 0.000000, 90.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1720.235961, -1372.235473, 5876.538085, 0.000000, 90.000000, 90.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1714.916259, -1381.267211, 5876.370605, 0.000000, 0.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1712.375488, -1369.505493, 5874.936523, 0.000000, 0.000000, 90.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1719.725952, -1364.473754, 5874.936523, 0.000000, 0.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1709.725952, -1364.473754, 5874.936523, 0.000000, 0.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18765, -1714.904541, -1369.931640, 5871.372070, 0.000000, 0.000000, 0.000000), 0, 10977, "mission_sfse", "Was_scrpyd_floor_hangar", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1724.245727, -1357.342529, 5889.146972, 0.000000, 0.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1753.044799, -1381.433715, 5877.138671, 0.000000, 0.000000, 90.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1753.044799, -1366.463623, 5877.138671, 0.000000, 0.000000, 90.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1753.800292, -1369.075927, 5874.133300, 0.000000, 0.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1756.222656, -1374.036499, 5872.633300, 0.000000, -90.000000, 0.000000), 0, 12938, "sw_apartments", "sw_warewall2", -69904);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1756.182373, -1374.036499, 5877.718750, 0.000000, -90.000000, 0.000000), 0, 12963, "sw_apartflatx", "wallbeigenew256", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(19355, -1728.221191, -1374.311035, 5873.061523, 0.000000, 90.000000, 0.000000), 0, 16387, "des_gunclub", "woodenpanels256", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1729.262329, -1373.367309, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1727.262329, -1373.367309, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1729.201171, -1373.367553, 5873.370605, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -11199861);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1728.262329, -1373.367309, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1728.279907, -1373.466430, 5873.497558, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1727.280395, -1373.345703, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(18765, -1719.711791, -1368.599487, 5870.660156, 0.000000, 0.000000, 0.000000), 0, 10977, "mission_sfse", "Was_scrpyd_floor_hangar", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1712.209960, -1374.036499, 5879.208984, 0.000000, -90.000000, 0.000000), 0, 12963, "sw_apartflatx", "wallbeigenew256", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1727.223144, -1364.472045, 5877.138671, 0.000000, 90.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18765, -1729.710937, -1359.971923, 5870.637207, 0.000000, 0.000000, 0.000000), 0, 1677, "wshxrefhse2", "tilestone256", -1118480);
	SetDynamicObjectMaterial(CreateDynamicObject(18765, -1739.689208, -1359.971923, 5870.637207, 0.000000, 0.000000, 0.000000), 0, 1677, "wshxrefhse2", "tilestone256", -1118480);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1725.246948, -1359.968017, 5874.779296, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "washdecowall3256", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1728.604492, -1364.473999, 5877.138671, 0.000000, 90.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1730.445556, -1355.456420, 5874.779296, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "washdecowall3256", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1740.434448, -1355.456420, 5874.779296, 0.000000, 0.000000, 0.000000), 0, 1675, "wshxrefhse", "washdecowall3256", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1739.585815, -1359.968017, 5874.779296, 0.000000, 0.000000, 90.000000), 0, 1675, "wshxrefhse", "washdecowall3256", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -1731.232177, -1349.037719, 5877.718750, 0.000000, -90.000000, 0.000000), 0, 12963, "sw_apartflatx", "wallbeigenew256", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(18980, -1743.444580, -1364.472045, 5877.009277, 0.000000, 90.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19355, -1733.221191, -1379.311035, 5873.061523, 0.000000, 90.000000, 0.000000), 0, 16387, "des_gunclub", "woodenpanels256", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19355, -1738.221191, -1379.311035, 5873.061523, 0.000000, 90.000000, 0.000000), 0, 16387, "des_gunclub", "woodenpanels256", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19355, -1728.221191, -1376.311035, 5873.063476, 0.000000, 90.000000, 0.000000), 0, 16387, "des_gunclub", "woodenpanels256", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1732.091796, -1378.636840, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -11199861);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1733.322265, -1380.097900, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -11199861);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1729.262329, -1374.867309, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1729.262329, -1376.367309, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1729.262329, -1377.867309, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1729.262329, -1379.367309, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1728.262329, -1374.867309, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1728.262329, -1376.367309, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1728.262329, -1377.867309, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1728.262329, -1379.367309, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1727.262329, -1374.867309, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1727.262329, -1376.367309, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1727.262329, -1377.867309, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1727.262329, -1379.367309, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1732.092163, -1378.578002, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1734.332275, -1378.578002, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1733.222534, -1378.578002, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1733.222534, -1380.109497, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1734.332275, -1380.108398, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1732.092163, -1380.108398, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1737.095947, -1378.578002, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1739.335693, -1378.578002, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1738.215820, -1378.578002, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1737.095947, -1380.027954, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1738.226074, -1380.027954, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1739.315673, -1380.027954, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1728.201171, -1374.867553, 5873.370605, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -11199861);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1729.201171, -1379.367553, 5873.370605, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -11199861);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1727.201171, -1379.367553, 5873.370605, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -11199861);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1728.279907, -1379.466430, 5873.497558, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1727.279907, -1377.966430, 5873.497558, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1729.279907, -1376.466430, 5873.497558, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1727.280395, -1374.845703, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1728.280395, -1376.345703, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1729.330566, -1377.816772, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1728.201171, -1377.798950, 5873.370605, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -11199861);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1729.330566, -1374.865234, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1727.318603, -1376.375488, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1732.131347, -1379.936889, 5873.497558, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1734.341918, -1378.565551, 5873.497558, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1733.260131, -1378.635986, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1734.350952, -1380.037353, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1737.052001, -1380.037353, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1738.222534, -1379.936889, 5873.497558, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1737.083251, -1378.636840, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -11199861);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1739.324707, -1380.007934, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -11199861);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1739.332641, -1378.666381, 5873.497558, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1738.241577, -1378.666381, 5873.497558, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	CreateDynamicObject(2026, -1747.492919, -1372.018188, 5877.211914, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2026, -1749.684692, -1372.018188, 5877.211914, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2026, -1745.321411, -1372.018188, 5877.211914, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18875, -1747.354492, -1371.839721, 5874.520507, 21.100000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(19612, -1747.353027, -1371.934326, 5873.917968, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18633, -1747.352294, -1371.744384, 5874.095703, 104.400062, 0.000000, 180.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19615, -1747.353027, -1371.934326, 5873.909179, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", 0);
	CreateDynamicObject(2767, -1747.355346, -1372.390625, 5873.923339, 0.000000, 180.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(2052, -1747.356079, -1371.946533, 5874.115722, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -272);
	SetDynamicObjectMaterial(CreateDynamicObject(2052, -1747.286010, -1372.416992, 5873.898437, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(2386, -1751.082397, -1376.829956, 5874.025390, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2386, -1751.094116, -1377.520629, 5873.957031, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2386, -1751.082397, -1378.280517, 5873.957031, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2386, -1751.082397, -1378.901123, 5874.025390, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	CreateDynamicObject(2196, -1750.788940, -1378.472412, 5873.908203, 0.000000, 0.000000, 59.899993);
	CreateDynamicObject(2196, -1750.026855, -1376.466430, 5873.908203, 0.000000, 0.000000, -27.999998);
	CreateDynamicObject(16779, -1728.330322, -1376.461914, 5877.189453, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(16779, -1735.641235, -1379.303344, 5877.189453, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19996, -1731.277832, -1375.133789, 5873.132812, 0.000000, 0.000000, 50.200004);
	SetDynamicObjectMaterial(CreateDynamicObject(19570, -1730.955200, -1374.957153, 5873.122558, 0.000000, 0.000000, 0.000000), 0, 16150, "ufo_bar", "GEwhite1_64", -16);
	CreateDynamicObject(2192, -1739.152465, -1378.176635, 5873.148925, 0.000000, 0.000000, 155.399978);
	CreateDynamicObject(2192, -1737.674438, -1378.461547, 5873.148925, 0.000000, 0.000000, -140.500015);
	CreateDynamicObject(2192, -1732.988281, -1378.217041, 5873.148925, 0.000000, 0.000000, 155.399978);
	CreateDynamicObject(2192, -1734.432861, -1379.614257, 5873.148925, 0.000000, 0.000000, -111.399993);
	CreateDynamicObject(2192, -1729.557983, -1377.382934, 5873.148925, 0.000000, 0.000000, -140.500015);
	CreateDynamicObject(2192, -1727.365966, -1378.649658, 5873.148925, 0.000000, 0.000000, -45.400005);
	CreateDynamicObject(2192, -1728.909179, -1374.483520, 5873.148925, 0.000000, 0.000000, -124.900016);
	SetDynamicObjectMaterial(CreateDynamicObject(2589, -1715.041259, -1366.053222, 5881.459960, 0.000000, 0.000000, 0.000000), 0, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1714.916259, -1374.013183, 5879.936523, 0.000000, 0.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1712.375488, -1369.505493, 5879.936523, 0.000000, 0.000000, 90.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1719.725952, -1364.473754, 5879.936523, 0.000000, 0.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1709.725952, -1364.473754, 5879.936523, 0.000000, 0.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2589, -1715.041259, -1367.174316, 5881.459960, 0.000000, 0.000000, 0.000000), 0, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2589, -1715.041259, -1368.404907, 5881.459960, 0.000000, 0.000000, 0.000000), 0, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2589, -1715.041259, -1369.633422, 5881.459960, 0.000000, 0.000000, 0.000000), 0, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2589, -1713.750000, -1366.873901, 5881.459960, 0.000000, 0.000000, 0.000000), 0, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2589, -1713.750000, -1368.115112, 5881.459960, 0.000000, 0.000000, 0.000000), 0, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2589, -1713.750000, -1369.625610, 5881.459960, 0.000000, 0.000000, 0.000000), 0, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2589, -1716.229980, -1366.873901, 5881.459960, 0.000000, 0.000000, 0.000000), 0, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2589, -1717.737426, -1365.912963, 5881.151367, 0.000000, -11.699997, 0.000000), 0, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2589, -1716.229980, -1368.724975, 5881.459960, 0.000000, 0.000000, 0.000000), 0, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19468, -1717.788818, -1365.127685, 5873.973632, 0.000000, 0.000000, 0.000000), 0, 18652, "mattextures", "lime", -1039612);
	SetDynamicObjectMaterial(CreateDynamicObject(1574, -1716.917968, -1365.297851, 5873.759277, 0.000000, 0.000000, 0.000000), 0, 18652, "mattextures", "lime", -1039612);
	CreateDynamicObject(1448, -1718.805786, -1365.738037, 5873.954101, 0.299997, 0.000000, 15.799999);
	SetDynamicObjectMaterial(CreateDynamicObject(2770, -1716.313110, -1365.279663, 5873.940429, 0.000000, 180.000000, 0.000000), 2, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2770, -1719.744262, -1365.199584, 5873.950683, 0.000000, 180.000000, 0.000000), 2, 1675, "wshxrefhse", "greygreensubuild_128", -16);
	CreateDynamicObject(19997, -1714.974243, -1366.669677, 5873.875488, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(19997, -1714.570678, -1369.063964, 5873.877441, 0.000000, 0.000000, 45.000000);
	CreateDynamicObject(1811, -1715.035766, -1365.746948, 5874.472167, 0.000000, 0.000000, 56.200000);
	CreateDynamicObject(1811, -1714.994750, -1369.720581, 5874.472167, 0.000000, 0.000000, -124.299995);
	CreateDynamicObject(1356, -1716.497436, -1366.483886, 5874.031250, 0.000000, 0.000000, -34.100002);
	CreateDynamicObject(1356, -1713.708007, -1370.001586, 5874.031250, 0.000000, 0.000000, -141.600051);
	SetDynamicObjectMaterial(CreateDynamicObject(949, -1713.554687, -1369.871826, 5873.919433, 0.000000, 0.000000, 0.000000), 2, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(949, -1713.885009, -1370.132080, 5873.919433, 0.000000, 0.000000, 0.000000), 0, 822, "gta_proc_ferns", "veg_bushgrn", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(949, -1716.666625, -1366.452270, 5873.919433, 0.000000, 0.000000, 0.000000), 2, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(949, -1716.416381, -1366.592407, 5873.919433, 0.000000, 0.000000, 0.000000), 2, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19837, -1714.833618, -1366.613769, 5875.239257, 0.000000, 180.000000, 0.000000), 0, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19837, -1714.963745, -1366.503662, 5875.239257, 0.000000, 180.000000, 0.000000), 0, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19837, -1715.003784, -1366.613769, 5875.239257, 0.000000, 180.000000, 0.000000), 0, 822, "gta_proc_ferns", "veg_bushgrn", 0);
	CreateDynamicObject(19583, -1715.185424, -1366.213134, 5874.722167, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19583, -1715.114379, -1366.243896, 5874.722167, 0.000000, 180.000000, -50.000000);
	CreateDynamicObject(1437, -1713.535400, -1366.049438, 5872.172851, -4.199997, 0.000000, 0.000000);
	CreateDynamicObject(3017, -1713.967651, -1368.729614, 5873.889648, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1763, -1719.216186, -1371.705566, 5873.882812, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2063, -1713.158691, -1372.332763, 5874.744628, 0.000000, 0.000000, -90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(18765, -1714.904541, -1379.891235, 5871.372070, 0.000000, 0.000000, 0.000000), 0, 10977, "mission_sfse", "Was_scrpyd_floor_hangar", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1707.856079, -1374.007568, 5874.936523, 0.000000, 0.000000, 0.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1709.697753, -1377.830444, 5876.318847, 0.000000, 0.000000, 90.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(18766, -1720.218261, -1377.830444, 5876.318847, 0.000000, 0.000000, 90.000000), 0, 10789, "xenon_sfse", "ws_plasterwall2", -16);
	CreateDynamicObject(8948, -1714.983154, -1380.759033, 5875.580078, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(2063, -1710.496948, -1376.003295, 5874.744628, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(2063, -1710.496948, -1379.093261, 5874.744628, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(15037, -1712.520751, -1376.589599, 5874.208496, 0.000000, 0.000000, 90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(19355, -1729.341308, -1366.570556, 5873.057617, 0.000000, 90.000000, 0.000000), 0, 3066, "ammotrx", "ammotrn92tarp128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19355, -1729.341308, -1369.050170, 5873.059570, 0.000000, 90.000000, 0.000000), 0, 3066, "ammotrx", "ammotrn92tarp128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19355, -1732.830810, -1368.439575, 5873.057617, 0.000000, 90.000000, 0.000000), 0, 3066, "ammotrx", "ammotrn92tarp128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19355, -1738.802124, -1370.841064, 5873.059570, 0.000000, 90.000000, 0.000000), 0, 3066, "ammotrx", "ammotrn92tarp128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19355, -1738.802124, -1366.580444, 5873.059570, 0.000000, 90.000000, 0.000000), 0, 3066, "ammotrx", "ammotrn92tarp128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19355, -1738.802124, -1368.520996, 5873.061523, 0.000000, 90.000000, 0.000000), 0, 3066, "ammotrx", "ammotrn92tarp128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19355, -1733.991333, -1373.770263, 5873.061523, 0.000000, 90.000000, 0.000000), 0, 3066, "ammotrx", "ammotrn92tarp128", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1728.352172, -1370.146484, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1729.412353, -1370.146484, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1730.483032, -1370.146484, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1730.483032, -1368.646484, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1730.483032, -1367.146484, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1730.483032, -1365.646484, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1729.412353, -1368.646484, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1729.412353, -1367.146484, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1729.412353, -1365.646484, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1728.352172, -1368.646484, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1728.352172, -1367.146484, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1728.352172, -1365.646484, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1728.541259, -1370.244750, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1728.539306, -1370.242797, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1728.541259, -1368.744750, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1728.541259, -1367.244750, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1728.541259, -1365.744750, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1728.541259, -1365.744750, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1728.541259, -1367.244750, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1728.541259, -1368.744750, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1729.412109, -1370.244750, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1730.473144, -1370.124633, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1730.473144, -1370.124633, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1730.473144, -1368.624633, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1730.473144, -1368.624633, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1730.473144, -1367.124633, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1730.473144, -1367.124633, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1730.473144, -1365.624633, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1730.473144, -1365.624633, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1731.942993, -1369.436523, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1731.942993, -1367.405029, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1731.942993, -1368.416015, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1732.942993, -1369.436523, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1733.942993, -1369.436523, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1733.942993, -1367.405029, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1732.942993, -1367.405029, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1733.942993, -1368.416015, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1732.942993, -1368.416015, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1731.923583, -1367.445312, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1732.923583, -1367.445312, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1732.923583, -1367.445312, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1733.923583, -1367.445312, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1733.923583, -1367.445312, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1731.923583, -1367.445312, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1733.923583, -1368.445312, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1732.923583, -1368.445312, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1731.923583, -1368.445312, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1733.923583, -1368.445312, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1732.923583, -1368.445312, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1731.923583, -1368.445312, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1733.923583, -1369.445312, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1733.923583, -1369.445312, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1732.923583, -1369.445312, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1732.923583, -1369.445312, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1731.923583, -1369.445312, 5874.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1731.923583, -1369.445312, 5873.519042, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -2968436);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1737.591552, -1365.595458, 5873.478027, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1737.533447, -1365.565185, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1738.833496, -1365.565185, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1740.133544, -1365.565185, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1740.133544, -1367.065185, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1740.133544, -1368.565185, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1740.133544, -1370.065185, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1740.133544, -1371.565185, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1738.833496, -1367.065185, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1738.833496, -1368.565185, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1738.833496, -1370.065185, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1738.833496, -1371.565185, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1737.533447, -1371.565185, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1737.533447, -1370.065185, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1737.533447, -1368.565185, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1737.533447, -1367.065185, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1737.591552, -1367.095458, 5873.478027, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1737.591552, -1368.595458, 5873.478027, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1737.591552, -1370.095458, 5873.478027, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1737.591552, -1371.595458, 5873.478027, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1738.891601, -1367.095458, 5873.478027, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1738.891601, -1365.595458, 5873.478027, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1738.891601, -1368.595458, 5873.478027, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1738.891601, -1370.095458, 5873.478027, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1738.891601, -1371.595458, 5873.478027, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1740.191528, -1371.595458, 5873.478027, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1740.191528, -1370.095458, 5873.478027, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1740.191528, -1368.595458, 5873.478027, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1740.191528, -1367.095458, 5873.478027, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(19473, -1740.191528, -1365.595458, 5873.478027, 0.000000, 0.000000, 0.000000), 0, 3261, "grasshouse", "veg_marijuana", -5383962);
	SetDynamicObjectMaterial(CreateDynamicObject(2386, -1747.711669, -1376.829956, 5874.025390, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2386, -1747.711669, -1378.840942, 5874.025390, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2386, -1747.711669, -1377.500488, 5873.877929, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(2386, -1747.711669, -1378.150024, 5873.926269, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19562, -1744.372924, -1379.015014, 5873.908203, 0.000000, 0.000000, 32.700000), 0, 16398, "desn2_peckers", "des_cock1", 0);
	CreateDynamicObject(2196, -1746.719482, -1376.812377, 5873.908203, 0.000000, 0.000000, -59.399997);
	CreateDynamicObject(2196, -1747.431030, -1378.345458, 5873.908203, 0.000000, 0.000000, 70.999992);
	SetDynamicObjectMaterial(CreateDynamicObject(2052, -1747.035766, -1378.256958, 5873.917968, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(2052, -1747.035766, -1377.195922, 5873.878906, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(2052, -1750.427978, -1378.256958, 5873.888671, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(2052, -1750.456542, -1377.195922, 5873.898437, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -4368);
	SetDynamicObjectMaterial(CreateDynamicObject(1575, -1718.943481, -1366.117797, 5874.005371, 0.000000, 0.000000, 15.000002), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1575, -1718.943481, -1366.117797, 5874.152343, 0.000000, 0.000000, 15.000002), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1575, -1719.030639, -1365.789916, 5874.005371, 0.000000, 0.000000, 15.000002), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1575, -1719.115600, -1365.471679, 5874.005371, 0.000000, 0.000000, 15.000002), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1575, -1718.412841, -1365.976074, 5874.005371, 0.000000, 0.000000, 15.000002), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1575, -1718.500244, -1365.648437, 5874.005371, 0.000000, 0.000000, 15.000002), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1575, -1718.584472, -1365.329589, 5874.005371, 0.000000, 0.000000, 15.000002), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1575, -1718.584472, -1365.329589, 5874.161621, 0.000000, 0.000000, 15.000002), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(1575, -1718.433593, -1365.899169, 5874.153808, 0.000000, 0.000000, 15.000002), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	CreateDynamicObject(2190, -1744.019165, -1376.393310, 5873.820800, 0.000000, 0.000000, 25.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(19562, -1744.254272, -1379.200317, 5873.908203, 0.000000, 0.000000, 0.000000), 0, 16398, "desn2_peckers", "des_cock1", 0);
	CreateDynamicObject(2331, -1743.891967, -1375.682250, 5873.345703, 0.000000, 0.000000, -25.600002);
	CreateDynamicObject(2322, -1743.915771, -1375.659667, 5874.054687, 0.000000, 0.000000, 43.599998);
	SetDynamicObjectMaterial(CreateDynamicObject(19562, -1744.320312, -1377.717773, 5873.908203, 0.000000, 0.000000, -10.800004), 0, 16398, "desn2_peckers", "des_cock1", -16);
	CreateDynamicObject(19808, -1743.681152, -1377.113647, 5873.935546, 0.000000, 0.000000, 64.100006);
	CreateDynamicObject(2741, -1744.155639, -1378.149047, 5873.966796, -90.000000, 90.000000, 0.000000);
	CreateDynamicObject(2741, -1743.825317, -1378.829711, 5873.966796, -90.000000, 90.000000, 0.000000);
	CreateDynamicObject(18633, -1744.284179, -1378.146606, 5874.034179, 110.999839, 0.000000, 90.000000);
	CreateDynamicObject(18633, -1743.989868, -1378.827270, 5873.998046, 110.999839, 0.000000, 90.000000);
	CreateDynamicObject(18875, -1744.314819, -1378.143188, 5874.485839, 45.000000, 0.000000, 90.000000);
	CreateDynamicObject(18875, -1744.024536, -1378.823852, 5874.447753, 45.000000, 0.000000, 90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(2767, -1743.624145, -1378.131713, 5873.923339, 0.000000, 180.000000, 90.000000), 0, 1676, "wshxrefpump", "metalic128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19808, -1743.821289, -1378.823852, 5874.042480, 0.000000, 0.000000, 90.000000), 0, 1676, "wshxrefpump", "metalic128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19808, -1743.661132, -1378.823852, 5874.042480, 0.000000, 0.000000, 90.000000), 0, 1676, "wshxrefpump", "metalic128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19808, -1744.141601, -1378.143188, 5874.042480, 0.000000, 0.000000, 90.000000), 0, 1676, "wshxrefpump", "metalic128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19808, -1743.991455, -1378.143188, 5874.042480, 0.000000, 0.000000, 90.000000), 0, 1676, "wshxrefpump", "metalic128", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19488, -1743.640625, -1378.170410, 5873.910644, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	SetDynamicObjectMaterial(CreateDynamicObject(19488, -1743.590576, -1378.090332, 5873.910644, 0.000000, 0.000000, 0.000000), 0, 6102, "gazlaw1", "Bow_church_grass_gen", -16);
	CreateDynamicObject(1499, -1719.739379, -1378.079711, 5873.848144, 0.000000, 0.000000, 90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(19355, -1719.623779, -1377.252563, 5874.872070, 0.000000, 0.000000, 0.000000), 0, 13691, "bevcunto2_lahills", "crazypave", 1);
	CreateDynamicObject(2478, -1713.182128, -1372.746215, 5875.773925, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(2478, -1710.511108, -1375.556884, 5875.773925, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(2478, -1710.511108, -1379.157470, 5875.773925, 0.000000, 0.000000, -90.000000);
	CreateDynamicObject(2969, -1713.107910, -1373.058227, 5874.781250, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2969, -1713.107910, -1371.807006, 5874.318359, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2969, -1710.496459, -1378.788452, 5874.781250, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2969, -1710.496459, -1376.737792, 5875.187011, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2479, -1713.142333, -1371.855224, 5874.794433, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2479, -1710.541748, -1375.895507, 5874.813964, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(2654, -1710.425170, -1379.702636, 5874.369140, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2654, -1710.525268, -1378.641601, 5875.273437, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(964, -1718.828857, -1379.278686, 5873.780761, 0.000000, 0.000000, -39.299995);
	CreateDynamicObject(2043, -1719.108032, -1378.948364, 5874.833007, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2035, -1718.790039, -1379.715332, 5874.743164, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(920, -1718.851318, -1373.375732, 5874.333007, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(920, -1718.851318, -1374.827026, 5874.333007, 0.000000, 0.000000, 0.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1733.733276, -1372.997314, 5873.448730, 0.000000, 0.000000, 0.000000), 0, 11631, "mp_ranchcut", "mpCJ_WOOD_DARK", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(743, -1734.443603, -1373.397705, 5873.483398, 0.000000, -87.199996, 0.000000), 0, 11631, "", "", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(19621, -1730.771850, -1374.689208, 5873.229492, 0.000000, 0.000000, 0.000000), 0, 18652, "", "", 0);
	CreateDynamicObject(14774, -1751.428588, -1367.014404, 5875.786621, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(14774, -1751.428588, -1367.014404, 5874.131347, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19473, -1751.448974, -1367.645874, 5874.998535, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19473, -1751.448974, -1367.645874, 5873.312011, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19087, -1751.432495, -1367.643188, 5877.278320, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18703, -1751.426269, -1367.509033, 5873.954101, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18703, -1751.426269, -1367.509033, 5872.124023, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2192, -1751.282104, -1368.451660, 5873.133789, 0.000000, 0.000000, -22.500005);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, -1750.119262, -1367.440551, 5874.791503, 0.000000, 0.000000, 0.000000), 0, 10789, "", "", 0);
	CreateDynamicObject(14774, -1748.728637, -1367.014404, 5875.786621, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(14774, -1748.728637, -1367.014404, 5874.131347, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19473, -1748.749023, -1367.645874, 5874.998535, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19473, -1748.749023, -1367.645874, 5873.312011, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19087, -1748.732543, -1367.643188, 5877.278320, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18703, -1748.726318, -1367.509033, 5873.954101, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18703, -1748.726318, -1367.509033, 5872.124023, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2192, -1748.695434, -1368.100952, 5873.133789, 0.000000, 0.000000, -12.699995);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, -1747.419311, -1367.440551, 5874.791503, 0.000000, 0.000000, 0.000000), 0, 10789, "", "", 0);
	CreateDynamicObject(14774, -1746.028686, -1367.014404, 5875.786621, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(14774, -1746.028686, -1367.014404, 5874.131347, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19473, -1746.049072, -1367.645874, 5874.998535, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19473, -1746.049072, -1367.645874, 5873.312011, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19087, -1746.032592, -1367.643188, 5877.278320, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18703, -1746.026367, -1367.509033, 5873.954101, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18703, -1746.026367, -1367.509033, 5872.124023, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2192, -1745.746215, -1367.433471, 5873.133789, 0.000000, 0.000000, 77.999977);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, -1744.719360, -1367.440551, 5874.791503, 0.000000, 0.000000, 0.000000), 0, 10789, "", "", 0);
	CreateDynamicObject(14774, -1743.328735, -1367.014404, 5875.786621, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(14774, -1743.328735, -1367.014404, 5874.131347, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19473, -1743.349121, -1367.645874, 5874.998535, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19473, -1743.349121, -1367.645874, 5873.312011, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19087, -1743.332641, -1367.643188, 5877.278320, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18703, -1743.326416, -1367.509033, 5873.954101, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(18703, -1743.326416, -1367.509033, 5872.124023, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(2192, -1742.760742, -1368.139282, 5873.133789, 0.000000, 0.000000, 48.399997);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, -1742.019409, -1367.440551, 5874.791503, 0.000000, 0.000000, 0.000000), 0, 10789, "", "", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(18762, -1752.819213, -1367.440551, 5874.791503, 0.000000, 0.000000, 0.000000), 0, 10789, "", "", 0);
	CreateDynamicObject(19922, -1749.141601, -1371.929321, 5873.115722, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(19922, -1746.009765, -1371.929321, 5873.115722, 0.000000, 0.000000, 180.000000);
	CreateDynamicObject(19473, -1750.811889, -1372.084594, 5874.002441, 0.000000, 70.500038, 19.799999);
	CreateDynamicObject(19922, -1750.821777, -1377.829833, 5873.115722, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(19922, -1747.419799, -1377.870605, 5873.115722, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(19922, -1744.050537, -1377.831420, 5873.115722, 0.000000, 0.000000, 90.000000);
	SetDynamicObjectMaterial(CreateDynamicObject(2767, -1750.406982, -1378.274780, 5873.937500, 0.000000, 180.000000, 90.000000), 0, 8572, "", "", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2767, -1750.406982, -1377.183837, 5873.937500, 0.000000, 180.000000, 90.000000), 0, 8572, "", "", 0);
	SetDynamicObjectMaterial(CreateDynamicObject(2767, -1747.026733, -1378.274780, 5873.937500, 0.000000, 180.000000, 90.000000), 0, 8572, "", "", 0);
	CreateDynamicObject(19473, -1749.696533, -1371.476806, 5874.193359, 0.000000, 78.500007, -55.699813);
	CreateDynamicObject(19473, -1744.974609, -1371.246215, 5874.138183, 0.000000, 78.500007, -90.000000);
	CreateDynamicObject(19473, -1746.789306, -1371.660156, 5874.182617, 0.000000, 78.500007, 0.000000);
	CreateDynamicObject(19473, -1747.857177, -1371.530029, 5874.223144, 0.000000, 78.500007, 180.000000);
	CreateDynamicObject(19590, -1748.448242, -1372.397583, 5873.925292, 0.000000, 90.000000, 120.299987);
	CreateDynamicObject(19590, -1745.734985, -1372.280395, 5873.925292, 0.000000, 90.000000, -70.999900);
	CreateDynamicObject(19583, -1746.775512, -1372.462768, 5873.934570, 0.000000, 180.000000, 170.599960);
	CreateDynamicObject(19583, -1746.708496, -1372.467651, 5873.934570, 0.000000, 0.000000, -157.399963);
	SetDynamicObjectMaterial(CreateDynamicObject(2767, -1747.015869, -1377.183837, 5873.937500, 0.000000, 180.000000, 90.000000), 0, 8572, "", "", 0);
	CreateDynamicObject(2006, -1750.500854, -1378.456665, 5873.974609, 90.000000, 0.000000, 70.200027);
	CreateDynamicObject(2006, -1750.555053, -1377.014160, 5873.974609, 90.000000, 0.000000, 70.200027);
	CreateDynamicObject(2006, -1747.129760, -1378.362548, 5873.974609, 90.000000, 0.000000, 70.200027);
	CreateDynamicObject(2006, -1747.122436, -1377.164794, 5873.974609, 90.000000, 0.000000, 70.200027);
	CreateDynamicObject(942, -1726.903930, -1361.375244, 5875.510742, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(3761, -1738.180541, -1360.778564, 5875.106445, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(3761, -1736.039916, -1356.756958, 5875.106445, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(3577, -1730.615966, -1357.537353, 5873.871093, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(925, -1730.148925, -1356.828491, 5875.600585, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(3630, -1724.212280, -1357.308349, 5874.137207, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(930, -1733.390747, -1365.731079, 5873.600585, 0.000000, 0.000000, -12.899999);
	CreateDynamicObject(1431, -1733.066528, -1366.470581, 5873.732421, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(1431, -1731.675659, -1365.719970, 5873.732421, 0.000000, 0.000000, 90.000000);
	CreateDynamicObject(1271, -1732.393554, -1365.696777, 5873.463378, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(944, -1729.667968, -1363.283569, 5873.968750, 0.000000, 0.000000, 0.000000);
	CreateDynamicObject(930, -1731.548217, -1363.979003, 5873.600585, 0.000000, 0.000000, 69.200035);


    //temp
    new druglabdim;
	druglabdim = CreateDynamicObject(19462, 139.87340, 112.29920, 883.11353,   0.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	druglabdim = CreateDynamicObject(19462, 139.86134, 102.66752, 883.11353,   0.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	druglabdim = CreateDynamicObject(19462, 139.90088, 93.04875, 883.11353,   0.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	druglabdim = CreateDynamicObject(19462, 134.97510, 88.32080, 883.11353,   0.00000, 0.00000, 90.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	druglabdim = CreateDynamicObject(19462, 125.34880, 88.32080, 883.11353,   0.00000, 0.00000, 90.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	druglabdim = CreateDynamicObject(19462, 115.71640, 88.32080, 883.11353,   0.00000, 0.00000, 90.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	druglabdim = CreateDynamicObject(19462, 110.80820, 93.04470, 883.11353,   0.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	druglabdim = CreateDynamicObject(19462, 110.80820, 102.67190, 883.11353,   0.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	druglabdim = CreateDynamicObject(19462, 110.79543, 112.28381, 883.11353,   0.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	druglabdim = CreateDynamicObject(19462, 134.97510, 117.02240, 883.11353,   0.00000, 0.00000, 90.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	druglabdim = CreateDynamicObject(19462, 125.36813, 117.02755, 883.11353,   0.00000, 0.00000, 90.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	druglabdim = CreateDynamicObject(19462, 115.71640, 117.02240, 883.11353,   0.00000, 0.00000, 90.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	druglabdim = CreateDynamicObject(19462, 115.71640, 114.90050, 883.11353,   0.00000, 0.00000, 90.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	CreateDynamicObject(1497, 110.88760, 115.15990, 881.33740,   0.00000, 0.00000, 90.00000);
	druglabdim = CreateDynamicObject(19462, 120.62310, 110.17510, 883.11353,   0.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	druglabdim = CreateDynamicObject(19462, 120.62310, 100.55470, 883.11353,   0.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	druglabdim = CreateDynamicObject(19462, 117.48110, 92.16320, 883.11353,   0.00000, 0.00000, 139.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 10375, "subshops_sfs", "ws_altz_wall7", 0);
	CreateDynamicObject(14584, 137.55440, 84.02240, 883.13867,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1685, 138.79739, 115.88040, 882.08002,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1685, 138.79739, 114.06170, 882.08002,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1685, 138.79739, 112.25030, 882.08002,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1685, 136.96060, 115.88040, 882.08002,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1685, 136.96060, 114.06170, 882.08002,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1685, 136.96060, 112.25030, 882.08002,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1575, 137.67508, 103.22469, 882.46399,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1575, 137.67509, 100.87720, 882.46399,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1575, 137.67509, 102.08820, 882.46399,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1577, 137.70181, 93.14232, 882.46637,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(941, 137.75244, 91.00209, 881.84302,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(941, 136.91660, 89.46350, 881.84302,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1575, 137.67960, 91.28750, 882.30402,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(335, 137.69710, 91.31690, 882.65491,   0.00000, 180.00000, 90.00000);
	CreateDynamicObject(941, 134.56509, 89.46350, 881.84302,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(942, 118.82980, 91.56320, 883.75232,   0.00000, 0.00000, 50.00000);
	CreateDynamicObject(1219, 132.12622, 89.80931, 881.36194,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1438, 132.08620, 89.52420, 881.57031,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1220, 134.44850, 89.57120, 882.63470,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1450, 120.65225, 89.29112, 881.92188,   0.00000, 0.00000, 180.00000);
	CreateDynamicObject(19273, 136.59830, 108.30040, 883.02832,   0.00000, 0.00000, 270.00000);
	CreateDynamicObject(19273, 136.59830, 94.88510, 883.02832,   0.00000, 0.00000, 270.00000);
	CreateDynamicObject(19273, 136.59830, 105.76170, 883.02832,   0.00000, 0.00000, 270.00000);
	CreateDynamicObject(19273, 136.59830, 98.49600, 883.02832,   0.00000, 0.00000, 270.00000);
	CreateDynamicObject(1348, 139.10190, 92.15050, 881.92188,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(1348, 139.10188, 90.19260, 881.92188,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(925, 131.79910, 116.01530, 882.35602,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(925, 134.25365, 116.01528, 882.35602,   0.00000, 0.00000, 0.00000);
	druglabdim = CreateDynamicObject(1649, 122.91750, 96.21290, 883.00110,   0.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 2361, "lsmall_shops", "lsmall_window01", 0xFF000000);
	druglabdim = CreateDynamicObject(1649, 125.13930, 98.42190, 883.00110,   0.00000, 0.00000, 90.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 2361, "lsmall_shops", "lsmall_window01", 0xFF000000);
	druglabdim = CreateDynamicObject(1649, 125.13930, 98.42190, 883.00110,   0.00000, 0.00000, 270.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 2361, "lsmall_shops", "lsmall_window01", 0xFF000000);
	druglabdim = CreateDynamicObject(1649, 122.91750, 96.21290, 883.00110,   0.00000, 0.00000, 180.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 2361, "lsmall_shops", "lsmall_window01", 0xFF000000);
	CreateDynamicObject(2604, 124.55540, 98.16410, 882.14252,   0.00000, 0.00000, 270.00000);
	CreateDynamicObject(2608, 120.91500, 97.54670, 882.76318,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(2606, 122.71180, 96.52070, 882.76318,   0.00000, 0.00000, 180.00000);
	druglabdim = CreateDynamicObject(1649, 120.23750, 100.65800, 883.00110,   0.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 2361, "lsmall_shops", "lsmall_window01", 0xFF000000);
	druglabdim = CreateDynamicObject(1649, 120.23750, 100.65800, 883.00110,   0.00000, 0.00000, 180.00000);
	SetDynamicObjectMaterial( druglabdim, 0, 2361, "lsmall_shops", "lsmall_window01", 0xFF000000);
	CreateDynamicObject(1671, 122.00837, 99.20654, 881.82288,   0.00000, 0.00000, 120.00000);
	CreateDynamicObject(1671, 122.36590, 97.76700, 881.82288,   0.00000, 0.00000, 40.00000);
	druglabdim = CreateDynamicObject(16151, 121.79310, 107.91300, 881.70331,   0.00000, 0.00000, 180.00000);
	SetDynamicObjectMaterial( druglabdim, 7, 6284, "bev_law2", "brick", 0);
	CreateDynamicObject(1550, 121.05980, 96.43600, 881.71741,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1575, 122.75370, 107.33430, 882.30402,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(335, 122.76330, 107.45470, 882.68182,   0.00000, 150.00000, 270.00000);
	CreateDynamicObject(2674, 136.22978, 97.63139, 881.39600,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2674, 136.61621, 95.83095, 881.39600,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2674, 135.35635, 99.42632, 881.39600,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2674, 136.39017, 101.99512, 881.39600,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2674, 135.88887, 104.94672, 881.39600,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2674, 136.71642, 107.08731, 881.39600,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(3761, 131.51559, 111.08340, 882.68152,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(349, 120.84307, 108.43884, 882.58942,   0.00000, 270.00000, -33.00000);
	CreateDynamicObject(1665, 122.75224, 105.24932, 882.34943,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1665, 122.79320, 106.38452, 882.34943,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1486, 122.78927, 105.77230, 882.46942,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1486, 122.94960, 106.83170, 882.44940,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1486, 122.74930, 104.89230, 882.44940,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(941, 131.55811, 101.20610, 881.84302,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(936, 131.55516, 106.29452, 881.84302,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(941, 131.55811, 103.76580, 881.84302,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(941, 131.55811, 98.68850, 881.84302,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19583, 131.57935, 99.87844, 882.33472,   0.00000, 0.00000, 309.00000);
	CreateDynamicObject(916, 131.56180, 103.49900, 882.39508,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(916, 131.56180, 104.49800, 882.39508,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19473, 131.34320, 107.16060, 882.37488,   90.00000, 0.00000, 0.00000);
	CreateDynamicObject(11745, 131.53801, 100.96403, 882.43738,   0.00000, 0.00000, 45.00000);
	CreateDynamicObject(1578, 131.49541, 101.85710, 882.29639,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19836, 131.81427, 98.94765, 882.31628,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2654, 131.39740, 98.55730, 882.53619,   0.00000, 0.00000, 18.00000);
	CreateDynamicObject(19562, 131.83760, 99.51270, 882.33667,   90.00000, 0.00000, 0.00000);
	CreateDynamicObject(19583, 131.96651, 105.64130, 882.33472,   0.00000, 0.00000, 309.00000);
	CreateDynamicObject(1221, 131.53230, 97.18280, 881.80469,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(8302, 124.21916, 89.19752, 881.36328,   0.00000, 0.00000, 180.00000);
	CreateDynamicObject(2860, 123.63851, 109.18971, 881.35809,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2255, 121.19230, 112.26800, 883.42181,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(2255, 121.19230, 105.32630, 883.42181,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19174, 127.83910, 116.92870, 883.73761,   0.00000, 0.00000, 0.00000);
	druglabdim = CreateObject(4682, 121.20590, 102.89080, 861.60382,   0.00000, 0.00000, 0.00000);
	SetObjectMaterial(druglabdim, 10, 18245, "cw_junkyardmachin", "Was_scrpyd_baler_floor", 0);
	druglabdim = CreateDynamicObject(4682, 121.20590, 102.89080, 904.64380,   0.00000, 180.00000, 0.00000);
	SetDynamicObjectMaterial(druglabdim, 10, 9494, "chinatownsfe", "Was_scrpyd_baler_floor", 0);

    return 1;
}

hook OnGameModeInit()
{
    LoadDrugInteriors();
    return 1;
}

CMD:deletedruglab(playerid, params[]) {
	new dl = -1;
	if(PlayerInfo[playerid][pAdmin] < 7 && !PlayerInfo[playerid][pDynamicAdmin])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	if(sscanf(params, "i", dl))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /deletedruglab [dl]");
	}
	if(!(0 <= dl < MAX_DRUG_LABS)) {
		return SendClientMessage(playerid, COLOR_GREY, "Out of bounds drug lab ID specified.");
	}
	if(DrugLabs[dl][dlSqlID] > 0) {

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "DELETE FORM `DrugLabss` WHERE `dl_sqlID` = '%d'",  DrugLabs[dl][dlSqlID]);
		mysql_tquery(connectionID, queryBuffer);
		
		DrugLabs[dl][dlSqlID] = 0;
		DrugLabs[dl][dlOrgOwner] = -1;
		for(new i = 0; i < 10; i++) 
		{
			if(IsValidDynamicActor(DrugLabs[dl][dlActor][i])) 
        		DestroyDynamicActor(DrugLabs[dl][dlActor][i]); 

        	DrugLabs[dl][dlActorsUpgLevel][i] = 0;
			DrugLabs[dl][dlActor][i] = INVALID_STREAMER_ID;
		}
		DrugLabs[dl][dlSafeDrug][0] = 0;
		DrugLabs[dl][dlSafeDrug][1] = 0;
		DrugLabs[dl][dlSafeDrug][2] = 0;
		DrugLabs[dl][dlSafeDrug][3] = 0;
		DrugLabs[dl][dlSeeds] = 0;

		if(IsValidDynamic3DTextLabel(DrugLabs[dl][dlLabel]))
			DestroyDynamic3DTextLabel(DrugLabs[dl][dlLabel]);

		if(IsValidDynamicPickup(DrugLabs[dl][dlPickup]))
			DestroyDynamicPickup(DrugLabs[dl][dlPickup]);

		if(IsValidDynamic3DTextLabel(DrugLabs[dl][dlStorageText]))
			DestroyDynamic3DTextLabel(DrugLabs[dl][dlStorageText]);

		if(IsValidDynamicPickup(DrugLabs[dl][dlStoragePickup]))
			DestroyDynamicPickup(DrugLabs[dl][dlStoragePickup]);

	} else {
		SendClientMessage(playerid, COLOR_GREY, "Invalid drug lab.");
	}
	return 1;
}

CMD:editdruglab(playerid, params[]) {
	new dl = -1;
	if(PlayerInfo[playerid][pAdmin] < 7 && !PlayerInfo[playerid][pDynamicAdmin])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	if(sscanf(params, "i", dl))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /editdruglab [labid]");
	}

	SendClientMessage(playerid, COLOR_GREY, "No functionality yet.");
	return 1;
}

CMD:createdruglab(playerid, params[])
{
	new type, price;
	if(PlayerInfo[playerid][pAdmin] < 7 && !PlayerInfo[playerid][pDynamicAdmin])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	if(sscanf(params, "ii", type, price)) 
	{
		SendClientMessageEx(playerid, COLOR_SYNTAX, "Usage: /createdruglab [type] [price]");
		return SendClientMessageEx(playerid, COLOR_SYNTAX, "Available Types: 0 (Weed) 1 (Coke) 2 (Ecstasy) 3 (Meth)");
	}
	if(GetPlayerVirtualWorld(playerid) != 0 || GetPlayerInterior(playerid) != 0) {
		return SendClientMessage(playerid, COLOR_GREY, "Drug labs can only exist in Virtual world and interior ID 0");
	}
	new dl = getNextDrugLab();

	if(dl == -1) 
		return SendClientMessage(playerid, COLOR_WHITE, "Contact a developer to increase the maximum number of drug labs.");
	if(type < 0 || type > 3) 
		return SendClientMessage(playerid, COLOR_GREY, "Invalid type");
 	if(price < 1) 
	 	return SendClientMessage(playerid, COLOR_GREY, "Invalid price");

	DrugLabs[dl][dlPrice] = price;

	setupDrugLab(playerid, type, dl);

	AddDrugLab(dl);
	SendClientMessageEx(playerid, COLOR_WHITE, "You have successfully created a drug lab.");
    return 1;
}


CMD:buydruglab(playerid, params[]) {

	if(PlayerInfo[playerid][pGang] == -1) 
		return SendClientMessageEx(playerid, COLOR_GREY, "You cant use this command as you're not in a gang. ");
    if(PlayerInfo[playerid][pGangRank] < 6) 
		return SendClientMessageEx(playerid, COLOR_GREY, "Only rank 6 can buy a drug lab");
	new dl = GetNearestDrugLab(playerid);
	if(dl == -1)
		return SendClientMessageEx(playerid, COLOR_GREY, "You are not near a drug lab");
	if(DrugLabs[dl][dlOrgOwner] != -1) 
		return SendClientMessageEx(playerid, COLOR_GREY, "This drug lab is not for sale");
	if(PlayerInfo[playerid][pCash] < DrugLabs[dl][dlPrice]) 
		return SendClientMessageEx(playerid, COLOR_GREY, "You don't have enough money to purchase this drug lab.");


	new OrgID = PlayerInfo[playerid][pGang];
	DrugLabs[dl][dlOrgOwner] = OrgID;
	DrugLabs[dl][dlOrgOwnerSqlID] = OrgID;
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `DrugLabss` SET `dl_org_sqlID` = '%d' WHERE `dl_sqlID` = '%d'",  DrugLabs[dl][dlOrgOwnerSqlID], DrugLabs[dl][dlSqlID]);
	mysql_tquery(connectionID, queryBuffer);
	GivePlayerCash(playerid, -DrugLabs[dl][dlPrice]);
	SendClientMessageEx(playerid, COLOR_WHITE, "You have purchased this drug lab, use /druglab to access it.");
	DrugLabs_Refresh(dl);
	return true;
}

CMD:testenter(playerid, params[])
{
	DrugLabEnterExit(playerid);
	return 1;
}