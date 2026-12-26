
cmd:n_anims(playerid, params[])
{
	return callcmd::n_animhelp(playerid, params);
}
cmd:n_animhelp(playerid, params[])
{
	if(PlayerInfo[playerid][pLogged])
	{
	    SendClientMessage(playerid, COLOR_GREEN, "_______________________________________________________________________________________");
		SendClientMessage(playerid, COLOR_WHITE, "Anims: {afafaf}/n_dance, /n_handsup, /n_bat, /n_slapface, /n_bar, /n_wash, /n_lay, /n_workout, /n_blowjob, /n_bomb");
		SendClientMessage(playerid, COLOR_WHITE, "Anims: {afafaf}/n_carry, /n_crack, /n_sleep, /n_jump, /n_deal, /n_dancing, /n_eating, /n_puke, /n_gsign, /n_chat");
		SendClientMessage(playerid, COLOR_WHITE, "Anims: {afafaf}/n_goggles, /n_spray, /n_throw, /n_swipe, /n_office, /n_kiss, /n_knife, /n_cpr, /n_dj, /n_point");
		SendClientMessage(playerid, COLOR_WHITE, "Anims: {afafaf}/n_cheer, /n_wave, /n_strip, /n_smoke, /n_reload, /n_taichi, /n_wank, /n_cower, /n_drunk, /n_camera, /n_fuckme");
		SendClientMessage(playerid, COLOR_WHITE, "Anims: {afafaf}/n_cry, /n_tired, /n_sit, /n_crossarms, /n_fuckyou, /n_walk, /n_piss, /n_rap, /n_signal, /n_slapass");
		SendClientMessage(playerid, COLOR_WHITE, "Anims: {afafaf}/n_followme, /n_hitch, /n_backfall, /n_frontfall, /n_airkick, /n_groundkick, /n_sword, /n_facefall");
		SendClientMessage(playerid, COLOR_WHITE, "Anims: {afafaf}/n_slapped, /n_getup, /n_kostomach, /n_laugh, /n_lookout, /n_carjacked, /n_shotfront, /n_skidback");
		SendClientMessage(playerid, COLOR_WHITE, "Anims: {afafaf}/n_die, /n_injured, /n_push, /n_doorkick, /n_spraying, /n_headbutt, /n_lifejump, /n_rollfall, /n_no");
		SendClientMessage(playerid, COLOR_WHITE, "Anims: {afafaf}/n_carlock, /n_carjack, /n_hoodfrisked, /n_box, /n_fight, /n_lean, /n_inbed, /n_coplook, /n_scratch");
		SendClientMessage(playerid, COLOR_WHITE, "Anims: {afafaf}/n_leftslap, /n_palmbitch, /n_gift, /n_basket, /n_yes, /n_thx, /n_checkout, /n_nod, /n_bend, /n_finishchat");
		SendClientMessage(playerid, COLOR_WHITE, "Anims: {afafaf}/n_cockgun, /n_lowrider, /n_what");
	    SendClientMessage(playerid, COLOR_GREEN, "_______________________________________________________________________________________");

	}
	return 1;
}

cmd:n_what(playerid, params[])
{
    if(!PlayerUseAnims(playerid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You're currently unable to use animations at this moment.");
	}

	ApplyAnimationEx(playerid, "RIOT", "RIOT_ANGRY", 4.1, 0, 0, 0, 0, 0);
	return 1;
}

cmd:n_lowrider(playerid, params[])
{
	if(GetPlayerSpecialAction(playerid) == SPECIAL_ACTION_CUFFED || PlayerInfo[playerid][pInjured] > 0 || PlayerInfo[playerid][pHospital] > 0 || PlayerInfo[playerid][pMiningTime] > 0 || PlayerInfo[playerid][pTazedTime] > 0 || PlayerInfo[playerid][pCuffed] > 0 || PlayerInfo[playerid][pLootTime] > 0)
	{
	    return 0;
	}
	if(!IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, COLOR_GREY, "You must be in a vehicle to use this command.");

	if(GetVehicleModel(GetPlayerVehicleID(playerid)) != 567) return SendClientMessage(playerid, COLOR_GREY, "You must be in a Savanna to use this command.");

    new anim;
    if(sscanf(params, "i", anim) || anim < 1 || anim > 33)
        return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /lowrider (1-33)");

    switch(anim)
    {
        case 1:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "F_smklean_loop", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 2:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_bdbnce", 4.0, 0, 0, 0, 1, 0, 1);
        }
        case 3:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_hair", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 4:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_hurry", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 5:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_idleloop", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 6:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_idle_to_l0", 4.0, 0, 0, 0, 1, 0, 1);
        }
        case 7:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l0_bnce", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 8:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l0_loop", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 9:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l0_to_l1", 4.0, 0, 0, 0, 1, 0, 1);
        }
        case 10:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l12_to_l0", 4.0, 0, 0, 0, 1, 0, 1);
        }
        case 11:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l1_bnce", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 12:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l1_loop", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 13:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l1_to_l2", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 14:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l2_bnce", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 15:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l2_loop", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 16:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l2_to_l3", 4.0, 0, 0, 0, 1, 0, 1);
        }
        case 17:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l345_to_l1", 4.0, 0, 0, 0, 1, 0, 1);
        }
        case 18:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l3_bnce", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 19:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l3_loop", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 20:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l3_to_l4", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 21:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l4_bnce", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 22:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l4_loop", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 23:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l4_to_l5", 4.0, 0, 0, 0, 1, 0, 1);
        }
        case 24:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l5_bnce", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 25:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "lrgirl_l5_loop", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 26:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "prtial_gngtlkB", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 27:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "prtial_gngtlkC", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 28:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "prtial_gngtlkD", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 29:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "prtial_gngtlkF", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 30:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "prtial_gngtlkG", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 31:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "prtial_gngtlkH", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 32:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "Sit_relaxed", 4.0, 1, 0, 0, 0, 0, 1);
        }
        case 33:
        {
            ApplyAnimationEx(playerid, "LOWRIDER", "Tap_hand", 4.0, 1, 0, 0, 0, 0, 1);
        }
    }
    return 1;
}

