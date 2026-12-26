/*
* Gun Factory System
* Materials -> Gun Production.
*/

new Float: gfInterior[] = { 0.0, 0.0, 0.0 };

#define MAX_GUN_FACTORY MAX_GANGS

enum E_GFACTORY {
    gfID,
    Float: gfEntrance[3],
    gfDimension,
    gfGang,

};

new GunFactory[MAX_GUN_FACTORY][E_GFACTORY]; 

stock GetInsideGunFactory(playerid) 
{
    if(IsPlayerInRangeOfPoint(playerid, 50.0, gfInterior[0], gfInterior[1], gfInterior[2]))
    {
        static world = GetPlayerVirtualWorld(playerid);
        for(new i = 0; i < MAX_GUN_FACTORY; i++) 
        {
            if(GunFactory[i][gfDimension] == world)
                return i;
        }
    }
    return -1;
}

stock GetNearbyGunFacotry(playerid, Float: radii = 5.0) {
    new gfId;

    if((gfId = GetInsideGunFactory(playerid)) != -1)
    {
        return gfId;
    }

    for(new i = 0; i < MAX_GUN_FACTORY; i++) 
    {
        if(IsPlayerInRangeOfPoint(playerid, radii, gfEntrance[0], gfEntrance[1], gfEntrance[2]))
        {
            return i;
        }
    }
    return -1;
}

stock UseGunFactory(playerid) 
{   
    return false;
}

CMD:gunfactory(playerid, params[])
{
    if(!UseGunFactory(playerid))
    {
        return SendClientMesssage(playerid, COLOR_GREY, "Your gang cannot operate this gun-factory.")
    }
    return 1;
}

/*Dialog:GunFactory(playerid, response, listitem, inputtext[])
{

}*/
