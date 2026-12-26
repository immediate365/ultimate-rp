#include <YSI\y_hooks>


hook OnPlayerGiveDamageActor(playerid, damaged_actorid, Float: amount, weaponid, bodypart)
{
	new Float:a_hp;
	GetActorHealth(damaged_actorid, a_hp);

	if(a_hp > 20) return 1;

	foreach(new pid : Player) if(IsPlayerConnected(pid) && PlayerInfo[pid][pSnakeCamActor] == damaged_actorid)
	{
		DestroyActor(PlayerInfo[pid][pSnakeCamActor]);
		DestroyPlayerObject(pid, PlayerInfo[pid][pSnakeCamObject]);
		PlayerInfo[pid][pSnakeCamActor] = -1;
		TogglePlayerSpectating(pid, false);
		SetCameraBehindPlayer(pid);
		SetPlayerPos(pid, PlayerInfo[pid][pPosX], PlayerInfo[pid][pPosY], PlayerInfo[pid][pPosZ]);
		SetPlayerFacingAngle(pid, PlayerInfo[pid][pPosA]);
		SetPlayerVirtualWorld(pid, 0);
		SetPlayerInterior(pid, 0);
		SetPlayerHealth(pid, 0);
	}
	return 1;
}

DestroyPoliceActor(playerid)
{
	if(PlayerInfo[playerid][pSnakeCamActor] != -1)
	{
		DestroyActor(PlayerInfo[playerid][pSnakeCamActor]);
		DestroyPlayerObject(playerid, PlayerInfo[playerid][pSnakeCamObject]);
		SetPlayerToSpawn(playerid);
	}

	return 1;
}



