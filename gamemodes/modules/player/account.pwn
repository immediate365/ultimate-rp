forward OnAccountAuthorization(extraid);
public OnAccountAuthorization(extraid)
{
    new rows = cache_num_rows(), playerid = extraid;

    if(!rows)
    {
        PlayerInfo[extraid][pLoginTries]++;

        if(PlayerInfo[extraid][pLoginTries] < 3)
        {
            ShowDialogToPlayer(extraid, DIALOG_LOGIN);
            SendClientMessageEx(extraid, COLOR_ORANGE, "Incorrect password, you can attempt to login %i times before you're kicked.", 3 - PlayerInfo[extraid][pLoginTries]);
        }
        else
        {
            ShowPlayerDialog(extraid, DIALOG_NONE, DIALOG_STYLE_MSGBOX, "{FF1AFF}UL:RP{FFFFFF} | Unable to Login", "{FFFFFF}It seems like you've forgotten your password.\n\nYou can post an administrative request on {FF1AFF}ultimaterp.net{FFFFFF} to have it reset.", "Cancel", "");
            KickPlayer(extraid);
        }
    }
    else if(cache_get_field_content_int(0, "locked"))
    {
        SendClientMessage(extraid, COLOR_LIGHTRED, "** This account is currently locked. Post an administrative request to have it lifted.");
        ShowPlayerDialog(extraid, DIALOG_NONE, DIALOG_STYLE_MSGBOX, "{FF1AFF}UL:RP{FFFFFF} | Unable to Login", "{FFFFFF}This account is currently locked.\n\nYou can post an administrative request on {FF1AFF}ultimaterp.net{FFFFFF} to have it lifted.", "Cancel", "");
        SendAdminMessage(COLOR_YELLOW, "[AdmWarn] %s tried to login with a locked account.", GetPlayerRPName(extraid));
        KickPlayer(extraid);
    }
    else
    {
        if(PlayerInfo[extraid][pAdminDuty])
        {
            ResetPlayerWeaponsEx(extraid);
        }

        new date[64], string[64];

        cache_get_value_name(0, "login_date", date);
        cache_get_value_name(0, "accent", PlayerInfo[extraid][pAccent], 16);
        cache_get_value_name(0, "adminname", PlayerInfo[extraid][pAdminName], MAX_PLAYER_NAME);
        cache_get_value_name(0, "contractby", PlayerInfo[extraid][pContractBy], MAX_PLAYER_NAME);
        cache_get_value_name(0, "prisonedby", PlayerInfo[extraid][pPrisonedBy], MAX_PLAYER_NAME);
        cache_get_value_name(0, "prisonreason", PlayerInfo[extraid][pPrisonReason], 128);
        cache_get_value_name(0, "passportname", PlayerInfo[extraid][pPassportName], MAX_PLAYER_NAME);
        cache_get_value_name(0, "customtitle", PlayerInfo[extraid][pCustomTitle], 64);
        
        //cache_get_value_name(0, "marriedname", PlayerInfo[extraid][pMarriedName]);
        PlayerInfo[extraid][pCustomTColor]      = cache_get_field_content_int(0, "customcolor");
        PlayerInfo[extraid][pID]        = cache_get_field_content_int(0, "uid");
        PlayerInfo[extraid][pSetup]     = cache_get_field_content_int(0, "setup");
        PlayerInfo[extraid][pGender]    = cache_get_field_content_int(0, "gender");
        PlayerInfo[extraid][pAge]       = cache_get_field_content_int(0, "age");
        PlayerInfo[extraid][pSkin]      = cache_get_field_content_int(0, "skin");
        PlayerInfo[extraid][pCameraX]   = cache_get_field_content_float(0, "camera_x");
        PlayerInfo[extraid][pCameraY]   = cache_get_field_content_float(0, "camera_y");
        PlayerInfo[extraid][pCameraZ]   = cache_get_field_content_float(0, "camera_z");
        PlayerInfo[extraid][pPosX]      = cache_get_field_content_float(0, "pos_x");
        PlayerInfo[extraid][pPosY]      = cache_get_field_content_float(0, "pos_y");
        PlayerInfo[extraid][pPosZ]      = cache_get_field_content_float(0, "pos_z");
        PlayerInfo[extraid][pPosA]      = cache_get_field_content_float(0, "pos_a");
        PlayerInfo[extraid][pInterior]  = cache_get_field_content_int(0, "interior");
        PlayerInfo[extraid][pWorld]     = cache_get_field_content_int(0, "world");
        PlayerInfo[extraid][pCash]      = cache_get_field_content_int(0, "cash");
        PlayerInfo[extraid][pBank]      = cache_get_field_content_int(0, "bank");
        PlayerInfo[extraid][pPaycheck]  = cache_get_field_content_int(0, "paycheck");
        PlayerInfo[extraid][pLevel]     = cache_get_field_content_int(0, "level");
        PlayerInfo[extraid][pvLock]     = cache_get_field_content_int(0, "vehlock");
        PlayerInfo[extraid][pGraphic]   = cache_get_field_content_int(0, "graphic");
        PlayerInfo[extraid][pEXP]       = cache_get_field_content_int(0, "exp");
        PlayerInfo[extraid][pHours]     = cache_get_field_content_int(0, "hours");
        PlayerInfo[extraid][pAdmin]     = cache_get_field_content_int(0, "adminlevel");
        PlayerInfo[extraid][pHelper]    = cache_get_field_content_int(0, "helperlevel");
        PlayerInfo[extraid][pHealth]    = cache_get_field_content_float(0, "health");
        PlayerInfo[extraid][pArmor]     = cache_get_field_content_float(0, "armor");
        PlayerInfo[extraid][pUpgradePoints] = cache_get_field_content_int(0, "upgradepoints");
        PlayerInfo[extraid][pWarnings]  = cache_get_field_content_int(0, "warnings");
        
        PlayerInfo[extraid][pNewbieWarnings] = cache_get_field_content_int(0, "nwarns");
        PlayerInfo[extraid][pGlobalWarnings] = cache_get_field_content_int(0, "gwarns");
        
        PlayerInfo[extraid][pInjured] = cache_get_field_content_int(0, "injured");
        PlayerInfo[extraid][pHospital] = cache_get_field_content_int(0, "hospital");
        PlayerInfo[extraid][pSpawnHealth] = cache_get_field_content_float(0, "spawnhealth");
        PlayerInfo[extraid][pSpawnArmor] = cache_get_field_content_float(0, "spawnarmor");
        PlayerInfo[extraid][pJailType] = cache_get_field_content_int(0, "jailtype");
        PlayerInfo[extraid][pJailTime] = cache_get_field_content_int(0, "jailtime");
        
        PlayerInfo[extraid][pJailCount] = cache_get_field_content_int(0, "jailcount");
        
        PlayerInfo[extraid][pBadgeNumber] = cache_get_field_content_int(0, "factionbadge");

        PlayerInfo[extraid][pNewbieMuted]   = cache_get_field_content_int(0, "newbiemuted");
        PlayerInfo[extraid][pHelpMuted]     = cache_get_field_content_int(0, "helpmuted");
        PlayerInfo[extraid][pAdMuted]       = cache_get_field_content_int(0, "admuted");
        PlayerInfo[extraid][pLiveMuted]     = cache_get_field_content_int(0, "livemuted");
        PlayerInfo[extraid][pGlobalMuted]   = cache_get_field_content_int(0, "globalmuted");
        PlayerInfo[extraid][pReportMuted]   = cache_get_field_content_int(0, "reportmuted");
        PlayerInfo[extraid][pReportWarns]   = cache_get_field_content_int(0, "reportwarns");
        PlayerInfo[extraid][pFightStyle]    = cache_get_field_content_int(0, "fightstyle");
        PlayerInfo[extraid][pCookies]       = cache_get_field_content_int(0, "cookies");
        PlayerInfo[extraid][pPhone]         = cache_get_field_content_int(0, "phone");
        PlayerInfo[extraid][pJob]           = cache_get_field_content_int(0, "job");
        PlayerInfo[extraid][pSecondJob]     = cache_get_field_content_int(0, "secondjob");
        PlayerInfo[extraid][pCrimes]        = cache_get_field_content_int(0, "crimes");
        PlayerInfo[extraid][pArrested]      = cache_get_field_content_int(0, "arrested");
        PlayerInfo[extraid][pWantedLevel]   = cache_get_field_content_int(0, "wantedlevel");
        PlayerInfo[extraid][pMaterials]     = cache_get_field_content_int(0, "materials");
        PlayerInfo[extraid][pWeed]          = cache_get_field_content_int(0, "weed");
        PlayerInfo[extraid][pCocaine]       = cache_get_field_content_int(0, "cocaine");
        PlayerInfo[extraid][pMeth]          = cache_get_field_content_int(0, "meth");
        PlayerInfo[extraid][pPainkillers]   = cache_get_field_content_int(0, "painkillers");
        PlayerInfo[extraid][pEcstasy]       = cache_get_field_content_int(0, "ecstasy");
        PlayerInfo[extraid][pCrack]         = cache_get_field_content_int(0, "crack");
        PlayerInfo[extraid][pAdrenaline]    = cache_get_field_content_int(0, "adrenaline");
        PlayerInfo[extraid][pAntibiotics]   = cache_get_field_content_int(0, "antibiotics");
        PlayerInfo[extraid][pSeeds]         = cache_get_field_content_int(0, "seeds");
        PlayerInfo[extraid][pEphedrine]     = cache_get_field_content_int(0, "ephedrine");
        PlayerInfo[extraid][pMuriaticAcid]  = cache_get_field_content_int(0, "muriaticacid");
        PlayerInfo[extraid][pBakingSoda]    = cache_get_field_content_int(0, "bakingsoda");
        PlayerInfo[extraid][pCigars]        = cache_get_field_content_int(0, "cigars");
        PlayerInfo[extraid][pWalkieTalkie]  = cache_get_field_content_int(0, "walkietalkie");
        PlayerInfo[extraid][pChannel]       = cache_get_field_content_int(0, "channel");
        PlayerInfo[extraid][pRentingHouse]  = cache_get_field_content_int(0, "rentinghouse");
        PlayerInfo[extraid][pSpraycans]     = cache_get_field_content_int(0, "spraycans");
        PlayerInfo[extraid][pBoombox]       = cache_get_field_content_int(0, "boombox");
        PlayerInfo[extraid][pMP3Player]     = cache_get_field_content_int(0, "mp3player");
        PlayerInfo[extraid][pPhonebook]     = cache_get_field_content_int(0, "phonebook");
        PlayerInfo[extraid][pFishingRod]    = cache_get_field_content_int(0, "fishingrod");
        PlayerInfo[extraid][pFishingBait]   = cache_get_field_content_int(0, "fishingbait");
        PlayerInfo[extraid][pFishWeight]    = cache_get_field_content_int(0, "fishweight");
        PlayerInfo[extraid][pComponents]    = cache_get_field_content_int(0, "components");
        PlayerInfo[extraid][pCourierSkill]  = cache_get_field_content_int(0, "courierskill");
        PlayerInfo[extraid][pFishingSkill]  = cache_get_field_content_int(0, "fishingskill");
        PlayerInfo[extraid][pFarmerSkill]   = cache_get_field_content_int(0, "farmerskill");
        PlayerInfo[extraid][pTruckerSkill]  = cache_get_field_content_int(0, "truckerskill");
        PlayerInfo[extraid][pPilotSkill]    = cache_get_field_content_int(0, "pilotskill");
        PlayerInfo[extraid][pGuardSkill]    = cache_get_field_content_int(0, "guardskill");
        PlayerInfo[extraid][pWeaponSkill]   = cache_get_field_content_int(0, "weaponskill");
        PlayerInfo[extraid][pMechanicSkill] = cache_get_field_content_int(0, "mechanicskill");
        PlayerInfo[extraid][pLawyerSkill]   = cache_get_field_content_int(0, "lawyerskill");
        PlayerInfo[extraid][pSmugglerSkill] = cache_get_field_content_int(0, "smugglerskill");
        PlayerInfo[extraid][pDetectiveSkill] = cache_get_field_content_int(0, "detectiveskill");
        PlayerInfo[extraid][pThiefSkill]    = cache_get_field_content_int(0, "thiefskill");
        PlayerInfo[extraid][pToggleTextdraws] = cache_get_field_content_int(0, "toggletextdraws");
        PlayerInfo[extraid][pToggleOOC]     = cache_get_field_content_int(0, "toggleooc");
        PlayerInfo[extraid][pTogglePhone]   = cache_get_field_content_int(0, "togglephone");
        PlayerInfo[extraid][pToggleAdmin]   = cache_get_field_content_int(0, "toggleadmin");
        PlayerInfo[extraid][pToggleHelper]  = cache_get_field_content_int(0, "togglehelper");
        PlayerInfo[extraid][pToggleNewbie]  = cache_get_field_content_int(0, "togglenewbie");
        PlayerInfo[extraid][pToggleWT]      = cache_get_field_content_int(0, "togglewt");
        PlayerInfo[extraid][pToggleRadio]   = cache_get_field_content_int(0, "toggleradio");
        PlayerInfo[extraid][pToggleVIP]     = cache_get_field_content_int(0, "togglevip");
        PlayerInfo[extraid][pToggleMusic]   = cache_get_field_content_int(0, "togglemusic");
        PlayerInfo[extraid][pToggleFaction] = cache_get_field_content_int(0, "togglefaction");
        PlayerInfo[extraid][pToggleNews]    = cache_get_field_content_int(0, "togglenews");
        PlayerInfo[extraid][pToggleGlobal]  = cache_get_field_content_int(0, "toggleglobal");
        PlayerInfo[extraid][pToggleCam]     = cache_get_field_content_int(0, "togglecam");
        PlayerInfo[extraid][pToggleHUD]     = cache_get_field_content_int(0, "togglehud");
        PlayerInfo[extraid][pToggleReports] = cache_get_field_content_int(0, "togglereports");
        PlayerInfo[extraid][pToggleWhisper] = cache_get_field_content_int(0, "togglewhisper");
        PlayerInfo[extraid][pToggleBug]     = cache_get_field_content_int(0, "togglebug");
        PlayerInfo[extraid][pCarLicense]    = cache_get_field_content_int(0, "carlicense");
        PlayerInfo[extraid][pTicketPoints]    = cache_get_field_content_int(0, "carpoints");
        PlayerInfo[extraid][pVIPPackage]    = cache_get_field_content_int(0, "vippackage");
        PlayerInfo[extraid][pVIPTime]       = cache_get_field_content_int(0, "viptime");
        PlayerInfo[extraid][pVIPCooldown]   = cache_get_field_content_int(0, "vipcooldown");
        PlayerInfo[extraid][pVIPWepSet]     = cache_get_field_content_int(0, "vipwepset");
        PlayerInfo[extraid][pWeapons][0]    = cache_get_field_content_int(0, "weapon_0");
        PlayerInfo[extraid][pWeapons][1]    = cache_get_field_content_int(0, "weapon_1");
        PlayerInfo[extraid][pWeapons][2]    = cache_get_field_content_int(0, "weapon_2");
        PlayerInfo[extraid][pWeapons][3]    = cache_get_field_content_int(0, "weapon_3");
        PlayerInfo[extraid][pWeapons][4]    = cache_get_field_content_int(0, "weapon_4");
        PlayerInfo[extraid][pWeapons][5]    = cache_get_field_content_int(0, "weapon_5");
        PlayerInfo[extraid][pWeapons][6]    = cache_get_field_content_int(0, "weapon_6");
        PlayerInfo[extraid][pWeapons][7]    = cache_get_field_content_int(0, "weapon_7");
        PlayerInfo[extraid][pWeapons][8]    = cache_get_field_content_int(0, "weapon_8");
        PlayerInfo[extraid][pWeapons][9]    = cache_get_field_content_int(0, "weapon_9");
        PlayerInfo[extraid][pWeapons][10]   = cache_get_field_content_int(0, "weapon_10");
        PlayerInfo[extraid][pWeapons][11]   = cache_get_field_content_int(0, "weapon_11");
        PlayerInfo[extraid][pWeapons][12]   = cache_get_field_content_int(0, "weapon_12");
        /*PlayerInfo[extraid][pAmmo][0] = cache_get_field_content_int(0, "ammo_0");
        PlayerInfo[extraid][pAmmo][1] = cache_get_field_content_int(0, "ammo_1");
        PlayerInfo[extraid][pAmmo][2] = cache_get_field_content_int(0, "ammo_2");
        PlayerInfo[extraid][pAmmo][3] = cache_get_field_content_int(0, "ammo_3");
        PlayerInfo[extraid][pAmmo][4] = cache_get_field_content_int(0, "ammo_4");
        PlayerInfo[extraid][pAmmo][5] = cache_get_field_content_int(0, "ammo_5");
        PlayerInfo[extraid][pAmmo][6] = cache_get_field_content_int(0, "ammo_6");
        PlayerInfo[extraid][pAmmo][7] = cache_get_field_content_int(0, "ammo_7");
        PlayerInfo[extraid][pAmmo][8] = cache_get_field_content_int(0, "ammo_8");
        PlayerInfo[extraid][pAmmo][9] = cache_get_field_content_int(0, "ammo_9");
        PlayerInfo[extraid][pAmmo][10] = cache_get_field_content_int(0, "ammo_10");
        PlayerInfo[extraid][pAmmo][11] = cache_get_field_content_int(0, "ammo_11");
        PlayerInfo[extraid][pAmmo][12] = cache_get_field_content_int(0, "ammo_12");*/
        PlayerInfo[extraid][pFaction] = cache_get_field_content_int(0, "faction");
        PlayerInfo[extraid][pFactionRank] = cache_get_field_content_int(0, "factionrank");
        PlayerInfo[extraid][pFactionLeader] = cache_get_field_content_int(0, "factionleader");
        PlayerInfo[extraid][pGang] = cache_get_field_content_int(0, "gang");
        PlayerInfo[extraid][pGangRank] = cache_get_field_content_int(0, "gangrank");
        PlayerInfo[extraid][pGangLeader] = cache_get_field_content_int(0, "gangleader");
        PlayerInfo[extraid][pDivision] = cache_get_field_content_int(0, "division");
        PlayerInfo[extraid][pCrew] = cache_get_field_content_int(0, "crew");
        PlayerInfo[extraid][pContracted] = cache_get_field_content_int(0, "contracted");
        PlayerInfo[extraid][pBombs] = cache_get_field_content_int(0, "bombs");
        PlayerInfo[extraid][pCompletedHits] = cache_get_field_content_int(0, "completedhits");
        PlayerInfo[extraid][pFailedHits] = cache_get_field_content_int(0, "failedhits");
        PlayerInfo[extraid][pReports] = cache_get_field_content_int(0, "reports");
        PlayerInfo[extraid][pNewbies] = cache_get_field_content_int(0, "newbies");
        PlayerInfo[extraid][pHelpRequests] = cache_get_field_content_int(0, "helprequests");
        PlayerInfo[extraid][pSpeedometer] = cache_get_field_content_int(0, "speedometer");
        
        PlayerInfo[extraid][pModerator] = cache_get_field_content_int(0, "moderator");
        PlayerInfo[extraid][pFormerAdmin] = cache_get_field_content_int(0, "FormerAdmin");
        
        if(PlayerInfo[extraid][pAdmin] > 0)
        {
            PlayerInfo[extraid][pMappingTeam] = cache_get_field_content_int(0, "webdev");
            PlayerInfo[extraid][pGameAffairs] = cache_get_field_content_int(0, "gameaffairs");
            PlayerInfo[extraid][pSampOps] = cache_get_field_content_int(0, "sampops");
            PlayerInfo[extraid][pFactionMod] = cache_get_field_content_int(0, "factionmod");
            PlayerInfo[extraid][pGangMod] = cache_get_field_content_int(0, "gangmod");
            PlayerInfo[extraid][pBanAppealer] = cache_get_field_content_int(0, "banappealer");
            PlayerInfo[extraid][pDeveloper] = cache_get_field_content_int(0, "scripter");
            PlayerInfo[extraid][pHelperManager] = cache_get_field_content_int(0, "helpermanager");
            PlayerInfo[extraid][pDynamicAdmin] = cache_get_field_content_int(0, "dynamicadmin");
            PlayerInfo[extraid][pAdminPersonnel] = cache_get_field_content_int(0, "adminpersonnel");
            PlayerInfo[extraid][pHumanResources] = cache_get_field_content_int(0, "humanresources");
            PlayerInfo[extraid][pHackingInvestigator] = cache_get_field_content_int(0, "hackinginvestigator");
        }
        else
        {
            PlayerInfo[extraid][pMappingTeam] = 0;
            PlayerInfo[extraid][pGameAffairs] = 0;
            PlayerInfo[extraid][pSampOps] = 0;
            PlayerInfo[extraid][pFactionMod] = 0;
            PlayerInfo[extraid][pGangMod] = 0;
            PlayerInfo[extraid][pBanAppealer] = 0;
            PlayerInfo[extraid][pDeveloper] = 0;
            PlayerInfo[extraid][pHelperManager] = 0;
            PlayerInfo[extraid][pDynamicAdmin] = 0;
            PlayerInfo[extraid][pAdminPersonnel] = 0;
            PlayerInfo[extraid][pHumanResources] = 0;
            PlayerInfo[extraid][pHackingInvestigator] = 0;
        }

        //1.5
        PlayerInfo[extraid][playerUSD] = cache_get_field_content_int(0, "playerusd");
        cache_get_value_name_int(0, "skin", PlayerInfo[extraid][pSkins][0]);
        cache_get_value_name_int(0, "skin_1", PlayerInfo[extraid][pSkins][1]);
        cache_get_value_name_int(0, "skin_2", PlayerInfo[extraid][pSkins][2]);
        cache_get_value_name_int(0, "skin_3", PlayerInfo[extraid][pSkins][3]);
        cache_get_value_name_int(0, "skin_4", PlayerInfo[extraid][pSkins][4]);
        cache_get_value_name_int(0, "skin_5", PlayerInfo[extraid][pSkins][5]);
        cache_get_value_name_int(0, "skin_6", PlayerInfo[extraid][pSkins][6]);
        cache_get_value_name_int(0, "skin_7", PlayerInfo[extraid][pSkins][7]);




        PlayerInfo[extraid][pComplaintMod] = cache_get_field_content_int(0, "complaintmod");
        PlayerInfo[extraid][pWeedPlanted] = cache_get_field_content_int(0, "weedplanted");
        PlayerInfo[extraid][pWeedTime] = cache_get_field_content_int(0, "weedtime");
        PlayerInfo[extraid][pWeedGrams] = cache_get_field_content_int(0, "weedgrams");
        PlayerInfo[extraid][pWeedX] = cache_get_field_content_float(0, "weed_x");
        PlayerInfo[extraid][pWeedY] = cache_get_field_content_float(0, "weed_y");
        PlayerInfo[extraid][pWeedZ] = cache_get_field_content_float(0, "weed_z");
        PlayerInfo[extraid][pWeedA] = cache_get_field_content_float(0, "weed_a");
        PlayerInfo[extraid][pInventoryUpgrade] = cache_get_field_content_int(0, "inventoryupgrade");
        PlayerInfo[extraid][pAddictUpgrade] = cache_get_field_content_int(0, "addictupgrade");
        PlayerInfo[extraid][pTraderUpgrade] = cache_get_field_content_int(0, "traderupgrade");
        PlayerInfo[extraid][pAssetUpgrade] = cache_get_field_content_int(0, "assetupgrade");
        PlayerInfo[extraid][pLaborUpgrade] = cache_get_field_content_int(0, "laborupgrade");
        PlayerInfo[extraid][pAmmoUpgrade] = cache_get_field_content_int(0, "ammoupgrade");
        PlayerInfo[extraid][pDMWarnings] = cache_get_field_content_int(0, "dmwarnings");
        PlayerInfo[extraid][pWeaponRestricted] = cache_get_field_content_int(0, "weaponrestricted");
        PlayerInfo[extraid][pReferralUID] = cache_get_field_content_int(0, "referral_uid");
        PlayerInfo[extraid][pWatch] = cache_get_field_content_int(0, "watch");
        PlayerInfo[extraid][pGPS] = cache_get_field_content_int(0, "gps");
        PlayerInfo[extraid][pClothes] = cache_get_field_content_int(0, "clothes");
        PlayerInfo[extraid][pShowLands] = cache_get_field_content_int(0, "showlands");
        PlayerInfo[extraid][pShowTurfs] = cache_get_field_content_int(0, "showturfs");
        PlayerInfo[extraid][pWatchOn] = cache_get_field_content_int(0, "watchon");
        PlayerInfo[extraid][pGPSOn] = cache_get_field_content_int(0, "gpson");
        PlayerInfo[extraid][pTurfsOn] = cache_get_field_content_int(0, "turfson");
        PlayerInfo[extraid][pDoubleXP] = cache_get_field_content_int(0, "doublexp");
        PlayerInfo[extraid][pCourierCooldown] = cache_get_field_content_int(0, "couriercooldown");
        
        PlayerInfo[extraid][pPizzaCooldown] = cache_get_field_content_int(0, "pizzacooldown");
        
        PlayerInfo[extraid][pDetectiveCooldown] = cache_get_field_content_int(0, "detectivecooldown");
        PlayerInfo[extraid][pThiefCooldown] = cache_get_field_content_int(0, "thiefcooldown");
        PlayerInfo[extraid][pCocaineCooldown] = cache_get_field_content_int(0, "crackcooldown");
        PlayerInfo[extraid][pGasCan] = cache_get_field_content_int(0, "gascan");
        PlayerInfo[extraid][pDuty] = cache_get_field_content_int(0, "duty");
        PlayerInfo[extraid][pBandana] = cache_get_field_content_int(0, "bandana");
        PlayerInfo[extraid][pPassport] = cache_get_field_content_int(0, "passport");
        PlayerInfo[extraid][pPassportLevel] = cache_get_field_content_int(0, "passportlevel");
        PlayerInfo[extraid][pPassportSkin] = cache_get_field_content_int(0, "passportskin");
        PlayerInfo[extraid][pPassportPhone] = cache_get_field_content_int(0, "passportphone");
        PlayerInfo[extraid][pNewbieMuteTime] = cache_get_field_content_int(0, "newbiemutetime");
        PlayerInfo[extraid][pReportMuteTime] = cache_get_field_content_int(0, "reportmutetime");
        PlayerInfo[extraid][pGlobalMuteTime] = cache_get_field_content_int(0, "globalmutetime");
        if(PlayerInfo[extraid][pAdmin] > 0)
        {
            PlayerInfo[extraid][pAdminHide] = cache_get_field_content_int(0, "adminhide");
        }
        PlayerInfo[extraid][pInsurance] = cache_get_field_content_int(0, "insurance");
        PlayerInfo[extraid][pRope] = cache_get_field_content_int(0, "rope");
        PlayerInfo[extraid][pTotalPatients] = cache_get_field_content_int(0, "totalpatients");
        PlayerInfo[extraid][pTotalFires] = cache_get_field_content_int(0, "totalfires");
        PlayerInfo[extraid][pPasswordChanged] = cache_get_field_content_int(0, "passwordchanged");
        PlayerInfo[extraid][pFirstAid] = cache_get_field_content_int(0, "firstaid");
        PlayerInfo[extraid][pPoliceScanner] = cache_get_field_content_int(0, "policescanner");
        PlayerInfo[extraid][pBodykits] = cache_get_field_content_int(0, "bodykits");
        PlayerInfo[extraid][pRimkits] = cache_get_field_content_int(0, "rimkits");
        PlayerInfo[extraid][pScannerOn] = cache_get_field_content_int(0, "scanneron");
        PlayerInfo[extraid][pDisablePM] = cache_get_field_content_int(0, "disablepm");
        PlayerInfo[extraid][pNotoriety] = cache_get_field_content_int(0, "notoriety");
        PlayerInfo[extraid][pWantedTime] = cache_get_field_content_int(0, "wantedtime");
        
        new tempkey = cache_get_field_content_int(0, "landkeys");
        foreach(new i : Land)
        {
            if(LandInfo[i][lID] == tempkey)
            {
                PlayerInfo[extraid][pLandPerms] = i;
                break;
            }
        }
        
        PlayerInfo[extraid][pBugged] = cache_get_field_content_int(0, "bugged");
        PlayerInfo[extraid][pRareTime] = cache_get_field_content_int(0, "rarecooldown");
        PlayerInfo[extraid][pDiamonds] = cache_get_field_content_int(0, "diamonds");
        PlayerInfo[extraid][pSkates] = cache_get_field_content_int(0, "rollerskates");
        PlayerInfo[extraid][pMarriedTo] = cache_get_field_content_int(0, "marriedto");
        
        if(cache_get_field_content_int(0, "weaponlictime") > gettime() + 3600)
        {
            PlayerInfo[extraid][pWeaponLicense] = cache_get_field_content_int(0, "weaponlicense");
            PlayerInfo[extraid][pWeaponLicTime] = cache_get_field_content_int(0, "weaponlictime");
        }
        PlayerInfo[extraid][pSweeper] = cache_get_field_content_int(0, "sweeps");
        PlayerInfo[extraid][pBullets] = cache_get_field_content_int(0, "bullets");
        PlayerInfo[extraid][pCarInsurance] = cache_get_field_content_int(0, "carinsurance");
        PlayerInfo[extraid][pOwnsMask] = cache_get_field_content_int(0, "ownsmask");
        PlayerInfo[extraid][pLockpicks] = cache_get_field_content_int(0, "lockpicks");
        PlayerInfo[extraid][pHouseSpawn] = cache_get_field_content_int(0, "housespawn");
        PlayerInfo[extraid][pLastRob] = cache_get_field_content_int(0, "unixlastrob");
        PlayerInfo[extraid][pBitcoin] = cache_get_field_content_int(0, "bitcoin");
        PlayerInfo[extraid][pPickaxe] = cache_get_field_content_int(0, "pickaxe");
        PlayerInfo[extraid][pPickuses] = cache_get_field_content_int(0, "pickuses");
        PlayerInfo[extraid][pShowPoints] = cache_get_field_content_int(0, "showpoints");
        PlayerInfo[extraid][pTogTitle] = cache_get_field_content_int(0, "togtitle");
        
        cache_get_value_name_int(0, "blacklisted", PlayerInfo[extraid][pBlacklisted]);
        cache_get_value_name_int(0, "xmascookie", PlayerInfo[extraid][pXmasCookie]);
        cache_get_value_name_int(0, "xmashex", PlayerInfo[extraid][pXmasHex]);
        cache_get_value_name_int(0, "autochat", PlayerInfo[playerid][pAutoChat]);


        // NEW ASSETS
        cache_get_value_name_int(0, "houseupgrade", PlayerInfo[extraid][pLimitHouseUpgrade]);
        cache_get_value_name_int(0, "bizupgrade", PlayerInfo[extraid][pLimitBizUpgrade]);
        cache_get_value_name_int(0, "garageupgrade", PlayerInfo[extraid][pLimitGarageUpgrade]);
        
        cache_get_value_name_int(0, "ralphrep", PlayerInfo[playerid][pRalphRep]);
        cache_get_value_name_int(0, "phoneupgrade", PlayerInfo[playerid][pPhoneUpgrade]);
        
        
        // 1.3.8
        cache_get_value_name_int(0, "drill", PlayerInfo[extraid][pDrill]); // drill INT(5) NULL DEFAULT '0';
        cache_get_value_name_int(0, "rop", PlayerInfo[extraid][pROP]); // rop INT(5) NULL DEFAULT '0';
        cache_get_value_name_int(0, "supersonic", PlayerInfo[extraid][pSuperSonic]); // supersonic INT(5) NULL DEFAULT '0';
        cache_get_value_name_int(0, "goldbars", PlayerInfo[playerid][pGoldbars]); // goldbars INT(8) NULL DEFAULT '0';

        cache_get_value_name_int(0, "barrels", PlayerInfo[extraid][pBarrel]); // barrels INT(8) NULL DEFAULT '0';
        cache_get_value_name_int(0, "chambers", PlayerInfo[extraid][pChamber]); // chambers INT(8) NULL DEFAULT '0';
        cache_get_value_name_int(0, "magazines", PlayerInfo[extraid][pMagazine]); // sights INT(8) NULL DEFAULT '0';
        cache_get_value_name_int(0, "sights", PlayerInfo[extraid][pSight]); // sights INT(8) NULL DEFAULT '0';
        
        cache_get_value_name_int(0, "crafttype", PlayerInfo[extraid][pWepCraftType]); // crafttype INT(8) NULL DEFAULT '0';
        cache_get_value_name_int(0, "craftbiz", PlayerInfo[extraid][pWepCraftBiz]); // craftbiz INT(11) NULL DEFAULT '0';
        cache_get_value_name_int(0, "craftingts", PlayerInfo[extraid][pWepCraftTS]); // craftingts INT(11) NULL DEFAULT '0';
        
        cache_get_value_name_int(0, "disease", PlayerInfo[extraid][pDisease]); // disease INT(5) NULL DEFAULT '0';
        cache_get_value_name_int(0, "diseasetimer", PlayerInfo[extraid][pLastDisease]); // diseasetimer INT(1) NULL DEFAULT '0';
        cache_get_value_name_int(0, "disease_intensity", PlayerInfo[extraid][pDiseaseIntensity]); // disease_intensity INT(5) NULL DEFAULT '0';
        cache_get_value_name_int(0, "lasteat", PlayerInfo[extraid][pLastEat]); // lasteat INT(11) NULL DEFAULT '0';
        
        cache_get_value_name_int(0, "headshots", PlayerInfo[extraid][pAimHeadshots]); // headshots INT(11) NULL DEFAULT '0';
        cache_get_value_name_int(0, "hits", PlayerInfo[extraid][pAimHits]); // hits INT(11) NULL DEFAULT '0';
        cache_get_value_name_int(0, "shots", PlayerInfo[extraid][pAimHeadshots]); // shots INT(11) NULL DEFAULT '0';
        
        cache_get_value_name_int(0, "robhousets", PlayerInfo[extraid][pRobHouseTS]); // robhousets INT(11) NULL DEFAULT '0';
        
        cache_get_value_name_int(0, "togfa", PlayerInfo[extraid][pToggleFA]);
        cache_get_value_name_int(0, "vouchedby", PlayerInfo[extraid][pVouchedBy]);
        
        // 1.3.9
        cache_get_value_name_int(0, "pb_kills", PlayerInfo[extraid][pPaintballKills]);
        cache_get_value_name_int(0, "pb_deaths", PlayerInfo[extraid][pPaintballDeaths]);
        
        cache_get_value_name_int(0, "oldschool", pOldSchool[playerid]);
        cache_get_value_name_int(0, "ostoggle", pOSToggle[playerid]);
        
        cache_get_value_name_int(0, "display_tag_id", m_tagId[playerid]);
        cache_get_value_name_int(0, "lastdismantle", LastDismantle[playerid]);
        
        ForceUpdateTag(playerid);

        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM `dufflebags` WHERE owner = %d AND dropped = 0", PlayerInfo[extraid][pID]);
        mysql_tquery(connectionID, queryBuffer, "LoadPlayerDuffleBags", "i", extraid);

        cache_get_value_name_int(0, "extravest", PlayerInfo[playerid][pKevlars]);
        cache_get_value_name_int(0, "assetpoints", PlayerInfo[playerid][pAssetPoints]);
        cache_get_value_name_int(0, "connectsecs", PlayerInfo[playerid][pConnectSecs]);

        // 1.4.0
        cache_get_value_name_int(0, "togfirewall", PlayerInfo[playerid][pTogFirewall]);
        cache_get_value_name_int(0, "hitman", PlayerInfo[playerid][pHitman]);
        cache_get_value_name_int(0, "hmaleader", PlayerInfo[playerid][pHitmanLeader]);
        cache_get_value_name_int(0, "organs", PlayerInfo[playerid][pOrgans]);
        cache_get_value_name_int(0, "limbs", PlayerInfo[playerid][pLimbs]);

        mysql_format(connectionID, queryBuffer, sizeof queryBuffer, "SELECT * FROM landkeys WHERE uid = %i", PlayerInfo[playerid][pID]);
        mysql_pquery(connectionID, queryBuffer, "SetLandKeys", "i", playerid);

        cache_get_value_name_int(0, "bizemployed", PlayerInfo[playerid][pWorkingBiz]);


        cache_get_value_name_int(0, "walkstyle", PlayerInfo[playerid][pWalkStyle]);

        cache_get_value_name_int(0, "job_ts", PlayerInfo[playerid][pLastJob]);

        cache_get_value_name_int(0, "ruby", PlayerInfo[playerid][pRuby]);
        cache_get_value_name_int(0, "sapphires", PlayerInfo[playerid][pSapphires]);

        cache_get_value_int(0, "toggleboombox", PlayerInfo[playerid][pToggleBoombox]);

        /* Role Sync
        format(string, sizeof(string), "?user_id=%i&api_key=%s", PlayerInfo[playerid][pID], "REDACTED");
        HTTP(playerid, HTTP_POST, "localhost/ucp2/rolesync.php", string, "");
        */

        if(PlayerInfo[extraid][pBlacklisted])
        {
            CheckCACStatus(extraid);
        }

        new blockList[1000];
        
        cache_get_value_name(0, "pmblock", blockList);
        if(strlen(blockList) > 1)
        {
            EncodeLinkedList(PlayerInfo[extraid][pPMBlock], blockList);
        }
        
        cache_get_value_name(0, "phoneblock", blockList);
        if(strlen(blockList) > 1)
        {
            EncodeLinkedList(PlayerInfo[extraid][pPhoneBlock], blockList);
        }
        BitcoinMachines[extraid][btcPlaced] = cache_get_field_content_int(0, "mm_placed");
        BitcoinMachines[extraid][btcDecrypter] = cache_get_field_content_int(0, "decrypters");
        BitcoinMachines[extraid][btcUpgrade] = cache_get_field_content_int(0, "btcupgrade");
        if(BitcoinMachines[extraid][btcPlaced])
        {
            BitcoinMachines[extraid][btcLastUsed] = cache_get_field_content_int(0, "mm_lastused");
            BitcoinMachines[extraid][btcPos][0] = cache_get_field_content_float(0, "mm_pos_x");
            BitcoinMachines[extraid][btcPos][1] = cache_get_field_content_float(0, "mm_pos_y");
            BitcoinMachines[extraid][btcPos][2] = cache_get_field_content_float(0, "mm_pos_z");
            BitcoinMachines[extraid][btcPos][3] = cache_get_field_content_float(0, "mm_pos_a");
            BitcoinMachines[extraid][btcVW] = cache_get_field_content_int(0, "mm_vw");
            BitcoinMachines[extraid][btcInt] = cache_get_field_content_int(0, "mm_int");
            if(!IsValidDynamicObject(BitcoinMachines[extraid][btcObject]))
            {
                BitcoinMachines[extraid][btcObject] = CreateDynamicObject(2754, BitcoinMachines[extraid][btcPos][0], BitcoinMachines[extraid][btcPos][1], BitcoinMachines[extraid][btcPos][2], 0.0, 0.0, BitcoinMachines[extraid][btcPos][3], .interiorid = BitcoinMachines[extraid][btcInt], .worldid = BitcoinMachines[extraid][btcVW]);
                BitcoinMachines[extraid][btcTxtdraw] = CreateDynamic3DTextLabel("Bitcoin Machine\n/bmine to use.", COLOR_YELLOW, BitcoinMachines[extraid][btcPos][0], BitcoinMachines[extraid][btcPos][1], BitcoinMachines[extraid][btcPos][2], 5.0, .interiorid = BitcoinMachines[extraid][btcInt], .worldid = BitcoinMachines[extraid][btcVW]);
            }
        }

        if(PlayerInfo[extraid][pMarriedTo] != -1)
        {
            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT username FROM users WHERE uid = %i", PlayerInfo[extraid][pMarriedTo]);
            mysql_tquery(connectionID, queryBuffer, "OnUpdatePartner", "i", extraid);
        }
        else
        {
            strcpy(PlayerInfo[extraid][pMarriedName], "Nobody", MAX_PLAYER_NAME);
        }


        factionWeapons[extraid][0] = cache_get_field_content_int(0, "fweapon_0");
        factionWeapons[extraid][1] = cache_get_field_content_int(0, "fweapon_1");
        factionWeapons[extraid][2] = cache_get_field_content_int(0, "fweapon_2");
        factionWeapons[extraid][3] = cache_get_field_content_int(0, "fweapon_3");
        factionWeapons[extraid][4] = cache_get_field_content_int(0, "fweapon_4");
        factionWeapons[extraid][5] = cache_get_field_content_int(0, "fweapon_5");
        factionWeapons[extraid][6] = cache_get_field_content_int(0, "fweapon_6");
        factionWeapons[extraid][7] = cache_get_field_content_int(0, "fweapon_7");
        factionWeapons[extraid][8] = cache_get_field_content_int(0, "fweapon_8");
        factionWeapons[extraid][9] = cache_get_field_content_int(0, "fweapon_9");
        factionWeapons[extraid][10] = cache_get_field_content_int(0, "fweapon_10");
        factionWeapons[extraid][11] = cache_get_field_content_int(0, "fweapon_11");
        factionWeapons[extraid][12] = cache_get_field_content_int(0, "fweapon_12");
        
        PlayerInfo[extraid][pLogged] = 1;
        PlayerInfo[extraid][pACTime] = gettime() + 5;

        if(!PlayerInfo[extraid][pAdminDuty])
        {
            PlayerInfo[extraid][pFacMinutes] = cache_get_field_content_int(0, "facminutes");
            PlayerInfo[extraid][pMinutes] = cache_get_field_content_int(0, "minutes");
            ClearChat(extraid);
        }

        for(new i = 0; i < 11; i ++)
        {
            TextDrawHideForPlayer(extraid, LoginScreen[i]);
        }

        if(!PlayerInfo[extraid][pToggleTextdraws])
        {
            RefreshPlayerTextdraws(extraid);
        }

        if(cache_get_field_content_int(0, "refercount") > 0)
        {
            new
                count = cache_get_field_content_int(0, "refercount");

            SendClientMessageEx(extraid, COLOR_GREEN, "%i players who you've referred reached level 3. Therefore you received %i cookies!", count, count * 10);

            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET refercount = 0 WHERE uid = %i", PlayerInfo[extraid][pID]);
            mysql_tquery(connectionID, queryBuffer);
        }

        if(!PlayerInfo[extraid][pSetup])
        {
            if(!PlayerInfo[extraid][pAdminDuty] && !PlayerInfo[extraid][pToggleCam])
            {
                PlayerInfo[extraid][pLoginCamera] = 1;
            }
            else
            {
                PlayerInfo[extraid][pLoginCamera] = 0;
            }

            if(PlayerInfo[extraid][pWeedPlanted] && PlayerInfo[extraid][pWeedObject] == INVALID_STREAMER_ID)
            {
                PlayerInfo[extraid][pWeedObject] = CreateDynamicObject(3409, PlayerInfo[extraid][pWeedX], PlayerInfo[extraid][pWeedY], PlayerInfo[extraid][pWeedZ] - 1.8, 0.0, 0.0, PlayerInfo[extraid][pWeedA]);
            }
            if(PlayerInfo[extraid][pShowTurfs])
            {
                ShowTurfsOnMap(extraid, true);
            }
            if(PlayerInfo[extraid][pShowPoints])
            {
                ShowTurfsOnMap(extraid, true, .pt = true);
            }
            if(PlayerInfo[extraid][pShowLands])
            {
                ShowLandsOnMap(extraid, true);
            }

            if(!PlayerInfo[extraid][pAdminDuty])
            {
                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET lastlogin = NOW(), ip = '%s', lastserial = '%s' WHERE uid = %i", GetPlayerIP(extraid), ReturnGPCI(extraid), PlayerInfo[extraid][pID]);
                mysql_tquery(connectionID, queryBuffer);

                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT id FROM flags WHERE uid = %i", PlayerInfo[extraid][pID]);
                mysql_tquery(connectionID, queryBuffer, "OnQueryFinished", "ii", THREAD_COUNT_FLAGS, extraid);

                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM clothing WHERE uid = %i", PlayerInfo[extraid][pID]);
                mysql_tquery(connectionID, queryBuffer, "OnQueryFinished", "ii", THREAD_LOAD_CLOTHING, extraid);

                if(!PlayerInfo[extraid][pTogglePhone])
                {
                    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT COUNT(*) FROM texts WHERE recipient_number = %i", PlayerInfo[extraid][pPhone]);
                    mysql_tquery(connectionID, queryBuffer, "OnQueryFinished", "ii", THREAD_COUNT_TEXTS, extraid);
                }
            }

            foreach(new i: Vehicle)
            {
                if(IsVehicleOwner(extraid, i) && VehicleInfo[i][vTimer] >= 0)
                {
                    KillTimer(VehicleInfo[i][vTimer]);
                    VehicleInfo[i][vTimer] = -1;
                }
            }

            // Just in case.
            SetPlayerSpecialTag(extraid, TAG_NONE);

            if(PlayerInfo[extraid][pAdminDuty])
            {
                PlayerInfo[extraid][pAdminDuty] = 0;
                SetPlayerName(extraid, PlayerInfo[extraid][pUsername]);
                SendAdminMessage(COLOR_LIGHTRED, "> %s{FF6347} %s is no longer on admin duty.", GetAdminRank1(extraid), GetPlayerRPName(extraid));
                SendClientMessage(extraid, COLOR_WHITE, "You are no longer on admin duty. Your account's statistics have been preserved.");
            }
            else
            {
                if(!isnull(gServerMOTD))
                {
                    SendClientMessage(extraid, COLOR_YELLOW, "> Server Message of the Day:");
                    SendClientMessageEx(extraid, COLOR_WHITE, "%s", gServerMOTD);
                }
                if(!isnull(adminMOTD) && PlayerInfo[extraid][pAdmin] > 0)
                {
                    SendClientMessageEx(extraid, COLOR_LIGHTRED, "> [Admin]{FFFFFF} %s", adminMOTD);
                }
                if(!isnull(helperMOTD) && PlayerInfo[extraid][pHelper] > 0)
                {
                    SendClientMessageEx(extraid, COLOR_AQUA, "> [Helper]{FFFFFF} %s", helperMOTD);
                }
                if(PlayerInfo[extraid][pGang] >= 0 && strcmp(GangInfo[PlayerInfo[extraid][pGang]][gMOTD], "None", true) != 0)
                {
                    SendClientMessageEx(extraid, COLOR_GREEN, "> [Gang]{FFFFFF} %s", GangInfo[PlayerInfo[extraid][pGang]][gMOTD]);
                }
                if(PlayerInfo[extraid][pFaction] >= 0 && strcmp(FactionInfo[PlayerInfo[extraid][pFaction]][fMOTD], "None", true) != 0)
                {
                    SendClientMessageEx(extraid, COLOR_NAVYBLUE, "> [Faction]{FFFFFF} %s", FactionInfo[PlayerInfo[extraid][pFaction]][fMOTD]);
                }
                if(PlayerInfo[extraid][pAdmin] && !PlayerInfo[extraid][pAdminHide])
                {
                    new serial[41];
                    SendAdminMessage(COLOR_LIGHTRED, "> %s {B8CBDD}%s has logged in.", GetAdminRank1(extraid), GetPlayerRPName(extraid));
                    cache_get_value_name(0, "lastserial", serial, 41);
                    if(strcmp(serial, ReturnGPCI(extraid)) != 0)
                    {
                        SendAdminMessage(COLOR_YELLOW, "[AdmWarn] %s[%i] may have logged in with a different computer.", GetPlayerRPName(extraid), extraid);
                    }
                }
                
                if(PlayerInfo[extraid][pGang] >= 0)
                {
                    SendGangMessage(PlayerInfo[extraid][pGang], COLOR_AQUA, "(( %s %s has logged in. ))", GangRanks[PlayerInfo[extraid][pGang]][PlayerInfo[extraid][pGangRank]], GetPlayerRPName(extraid));
                }
                if(PlayerInfo[extraid][pFaction] >= 0)
                {
                    SendFactionMessage(PlayerInfo[extraid][pFaction], COLOR_FACTIONCHAT, "(( %s %s has logged in. ))", FactionRanks[PlayerInfo[extraid][pFaction]][PlayerInfo[extraid][pFactionRank]], GetPlayerRPName(extraid));
                }
                if(PlayerInfo[extraid][pHitman] >= 1) 
                {
                    SendHitmanMessage(COLOR_AGENCY, "** (%i) Hitman %s has logged in.", PlayerInfo[extraid][pHitman], GetPlayerRPName(extraid));
                }

                if(!PlayerInfo[playerid][pToggleTextdraws])
                {
                    format(string, sizeof(string), "~w~Welcome ~n~~>~~y~   %s", GetPlayerRPName(extraid));
                    GameTextForPlayer(extraid, string, 5000, 1);
                }
                

                if(PlayerInfo[extraid][pAdmin] > 0) {
                    SendClientMessageEx(extraid, COLOR_VIP, "[URP]{FFFFFF} You have logged in as a {FF6347}level %i %s{FFFFFF}.", PlayerInfo[extraid][pAdmin], GetAdminRank(extraid));
                } else if(PlayerInfo[extraid][pHelper] > 0) {
                    SendClientMessageEx(extraid, COLOR_VIP, "[URP]{FFFFFF} You have logged in as a {33CCFF}%s{FFFFFF}.", GetHelperRank(extraid));
                } else if(PlayerInfo[extraid][pVIPPackage] > 0) {
                    SendClientMessageEx(extraid, COLOR_VIP, "[URP]{FFFFFF} You have logged in as a {D909D9}%s VIP{FFFFFF}.", GetVIPRank(PlayerInfo[extraid][pVIPPackage]));
                } else if(PlayerInfo[extraid][pLevel] >= 2) {
                    SendClientMessageEx(extraid, COLOR_VIP, "[URP]{FFFFFF} You have logged in as a {AFAFAF}level %i player{FFFFFF}.", PlayerInfo[extraid][pLevel]);
                } else {
                    SendClientMessage(extraid, COLOR_VIP, "[URP]{FFFFFF} You have logged in as a {AFAFAF}level 1 newbie{FFFFFF}.");
                }

                SendClientMessageEx(extraid, COLOR_NAVYBLUE, "Your last login was on the {33CCFF}%s{089DCE} (server time).", GetDate());
                #if defined BETA
                    SendClientMessageEx(extraid, COLOR_RED, "** Server is currently in beta-mode. Some functionality may be flawed.");
                #endif
                StopAudioStreamForPlayer(extraid);
/*
                new cookies;
                cache_get_value_name_int(0, "xmasreward", cookies);

                if(cookies) {
                    PlayerInfo[playerid][pCookies] += 50;
                    SendClientMessage(playerid, COLOR_GREEN, "You received 50 cookies! Merry christmas!");

                    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET xmasreward = 0 WHERE uid = %i", PlayerInfo[extraid][pID]);
                    mysql_tquery(connectionID, queryBuffer);

                    Log_Write("log_givecookie", "%s (uid: %i) has received 50 cookies for XMAS.", GetPlayerNameEx(playerid), PlayerInfo[playerid][pID]);
                }
*/               
                
            }
            if(PlayerInfo[extraid][pFaction] >= 0 && FactionInfo[PlayerInfo[extraid][pFaction]][fType] == FACTION_NONE)
            {
                SetPlayerFaction(extraid, -1);
                SendClientMessageEx(extraid, COLOR_LIGHTRED, "You were either kicked from the faction while offline or it was deleted.");
            }
            if(PlayerInfo[extraid][pGang] >= 0 && !GangInfo[PlayerInfo[extraid][pGang]][gSetup])
            {
                SendClientMessage(extraid, COLOR_LIGHTRED, "You have either been kicked from the gang while offline or it was deleted.");
                PlayerInfo[extraid][pGang] = -1;
                PlayerInfo[extraid][pGangRank] = 0;

                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET gang = -1, gangrank = 0 WHERE uid = %i", PlayerInfo[extraid][pID]);
                mysql_tquery(connectionID, queryBuffer);
            }
            if(PlayerInfo[extraid][pPasswordChanged] == 0)
            {
                ShowPlayerDialog(extraid, DIALOG_CHANGEPASS, DIALOG_STYLE_INPUT, "{FF1AFF}Ultimate Roleplay{FFFFFF} | Change password", "Please change your password for security purposes\nEnter your new password below:", "Submit", "Cancel");
            }
            
            InactivePropertyCheck(playerid);
            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM weaponsettings WHERE uid = %i", PlayerInfo[extraid][pID]);
            mysql_tquery(connectionID, queryBuffer, "OnWeaponsLoaded", "i", extraid);

        }
        SetPlayerToSpawn(extraid);
        //new Cache: cache_id = cache_save();
        //OnPlayerLogin(extraid, cache_id);
        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT id FROM connections WHERE ip = '%e'", GetPlayerIP(playerid));
        mysql_pquery(connectionID, queryBuffer, "OnIPConnection", "si", GetPlayerIP(playerid), PlayerInfo[extraid][pID]);

    }
 
    return 1;
}
