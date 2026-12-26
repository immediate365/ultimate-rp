#define ROUTES_PER_RUN 10
#define HOUSE_CACHE 25

enum {
    GA_ROUTE,
    GA_HOUSE
};

enum gaRoute {
    Float: gbPosX,
    Float: gbPosY,
    Float: gbPosZ
};

// Add positions below.
const garbagePositions[][gaRoute] = { 
    {0.0, 0.0, 0.0},
    {0.0, 0.0, 0.0},
    {0.0, 0.0, 0.0},
    {0.0, 0.0, 0.0},
    {0.0, 0.0, 0.0},
    {0.0, 0.0, 0.0},
    {0.0, 0.0, 0.0},
    {0.0, 0.0, 0.0},
    {0.0, 0.0, 0.0},
    {0.0, 0.0, 0.0},
    {0.0, 0.0, 0.0}
};

enum gjEnum {
    gjActive,
    gjCurRoute,
    gjConsecutive,
    gjRoutes[ROUTES_PER_RUN],
    gjType[ROUTES_PER_RUN],
};
new stock GarbageJob[MAX_PLAYERS][gjEnum];

enum hcEnum {
    hcID[HOUSE_CACHE],
    hcCt
};

new stock lHouseCache[sizeof(garbagePositions)][hcEnum];
new stock cachedHouses = false;

hook OnPlayerConnect(playerid) 
{
    GarbageJob[playerid][gjActive] = false;
    GarbageJob[playerid][gjCurRoute] = -1;
    GarbageJob[playerid][gjConsecutive] = 0;

    for(new i = 0; i < ROUTES_PER_RUN; i ++) {
        GarbageJob[playerid][gjRoutes][i] = -1;
    }
    return 1;
}

// ** IsGarbageMan: Validate if player is an actual Garbage man.
// @playerid - server player ID: utilize to access player array
stock IsGarbageMan(playerid) {
    return true;
}

// ** GenerateValidRoute: Random route not present in current route graph.
// @playerid - server player ID: utilize to access job array
stock GenerateValidRoute(playerid) 
{
    new toInsert = Random(sizeof(garbagePositions)), i = 0;
    while (i < ROUTES_PER_RUN)
    {
        if(GarbageJob[playerid][gjRoutes][i] == toInsert)
        {
            toInsert = Random(sizeof(garbagePositions));
            i = 0;
            continue;
        }
        else if(GarbageJob[playerid][gjRoutes][i] == -1) {
            GarbageJob[playeriod][gjRoutes][i] = toInsert;
            break;
        }
        i++;
    }  
    return 1;
}

// ** CalculateNearbyRoute: Finds and returns the index of the nearest route to the current given index.
// @from - garbagePositions array index: from where the next route will be calculated.
stock CalculateNearbyRoute(from) 
{
    if(cur >= 0) {
        new nearest = -1, Float: nearestDistance = 99999.9;
        for(new i = 0; i < sizeof(garbagePositions); i++)
        {
            new tDist = VectorSize(garbagePositions[i][gbPosX] - garbagePositions[from][gbPosX], garbagePositions[i][gbPosX] - garbagePositions[from][gbPosX], garbagePositions[i][gbPosZ] - garbagePositions[from][gbPosX]);
            if(i != from && tDist < nearestDst) {
                nearest = i;
                nearestDistance = tDist;
            }
        }
        return nearest;
    }
    return -1;
}

stock CacheHouses() 
{
    if(!cachedHouses) 
    {        
        foreach(new h : House) 
        {
            for(new i = 0; i < sizeof(garbagePositions); i++)
            {
                if(lHouseCache[i][hcCt] < HOUSE_CACHE)
                {
                    if(VectorSize(HouseInfo[h][hPosX] - garbagePositions[from][gbPosX], HouseInfo[h][hPosY] - garbagePositions[from][gbPosY], HouseInfo[h][hPosZ] - garbagePositions[from][gbPosZ]) < 250.0)
                    {
                        lHouseCache[i][hcID][lHouseCache[i][hcCt]++] = h;
                    }
                }
            }
        }
        cachedHouses = true;
    }
    return 1;
}

/*CMD:garbage(playerid, params[]) {
    if(!IsGarbageMan(playerid))
    {
        return SendClientMessage(playerid, COLOR_GREY, "You are not a garbage man.");
    }
    
    return 1;
}*/
