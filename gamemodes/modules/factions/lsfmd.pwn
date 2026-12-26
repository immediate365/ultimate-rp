CMD:fdduty(playerid, params[])
{
    if(GetFactionType(playerid) != FACTION_MEDIC)
    {
        return SendClientMessage(playerid, COLOR_GREY, "You can't use this command as you aren't a medic.");
	}
	new carid = GetNearbyVehicle(playerid);
    switch(GetVehicleModel(carid))
    {
        case 407, 427, 490, 544, 596, 597, 598, 599:
        {
            Dialog_Show(playerid,DIALOG_FDDUTY,DIALOG_STYLE_LIST,"LSFMD Equipment","Toggle Equipment\nFirefighter Equipment\nScuba Gear","Select", "");
        }
        default: SendClientMessage(playerid, COLOR_GREY, "You can only access this command around a firetruck!");
    }
	return 1;
}


Dialog:DIALOG_FDDUTY(playerid, response, listitem, inputtext[])
{
    switch(listitem)
    {
		case 0:
		{
            RemovePlayerAttachedObject(playerid, 6);
            RemovePlayerAttachedObject(playerid, 7);
            RemovePlayerAttachedObject(playerid, 8);
            RemovePlayerAttachedObject(playerid, 9);
            SetPlayerSkin(playerid, PlayerInfo[playerid][pSkin]);
            SendClientMessage(playerid, COLOR_WHITE, "You are now off fire duty!");
            DeletePVar(playerid, "SubaGear");
		}
        case 1:
        {
			if(!PlayerInfo[playerid][pDuty]) return SendClientMessage(playerid, COLOR_GREY, "You aren't on duty!");
            GivePlayerWeaponEx(playerid, 42);
            SetPlayerAttachedObject(playerid, 6, 366, 1, 0.39999988, -0.33199998, -0.07199998, 102.39997863, 132.00007629, -4.30000448, 1.07200002, 1.42599999, 1.25799977);
            SetPlayerAttachedObject(playerid, 7, 19472, 2, 0.000, 0.14700001, 0.00300004, 4.09999942, 87.90000915, 90.80001831, 0.48099988, 1.32099997, 1.07500040);
            SetPlayerAttachedObject(playerid, 8, 19033, 2, 0.08499999, 0.05699998, 0.00099998, 81.90000152, 85.39998626, 7.69999837, 1.00500023, 1.14899992, 1.03999996);
            SetPlayerAttachedObject(playerid, 9, 18641, 2, 0.17600002, 0.04700000, 0.08900001, 84.69998168, -5.49999904, 0.000, 0.88199973, 0.98299992, 0.79199993);
            SendClientMessage(playerid, COLOR_GREY, "Fire fighter items equiped!");
            DeletePVar(playerid, "SubaGear");
        }
        case 2:
        {
            if(!PlayerInfo[playerid][pDuty]) return SendClientMessage(playerid, COLOR_GREY, "You aren't on duty!");
            SetPlayerSkin(playerid, 285);
            SetPlayerAttachedObject(playerid, 6, 19514, 2, 0.11199998, 0.01800000, 0.00600000, 0.000, 0.000, 0.000, 1.05900001, 1.03100013, 1.09200048);
            SetPlayerAttachedObject(playerid, 7, 19515, 1, 0.08199999, 0.03599999, 0.01700007, 0.000, 0.000, 0.000, 1.02300012, 1.03900003, 1.02300000);
            SetPlayerAttachedObject(playerid, 8, 19472, 2, 0.01000000, 0.12899997, 0.00600000, -18.59999847, 91.19998931, 102.59998321, 1.01100003, 1.14500010, 1.000);
            SetPlayerAttachedObject(playerid, 9, 19163, 2, 0.06099998, 0.04099998, 0.00699991, -5.59999370, 93.79998779, -175.49990844, 0.92300033, 0.94700014, 0.88500010);
            SendClientMessage(playerid, COLOR_GREY, "Scuba gear equiped!");
            SetPVarInt(playerid, "SubaGear", 1);
        }
    }
    return 1;
}