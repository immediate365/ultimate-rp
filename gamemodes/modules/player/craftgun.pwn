
static 
    weaponSelected[MAX_PLAYERS];

enum ICraftWeapon {
    wWeaponID,
    wWeaponName[64],
    Materials: wMaterialCost,
    Barrels: wBarrelCost,
    Chambers: wChamberCost,
    Sights: wSightCost,
    Magazines: wMagazineCost
};


static weaponList[][ICraftWeapon] = {
    { WEAPON_COLT45, "9mm", Materials: 500, Barrels: 0, Chambers: 0, Sights: 0, Magazines: 0 },
    { WEAPON_SILENCED, "SD Pistol", Materials: 1000, Barrels: 0, Chambers: 0, Sights: 0, Magazines: 0},
    { WEAPON_SHOTGUN, "Shogtun", Materials: 1100, Barrels: 1, Chambers: 1, Sights: 1, Magazines: 1},
    { WEAPON_DEAGLE, "Desert Eagle", Materials: 1200, Barrels: 1, Chambers: 2, Sights: 1, Magazines: 1},
    { WEAPON_MP5, "MP5", Materials: 1300, Barrels: 2, Chambers: 2, Sights: 1, Magazines: 2},
    { WEAPON_UZI, "Uzi", Materials: 1400, Barrels: 2, Chambers: 2, Sights: 2, Magazines: 2},
    { WEAPON_TEC9, "Tec-9", Materials: 1500, Barrels: 2, Chambers: 2, Sights: 2, Magazines: 2},
    { WEAPON_RIFLE, "Rifle", Materials: 1600, Barrels: 2, Chambers: 2, Sights: 3, Magazines: 2},
    { WEAPON_AK47, "AK-47", Materials: 1700, Barrels: 3, Chambers: 3, Sights: 3, Magazines: 3},
    { WEAPON_M4, "M4", Materials: 1800, Barrels: 3, Chambers: 3, Sights: 3, Magazines: 3},
    { WEAPON_SHOTGSPA, "Combat shotgun", Materials: 1900, Barrels: 4, Chambers: 4, Sights: 4, Magazines: 4},
    { WEAPON_SNIPER, "Sniper Rifle", Materials: 2000, Barrels: 4, Chambers: 4, Sights: 4, Magazines: 4}
};

alias:craftgun("psellgun")
CMD:craftgun(playerid, params[])
{
	if(PlayerInfo[playerid][pHours] < 2 || PlayerInfo[playerid][pWeaponRestricted] > 0)
    {
        return SendClientMessage(playerid, COLOR_GREY, "You are either weapon restricted or you played less than two playing hours.");
    }
	if(IsPlayerInAnyVehicle(playerid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You can't craft weapons from within a vehicle.");
	}
	if(PlayerInfo[playerid][pHours] < 2 || PlayerInfo[playerid][pWeaponRestricted] > 0)
    {
        return SendClientMessage(playerid, COLOR_GREY, "You are either weapon restricted or have played less than two playing hours.");
    }
	if(gettime() - PlayerInfo[playerid][pLastSell] < 30)
	{
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can only use this command every 30 seconds. Please wait %i more seconds.", 30 - (gettime() - PlayerInfo[playerid][pLastSell]));
	}
    if(PlayerInfo[playerid][pTazedTime] > 0 || PlayerInfo[playerid][pInjured] > 0 || PlayerInfo[playerid][pHospital] > 0 || PlayerInfo[playerid][pCuffed] > 0 || PlayerInfo[playerid][pTied] > 0 || PlayerInfo[playerid][pJailTime] > 0)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are unable to use this command at the moment.");
	}

    weaponSelected[playerid] = -1;

	static models[sizeof weaponList] = { 0, ... };
	if(!models[0]) {
		for(new i = 0; i < sizeof weaponList; i ++) {
			models[i] = weaponModelIDs[weaponList[i][wWeaponID]];
		}

	}

    ShowPlayerSelectionMenu(playerid, MODEL_SELECTION_CRAFTGUN, COLOR_GREY, "Select weapon", models, sizeof models, .customcb = true, .function = "WeaponMenuResponse");
	return 1;
}