cmd:n_cockgun(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "SILENCED", "Silence_reload", 4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_no(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "MISC", "plyr_shkhead", 4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_bend(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "BAR", "Barserve_bottle", 4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_nod(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"COP_AMBIENT","Coplook_nod",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_checkout(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "GRAFFITI", "graffiti_Chkout", 4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_thx(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"FOOD","SHP_Thank", 4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_yes(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"CLOTHES","CLO_Buy", 4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_basket(playerid, params[])
{
	new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /basket [1-6]");

	if (type < 1 || type > 6)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type)
	{
		case 1: ApplyAnimationEx(playerid,"BSKTBALL","BBALL_idleloop",4.1, 0, 1, 1, 1, 1, 1);
        case 2: ApplyAnimationEx(playerid,"BSKTBALL","BBALL_Jump_Shot",4.1, 0, 1, 1, 1, 1, 1);
        case 3: ApplyAnimationEx(playerid,"BSKTBALL","BBALL_pickup",4.1, 0, 1, 1, 1, 1, 1);
        case 4: ApplyAnimationEx(playerid,"BSKTBALL","BBALL_run",4.1, 0, 1, 1, 1, 1, 1);
        case 5: ApplyAnimationEx(playerid,"BSKTBALL","BBALL_def_loop",4.1, 0, 1, 1, 1, 1, 1);
        case 6: ApplyAnimationEx(playerid,"BSKTBALL","BBALL_Dnk",4.1, 0, 1, 1, 1, 1, 1);
	}
	return 1;
}

cmd:n_gift(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"KISSING","gift_give",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_palmbitch(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"MISC","bitchslap",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_finishchat(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"MISC","endchat_01",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_scratch(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"MISC","Scratchballs_01",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_coplook(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "COP_AMBIENT", "Coplook_watch",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_inbed(playerid, params[])
{
	new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /inbed [1-4]");

	if (type < 1 || type > 4)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type)
	{
		case 1: ApplyAnimationEx(playerid,"INT_HOUSE","BED_Loop_L",4.1, 0, 1, 1, 1, 1, 1);
        case 2: ApplyAnimationEx(playerid,"INT_HOUSE","BED_Loop_R",4.1, 0, 1, 1, 1, 1, 1);
        case 3: ApplyAnimationEx(playerid,"INT_HOUSE","BED_In_L",4.1, 0, 1, 1, 1, 1, 1);
        case 4: ApplyAnimationEx(playerid,"INT_HOUSE","BED_In_R",4.1, 0, 1, 1, 1, 1, 1);
	}
	return 1;
}

cmd:n_lean(playerid, params[])
{
	new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /lean [1-2]");

	if (type < 1 || type > 2)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type)
	{
		case 1: ApplyAnimationEx(playerid,"GANGS","leanIDLE",4.1, 0, 1, 1, 1, 1, 1);
        case 2: ApplyAnimationEx(playerid,"MISC","Plyrlean_loop",4.1, 0, 1, 1, 1, 1, 1);
	}
	return 1;
}

cmd:n_fight(playerid, params[])
{
	new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /fight [1-5]");

	if (type < 1 || type > 5)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type)
	{
		case 1: ApplyAnimationEx(playerid,"FIGHT_D","FightD_3",4.1, 0, 1, 1, 1, 1, 1);
        case 2: ApplyAnimationEx(playerid,"FIGHT_D","FightD_2",4.1, 0, 1, 1, 1, 1, 1);
        case 3: ApplyAnimationEx(playerid,"FIGHT_D","FightD_IDLE",4.1, 0, 1, 1, 1, 1, 1);
        case 4: ApplyAnimationEx(playerid,"FIGHT_B","FightB_G",4.1, 0, 1, 1, 1, 1, 1);
        case 5: ApplyAnimationEx(playerid,"FIGHT_C","FightC_M",4.1, 0, 1, 1, 1, 1, 1);
	}
	return 1;
}

cmd:n_box(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"GYMNASIUM","GYMshadowbox",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_hoodfrisked(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"POLICE","crm_drgbst_01",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_carjack(playerid, params[])
{
	new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /carjack [1-4]");

	if (type < 1 || type > 4)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type)
	{
		case 1: ApplyAnimationEx(playerid,"PED","CAR_pulloutL_LHS",4.1, 0, 1, 1, 1, 1, 1);
		case 2: ApplyAnimationEx(playerid,"PED","CAR_pulloutL_RHS",4.1, 0, 1, 1, 1, 1, 1);
		case 3: ApplyAnimationEx(playerid,"PED","CAR_pullout_LHS",4.1, 0, 1, 1, 1, 1, 1);
		case 4: ApplyAnimationEx(playerid,"PED","CAR_pullout_RHS",4.1, 0, 1, 1, 1, 1, 1);
	}
	return 1;
}

cmd:n_carlock(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"PED","CAR_doorlocked_LHS",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_rollfall(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"PED","BIKE_fallR",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_leftslap(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"PED","BIKE_elbowL",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_lifejump(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"PED","EV_dive",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_headbutt(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"WAYFARER","WF_Fwd",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_spraying(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"SPRAYCAN","spraycan_full",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_push(playerid, params[])
{
	new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /push [1-2]");

	if (type < 1 || type > 2)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type)
	{
		case 1: ApplyAnimationEx(playerid,"GANGS","shake_cara",4.1, 0, 1, 1, 1, 1, 1);
		case 2: ApplyAnimationEx(playerid,"GANGS","shake_carSH",4.1, 0, 1, 1, 1, 1, 1);
	}
	return 1;
}

cmd:n_injured(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "SWEET", "Sweet_injuredloop", 4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_die(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "PARACHUTE", "FALL_skyDive_DIE", 4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_skidback(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "PED", "KO_shot_front", 4.1, 0, 1, 1, 1, 0, 1);
	return 1;
}

cmd:n_doorkick(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "POLICE","Door_Kick",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_shotfront(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "PED", "KO_shot_front", 4.1, 0, 1, 1, 1, 0, 1);
	return 1;
}

cmd:n_carjacked(playerid, params[])
{
	new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /carjacked [1-2]");

	if (type < 1 || type > 2)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type)
	{
		case 1: ApplyAnimationEx(playerid,"PED","CAR_jackedLHS",4.1, 0, 1, 1, 1, 1, 1);
		case 2: ApplyAnimationEx(playerid,"PED","CAR_jackedRHS",4.1, 0, 1, 1, 1, 1, 1);
	}
	return 1;
}

cmd:n_laugh(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "RAPPING", "Laugh_01", 4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_lookout(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "SHOP", "ROB_Shifty", 4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_getup(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"PED","getup",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_slapped(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"SWEET","ho_ass_slapped",4.1, 0, 1, 1, 1, 1, 1);
    return 1;
}

cmd:n_sword(playerid,params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"SWORD","sword_block",4.1, 0, 1, 1, 1, 1, 1);
    return 1;
}

cmd:n_airkick(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"FIGHT_C","FightC_M",4.1, 0, 1, 1, 1, 1, 1);
    return 1;
}

cmd:n_groundkick(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"FIGHT_D","FightD_G",4.1, 0, 1, 1, 1, 1, 1);
    return 1;
}

cmd:n_facefall(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"PED","KO_shot_face",4.1, 0, 1, 1, 1, 1, 1);
    return 1;
}

cmd:n_kostomach(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid,"PED","KO_shot_stom",4.1, 0, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_frontfall(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "ped", "FLOOR_hit_f", 4.0, 0, 1, 1, 1, 0);
	return 1;
}

cmd:n_backfall(playerid, params[])
{
	new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /backfall [1-2]");

	if (type < 1 || type > 2)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type)
	{
		case 1: ApplyAnimationEx(playerid, "ped", "FLOOR_hit", 4.0, 0, 1, 1, 1, 0);
		case 2: ApplyAnimationEx(playerid, "ped", "fall_back", 4.0, 0, 1, 1, 1, 0);
	}
	return 1;
}

cmd:n_hitch(playerid, params[])
{
	new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /hitch [1-2]");

	if (type < 1 || type > 2)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type)
	{
		case 1: ApplyAnimationEx(playerid, "MISC", "Hiker_Pose", 4.0, 1, 0, 0, 0, 0);
		case 2: ApplyAnimationEx(playerid, "MISC", "Hiker_Pose_L", 4.0, 1, 0, 0, 0, 0);
	}
	return 1;
}

cmd:n_followme(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "WUZI", "Wuzi_follow", 4.0, 0, 0, 0, 0, 0);
	return 1;
}

cmd:n_slapass(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "SWEET", "sweet_ass_slap", 4.0, 0, 0, 0, 0, 0);
	return 1;
}

cmd:n_bomb(playerid, params[])
{
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "BOMBER", "BOM_Plant", 4.0, 0, 0, 0, 0, 0);
	return 1;
}

cmd:n_signal(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /signal [1-2]");

	if (type < 1 || type > 2)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type)
	{
		case 1: ApplyAnimationEx(playerid,"POLICE","CopTraf_Come",4.0,0,0,0,0,0);
		case 2: ApplyAnimationEx(playerid,"POLICE","CopTraf_Stop",4.0,0,0,0,0,0);
	}
	return 1;
}

cmd:n_rap(playerid, params[])
{
	new type;
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /dance [1-3]");

	if(type < 1 || type > 3)
		return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch(type)
	{
		case 1: ApplyAnimationEx(playerid,"RAPPING","RAP_A_Loop",4.0,1,1,1,1,0);
		case 2: ApplyAnimationEx(playerid,"RAPPING","RAP_B_Loop",4.0,1,1,1,1,0);
		case 3: ApplyAnimationEx(playerid,"RAPPING","RAP_C_Loop",4.0,1,1,1,1,0);
	}
	return 1;
}

cmd:n_dance(playerid, params[])
{
	new type;
	new count, animname[32], animlib[32];

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /dance [1-11]");

	if (type < 1 || type > 11)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
		case 1: SetPlayerSpecialAction(playerid, SPECIAL_ACTION_DANCE1);
	    case 2: SetPlayerSpecialAction(playerid, SPECIAL_ACTION_DANCE2);
	    case 3: SetPlayerSpecialAction(playerid, SPECIAL_ACTION_DANCE3);
	    case 4: SetPlayerSpecialAction(playerid, SPECIAL_ACTION_DANCE4);
		case 5: ApplyAnimationEx(playerid, "STRIP", "strip_A", 4.1, 1, 0, 0, 0, 0, 1);
		case 6: ApplyAnimationEx(playerid, "STRIP", "strip_B", 4.1, 1, 0, 0, 0, 0, 1);
		case 7: ApplyAnimationEx(playerid, "STRIP", "strip_C", 4.1, 1, 0, 0, 0, 0, 1);
		case 8: ApplyAnimationEx(playerid, "STRIP", "strip_D", 4.1, 1, 0, 0, 0, 0, 1);
		case 9: ApplyAnimationEx(playerid, "STRIP", "strip_E", 4.1, 1, 0, 0, 0, 0, 1);
		case 10: ApplyAnimationEx(playerid, "STRIP", "strip_F", 4.1, 1, 0, 0, 0, 0, 1);
		case 11: ApplyAnimationEx(playerid, "STRIP", "strip_G", 4.1, 1, 0, 0, 0, 0, 1);
	}
	foreach(new i : Player)
	{
	    if(IsPlayerInRangeOfPlayer(i, playerid, 20.0))
		{
		    GetAnimationName(GetPlayerAnimationIndex(i), animlib, sizeof(animlib), animname, sizeof(animname));

			if((SPECIAL_ACTION_DANCE1 <= GetPlayerSpecialAction(i) <= SPECIAL_ACTION_DANCE4) || !strcmp(animlib, "DANCING", true))
			{
			    count++;
			}
	    }
	}

	if(count >= 5)
	{
	    foreach(new i : Player)
	    {
	        if(IsPlayerInRangeOfPlayer(i, playerid, 20.0))
			{
		    	GetAnimationName(GetPlayerAnimationIndex(i), animlib, sizeof(animlib), animname, sizeof(animname));

				if((SPECIAL_ACTION_DANCE1 <= GetPlayerSpecialAction(i) <= SPECIAL_ACTION_DANCE4) || !strcmp(animlib, "DANCING", true))
				{
				    AwardAchievement(i, "Flash mob");
	            }
	        }
		}
	}


	return 1;
}

cmd:n_handsup(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	SetPlayerSpecialAction(playerid, SPECIAL_ACTION_HANDSUP);
	return 1;
}

cmd:n_piss(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	SetPlayerSpecialAction(playerid, 68);
	return 1;
}

cmd:n_bat(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /bat [1-5]");

	if (type < 1 || type > 5)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "BASEBALL", "Bat_1", 4.1, 0, 1, 1, 0, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "BASEBALL", "Bat_2", 4.1, 0, 1, 1, 0, 0, 1);
	    case 3: ApplyAnimationEx(playerid, "BASEBALL", "Bat_3", 4.1, 0, 1, 1, 0, 0, 1);
	    case 4: ApplyAnimationEx(playerid, "BASEBALL", "Bat_4", 4.1, 0, 0, 0, 0, 0, 1);
	    case 5: ApplyAnimationEx(playerid, "BASEBALL", "Bat_IDLE", 4.1, 1, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_slapface(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "BASEBALL", "Bat_M", 4.1, 0, 0, 0, 0, 0, 1);
	return 1;
}

cmd:n_bar(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /bar [1-8]");

	if (type < 1 || type > 8)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "BAR", "Barserve_bottle", 4.1, 0, 0, 0, 0, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "BAR", "Barserve_give", 4.1, 0, 0, 0, 0, 0, 1);
	    case 3: ApplyAnimationEx(playerid, "BAR", "Barserve_glass", 4.1, 0, 0, 0, 0, 0, 1);
	    case 4: ApplyAnimationEx(playerid, "BAR", "Barserve_in", 4.1, 0, 0, 0, 0, 0, 1);
	    case 5: ApplyAnimationEx(playerid, "BAR", "Barserve_order", 4.1, 0, 0, 0, 0, 0, 1);
	    case 6: ApplyAnimationEx(playerid, "BAR", "BARman_idle", 4.1, 1, 0, 0, 0, 0, 1);
	    case 7: ApplyAnimationEx(playerid, "BAR", "dnk_stndM_loop", 4.1, 0, 0, 0, 0, 0, 1);
	    case 8: ApplyAnimationEx(playerid, "BAR", "dnk_stndF_loop", 4.1, 0, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_wash(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 0, 1);
	return 1;
}

cmd:n_lay(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /lay [1-5]");

	if (type < 1 || type > 5)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "BEACH", "bather", 4.1, 1, 0, 0, 0, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "BEACH", "Lay_Bac_Loop", 4.1, 1, 0, 0, 0, 0, 1);
	    case 3: ApplyAnimationEx(playerid, "BEACH", "ParkSit_M_loop", 4.1, 1, 0, 0, 0, 0, 1);
	    case 4: ApplyAnimationEx(playerid, "BEACH", "ParkSit_W_loop", 4.1, 1, 0, 0, 0, 0, 1);
	    case 5: ApplyAnimationEx(playerid, "BEACH", "SitnWait_loop_W", 4.1, 1, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_workout(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /workout [1-7]");

	if (type < 1 || type > 7)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "benchpress", "gym_bp_celebrate", 4.1, 0, 0, 0, 0, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "benchpress", "gym_bp_down", 4.1, 0, 0, 0, 1, 0, 1);
	    case 3: ApplyAnimationEx(playerid, "benchpress", "gym_bp_getoff", 4.1, 0, 0, 0, 0, 0, 1);
	    case 4: ApplyAnimationEx(playerid, "benchpress", "gym_bp_geton", 4.1, 0, 0, 0, 1, 0, 1);
	    case 5: ApplyAnimationEx(playerid, "benchpress", "gym_bp_up_A", 4.1, 0, 0, 0, 1, 0, 1);
	    case 6: ApplyAnimationEx(playerid, "benchpress", "gym_bp_up_B", 4.1, 0, 0, 0, 1, 0, 1);
	    case 7: ApplyAnimationEx(playerid, "benchpress", "gym_bp_up_smooth", 4.1, 0, 0, 0, 1, 0, 1);
	}
	return 1;
}

cmd:n_blowjob(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /blowjob [1-4]");

	if (type < 1 || type > 4)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "BLOWJOBZ", "BJ_COUCH_LOOP_W", 4.1, 1, 0, 0, 0, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "BLOWJOBZ", "BJ_COUCH_LOOP_P", 4.1, 1, 0, 0, 0, 0, 1);
	    case 3: ApplyAnimationEx(playerid, "BLOWJOBZ", "BJ_STAND_LOOP_W", 4.1, 1, 0, 0, 0, 0, 1);
	    case 4: ApplyAnimationEx(playerid, "BLOWJOBZ", "BJ_STAND_LOOP_P", 4.1, 1, 0, 0, 0, 0, 1);
	}
	AwardAchievement(playerid, "You're a hooker");
	return 1;
}

cmd:n_bombanim(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "BOMBER", "BOM_Plant", 4.1, 0, 0, 0, 0, 0, 1);
	return 1;
}

cmd:n_carry(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /carry [1-6]");

	if (type < 1 || type > 6)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "CARRY", "liftup", 4.1, 0, 0, 0, 0, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "CARRY", "liftup05", 4.1, 0, 0, 0, 0, 0, 1);
	    case 3: ApplyAnimationEx(playerid, "CARRY", "liftup105", 4.1, 0, 0, 0, 0, 0, 1);
	    case 4: ApplyAnimationEx(playerid, "CARRY", "putdwn", 4.1, 0, 0, 0, 0, 0, 1);
	    case 5: ApplyAnimationEx(playerid, "CARRY", "putdwn05", 4.1, 0, 0, 0, 0, 0, 1);
	    case 6: ApplyAnimationEx(playerid, "CARRY", "putdwn105", 4.1, 0, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_crack(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /crack [1-6]");

	if (type < 1 || type > 6)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "CRACK", "crckdeth1", 4.1, 0, 0, 0, 1, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "CRACK", "crckdeth2", 4.1, 1, 0, 0, 0, 0, 1);
	    case 3: ApplyAnimationEx(playerid, "CRACK", "crckdeth3", 4.1, 0, 0, 0, 1, 0, 1);
	    case 4: ApplyAnimationEx(playerid, "CRACK", "crckidle1", 4.1, 0, 0, 0, 1, 0, 1);
	    case 5: ApplyAnimationEx(playerid, "CRACK", "crckidle2", 4.1, 0, 0, 0, 1, 0, 1);
	    case 6: ApplyAnimationEx(playerid, "CRACK", "crckidle3", 4.1, 0, 0, 0, 1, 0, 1);
	}
	return 1;
}

