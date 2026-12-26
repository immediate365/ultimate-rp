
// ---------------------------------------
#define MAX_LISTED_NUMBERS          50
#define MAX_LISTED_OBJECTS          50
#define MAX_LISTED_STATIONS         50
#define MAX_SPLIT_LENGTH            70
// ---------------------------------------
#define MAX_REPORTS         		100
#define MAX_HOUSES          		1500
#define MAX_GARAGES           		1000
#define MAX_BUSINESSES      		1000
#define MAX_ENTRANCES               600
#define MAX_PLAYER_CLOTHING     	15
#define	MAX_DEPLOYED_ITEMS   		50
#define MAX_SPAWNED_VEHICLES        4
#define MAX_ANTICHEAT_WARNINGS      8
#define MAX_FACTIONS                12
#define MAX_FACTION_RANKS           30
#define MAX_FACTION_SKINS           15
#define MAX_FACTION_CARS            20
#define MAX_FACTION_DIVISIONS       5
#define MAX_GANG_CREWS              5
#define MAX_DEPLOYABLES             50
#define MAX_FIRES                   100
#define MAX_LANDS                   150
#define MAX_LOCKERS                 100
#define MAX_GANGS                   15
#define MAX_GANG_SKINS              10
#define MAX_POINTS                  12
#define MAX_TURFS                   40
#define MAX_BANK_ROBBERS            8
#define MAX_LOCATIONS               30
#define MAX_ATMS                    50
#define MAX_WEAPON_RACKS            500
#define MAX_GATES 					200
#define MAX_PAYPHONES           	100
// --------------------------------------
#define SCM SendClientMessage
// ---------------------------------------
#define RED_TEAM    0
#define BLUE_TEAM   1
// ---------------------------------------
//#define strcpy(%0,%1)   strcat(((%0[0] = 0), %0), %1)
#define strmatch(%1,%2) 			(!strcmp(%1,%2,true))
#define percent(%0,%1)  floatround((float((%0)) / 100) * (%1))
#define Random(%0,%1)   (trueRandom((%1) - (%0)) + (%0))
// ---------------------------------------
#define HOLDING(%0) \
	((newkeys & (%0)) == (%0))
#define RELEASED(%0) \
	(((newkeys & (%0)) != (%0)) && ((oldkeys & (%0)) == (%0)))
#define PRESSED(%0) \
	(((newkeys & (%0)) == (%0)) && ((oldkeys & (%0)) != (%0)))
// ---------------------------------------

nullcheckstrcmp(const string1[], const string2[], bool:ignorecase=false, length=cellmax)
{
	if(isnull(string1) || isnull(string2))
	    return -1;
	    
	return strcmp(string1, string2, ignorecase, length);
}
#if defined _ALS_strcmp
    #undef strcmp
#else
    #define _ALS_strcmp
#endif
#define strcmp nullcheckstrcmp

// Hooking for youtube links
PlayAudioStream_Ex(playerid, url[], Float:posX = 0.0, Float:posY = 0.0, Float:posZ = 0.0, Float:distance = 50.0, usepos = 0)
{
	PlayAudioStreamForPlayer(playerid, url, posX, posY, posZ, distance, usepos);
}
#if defined _ALS_PlayAudioStreamForPlayer
        #undef PlayAudioStreamForPlayer
#else
        #define _ALS_PlayAudioStreamForPlayer
#endif
#define PlayAudioStreamForPlayer PlayAudioStream_Ex


//----------------
new
	List: gateArray;

listDelete_DestroyDynamicObject(objectid)
{
	if(LIST_contains_val(gateArray, objectid))
	{
		LIST_remove_val(gateArray, objectid);
	}
	return DestroyDynamicObject(objectid);
}
#if defined _ALS_DestroyDynamicObject
  	#undef DestroyDynamicObject
#else
	#define _ALS_DestroyDynamicObject
#endif
#define DestroyDynamicObject listDelete_DestroyDynamicObject