forward WeaponMenuResponse(playerid, extraid, response, listitem, modelid);
public WeaponMenuResponse(playerid, extraid, response, listitem, modelid)
{
    static string[256];
    if(response && extraid == MODEL_SELECTION_CRAFTGUN) {
        weaponSelected[playerid] = listitem;
        format(string, sizeof string, "Weapon Name: %s\nMaterials: %i/%i\nBarrels: %i/%i\nChambers: %i/%i\nMagazines: %i/%i\nSights: %i/%i\nClick continue if you wish to use your materials to craft this gun.",
            weaponList[listitem][wWeaponName], 
            PlayerInfo[playerid][pMaterials], _:weaponList[listitem][wMaterialCost],
            PlayerInfo[playerid][pBarrel], _:weaponList[listitem][wBarrelCost],
            PlayerInfo[playerid][pChamber], _:weaponList[listitem][wChamberCost],
            PlayerInfo[playerid][pMagazine], _:weaponList[listitem][wMagazineCost],
            PlayerInfo[playerid][pSight], _:weaponList[listitem][wSightCost]
        );
        Dialog_Show(playerid, CraftGunPrompt, DIALOG_STYLE_MSGBOX, "Confirm weapon crafting", string, "Continue", "Cancel");

    }
    return 1;
}



