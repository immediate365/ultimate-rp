forward OnTurfCapture(gangid, turfid);
public OnTurfCapture(gangid, turfid) 
{

    new rp = TurfInfo[turfid][tType];
    SendGangMessage(gangid, COLOR_YELLOW, "Your gang has earned %i RP for capturing this turf.", rp);
    GiveGangRep(gangid, rp);

    return 1;
}

    /*switch(TurfInfo[i][tType])
    {
        case 1:
        {
            new amount = 8000 + (5000*GangInfo[gangid][gMatLevel]);
            GangInfo[gangid][gMaterials] = GangInfo[gangid][gMaterials] + amount > GetGangStashCapacity(gangid, STASH_CAPACITY_MATERIALS) ? GetGangStashCapacity(gangid, STASH_CAPACITY_MATERIALS) : GangInfo[gangid][gMaterials] + amount;
            SendGangMessage(gangid, COLOR_YELLOW, "Your gang earned %i materials in the stash for capturing this turf!", amount);

            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE gangs SET materials = %i WHERE id = %i", GangInfo[gangid][gMaterials], gangid);
            mysql_tquery(connectionID, queryBuffer);
        }
        case 2:
        {
            new amount = 7 + GangInfo[gangid][gGunLevel] + WeaponPerkCount(gangid);
            GangInfo[gangid][gWeapons][GANGWEAPON_9MM] += amount;
            GangInfo[gangid][gWeapons][GANGWEAPON_SHOTGUN] += amount;
            SendGangMessage(gangid, COLOR_YELLOW, "Your gang earned +%i of 9mm/Shotgun each in its stash for capturing this turf!", amount);

            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE gangs SET weapon_9mm = %i, weapon_shotgun = %i WHERE id = %i", GangInfo[gangid][gWeapons][GANGWEAPON_9MM], GangInfo[gangid][gWeapons][GANGWEAPON_SHOTGUN], gangid);
            mysql_tquery(connectionID, queryBuffer);
        }
        case 3:
        {
            new amount = 5 + GangInfo[gangid][gGunLevel] + WeaponPerkCount(gangid);
            GangInfo[gangid][gWeapons][GANGWEAPON_MP5] += amount;
            GangInfo[gangid][gWeapons][GANGWEAPON_RIFLE] += amount;
            GangInfo[gangid][gWeapons][GANGWEAPON_TEC9] += amount;
            GangInfo[gangid][gWeapons][GANGWEAPON_UZI] += amount;
            SendGangMessage(gangid, COLOR_YELLOW, "Your gang earned +%i of MP5/Rifle/Tec-9/Uzi each in its stash for capturing this turf!", amount);

            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE gangs SET weapon_mp5 = %i, weapon_rifle = %i, weapon_tec9 = %i, weapon_uzi = %i WHERE id = %i", GangInfo[gangid][gWeapons][GANGWEAPON_MP5], GangInfo[gangid][gWeapons][GANGWEAPON_RIFLE], GangInfo[gangid][gWeapons][GANGWEAPON_TEC9], GangInfo[gangid][gWeapons][GANGWEAPON_UZI], gangid);
            mysql_tquery(connectionID, queryBuffer);
        }
        case 4:
        {
            new perkCt = WeaponPerkCount(gangid);
            new amount = 4 + GangInfo[gangid][gGunLevel] + perkCt;
            //GangInfo[gangid][gWeapons][GANGWEAPON_M4] += amount;
            GangInfo[gangid][gWeapons][GANGWEAPON_DEAGLE] += amount;
            GangInfo[gangid][gWeapons][GANGWEAPON_AK47] += amount;
            GangInfo[gangid][gWeapons][GANGWEAPON_SNIPER] += 1 + GangInfo[gangid][gGunLevel] + perkCt;
            GangInfo[gangid][gWeapons][GANGWEAPON_SPAS12] += 1 + GangInfo[gangid][gGunLevel] + perkCt;
            SendGangMessage(gangid, COLOR_YELLOW, "Your gang earned +%i of SPAS/Sniper and +%i of AK-47/Deagle each in its stash for capturing this turf!", 1 + GangInfo[gangid][gGunLevel] + perkCt, amount);

            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE gangs SET  weapon_deagle = %i, weapon_ak47 = %i, weapon_sniper = %i, weapon_spas12 = %i WHERE id = %i", GangInfo[gangid][gWeapons][GANGWEAPON_DEAGLE], GangInfo[gangid][gWeapons][GANGWEAPON_AK47], GangInfo[gangid][gWeapons][GANGWEAPON_SNIPER], GangInfo[gangid][gWeapons][GANGWEAPON_SPAS12], gangid);
            mysql_tquery(connectionID, queryBuffer);
        }
        case 5:
        {
            GangInfo[gangid][gWeed] = GangInfo[gangid][gWeed] + 100 > GetGangStashCapacity(gangid, STASH_CAPACITY_WEED) ? GetGangStashCapacity(gangid, STASH_CAPACITY_WEED) : GangInfo[gangid][gWeed] + 100;
            GangInfo[gangid][gMeth] = GangInfo[gangid][gMeth] + 50 > GetGangStashCapacity(gangid, STASH_CAPACITY_METH) ? GetGangStashCapacity(gangid, STASH_CAPACITY_METH) : GangInfo[gangid][gMeth] + 50;
            SendGangMessage(gangid, COLOR_YELLOW, "Your gang earned 100 grams of weed & 50 ounces of meth in the stash for capturing this turf!");

            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE gangs SET weed = %i, meth = %i WHERE id = %i", GangInfo[gangid][gWeed], GangInfo[gangid][gMeth], gangid);
            mysql_tquery(connectionID, queryBuffer);
        }
        case 6:
        {
            GangInfo[gangid][gCocaine] = GangInfo[gangid][gCocaine] + 75 > GetGangStashCapacity(gangid, STASH_CAPACITY_COCAINE) ? GetGangStashCapacity(gangid, STASH_CAPACITY_COCAINE) : GangInfo[gangid][gCocaine] + 75;
            SendGangMessage(gangid, COLOR_YELLOW, "Your gang earned 75 grams of cocaine in the stash for capturing this turf!");

            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE gangs SET cocaine = %i WHERE id = %i", GangInfo[gangid][gCocaine], gangid);
            mysql_tquery(connectionID, queryBuffer);
        }
        case 7:
        {
            SendGangMessage(gangid, COLOR_YELLOW, "Your gang will now receive 10 percents of all sales in this turf.");
        }
    }

    return 1;
}*/