CMD:snakecam(playerid, params[])
{
    if(!IsLawEnforcement(playerid))
    {
        return SendClientMessageEx(playerid, COLOR_GREY,"You are not authorized to use this command.");
    }
	if(IsPlayerInAnyVehicle(playerid) > 0) return SendClientMessageEx(playerid, COLOR_GREY,"You cannot use this while in vehicle.");

	if(GetPlayerCameraMode(playerid) == 7 || GetPlayerCameraMode(playerid) == 46) return 1;

	if(PlayerInfo[playerid][pSnakeCamActor] != -1) return DestroyPoliceActor(playerid);

    new houseid = GetNearbyHouse(playerid),
		buildingid  = GetNearbyBusiness(playerid),
		entranceid = GetNearbyEntrance(playerid);
 
		
    if(houseid == -1 && buildingid == -1 && entranceid == -1)return
        SendClientMessageEx(playerid, COLOR_GREY,"You are not near a house or business.");

	if(houseid != -1 && HouseInfo[houseid][hExists])
	{
		if(HouseInfo[houseid][hIntX] == 0.0)return SendClientMessageEx(playerid, COLOR_GREY,"This house has no interior.");

		GetPlayerPos(playerid, PlayerInfo[playerid][pPosX], PlayerInfo[playerid][pPosY], PlayerInfo[playerid][pPosZ]);
		GetPlayerFacingAngle(playerid, PlayerInfo[playerid][pPosA]);
		PlayerInfo[playerid][pSnakeCamActor] = CreateActor(GetPlayerSkin(playerid), PlayerInfo[playerid][pPosX], PlayerInfo[playerid][pPosY], PlayerInfo[playerid][pPosZ], PlayerInfo[playerid][pPosA]);
		ApplyActorAnimation(PlayerInfo[playerid][pSnakeCamActor], "BOMBER", "BOM_Plant_Loop", 4.1, 1, 1, 0, 0, 0);
		SetActorInvulnerable(PlayerInfo[playerid][pSnakeCamActor], 0);
		SetTimerEx("BombAnim", 1000, false, "d", PlayerInfo[playerid][pSnakeCamActor]);
		SetPlayerVirtualWorld(playerid, HouseInfo[houseid][hWorld]);
		SetPlayerInterior(playerid, HouseInfo[houseid][hInterior]);
		SetPlayerPos(playerid, HouseInfo[houseid][hIntX], HouseInfo[houseid][hIntY], HouseInfo[houseid][hIntZ]-2);
		TogglePlayerSpectating(playerid, true);
		PlayerInfo[playerid][pSnakeCamObject] = CreatePlayerObject(playerid, 19300, HouseInfo[houseid][hIntX], HouseInfo[houseid][hIntY], HouseInfo[houseid][hIntZ], 0.0, 0.0, 0.0);
		AttachCameraToPlayerObject(playerid, PlayerInfo[playerid][pSnakeCamObject]);
		SendClientMessageEx(playerid, COLOR_GREEN, "You are using the snakecam. Reissue the command to exit snakecam mode.");
		GetPlayerHealth(playerid, PlayerInfo[playerid][pHealth]);
		GetPlayerArmour(playerid, PlayerInfo[playerid][pArmor]);
	}
	else if(buildingid != -1 && BusinessInfo[buildingid][bExists])
	{
		if(BusinessInfo[buildingid][bIntX] == 0.0)return SendClientMessageEx(playerid, COLOR_GREY,"This business has no interior.");
		GetPlayerPos(playerid, PlayerInfo[playerid][pPosX], PlayerInfo[playerid][pPosY], PlayerInfo[playerid][pPosZ]);
		GetPlayerFacingAngle(playerid, PlayerInfo[playerid][pPosA]);
		PlayerInfo[playerid][pSnakeCamActor] = CreateActor(GetPlayerSkin(playerid), PlayerInfo[playerid][pPosX], PlayerInfo[playerid][pPosY], PlayerInfo[playerid][pPosZ], PlayerInfo[playerid][pPosA]);
		ApplyActorAnimation(PlayerInfo[playerid][pSnakeCamActor], "BOMBER", "BOM_Plant_Loop", 4.1, 1, 1, 0, 0, 0);
		SetActorInvulnerable(PlayerInfo[playerid][pSnakeCamActor], 0);
		SetTimerEx("BombAnim", 1000, false, "d", PlayerInfo[playerid][pSnakeCamActor]);
		SetPlayerVirtualWorld(playerid, BusinessInfo[buildingid][bWorld]);
		SetPlayerInterior(playerid, BusinessInfo[buildingid][bInterior]);
		SetPlayerPos(playerid, BusinessInfo[buildingid][bIntX], BusinessInfo[buildingid][bIntY], BusinessInfo[buildingid][bIntZ]-2);
		TogglePlayerSpectating(playerid, true);
		PlayerInfo[playerid][pSnakeCamObject] = CreatePlayerObject(playerid, 19300, BusinessInfo[buildingid][bIntX], BusinessInfo[buildingid][bIntY], BusinessInfo[buildingid][bIntZ], 0.0, 0.0, 0.0);
		AttachCameraToPlayerObject(playerid, PlayerInfo[playerid][pSnakeCamObject]);
		SendClientMessageEx(playerid, COLOR_GREEN, "You are using the snakecam. Reissue the command to exit snakecam mode.");
		GetPlayerHealth(playerid, PlayerInfo[playerid][pHealth]);
		GetPlayerArmour(playerid, PlayerInfo[playerid][pArmor]);
	}
	else if(entranceid != -1 && EntranceInfo[entranceid][eExists])
	{
		if(EntranceInfo[entranceid][eIntX] == 0.0)return SendClientMessageEx(playerid, COLOR_GREY,"This entrance has no interior.");
		GetPlayerPos(playerid, PlayerInfo[playerid][pPosX], PlayerInfo[playerid][pPosY], PlayerInfo[playerid][pPosZ]);
		GetPlayerFacingAngle(playerid, PlayerInfo[playerid][pPosA]);
		PlayerInfo[playerid][pSnakeCamActor] = CreateActor(GetPlayerSkin(playerid), PlayerInfo[playerid][pPosX], PlayerInfo[playerid][pPosY], PlayerInfo[playerid][pPosZ], PlayerInfo[playerid][pPosA]);
		ApplyActorAnimation(PlayerInfo[playerid][pSnakeCamActor], "BOMBER", "BOM_Plant_Loop", 4.1, 1, 1, 0, 0, 0);
		SetActorInvulnerable(PlayerInfo[playerid][pSnakeCamActor], 0);
		SetTimerEx("BombAnim", 1000, false, "d", PlayerInfo[playerid][pSnakeCamActor]);
		SetPlayerVirtualWorld(playerid, EntranceInfo[entranceid][eWorld]);
		SetPlayerInterior(playerid, EntranceInfo[entranceid][eInterior]);
		SetPlayerPos(playerid, EntranceInfo[entranceid][eIntX], EntranceInfo[entranceid][eIntY], EntranceInfo[entranceid][eIntZ]-2);
		TogglePlayerSpectating(playerid, true);
		PlayerInfo[playerid][pSnakeCamObject] = CreatePlayerObject(playerid, 19300, EntranceInfo[entranceid][eIntX], EntranceInfo[entranceid][eIntY], EntranceInfo[entranceid][eIntZ], 0.0, 0.0, 0.0);
		AttachCameraToPlayerObject(playerid, PlayerInfo[playerid][pSnakeCamObject]);
		SendClientMessageEx(playerid, COLOR_GREEN, "You are using the snakecam. Reissue the command to exit snakecam mode.");
		GetPlayerHealth(playerid, PlayerInfo[playerid][pHealth]);
		GetPlayerArmour(playerid, PlayerInfo[playerid][pArmor]);
	}
	return 1;
}

forward BombAnim(actor); 
public BombAnim(actor)
{
    return ApplyActorAnimation(actor, "BOMBER", "BOM_Plant_Loop", 4.1, 1, 1, 0, 0, 0);
}