Dialog:CraftGunPrompt(playerid, response, listitem, inputtext[]) 
{
    if(response) 
    {
        new item = weaponSelected[playerid];
        if(item >= 0) {
            if(Materials: PlayerInfo[playerid][pMaterials] < weaponList[item][wMaterialCost]) {
                return SendClientMessage(playerid, COLOR_GREY, "You do not have enough materials to craft this weapon.");
            }
            if(Barrels: PlayerInfo[playerid][pBarrel] < weaponList[item][wBarrelCost]) {
                return SendClientMessage(playerid, COLOR_GREY, "You do not have enough barrels to craft this weapon.");
            }
            if(Chambers: PlayerInfo[playerid][pChamber] < weaponList[item][wChamberCost]) {
                return SendClientMessage(playerid, COLOR_GREY, "You do not have enough chambers to craft this weapon.");
            }
            if(Magazines: PlayerInfo[playerid][pMagazine] < weaponList[item][wMagazineCost]) {
                return SendClientMessage(playerid, COLOR_GREY, "You do not have enough magazines to craft this weapon.");
            }
            if(Sights: PlayerInfo[playerid][pSight] < weaponList[item][wSightCost]) {
                return SendClientMessage(playerid, COLOR_GREY, "You do not have enough sights to craft this weapon.");
            }

            PlayerInfo[playerid][pMaterials] -= _:weaponList[item][wMaterialCost];
            PlayerInfo[playerid][pBarrel] -= _:weaponList[item][wBarrelCost];
            PlayerInfo[playerid][pChamber] -= _:weaponList[item][wChamberCost];
            PlayerInfo[playerid][pMagazine] -= _:weaponList[item][wMagazineCost];
            PlayerInfo[playerid][pSight] -= _:weaponList[item][wSightCost];

            mysql_format(connectionID, queryBuffer, sizeof queryBuffer, 
                "UPDATE users SET materials = %i, barrels = %i, chambers = %i, magazines = %i, sights = %i WHERE uid = %i",
                PlayerInfo[playerid][pMaterials], PlayerInfo[playerid][pBarrel], PlayerInfo[playerid][pChamber], PlayerInfo[playerid][pMagazine], PlayerInfo[playerid][pSight],
                PlayerInfo[playerid][pID]
            );
            mysql_tquery(connectionID, queryBuffer);
			GivePlayerWeaponEx(playerid, weaponList[item][wWeaponID]);
			SendClientMessageEx(playerid, COLOR_AQUA, "** You have crafted a %s using materials and gun parts.", weaponList[item][wWeaponName]);
        }
    }
    weaponSelected[playerid] = -1;
    return 1;
}










	// else if(!strcmp(weapon, "9mm", true))
	// {
	//     if(PlayerInfo[playerid][pMaterials] < 100)
	//     {
	//         return SendClientMessage(playerid, COLOR_GREY, "You don't have enough materials to craft this weapon.");
	// 	}
	// 	if(PlayerHasWeapon(targetid, 22))
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "That player has this weapon already.");
	// 	}

	// 	if(targetid == playerid)
	// 	{
	// 	    SellWeapon(playerid, targetid, 22);
	// 	}
	// 	else if(price < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "The price can't be below $1.");
	// 	}
	// 	else
	// 	{
	// 	    PlayerInfo[playerid][pLastSell] = gettime();
   	// 		PlayerInfo[targetid][pSellOffer] = playerid;
   	// 		PlayerInfo[targetid][pSellType] = ITEM_SELLGUN;
   	// 		PlayerInfo[targetid][pSellExtra] = 22;
   	// 		PlayerInfo[targetid][pSellPrice] = price;

   	// 		SendClientMessageEx(targetid, COLOR_AQUA, "** %s offered to sell you a 9mm for $%i. (/accept weapon)", GetPlayerRPName(playerid, 1), price);
   	// 		SendClientMessageEx(playerid, COLOR_AQUA, "** You have offered to sell %s a 9mm for $%i.", GetPlayerRPName(targetid, 1), price);
	// 	}
	// }
	// else if(!strcmp(weapon, "sdpistol", true))
	// {
	//     if(PlayerInfo[playerid][pMaterials] < 1000)
	//     {
	//         return SendClientMessage(playerid, COLOR_GREY, "You don't have enough materials to craft this weapon.");
	// 	}
	// 	if(PlayerHasWeapon(targetid, 23))
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "That player has this weapon already.");
	// 	}

	// 	if(targetid == playerid)
	// 	{
	// 	    SellWeapon(playerid, targetid, 23);
	// 	}
	// 	else if(price < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "The price can't be below $1.");
	// 	}
	// 	else
	// 	{
   	// 		PlayerInfo[targetid][pSellOffer] = playerid;
   	// 		PlayerInfo[targetid][pSellType] = ITEM_SELLGUN;
   	// 		PlayerInfo[targetid][pSellExtra] = 23;
   	// 		PlayerInfo[targetid][pSellPrice] = price;

   	// 		SendClientMessageEx(targetid, COLOR_AQUA, "** %s offered to sell you a silenced pistol for $%i. (/accept weapon)", GetPlayerRPName(playerid, 1), price);
   	// 		SendClientMessageEx(playerid, COLOR_AQUA, "** You have offered to sell %s a silenced pistol for $%i.", GetPlayerRPName(targetid, 1), price);
	// 	}
	// }
	// else if(!strcmp(weapon, "shotgun", true))
	// {
	//     if(PlayerInfo[playerid][pMaterials] < 1300)
	//     {
	//         return SendClientMessage(playerid, COLOR_GREY, "You don't have enough materials to craft this weapon.");
	// 	}
		
	// 	/*if(PlayerInfo[playerid][pBarrel] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough barrels to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pChamber] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough chambers to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pMagazine] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough magazines to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pSight] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough sights to craft this weapon.");
	// 	}*/
		
	// 	if(PlayerHasWeapon(targetid, 25))
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "That player has this weapon already.");
	// 	}

	// 	if(targetid == playerid)
	// 	{
	// 	    SellWeapon(playerid, targetid, 25);
	// 	}
	// 	else if(price < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "The price can't be below $1.");
	// 	}
	// 	else
	// 	{
   	// 		PlayerInfo[targetid][pSellOffer] = playerid;
   	// 		PlayerInfo[targetid][pSellType] = ITEM_SELLGUN;
   	// 		PlayerInfo[targetid][pSellExtra] = 25;
   	// 		PlayerInfo[targetid][pSellPrice] = price;

   	// 		SendClientMessageEx(targetid, COLOR_AQUA, "** %s offered to sell you a shotgun for $%i. (/accept weapon)", GetPlayerRPName(playerid, 1), price);
   	// 		SendClientMessageEx(playerid, COLOR_AQUA, "** You have offered to sell %s a shotgun for $%i.", GetPlayerRPName(targetid, 1), price);
	// 	}
	// }
	// else if(!strcmp(weapon, "deagle", true))
	// {
	//     if(PlayerInfo[playerid][pMaterials] < 1000 && PlayerInfo[playerid][pVIPPackage] < 3)
	//     {
	//         return SendClientMessage(playerid, COLOR_GREY, "You don't have enough materials to craft this weapon.");
	// 	}
		
	// 	if(PlayerInfo[playerid][pBarrel] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough barrels to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pChamber] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough chambers to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pMagazine] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough magazines to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pSight] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough sights to craft this weapon.");
	// 	}
		
	// 	if(PlayerHasWeapon(targetid, 24))
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "That player has this weapon already.");
	// 	}

	// 	if(targetid == playerid)
	// 	{
	// 	    SellWeapon(playerid, targetid, 24);
	// 	}
	// 	else if(price < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "The price can't be below $1.");
	// 	}
	// 	else
	// 	{
   	// 		PlayerInfo[targetid][pSellOffer] = playerid;
   	// 		PlayerInfo[targetid][pSellType] = ITEM_SELLGUN;
   	// 		PlayerInfo[targetid][pSellExtra] = 24;
   	// 		PlayerInfo[targetid][pSellPrice] = price;

   	// 		SendClientMessageEx(targetid, COLOR_AQUA, "** %s offered to sell you a Desert Eagle for $%i. (/accept weapon)", GetPlayerRPName(playerid, 1), price);
   	// 		SendClientMessageEx(playerid, COLOR_AQUA, "** You have offered to sell %s a Desert Eagle for $%i.", GetPlayerRPName(targetid, 1), price);
	// 	}
	// }
	// else if(!strcmp(weapon, "mp5", true))
	// {
	//     if(PlayerInfo[playerid][pMaterials] < 1500 && PlayerInfo[playerid][pVIPPackage] < 3)
	//     {
	//         return SendClientMessage(playerid, COLOR_GREY, "You don't have enough materials to craft this weapon.");
	// 	}

	// 	if(PlayerInfo[playerid][pBarrel] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough barrels to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pChamber] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough chambers to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pMagazine] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough magazines to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pSight] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough sights to craft this weapon.");
	// 	}

	// 	if(PlayerHasWeapon(targetid, 29))
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "That player has this weapon already.");
	// 	}

	// 	if(targetid == playerid)
	// 	{
	// 	    SellWeapon(playerid, targetid, 29);
	// 	}
	// 	else if(price < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "The price can't be below $1.");
	// 	}
	// 	else
	// 	{
   	// 		PlayerInfo[targetid][pSellOffer] = playerid;
   	// 		PlayerInfo[targetid][pSellType] = ITEM_SELLGUN;
   	// 		PlayerInfo[targetid][pSellExtra] = 29;
   	// 		PlayerInfo[targetid][pSellPrice] = price;

   	// 		SendClientMessageEx(targetid, COLOR_AQUA, "** %s offered to sell you an MP5 for $%i. (/accept weapon)", GetPlayerRPName(playerid, 1), price);
   	// 		SendClientMessageEx(playerid, COLOR_AQUA, "** You have offered to sell %s an MP5 for $%i.", GetPlayerRPName(targetid, 1), price);
	// 	}
	// }

	// else if(!strcmp(weapon, "uzi", true))
	// {
	//     if(PlayerInfo[playerid][pMaterials] < 500 && PlayerInfo[playerid][pVIPPackage] < 3)
	//     {
	//         return SendClientMessage(playerid, COLOR_GREY, "You don't have enough materials to craft this weapon.");
	// 	}
		
	// 	if(PlayerInfo[playerid][pBarrel] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough barrels to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pChamber] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough chambers to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pMagazine] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough magazines to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pSight] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough sights to craft this weapon.");
	// 	}
		
	// 	if(PlayerHasWeapon(targetid, 28))
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "That player has this weapon already.");
	// 	}

	// 	if(targetid == playerid)
	// 	{
	// 	    SellWeapon(playerid, targetid, 28);
	// 	}
	// 	else if(price < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "The price can't be below $1.");
	// 	}
	// 	else
	// 	{
   	// 		PlayerInfo[targetid][pSellOffer] = playerid;
   	// 		PlayerInfo[targetid][pSellType] = ITEM_SELLGUN;
   	// 		PlayerInfo[targetid][pSellExtra] = 28;
   	// 		PlayerInfo[targetid][pSellPrice] = price;

   	// 		SendClientMessageEx(targetid, COLOR_AQUA, "** %s offered to sell you a Micro Uzi for $%i. (/accept weapon)", GetPlayerRPName(playerid, 1), price);
   	// 		SendClientMessageEx(playerid, COLOR_AQUA, "** You have offered to sell %s a Micro Uzi for $%i.", GetPlayerRPName(targetid, 1), price);
	// 	}
	// }
	// else if(!strcmp(weapon, "tec9", true))
	// {
	//     if(PlayerInfo[playerid][pMaterials] < 1000 && PlayerInfo[playerid][pVIPPackage] < 3)
	//     {
	//         return SendClientMessage(playerid, COLOR_GREY, "You don't have enough materials to craft this weapon.");
	// 	}
		
	// 	if(PlayerInfo[playerid][pBarrel] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough barrels to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pChamber] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough chambers to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pMagazine] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough magazines to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pSight] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough sights to craft this weapon.");
	// 	}
		
	// 	if(PlayerHasWeapon(targetid, 32))
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "That player has this weapon already.");
	// 	}

	// 	if(targetid == playerid)
	// 	{
	// 	    SellWeapon(playerid, targetid, 32);
	// 	}
	// 	else if(price < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "The price can't be below $1.");
	// 	}
	// 	else
	// 	{
   	// 		PlayerInfo[targetid][pSellOffer] = playerid;
   	// 		PlayerInfo[targetid][pSellType] = ITEM_SELLGUN;
   	// 		PlayerInfo[targetid][pSellExtra] = 32;
   	// 		PlayerInfo[targetid][pSellPrice] = price;

   	// 		SendClientMessageEx(targetid, COLOR_AQUA, "** %s offered to sell you a Tec-9 for $%i. (/accept weapon)", GetPlayerRPName(playerid, 1), price);
   	// 		SendClientMessageEx(playerid, COLOR_AQUA, "** You have offered to sell %s a Tec-9 for $%i.", GetPlayerRPName(targetid, 1), price);
	// 	}
	// }

	// else if(!strcmp(weapon, "ak47", true))
	// {
	//     if(PlayerInfo[playerid][pMaterials] < 1000 && PlayerInfo[playerid][pVIPPackage] < 3)
	//     {
	//         return SendClientMessage(playerid, COLOR_GREY, "You don't have enough materials to craft this weapon.");
	// 	}
		
	// 	if(PlayerInfo[playerid][pBarrel] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough barrels to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pChamber] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough chambers to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pMagazine] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough magazines to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pSight] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough sights to craft this weapon.");
	// 	}
		
	// 	if(PlayerHasWeapon(targetid, 30))
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "That player has this weapon already.");
	// 	}

	// 	if(targetid == playerid)
	// 	{
	// 	    SellWeapon(playerid, targetid, 30);
	// 	}
	// 	else if(price < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "The price can't be below $1.");
	// 	}
	// 	else
	// 	{
   	// 		PlayerInfo[targetid][pSellOffer] = playerid;
   	// 		PlayerInfo[targetid][pSellType] = ITEM_SELLGUN;
   	// 		PlayerInfo[targetid][pSellExtra] = 30;
   	// 		PlayerInfo[targetid][pSellPrice] = price;

   	// 		SendClientMessageEx(targetid, COLOR_AQUA, "** %s offered to sell you an AK-47 for $%i. (/accept weapon)", GetPlayerRPName(playerid, 1), price);
   	// 		SendClientMessageEx(playerid, COLOR_AQUA, "** You have offered to sell %s an AK-47 for $%i.", GetPlayerRPName(targetid, 1), price);
	// 	}
	// } 
	// else if(!strcmp(weapon, "rifle", true))
	// {
	//     if(PlayerInfo[playerid][pMaterials] < 500 && PlayerInfo[playerid][pVIPPackage] < 3)
	//     {
	//         return SendClientMessage(playerid, COLOR_GREY, "You don't have enough materials to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pBarrel] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough barrels to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pChamber] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough chambers to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pMagazine] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough magazines to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pSight] < 2)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough sights to craft this weapon.");
	// 	}

	// 	if(PlayerHasWeapon(targetid, WEAPON_RIFLE))
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "That player has this weapon already.");
	// 	}

	// 	if(targetid == playerid)
	// 	{
	// 	    SellWeapon(playerid, targetid, WEAPON_RIFLE);
	// 	}
	// 	else if(price < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "The price can't be below $1.");
	// 	}
	// 	else
	// 	{
   	// 		PlayerInfo[targetid][pSellOffer] = playerid;
   	// 		PlayerInfo[targetid][pSellType] = ITEM_SELLGUN;
   	// 		PlayerInfo[targetid][pSellExtra] = WEAPON_RIFLE;
   	// 		PlayerInfo[targetid][pSellPrice] = price;

   	// 		SendClientMessageEx(targetid, COLOR_AQUA, "** %s offered to sell you an country rifle for $%i. (/accept weapon)", GetPlayerRPName(playerid, 1), price);
   	// 		SendClientMessageEx(playerid, COLOR_AQUA, "** You have offered to sell %s an country rifle for $%i.", GetPlayerRPName(targetid, 1), price);
	// 	}
	// }
	// else if(!strcmp(weapon, "m4", true))
	// {
	//     if(PlayerInfo[playerid][pMaterials] < 2000 && PlayerInfo[playerid][pVIPPackage] < 3)
	//     {
	//         return SendClientMessage(playerid, COLOR_GREY, "You don't have enough materials to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pBarrel] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough barrels to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pChamber] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough chambers to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pMagazine] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough magazines to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pSight] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough sights to craft this weapon.");
	// 	}

	// 	if(PlayerHasWeapon(targetid, 31))
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "That player has this weapon already.");
	// 	}

	// 	if(targetid == playerid)
	// 	{
	// 	    SellWeapon(playerid, targetid, 31);
	// 	}
	// 	else if(price < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "The price can't be below $1.");
	// 	}
	// 	else
	// 	{
   	// 		PlayerInfo[targetid][pSellOffer] = playerid;
   	// 		PlayerInfo[targetid][pSellType] = ITEM_SELLGUN;
   	// 		PlayerInfo[targetid][pSellExtra] = 31;
   	// 		PlayerInfo[targetid][pSellPrice] = price;

   	// 		SendClientMessageEx(targetid, COLOR_AQUA, "** %s offered to sell you an M4 for $%i. (/accept weapon)", GetPlayerRPName(playerid, 1), price);
   	// 		SendClientMessageEx(playerid, COLOR_AQUA, "** You have offered to sell %s an M4 for $%i.", GetPlayerRPName(targetid, 1), price);
	// 	}
	// } 
	// else if(!strcmp(weapon, "spas12", true))
	// {

	//     if(PlayerInfo[playerid][pMaterials] < 2000 && PlayerInfo[playerid][pVIPPackage] < 3)
	//     {
	//         return SendClientMessage(playerid, COLOR_GREY, "You don't have enough materials to craft this weapon.");
	// 	}
		
	// 	if(PlayerInfo[playerid][pBarrel] < 2)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough barrels to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pChamber] < 2)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough chambers to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pMagazine] < 2)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough magazines to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pSight] < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough sights to craft this weapon.");
	// 	}
		
	// 	if(PlayerHasWeapon(targetid, 27))
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "That player has this weapon already.");
	// 	}

	// 	if(targetid == playerid)
	// 	{
	// 	    SellWeapon(playerid, targetid, 27);
	// 	}
	// 	else if(price < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "The price can't be below $1.");
	// 	}
	// 	else
	// 	{
   	// 		PlayerInfo[targetid][pSellOffer] = playerid;
   	// 		PlayerInfo[targetid][pSellType] = ITEM_SELLGUN;
   	// 		PlayerInfo[targetid][pSellExtra] = 27;
   	// 		PlayerInfo[targetid][pSellPrice] = price;

   	// 		SendClientMessageEx(targetid, COLOR_AQUA, "** %s offered to sell you a SPAS-12 for $%i. (/accept weapon)", GetPlayerRPName(playerid, 1), price);
   	// 		SendClientMessageEx(playerid, COLOR_AQUA, "** You have offered to sell %s a SPAS-12 for $%i.", GetPlayerRPName(targetid, 1), price);
	// 	}
	// }
	// else if(!strcmp(weapon, "sniper", true))
	// {
	//     if(PlayerInfo[playerid][pMaterials] < 2000 && PlayerInfo[playerid][pVIPPackage] < 3)
	//     {
	//         return SendClientMessage(playerid, COLOR_GREY, "You don't have enough materials to craft this weapon.");
	// 	}
		
	// 	if(PlayerInfo[playerid][pBarrel] < 2)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough barrels to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pChamber] < 2)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough chambers to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pMagazine] < 2)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough magazines to craft this weapon.");
	// 	}
	// 	if(PlayerInfo[playerid][pSight] < 8)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough sights to craft this weapon.");
	// 	}
		
	// 	if(PlayerHasWeapon(targetid, 34))
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "That player has this weapon already.");
	// 	}

	// 	if(targetid == playerid)
	// 	{
	// 	    SellWeapon(playerid, targetid, 34);
	// 	}
	// 	else if(price < 1)
	// 	{
	// 	    return SendClientMessage(playerid, COLOR_GREY, "The price can't be below $1.");
	// 	}
	// 	else
	// 	{
   	// 		PlayerInfo[targetid][pSellOffer] = playerid;
   	// 		PlayerInfo[targetid][pSellType] = ITEM_SELLGUN;
   	// 		PlayerInfo[targetid][pSellExtra] = 34;
   	// 		PlayerInfo[targetid][pSellPrice] = price;

   	// 		SendClientMessageEx(targetid, COLOR_AQUA, "** %s offered to sell you a sniper rifle or $%i. (/accept weapon)", GetPlayerRPName(playerid, 1), price);
   	// 		SendClientMessageEx(playerid, COLOR_AQUA, "** You have offered to sell %s a sniper rifle for $%i.", GetPlayerRPName(targetid, 1), price);
	// 	}
	// }