cmd:n_sleep(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /sleep [1-2]");

	if (type < 1 || type > 2)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "CRACK", "crckidle4", 4.1, 0, 0, 0, 1, 0, 1);
	}
	return 1;
}

cmd:n_jump(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "DODGE", "Crush_Jump", 4.1, 0, 1, 1, 0, 0, 1);
	return 1;
}

cmd:n_deal(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /deal [1-6]");

	if (type < 1 || type > 6)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "DEALER", "DEALER_DEAL", 4.1, 0, 0, 0, 0, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "DEALER", "DRUGS_BUY", 4.1, 0, 0, 0, 0, 0, 1);
	    case 3: ApplyAnimationEx(playerid, "DEALER", "shop_pay", 4.1, 0, 0, 0, 0, 0, 1);
	    case 4: ApplyAnimationEx(playerid, "DEALER", "DEALER_IDLE_01", 4.1, 1, 0, 0, 0, 0, 1);
	    case 5: ApplyAnimationEx(playerid, "DEALER", "DEALER_IDLE_02", 4.1, 1, 0, 0, 0, 0, 1);
	    case 6: ApplyAnimationEx(playerid, "DEALER", "DEALER_IDLE_03", 4.1, 1, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_dancing(playerid, params[])
{
    new type;
	new count, animname[32], animlib[32];
	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /dancing [1-11]");

	if (type < 1 || type > 11)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "DANCING", "dance_loop", 4.1, 1, 0, 0, 0, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "DANCING", "DAN_Left_A", 4.1, 1, 0, 0, 0, 0, 1);
	    case 3: ApplyAnimationEx(playerid, "DANCING", "DAN_Right_A", 4.1, 1, 0, 0, 0, 0, 1);
	    case 4: ApplyAnimationEx(playerid, "DANCING", "DAN_Loop_A", 4.1, 1, 0, 0, 0, 0, 1);
	    case 5: ApplyAnimationEx(playerid, "DANCING", "DAN_Up_A", 4.1, 1, 0, 0, 0, 0, 1);
	    case 6: ApplyAnimationEx(playerid, "DANCING", "DAN_Down_A", 4.1, 1, 0, 0, 0, 0, 1);
	    case 7: ApplyAnimationEx(playerid, "DANCING", "dnce_M_a", 4.1, 1, 0, 0, 0, 0, 1);
	    case 8: ApplyAnimationEx(playerid, "DANCING", "dnce_M_e", 4.1, 1, 0, 0, 0, 0, 1);
	    case 9: ApplyAnimationEx(playerid, "DANCING", "dnce_M_b", 4.1, 1, 0, 0, 0, 0, 1);
	    case 10: ApplyAnimationEx(playerid, "DANCING", "dnce_M_c", 4.1, 1, 0, 0, 0, 0, 1);
	    case 11: ApplyAnimationEx(playerid, "DANCING", "dnce_M_d", 4.1, 1, 0, 0, 0, 0, 1);
	}
	foreach(new i : Player)
	{
	    if(IsPlayerInRangeOfPlayer(i, playerid, 20.0))
		{
		    GetAnimationName(GetPlayerAnimationIndex(i), animlib, sizeof(animlib), animname, sizeof(animname));

			if((SPECIAL_ACTION_DANCE1 <= GetPlayerSpecialAction(i) <= SPECIAL_ACTION_DANCE4) || !strcmp(animlib, "DANCING", true))
			{
			    count++;
			}
	    }
	}

	if(count >= 5)
	{
	    foreach(new i : Player)
	    {
	        if(IsPlayerInRangeOfPlayer(i, playerid, 20.0))
			{
		    	GetAnimationName(GetPlayerAnimationIndex(i), animlib, sizeof(animlib), animname, sizeof(animname));

				if((SPECIAL_ACTION_DANCE1 <= GetPlayerSpecialAction(i) <= SPECIAL_ACTION_DANCE4) || !strcmp(animlib, "DANCING", true))
				{
				    AwardAchievement(i, "Flash mob");
	            }
	        }
		}
	}	
	return 1;
}

