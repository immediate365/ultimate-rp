/*CMD:carnumber(playerid, params[])
{
	
	new vehicleindex = GetPlayerVehicleID(playerid), tmpobjid, string[32];
	
	if(PlayerInfo[playerid][pAdmin] < 3 && !PlayerInfo[playerid][pDynamicAdmin])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "you need to be in a police car to do this.");
	}
	if(!IsCustomVehicle(vehicleindex))
	{
		return SendClientMessage(playerid, COLOR_GREY, "You can't modify this vehicle.");
	}
	if(isnull(params) || strlen(params) > 5)
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /carnumber [number ('none' to reset)]");
	}
	switch(GetVehicleModel(GetPlayerVehicleID(playerid)))
	{
		case 596:
		{
			tmpobjid = CreateDynamicObject(19483,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
    		SetDynamicObjectMaterialText(tmpobjid, 0, "{000000}" params, 130, "Ariel", 199, 1, 0, 0, 1);
    		AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.118, -0.944, 0.795, -179.499, 92.200, 450.000);
		}
	}
	return 1;
}
*/