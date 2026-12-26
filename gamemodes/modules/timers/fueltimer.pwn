forward FuelTimer();
public FuelTimer()
{
	new driverid;

	foreach(new i: Vehicle)
	{
	    if((driverid = GetVehicleDriver(i)) != INVALID_VEHICLE_ID)
	    {
			if(vehicleFuel[i] > 0 && GetVehicleParams(i, VEHICLE_ENGINE) && VehicleHasEngine(i))
			{
			    vehicleFuel[i]--;

			    switch(vehicleFuel[i])
			    {
			        case 15, 10, 5:
			        {
			            SendClientMessage(driverid, COLOR_LIGHTRED, "** This vehicle is running low on fuel. Visit the nearest gas station to fill up. (/refuel)");
					}
				}
			}

			if(vehicleFuel[i] <= 0 && driverid != INVALID_PLAYER_ID)
			{
			    GameTextForPlayer(driverid, "~r~Out of fuel", 5000, 3);
		     	SetVehicleParams(i, VEHICLE_ENGINE, false);
			    //TogglePlayerControllable(driverid, 0);
			}
		}
	}
}

CallFuelTimer() {
    SetTimer("FuelTimer", 75000, true);
    printf("[%s] Fuel Timer Loaded...", SERVER_REVISION);
    return 1;
}