cmd:n_eating(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /eating [1-3]");

	if (type < 1 || type > 3)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "FOOD", "EAT_Burger", 4.1, 0, 0, 0, 0, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "FOOD", "EAT_Chicken", 4.1, 0, 0, 0, 0, 0, 1);
	    case 3: ApplyAnimationEx(playerid, "FOOD", "EAT_Pizza", 4.1, 0, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_puke(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "FOOD", "EAT_Vomit_P", 4.1, 0, 0, 0, 0, 0, 1);
	return 1;
}

cmd:n_gsign(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /gsign [1-15]");

	if (type < 1 || type > 15)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
		case 1: ApplyAnimationEx(playerid, "GHANDS", "gsign1", 4.1, 0, 0, 0, 0, 0, 1);
		case 2: ApplyAnimationEx(playerid, "GHANDS", "gsign1LH", 4.1, 0, 0, 0, 0, 0, 1);
		case 3: ApplyAnimationEx(playerid, "GHANDS", "gsign2", 4.1, 0, 0, 0, 0, 0, 1);
		case 4: ApplyAnimationEx(playerid, "GHANDS", "gsign2LH", 4.1, 0, 0, 0, 0, 0, 1);
		case 5: ApplyAnimationEx(playerid, "GHANDS", "gsign3", 4.1, 0, 0, 0, 0, 0, 1);
		case 6: ApplyAnimationEx(playerid, "GHANDS", "gsign3LH", 4.1, 0, 0, 0, 0, 0, 1);
		case 7: ApplyAnimationEx(playerid, "GHANDS", "gsign4", 4.1, 0, 0, 0, 0, 0, 1);
		case 8: ApplyAnimationEx(playerid, "GHANDS", "gsign4LH", 4.1, 0, 0, 0, 0, 0, 1);
		case 9: ApplyAnimationEx(playerid, "GHANDS", "gsign5", 4.1, 0, 0, 0, 0, 0, 1);
		case 10: ApplyAnimationEx(playerid, "GHANDS", "gsign5", 4.1, 0, 0, 0, 0, 0, 1);
		case 11: ApplyAnimationEx(playerid, "GHANDS", "gsign5LH", 4.1, 0, 0, 0, 0, 0, 1);
		case 12: ApplyAnimationEx(playerid, "GANGS", "Invite_No", 4.1, 0, 0, 0, 0, 0, 1);
		case 13: ApplyAnimationEx(playerid, "GANGS", "Invite_Yes", 4.1, 0, 0, 0, 0, 0, 1);
		case 14: ApplyAnimationEx(playerid, "GANGS", "prtial_gngtlkD", 4.1, 0, 0, 0, 0, 0, 1);
		case 15: ApplyAnimationEx(playerid, "GANGS", "smkcig_prtl", 4.1, 0, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_chat(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /chat [1-6]");

	if (type < 1 || type > 6)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
		case 1: ApplyAnimationEx(playerid, "GANGS", "prtial_gngtlkA", 4.1, 0, 0, 0, 0, 0, 1);
		case 2: ApplyAnimationEx(playerid, "GANGS", "prtial_gngtlkB", 4.1, 0, 0, 0, 0, 0, 1);
		case 3: ApplyAnimationEx(playerid, "GANGS", "prtial_gngtlkE", 4.1, 0, 0, 0, 0, 0, 1);
		case 4: ApplyAnimationEx(playerid, "GANGS", "prtial_gngtlkF", 4.1, 0, 0, 0, 0, 0, 1);
		case 5: ApplyAnimationEx(playerid, "GANGS", "prtial_gngtlkG", 4.1, 0, 0, 0, 0, 0, 1);
		case 6: ApplyAnimationEx(playerid, "GANGS", "prtial_gngtlkH", 4.1, 0, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_goggles(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "goggles", "goggles_put_on", 4.1, 0, 0, 0, 0, 0, 1);
	return 1;
}

cmd:n_spray(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

 	ApplyAnimationEx(playerid, "GRAFFITI", "spraycan_fire", 4.1, 1, 0, 0, 0, 0, 1);
	return 1;
}

cmd:n_throw(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "GRENADE", "WEAPON_throw", 4.1, 0, 0, 0, 0, 0, 1);
	return 1;
}

cmd:n_swipe(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "HEIST9", "Use_SwipeCard", 4.1, 0, 0, 0, 0, 0, 1);
	return 1;
}

cmd:n_office(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /office [1-6]");

	if (type < 1 || type > 6)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
		case 1: ApplyAnimationEx(playerid, "INT_OFFICE", "OFF_Sit_Bored_Loop", 4.1, 1, 0, 0, 0, 0, 1);
		case 2: ApplyAnimationEx(playerid, "INT_OFFICE", "OFF_Sit_Crash", 4.1, 1, 0, 0, 0, 0, 1);
		case 3: ApplyAnimationEx(playerid, "INT_OFFICE", "OFF_Sit_Drink", 4.1, 1, 0, 0, 0, 0, 1);
		case 4: ApplyAnimationEx(playerid, "INT_OFFICE", "OFF_Sit_Read", 4.1, 1, 0, 0, 0, 0, 1);
		case 5: ApplyAnimationEx(playerid, "INT_OFFICE", "OFF_Sit_Type_Loop", 4.1, 1, 0, 0, 0, 0, 1);
		case 6: ApplyAnimationEx(playerid, "INT_OFFICE", "OFF_Sit_Watch", 4.1, 1, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_kiss(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /kiss [1-6]");

	if (type < 1 || type > 6)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
		case 1: ApplyAnimationEx(playerid, "KISSING", "Grlfrd_Kiss_01", 4.1, 0, 0, 0, 0, 0, 1);
		case 2: ApplyAnimationEx(playerid, "KISSING", "Grlfrd_Kiss_02", 4.1, 0, 0, 0, 0, 0, 1);
		case 3: ApplyAnimationEx(playerid, "KISSING", "Grlfrd_Kiss_03", 4.1, 0, 0, 0, 0, 0, 1);
		case 4: ApplyAnimationEx(playerid, "KISSING", "Playa_Kiss_01", 4.1, 0, 0, 0, 0, 0, 1);
		case 5: ApplyAnimationEx(playerid, "KISSING", "Playa_Kiss_02", 4.1, 0, 0, 0, 0, 0, 1);
		case 6: ApplyAnimationEx(playerid, "KISSING", "Playa_Kiss_03", 4.1, 0, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_knife(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /knife [1-8]");

	if (type < 1 || type > 8)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
		case 1: ApplyAnimationEx(playerid, "KNIFE", "knife_1", 4.1, 0, 1, 1, 0, 0, 1);
		case 2: ApplyAnimationEx(playerid, "KNIFE", "knife_2", 4.1, 0, 1, 1, 0, 0, 1);
		case 3: ApplyAnimationEx(playerid, "KNIFE", "knife_3", 4.1, 0, 1, 1, 0, 0, 1);
		case 4: ApplyAnimationEx(playerid, "KNIFE", "knife_4", 4.1, 0, 1, 1, 0, 0, 1);
		case 5: ApplyAnimationEx(playerid, "KNIFE", "WEAPON_knifeidle", 4.1, 1, 0, 0, 0, 0, 1);
		case 6: ApplyAnimationEx(playerid, "KNIFE", "KILL_Knife_Player", 4.1, 0, 0, 0, 0, 0, 1);
		case 7: ApplyAnimationEx(playerid, "KNIFE", "KILL_Knife_Ped_Damage", 4.1, 0, 0, 0, 0, 0, 1);
		case 8: ApplyAnimationEx(playerid, "KNIFE", "KILL_Knife_Ped_Die", 4.1, 0, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_cpr(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "MEDIC", "CPR", 4.1, 0, 0, 0, 0, 0, 1);
	return 1;
}

cmd:n_dj(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /dj [1-4]");

	if (type < 1 || type > 4)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
    	case 1: ApplyAnimationEx(playerid, "SCRATCHING", "scdldlp", 4.1, 1, 0, 0, 0, 0, 1);
		case 2: ApplyAnimationEx(playerid, "SCRATCHING", "scdlulp", 4.1, 1, 0, 0, 0, 0, 1);
		case 3: ApplyAnimationEx(playerid, "SCRATCHING", "scdrdlp", 4.1, 1, 0, 0, 0, 0, 1);
		case 4: ApplyAnimationEx(playerid, "SCRATCHING", "scdrulp", 4.1, 1, 0, 0, 0, 0, 1);
	}
	return 1;
}
cmd:n_robman(playerid, params[]) return callcmd::n_point(playerid, params);
cmd:n_point(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /point [1-4]");

	if (type < 1 || type > 4)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "PED", "ARRESTgun", 4.1, 0, 0, 0, 1, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "SHOP", "ROB_Loop_Threat", 4.1, 1, 0, 0, 0, 0, 1);
    	case 3: ApplyAnimationEx(playerid, "ON_LOOKERS", "point_loop", 4.1, 1, 0, 0, 0, 0, 1);
		case 4: ApplyAnimationEx(playerid, "ON_LOOKERS", "Pointup_loop", 4.1, 1, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_cheer(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /cheer [1-8]");

	if (type < 1 || type > 8)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
		case 1: ApplyAnimationEx(playerid, "ON_LOOKERS", "shout_01", 4.1, 0, 0, 0, 0, 0, 1);
		case 2: ApplyAnimationEx(playerid, "ON_LOOKERS", "shout_02", 4.1, 0, 0, 0, 0, 0, 1);
		case 3: ApplyAnimationEx(playerid, "ON_LOOKERS", "shout_in", 4.1, 0, 0, 0, 0, 0, 1);
		case 4: ApplyAnimationEx(playerid, "RIOT", "RIOT_ANGRY_B", 4.1, 1, 0, 0, 0, 0, 1);
		case 5: ApplyAnimationEx(playerid, "RIOT", "RIOT_CHANT", 4.1, 0, 0, 0, 0, 0, 1);
		case 6: ApplyAnimationEx(playerid, "RIOT", "RIOT_shout", 4.1, 0, 0, 0, 0, 0, 1);
		case 7: ApplyAnimationEx(playerid, "STRIP", "PUN_HOLLER", 4.1, 0, 0, 0, 0, 0, 1);
		case 8: ApplyAnimationEx(playerid, "OTB", "wtchrace_win", 4.1, 0, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_wave(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /wave [1-3]");

	if (type < 1 || type > 3)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "PED", "endchat_03", 4.1, 0, 0, 0, 0, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "KISSING", "gfwave2", 4.1, 0, 0, 0, 0, 0, 1);
	    case 3: ApplyAnimationEx(playerid, "ON_LOOKERS", "wave_loop", 4.1, 1, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_smoke(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /smoke [1-3]");

	if (type < 1 || type > 3)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "SMOKING", "M_smk_drag", 4.1, 0, 0, 0, 0, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "SMOKING", "M_smklean_loop", 4.1, 1, 0, 0, 0, 0, 1);
	    case 3: ApplyAnimationEx(playerid, "SMOKING", "M_smkstnd_loop", 4.1, 0, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_reload(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /reload [1-4]");

	if (type < 1 || type > 4)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
		case 1: ApplyAnimationEx(playerid, "BUDDY", "buddy_reload", 4.1, 0, 0, 0, 0, 0, 1);
		case 2: ApplyAnimationEx(playerid, "UZI", "UZI_reload", 4.1, 0, 0, 0, 0, 0, 1);
		case 3: ApplyAnimationEx(playerid, "COLT45", "colt45_reload", 4.1, 0, 0, 0, 0, 0, 1);
		case 4: ApplyAnimationEx(playerid, "RIFLE", "rifle_load", 4.1, 0, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_taichi(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "PARK", "Tai_Chi_Loop", 4.1, 1, 0, 0, 0, 0, 1);
	return 1;
}

cmd:n_wank(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /wank [1-3]");

	if (type < 1 || type > 3)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
		case 1: ApplyAnimationEx(playerid, "PAULNMAC", "wank_loop", 4.1, 1, 0, 0, 0, 0, 1);
		case 2: ApplyAnimationEx(playerid, "PAULNMAC", "wank_in", 4.1, 0, 0, 0, 0, 0, 1);
		case 3: ApplyAnimationEx(playerid, "PAULNMAC", "wank_out", 4.1, 0, 0, 0, 0, 0, 1);
	}
    AwardAchievement(playerid, "A Dirty Mind");
	return 1;
}

cmd:n_cower(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "PED", "cower", 4.1, 0, 0, 0, 1, 0, 1);
	return 1;
}



cmd:n_drunk(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "PED", "WALK_drunk", 4.1, 1, 1, 1, 1, 1, 1);
	return 1;
}

cmd:n_cry(playerid, params[])
{
    if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	ApplyAnimationEx(playerid, "GRAVEYARD", "mrnF_loop", 4.1, 1, 0, 0, 0, 0, 1);
    return 1;
}

cmd:n_tired(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /tired [1-2]");

	if (type < 1 || type > 2)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "PED", "IDLE_tired", 4.1, 1, 0, 0, 0, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "FAT", "IDLE_tired", 4.1, 1, 0, 0, 0, 0, 1);
	}
	return 1;
}

cmd:n_sit(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /sit [1-6]");

	if (type < 1 || type > 6)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
		case 1: ApplyAnimationEx(playerid, "CRIB", "PED_Console_Loop", 4.1, 1, 0, 0, 0, 0);
		case 2: ApplyAnimationEx(playerid, "INT_HOUSE", "LOU_In", 4.1, 0, 0, 0, 1, 0);
		case 3: ApplyAnimationEx(playerid, "MISC", "SEAT_LR", 4.1, 1, 0, 0, 0, 0);
		case 4: ApplyAnimationEx(playerid, "MISC", "Seat_talk_01", 4.1, 1, 0, 0, 0, 0);
		case 5: ApplyAnimationEx(playerid, "MISC", "Seat_talk_02", 4.1, 1, 0, 0, 0, 0);
		case 6: ApplyAnimationEx(playerid, "ped", "SEAT_down", 4.1, 0, 0, 0, 1, 0);
	}
	return 1;
}

cmd:n_crossarms(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /crossarms [1-5]");

	if (type < 1 || type > 5)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "COP_AMBIENT", "Coplook_loop", 4.1, 0, 1, 1, 1, 0, 1);
	    case 2: ApplyAnimationEx(playerid, "GRAVEYARD", "prst_loopa", 4.1, 1, 0, 0, 0, 0, 1);
	    case 3: ApplyAnimationEx(playerid, "GRAVEYARD", "mrnM_loop", 4.1, 1, 0, 0, 0, 0, 1);
	    case 4: ApplyAnimationEx(playerid, "DEALER", "DEALER_IDLE", 4.1, 0, 1, 1, 1, 0, 1);
		case 5: ApplyAnimationEx(playerid, "DEALER", "DEALER_IDLE_01", 4.1, 0, 1, 1, 1, 1, 1);
	}
	return 1;
}

cmd:n_fuckyou(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /fuckyou [1-2]");

	if (type < 1 || type > 2)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type)
	{
	    case 1: ApplyAnimationEx(playerid,"PED","fucku",4.1, 0, 1, 1, 1, 1, 1);
        case 2: ApplyAnimationEx(playerid,"RIOT","RIOT_FUKU",4.1, 0, 1, 1, 1, 1, 1);
	}
	return 1;
}

cmd:n_walk(playerid, params[])
{
    new type;

	if (!PlayerUseAnims(playerid))
	    return SendClientMessageEx(playerid, COLOR_GREY, "You can't perform animations at the moment.");

	if (sscanf(params, "d", type))
	    return SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /walk [1-16]");

	if (type < 1 || type > 17)
	    return SendClientMessageEx(playerid, COLOR_GREY, "Invalid type specified.");

	switch (type) {
	    case 1: ApplyAnimationEx(playerid, "FAT", "FatWalk", 4.1, 1, 1, 1, 1, 1, 1);
	    case 2: ApplyAnimationEx(playerid, "MUSCULAR", "MuscleWalk", 4.1, 1, 1, 1, 1, 1, 1);
	    case 3: ApplyAnimationEx(playerid, "PED", "WALK_armed", 4.1, 1, 1, 1, 1, 1, 1);
	    case 4: ApplyAnimationEx(playerid, "PED", "WALK_civi", 4.1, 1, 1, 1, 1, 1, 1);
	    case 5: ApplyAnimationEx(playerid, "PED", "WALK_fat", 4.1, 1, 1, 1, 1, 1, 1);
	    case 6: ApplyAnimationEx(playerid, "PED", "WALK_fatold", 4.1, 1, 1, 1, 1, 1, 1);
	    case 7: ApplyAnimationEx(playerid, "PED", "WALK_gang1", 4.1, 1, 1, 1, 1, 1, 1);
	    case 8: ApplyAnimationEx(playerid, "PED", "WALK_gang2", 4.1, 1, 1, 1, 1, 1, 1);
	    case 9: ApplyAnimationEx(playerid, "PED", "WALK_player", 4.1, 1, 1, 1, 1, 1, 1);
	    case 10: ApplyAnimationEx(playerid, "PED", "WALK_old", 4.1, 1, 1, 1, 1, 1, 1);
	    case 11: ApplyAnimationEx(playerid, "PED", "WALK_wuzi", 4.1, 1, 1, 1, 1, 1, 1);
	    case 12: ApplyAnimationEx(playerid, "PED", "WOMAN_walkbusy", 4.1, 1, 1, 1, 1, 1, 1);
	    case 13: ApplyAnimationEx(playerid, "PED", "WOMAN_walkfatold", 4.1, 1, 1, 1, 1, 1, 1);
	    case 14: ApplyAnimationEx(playerid, "PED", "WOMAN_walknorm", 4.1, 1, 1, 1, 1, 1, 1);
	    case 15: ApplyAnimationEx(playerid, "PED", "WOMAN_walksexy", 4.1, 1, 1, 1, 1, 1, 1);
	    case 16: ApplyAnimationEx(playerid, "PED", "WOMAN_walkshop", 4.1, 1, 1, 1, 1, 1, 1);
	}
	return 1;
}
cmd:n_camera(playerid, params[])
{
    if(!PlayerUseAnims(playerid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You're currently unable to use animations at this moment.");
	}

	switch(strval(params))
	{

	    case 1: ApplyAnimationEx(playerid, "CAMERA", "camcrch_comeon", 4.1, 1, 0, 0, 0, 0);
        case 2: ApplyAnimationEx(playerid, "CAMERA", "camcrch_idleloop", 4.1, 1, 0, 0, 0, 0);
	    case 3: ApplyAnimationEx(playerid, "CAMERA", "camcrch_stay", 4.1, 0, 0, 0, 1, 0);
	    case 4: ApplyAnimationEx(playerid, "CAMERA", "camcrch_to_camstnd", 4.1, 1, 0, 0, 0, 0);
	    case 5: ApplyAnimationEx(playerid, "CAMERA", "camstnd_comeon", 4.1, 0, 0, 0, 1, 0);
     	case 6: ApplyAnimationEx(playerid, "CAMERA", "camstnd_idleloop", 4.1, 1, 0, 0, 0, 0);
       	case 7: ApplyAnimationEx(playerid, "CAMERA", "camstnd_lkabt", 4.1, 1, 0, 0, 0, 0);
       	case 8: ApplyAnimationEx(playerid, "CAMERA", "camstnd_to_camcrch", 4.1, 1, 0, 0, 0, 0);
       	case 9: ApplyAnimationEx(playerid, "CAMERA", "piccrch_in", 4.1, 1, 0, 0, 0, 0);
       	case 10: ApplyAnimationEx(playerid, "CAMERA", "piccrch_out", 4.1, 0, 0, 0, 1, 0);
       	case 11: ApplyAnimationEx(playerid, "CAMERA", "piccrch_take", 4.1, 1, 0, 0, 0, 0);
       	case 12: ApplyAnimationEx(playerid, "CAMERA", "picstnd_in", 4.1, 1, 0, 0, 0, 0);
       	case 13: ApplyAnimationEx(playerid, "CAMERA", "picstnd_out", 4.1, 1, 0, 0, 0, 0);
       	case 14: ApplyAnimationEx(playerid, "CAMERA", "picstnd_take", 4.1, 0, 0, 0, 1, 0);
	    default: SendClientMessage(playerid, COLOR_SYNTAX, "{FF6347}Usage:{ffffff} {ffffff}/camera [1-14]");
	}

	return 1;
}


cmd:n_fuckme(playerid, params[])
{
    if(!PlayerUseAnims(playerid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You're currently unable to use animations at this moment.");
	}

	switch(strval(params))
	{
	    case 1: ApplyAnimationEx(playerid, "SNM", "SPANKING_IDLEW", 4.1, 0, 1, 1, 1, 0);
		case 2: ApplyAnimationEx(playerid, "SNM", "SPANKING_IDLEP", 4.1, 0, 1, 1, 1, 0);
		case 3: ApplyAnimationEx(playerid, "SNM", "SPANKINGW", 4.1, 0, 1, 1, 1, 0);
		case 4: ApplyAnimationEx(playerid, "SNM", "SPANKINGP", 4.1, 0, 1, 1, 1, 0);
		case 5: ApplyAnimationEx(playerid, "SNM", "SPANKEDW", 4.1, 0, 1, 1, 1, 0);
		case 6: ApplyAnimationEx(playerid, "SNM", "SPANKEDP", 4.1, 0, 1, 1, 1, 0);
		case 7: ApplyAnimationEx(playerid, "SNM", "SPANKING_ENDW", 4.1, 0, 1, 1, 1, 0);
		case 8: ApplyAnimationEx(playerid, "SNM", "SPANKING_ENDP", 4.1, 0, 1, 1, 1, 0);
        default: SendClientMessage(playerid, COLOR_SYNTAX, "{FF6347}Usage:{ffffff} /fuckme [1-8]");
	}

	return 1;
}

cmd:n_stopani(playerid, params[])
{
	return callcmd::n_stopanim(playerid, params);
}

cmd:n_stopanim(playerid, params[])
{
    if(!PlayerUseAnims(playerid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You're currently unable to use this command at this moment.");
	}

    PlayerInfo[playerid][pLoopAnim] = 0;

   	ClearAnimations(playerid, 1);
	TextDrawHideForPlayer(playerid, AnimationTD);

	ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
    SendClientMessage(playerid, COLOR_GREY, "Animations cleared.");
    return 1;
}
