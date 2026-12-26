#include <YSI_Coding\Y_hooks>

new Float:DrugActorPos[][4] =
{
	{2113.1016, -1631.0396, 13.4906, 6.1924},
	{2261.8689, -1700.6449, 13.7115, 9.1361},
	{2351.2808, -648.8329, 128.0547, 181.2285}
};

new Float:DrugDeliverPos[][4] =
{
	{274.7676,14.6115,2.4262,187.9036},
	{1312.0917,170.3833,20.4609,162.5581},
	{874.0180,-16.0063,63.1953,155.9094},
	{2161.3308,-102.7795,2.7500,219.0963}
};
new DrugActor;


CMD:drugdealer(playerid, params[])
{
	new Float:x, Float:y, Float:z;
	GetActorPos(DrugActor, x, y, z);
	if(IsPlayerInRangeOfPoint(playerid, 2.0, x, y, z))
	{
		Dialog_Show(playerid, Drug_Actor, DIALOG_STYLE_LIST, "Drug Options", "Purchase Drugs\nSell Drugs\nDeliver Drugs\nPickup Drugs", "Select", "Cancel");
	}
	else
	{
		SendClientMessage(playerid, COLOR_GREY, "You're not close enough to any drug dealers.");
	}
	return 1;
}


CMD:loadpack(playerid, params[])
{
	if(PlayerInfo[playerid][pSmuggleDrugs] == 0)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You don't have any drug pack to load.");
	}
	new vehicleid = GetNearbyVehicle(playerid);
	if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You must be on foot to use this command.");
	}
	if(vehicleid == INVALID_VEHICLE_ID)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not in range of any vehicle.");
	}
	if(!VehicleHasDoors(vehicleid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "This vehicle has no boot.");
	}
	if(!GetVehicleParams(vehicleid, VEHICLE_BOOT))
	{
		return SendClientMessage(playerid, COLOR_GREY, "The vehicle trunk is not open");
	}
    new Float:x, Float:y, Float:z;
    GetActorPos(DrugActor, x, y, z);

	switch(PlayerInfo[playerid][pSmuggleDrugs])
	{
	    case 1:
	    {
 			SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
			RemovePlayerAttachedObject(playerid, 9);
		    PlayerInfo[playerid][pSmuggleTime] = gettime();
		    PlayerInfo[playerid][pCP] = CHECKPOINT_DRUGLAB;
	        SetTimerEx("DrugDeliveryDetect", 8000, 0, "i", playerid);
		    SetPlayerCheckpoint(playerid, x, y, z, 2.0);

		    SendClientMessage(playerid, COLOR_GREEN, "Item loaded, deliver it to your marker!");
	    }
	    case 2:
	    {
			SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
			RemovePlayerAttachedObject(playerid, 9);
		    PlayerInfo[playerid][pSmuggleTime] = gettime();
		    PlayerInfo[playerid][pCP] = CHECKPOINT_DRUGLAB;
	        SetTimerEx("DrugDeliveryDetect", 8000, 0, "i", playerid);
		    SetPlayerCheckpoint(playerid, x, y, z, 2.0);
	    }
	    case 3:
	    {
			SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
			RemovePlayerAttachedObject(playerid, 9);
		    PlayerInfo[playerid][pSmuggleTime] = gettime();
		    PlayerInfo[playerid][pCP] = CHECKPOINT_DRUGLAB;
	        SetTimerEx("DrugDeliveryDetect", 8000, 0, "i", playerid);
		    SetPlayerCheckpoint(playerid, x, y, z, 2.0);
	    }
	    case 4:
	    {
			SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
			RemovePlayerAttachedObject(playerid, 9);
		    PlayerInfo[playerid][pSmuggleTime] = gettime();
		    PlayerInfo[playerid][pCP] = CHECKPOINT_DRUGLAB;
	        SetTimerEx("DrugDeliveryDetect", 8000, 0, "i", playerid);
		    SetPlayerCheckpoint(playerid, x, y, z, 2.0);
	    }
	}
	return 1;
}

LoadDrugActor()
{
    new
		rand = random(sizeof(DrugActorPos)),
		Float:x,
		Float:y,
		Float:z;

	DrugActor = CreateActor(29, 0.0, 0.0, 3.0, 0.0);
    SetActorPos(DrugActor, DrugActorPos[rand][0], DrugActorPos[rand][1],DrugActorPos[rand][2]);
    SetActorFacingAngle(DrugActor, DrugActorPos[rand][3]);
    //Get Actor Pos to avoid wrong random spawn
    GetActorPos(DrugActor, x, y, z);
	CreateDynamic3DTextLabel("Lance_Ryder_Wilson (2)", COLOR_WHITE, x, y, z+1.2, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, -1, -1, -1, 10.0);

}


Dialog:Drug_Actor(playerid, response, listitem, inputtext[])
{
	if(response)
	{
	    switch(listitem)
	    {
			case 0: Dialog_Show(playerid, DrugActor_BuyDrug, DIALOG_STYLE_LIST, "Purchase Drugs", "Purchase Seeds\nPurchase Cocaine\nPurchase Ephedrine\nPurchase Ecstasy", "Purchase", "Close");
			case 1: Dialog_Show(playerid, DrugActor_SellDrug, DIALOG_STYLE_LIST, "Sell Drugs", "Sell Weed\nSell Cocaine\nSell Ephedrine\nSell Ecstasy", "Sell", "Close");
			case 2: Dialog_Show(playerid, DrugActor_Deliver, DIALOG_STYLE_LIST, "Deliver Drugs", "Deliver Seeds\nDeliver Cocaine\nDeliver Ephedrine\nDeliver Ecstasy", "Deliver", "Close");
			case 3: Dialog_Show(playerid, DrugActor_Pickup, DIALOG_STYLE_LIST, "Pickup Drugs", "Pickup Seeds\nPickup Cocaine\nPickup Ephedrine\nPickup Ecstasy", "Pickup", "Close");

	    }
	}
	return 1;
}
Dialog:DrugActor_Deliver(playerid, response, listitem, inputtext[])
{
    new rand = random(sizeof(DrugDeliverPos));
	if(response)
	{
	    switch(listitem)
	    {
	        //seeds
	        case 0:
	        {
			    if(gSeedsStock + 10 > 1000)
			    {
			        return SendClientMessage(playerid, COLOR_WHITE, "Lance Ryder Wilson says: I'm full of seeds already, I'll probably be in need of this delivery later.");
			    }
			    PlayerInfo[playerid][pSmuggleDrugs] = 1;
			    SendClientMessageEx(playerid, COLOR_WHITE, "Lance Ryder Wilson says: Alright fella' let's see what you're able to do.");
			    SendClientMessageEx(playerid, COLOR_WHITE, "Lance Ryder Wilson says: I've sent you the location in your GPS, head over there to get the package to deliver.");
				SetPlayerCheckpoint(playerid, DrugDeliverPos[rand][0], DrugDeliverPos[rand][1], DrugDeliverPos[rand][2], 2.0);
				PlayerInfo[playerid][pCP] = CHECKPOINT_DRUGDELIVER;
	        }
	        //cocaine
	        case 1:
	        {
			    if(gCocaineStock + 10 > 1000)
			    {
			        return SendClientMessage(playerid, COLOR_WHITE, "Lance Ryder Wilson says: I'm full of cocaine already, I'll probably be in need of this delivery later.");
			    }
			    PlayerInfo[playerid][pSmuggleDrugs] = 2;
			    SendClientMessageEx(playerid, COLOR_WHITE, "Lance Ryder Wilson says: Alright fella' let's see what you're able to do.");
			    SendClientMessageEx(playerid, COLOR_WHITE, "Lance Ryder Wilson says: I've sent you the location in your GPS, head over there to get the package to deliver.");
				SetPlayerCheckpoint(playerid, DrugDeliverPos[rand][0], DrugDeliverPos[rand][1], DrugDeliverPos[rand][2], 2.0);
				PlayerInfo[playerid][pCP] = CHECKPOINT_DRUGDELIVER;
	        }
	        //ephedrine
	        case 2:
	        {
			    if(gEphedrineStock + 10 > 1000)
			    {
			        return SendClientMessage(playerid, COLOR_WHITE, "Lance Ryder Wilson says: I'm full of ephedrine already, I'll probably be in need of this delivery later.");
			    }
			    PlayerInfo[playerid][pSmuggleDrugs] = 3;
			    SendClientMessageEx(playerid, COLOR_WHITE, "Lance Ryder Wilson says: Alright fella' let's see what you're able to do.");
			    SendClientMessageEx(playerid, COLOR_WHITE, "Lance Ryder Wilson says: I've sent you the location in your GPS, head over there to get the package to deliver.");
				SetPlayerCheckpoint(playerid, DrugDeliverPos[rand][0], DrugDeliverPos[rand][1], DrugDeliverPos[rand][2], 2.0);
				PlayerInfo[playerid][pCP] = CHECKPOINT_DRUGDELIVER;
	        }
	        //ecstasy
	        case 3:
	        {
			    if(gEphedrineStock + 10 > 1000)
			    {
			        return SendClientMessage(playerid, COLOR_WHITE, "Lance Ryder Wilson says: I'm full of ecstasy already, I'll probably be in need of this delivery later.");
			    }
			    PlayerInfo[playerid][pSmuggleDrugs] = 4;
			    SendClientMessageEx(playerid, COLOR_WHITE, "Lance Ryder Wilson says: Alright fella' let's see what you're able to do.");
			    SendClientMessageEx(playerid, COLOR_WHITE, "Lance Ryder Wilson says: I've sent you the location in your GPS, head over there to get the package to deliver.");
				SetPlayerCheckpoint(playerid, DrugDeliverPos[rand][0], DrugDeliverPos[rand][1], DrugDeliverPos[rand][2], 2.0);
				PlayerInfo[playerid][pCP] = CHECKPOINT_DRUGDELIVER;
	        }
	    }
	}
	return 1;
}

Dialog:DrugActor_SellWeed(playerid, response, listitem, inputtext[])
{
	if(response)
	{
	    new amount, cost;
	    if(sscanf(inputtext, "i", amount))
	    {
			return 1;
	    }
		if(amount < 1 || amount > 50)
		{
		    return SendClientMessage(playerid, COLOR_WHITE, "Lance Ryder Wilson says:  Hey dog' I ain't accepting less than 1g or more than 50g at same time, chill down.");
		}
		if(amount > PlayerInfo[playerid][pWeed])
		{
			return SendClientMessage(playerid, COLOR_GREY, "You don't have enough weed on you right now to do that.");
		}
		if(gSeedsStock == 200 || gSeedsStock >= amount)
		{
		    return SendClientMessage(playerid, COLOR_GREY, "Lance Ryder Wilson says:  Hey fella' I'm not accepting any more drug dealing, I've got tons to sell.");
		}
		cost = amount * 115;
		gSeedsStock += amount;
		PlayerInfo[playerid][pWeed] -= amount;
		GivePlayerCash(playerid, cost);
		AddPointMoney(POINT_DRUGDEN, cost);
		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `users` SET weed = %i WHERE uid = %i", PlayerInfo[playerid][pWeed], PlayerInfo[playerid][pID]);
		mysql_tquery(connectionID, queryBuffer);
		SendClientMessageEx(playerid, COLOR_AQUA, "You have sold %i gram of weed for {00AA00}$%i{33CCFF}.", amount, cost);
		SendClientMessage(playerid, COLOR_GREY, "Lance Ryder Wilson says:  Alright fella' here's your part, I've got some more job for you if you'd like to, check out this menu.");
		SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "* Lance Ryder Wilson takes out a paper as he hands it to %s", GetPlayerRPName(playerid, 1));
		Dialog_Show(playerid, Dialog_DrugActorJobList, DIALOG_STYLE_LIST, "Drug Dealing List", "Drug Deliver\nDrug Pickup", "Select", "Close");
		SendClientMessage(playerid, COLOR_GREY, "Lance Ryder Wilson says:  Here's the list, you can chose what if you'd like to work for me, either just hand me the paper back.");

	}
	return 1;
}
Dialog:DrugActor_SellCoke(playerid, response, listitem, inputtext[])
{
	if(response)
	{
	    new amount, cost;
	    if(sscanf(inputtext, "i", amount))
	    {
			return 1;
	    }
		if(amount < 1 || amount > 50)
		{
		    return SendClientMessage(playerid, COLOR_WHITE, "Lance Ryder Wilson says:  Hey dog' I ain't accepting less than 1g or more than 50g at same time, chill down.");
		}
		if(amount > PlayerInfo[playerid][pCocaine])
		{
			return SendClientMessage(playerid, COLOR_GREY, "You don't have enough cocaine on you right now to do that.");
		}
		if(gCocaineStock == 200 || gCocaineStock >= amount)
		{
		    return SendClientMessage(playerid, COLOR_GREY, "Lance Ryder Wilson says:  Hey fella' I'm not accepting any more drug dealing, I've got tons to sell.");
		}
		cost = amount * 115;
		gCocaineStock += amount;
		PlayerInfo[playerid][pCocaine] -= amount;
		GivePlayerCash(playerid, cost);
		AddPointMoney(POINT_DRUGDEN, cost);
		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `users` SET cocaine = %i WHERE uid = %i", PlayerInfo[playerid][pCocaine], PlayerInfo[playerid][pID]);
		mysql_tquery(connectionID, queryBuffer);
		SendClientMessageEx(playerid, COLOR_AQUA, "You have sold %i gram of cocaine for {00AA00}$%i{33CCFF}.", amount, cost);
		SendClientMessage(playerid, COLOR_GREY, "Lance Ryder Wilson says:  Alright fella' here's your part, I've got some more job for you if you'd like to, check out this menu.");
		SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "* Lance Ryder Wilson takes out a paper as he hands it to %s", GetPlayerRPName(playerid, 1));
		Dialog_Show(playerid, Dialog_DrugActorJobList, DIALOG_STYLE_LIST, "Drug Dealing List", "Drug Deliver\nDrug Pickup", "Select", "Close");
		SendClientMessage(playerid, COLOR_GREY, "Lance Ryder Wilson says:  Here's the list, you can chose what if you'd like to work for me, either just hand me the paper back.");

	}
	return 1;
}
Dialog:DrugActor_SellEphedrine(playerid, response, listitem, inputtext[])
{
	if(response)
	{
	    new amount, cost;
	    if(sscanf(inputtext, "i", amount))
	    {
			return 1;
	    }
		if(amount < 1 || amount > 50)
		{
		    return SendClientMessage(playerid, COLOR_WHITE, "Lance Ryder Wilson says:  Hey dog' I ain't accepting less than 1g or more than 50g at same time, chill down.");
		}
		if(amount > PlayerInfo[playerid][pEphedrine])
		{
			return SendClientMessage(playerid, COLOR_GREY, "You don't have enough Ephedrine on you right now to do that.");
		}
		if(gEphedrineStock == 1000 || gEphedrineStock >= amount)
		{
		    return SendClientMessage(playerid, COLOR_GREY, "Lance Ryder Wilson says:  Hey fella' I'm not accepting any more drug dealing, I've got tons to sell.");
		}
		cost = amount * 115;
		gEphedrineStock += amount;
		PlayerInfo[playerid][pEphedrine] -= amount;
		GivePlayerCash(playerid, cost);
		AddPointMoney(POINT_DRUGDEN, cost);
		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `users` SET ephedrine = %i WHERE uid = %i", PlayerInfo[playerid][pEphedrine], PlayerInfo[playerid][pID]);
		mysql_tquery(connectionID, queryBuffer);
		SendClientMessageEx(playerid, COLOR_AQUA, "You have sold %i gram of ephedrine for {00AA00}$%i{33CCFF}.", amount, cost);
		SendClientMessage(playerid, COLOR_GREY, "Lance Ryder Wilson says:  Alright fella' here's your part, I've got some more job for you if you'd like to, check out this menu.");
		SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "* Lance Ryder Wilson takes out a paper as he hands it to %s", GetPlayerRPName(playerid, 1));
		Dialog_Show(playerid, Dialog_DrugActorJobList, DIALOG_STYLE_LIST, "Drug Dealing List", "Drug Deliver\nDrug Pickup", "Select", "Close");
		SendClientMessage(playerid, COLOR_GREY, "Lance Ryder Wilson says:  Here's the list, you can chose what if you'd like to work for me, either just hand me the paper back.");

	}
	return 1;
}
Dialog:DrugActor_SellEcstasy(playerid, response, listitem, inputtext[])
{
	if(response)
	{
	    new amount, cost;
	    if(sscanf(inputtext, "i", amount))
	    {
			return 1;
	    }
		if(amount < 1 || amount > 50)
		{
		    return SendClientMessage(playerid, COLOR_WHITE, "Lance Ryder Wilson says:  Hey dog' I ain't accepting less than 1g or more than 50g at same time, chill down.");
		}
		if(amount > PlayerInfo[playerid][pEcstasy])
		{
			return SendClientMessage(playerid, COLOR_GREY, "You don't have enough Ecstasy on you right now to do that.");
		}
		if(gEphedrineStock == 1000 || gEphedrineStock >= amount)
		{
		    return SendClientMessage(playerid, COLOR_GREY, "Lance Ryder Wilson says:  Hey fella' I'm not accepting any more drug dealing, I've got tons to sell.");
		}
		cost = amount * 115;
		gEphedrineStock += amount;
		PlayerInfo[playerid][pEcstasy] -= amount;
		GivePlayerCash(playerid, cost);
		AddPointMoney(POINT_DRUGDEN, cost);
		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `users` SET ecstasy = %i WHERE uid = %i", PlayerInfo[playerid][pEcstasy], PlayerInfo[playerid][pID]);
		mysql_tquery(connectionID, queryBuffer);
		SendClientMessageEx(playerid, COLOR_AQUA, "You have sold %i gram of ecstasy for {00AA00}$%i{33CCFF}.", amount, cost);
		SendClientMessage(playerid, COLOR_GREY, "Lance Ryder Wilson says:  Alright fella' here's your part, I've got some more job for you if you'd like to, check out this menu.");
		SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "* Lance Ryder Wilson takes out a paper as he hands it to %s", GetPlayerRPName(playerid, 1));
		Dialog_Show(playerid, Dialog_DrugActorJobList, DIALOG_STYLE_LIST, "Drug Dealing List", "Drug Deliver\nDrug Pickup", "Select", "Close");
		SendClientMessage(playerid, COLOR_GREY, "Lance Ryder Wilson says:  Here's the list, you can chose what if you'd like to work for me, either just hand me the paper back.");

	}
	return 1;
}

Dialog:DrugActor_SellDrug(playerid, response, listitem, inputtext[])
{
	if(response)
	{
	    switch(listitem)
	    {
	        //Sell Weed\nSell Cocaine\nSell Ephedrine\nSell Ecstasy
	        case 0: Dialog_Show(playerid, DrugActor_SellWeed, DIALOG_STYLE_INPUT, "Drug: Sell Weed", "Insert the amount you'd like to sell\nNote: You can't sell less than 1g and more than 50g.", "Sell", "Cancel");
	        case 1: Dialog_Show(playerid, DrugActor_SellCoke, DIALOG_STYLE_INPUT, "Drug: Sell Cocaine", "Insert the amount you'd like to sell\nNote: You can't sell less than 1g and more than 50g.", "Sell", "Cancel");
			case 2: Dialog_Show(playerid, DrugActor_SellEphedrine, DIALOG_STYLE_INPUT, "Drug: Sell Ephedrine", "Insert the amount you'd like to sell\nNote: You can't sell less than 1g and more than 50g.", "Sell", "Cancel");
			case 3: Dialog_Show(playerid, DrugActor_SellEcstasy, DIALOG_STYLE_INPUT, "Drug: Sell Ecstasy", "Insert the amount you'd like to sell\nNote: You can't sell less than 1g and more than 50g.", "Sell", "Cancel");
	    }
	/*
	    new amount, cost;
	    if(sscanf(inputtext, "i", amount))
	    {
			return 1;
	    }
		if(amount < 1 || amount > 50)
		{
		    return SendClientMessage(playerid, COLOR_WHITE, "Lance Ryder Wilson says:  Hey dog' I ain't accepting less than 1g or more than 50g at same time, chill down.");
		}
		if(gSeedsStock == 200 || gSeedsStock >= amount)
		{
		    return SendClientMessage(playerid, COLOR_GREY, "Lance Ryder Wilson says:  Hey fella' I'm not accepting any more drug dealing, I've got tons to sell.");
		}
		cost = amount * 115;
		gSeedsStock += amount;
		PlayerInfo[playerid][pWeed] -= amount;
		GivePlayerCash(playerid, cost);
		AddPointMoney(POINT_DRUGDEN, cost);
		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `users` SET weed = %i WHERE uid = %i", PlayerInfo[playerid][pWeed], PlayerInfo[playerid][pID]);
		mysql_tquery(connectionID, queryBuffer);
		SendClientMessageEx(playerid, COLOR_AQUA, "You have sold %i gram of weed for {00AA00}$%i{33CCFF}.", amount, cost);
		SendClientMessage(playerid, COLOR_GREY, "Lance Ryder Wilson says:  Alright fella' here's your part, I've got some more job for you if you'd like to, check out this menu.");
		SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "* Lance Ryder Wilson takes out a paper as he hands it to %s", GetPlayerRPName(playerid, 1));
		Dialog_Show(playerid, Dialog_DrugActorJobList, DIALOG_STYLE_LIST, "Drug Dealing List", "Drug Deliver\nDrug Pickup", "Select", "Close");
		SendClientMessage(playerid, COLOR_GREY, "Lance Ryder Wilson says:  Here's the list, you can chose what if you'd like to work for me, either just hand me the paper back.");
	*/
	}
	return 1;
}

Dialog:DrugActor_BuySeeds(playerid, response, listitem, inputtext[])
{
	if(response)
	{
	    new amount, cost;
	    if(sscanf(inputtext, "i", amount))
	    {
			return 1;
	    }
		if(amount < 1 || amount > 10)
		{
			SendClientMessage(playerid, COLOR_GREY, "You can't buy less than 1 or more than 10 seeds at a time.");
			return 1;
		}
		if(amount > gSeedsStock)
		{
		    return SendClientMessage(playerid, COLOR_GREY, "There aren't that many seeds left in stock.");
		}
		if(PlayerInfo[playerid][pCash] < (cost = amount * 500))
		{
		    return SendClientMessage(playerid, COLOR_GREY, "You can't afford to buy that many seeds.");
		}
		if(PlayerInfo[playerid][pSeeds] + amount > GetPlayerCapacity(playerid, CAPACITY_SEEDS))
		{
		    return SendClientMessageEx(playerid, COLOR_GREY, "You currently have %i/%i seeds. You can't carry anymore until you upgrade your inventory skill.", PlayerInfo[playerid][pSeeds], GetPlayerCapacity(playerid, CAPACITY_SEEDS));
		}
		gSeedsStock -= amount;
		PlayerInfo[playerid][pSeeds] += amount;
		GivePlayerCash(playerid, -cost);
		AddPointMoney(POINT_DRUGDEN, cost);
		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `users` SET seeds = %i WHERE uid = %i", PlayerInfo[playerid][pSeeds], PlayerInfo[playerid][pID]);
		mysql_tquery(connectionID, queryBuffer);
		SendClientMessageEx(playerid, COLOR_AQUA, "You have purchased %i marijuana seeds for {00AA00}$%i{33CCFF}. /planthelp for more help.", amount, cost);

	}
	return 1;
}
Dialog:DrugActor_BuyCoke(playerid, response, listitem, inputtext[])
{
	if(response)
	{
	    new amount, cost;
	    if(sscanf(inputtext, "i", amount))
	    {
			return 1;
	    }
		if(amount < 1 || amount > 10)
		{
			SendClientMessage(playerid, COLOR_GREY, "You can't buy less than 1 or more than 10 seeds at a time.");
			return 1;
		}
		if(amount > gCocaineStock)
		{
		    return SendClientMessage(playerid, COLOR_GREY, "There aren't that many cocaine left in stock.");
		}
		if(PlayerInfo[playerid][pCash] < (cost = amount * 800))
		{
		    return SendClientMessage(playerid, COLOR_GREY, "You can't afford to buy that many cocaine.");
		}
		if(PlayerInfo[playerid][pCocaine] + amount > GetPlayerCapacity(playerid, CAPACITY_COCAINE))
		{
		    return SendClientMessageEx(playerid, COLOR_GREY, "You currently have %i/%i cocaine. You can't carry anymore until you upgrade your inventory skill.", PlayerInfo[playerid][pCocaine], GetPlayerCapacity(playerid, CAPACITY_COCAINE));
		}
		gCocaineStock -= amount;
		PlayerInfo[playerid][pCocaine] += amount;
		GivePlayerCash(playerid, -cost);
		AddPointMoney(POINT_DRUGDEN, cost);
		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `users` SET cocaine = %i WHERE uid = %i", PlayerInfo[playerid][pCocaine], PlayerInfo[playerid][pID]);
		mysql_tquery(connectionID, queryBuffer);
		SendClientMessageEx(playerid, COLOR_AQUA, "You have purchased %ig cocaine for {00AA00}$%i{33CCFF}.", amount, cost);
	}
	return 1;
}

Dialog:DrugActor_BuyEphedrine(playerid, response, listitem, inputtext[])
{
	if(response)
	{
	    new amount, cost;
	    if(sscanf(inputtext, "i", amount))
	    {
			return 1;
	    }
		if(amount < 1 || amount > 10)
		{
			SendClientMessage(playerid, COLOR_GREY, "You can't buy less than 1 or more than 10 seeds at a time.");
			return 1;
		}
		if(amount > gEphedrineStock)
		{
		    return SendClientMessage(playerid, COLOR_GREY, "There aren't that many ephedrine left in stock.");
		}
		if(PlayerInfo[playerid][pCash] < (cost = amount * 900))
		{
		    return SendClientMessage(playerid, COLOR_GREY, "You can't afford to buy that many ephedrine.");
		}
		if(PlayerInfo[playerid][pCocaine] + amount > GetPlayerCapacity(playerid, CAPACITY_EPHEDRINE))
		{
		    return SendClientMessageEx(playerid, COLOR_GREY, "You currently have %i/%i ephedrine. You can't carry anymore until you upgrade your inventory skill.", PlayerInfo[playerid][pEphedrine], GetPlayerCapacity(playerid, CAPACITY_COCAINE));
		}
		gEphedrineStock -= amount;
		PlayerInfo[playerid][pEphedrine] += amount;
		GivePlayerCash(playerid, -cost);
		AddPointMoney(POINT_DRUGDEN, cost);
		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `users` SET cocaine = %i WHERE uid = %i", PlayerInfo[playerid][pEphedrine], PlayerInfo[playerid][pID]);
		mysql_tquery(connectionID, queryBuffer);
		SendClientMessageEx(playerid, COLOR_AQUA, "You have purchased %i raw ephedrine for {00AA00}$%i{33CCFF}.", amount, cost);
	}
	return 1;
}
Dialog:DrugActor_BuyEcstasy(playerid, response, listitem, inputtext[])
{
	if(response)
	{
		return SCM(playerid, COLOR_GREY, "Still under development.");
	}
	return 1;
}
Dialog:DrugActor_BuyDrug(playerid, response, listitem, inputtext[])
{
	if(response)
	{
	    switch(listitem)
	    {
	        //Purchase Seeds\nPurchase Cocaine\nPurchase Ephedrine\nPurchase Ecstasy
	        case 0: Dialog_Show(playerid, DrugActor_BuySeeds, DIALOG_STYLE_INPUT, "Purchase Seeds", "Please insert the amount you'd like to purchase;", "Buy", "Close");
	        case 1: Dialog_Show(playerid, DrugActor_BuyCoke, DIALOG_STYLE_INPUT, "Purchase Cocaine", "Please insert the amount you'd like to purchase;", "Buy", "Close");
	        case 2: Dialog_Show(playerid, DrugActor_BuyEphedrine, DIALOG_STYLE_INPUT, "Purchase Ephedrine", "Please insert the amount you'd like to purchase;", "Buy", "Close");
	        case 3: Dialog_Show(playerid, DrugActor_BuyEcstasy, DIALOG_STYLE_INPUT, "Purchase Ecstasy", "Please insert the amount you'd like to purchase;", "Buy", "Close");
	    }
	    
 	}
	return 1;
}

hook OnPlayerEnterCheckpoint(playerid)
{
    switch(PlayerInfo[playerid][pCP]) {
	    case CHECKPOINT_DRUGDELIVER:
	    {
	        if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT)
	        {
	            return SendClientMessage(playerid, COLOR_GREY, "You  must be on foot to get the delivery!");
	        }
	        switch(PlayerInfo[playerid][pSmuggleDrugs])
	        {
				case 1:
				{
				    if(gSeedsStock + 10 > 1000)
				    {
				        return SendClientMessage(playerid, COLOR_GREY, "The drug house can't hold anymore seeds. Therefore you can't smuggle them.");
				    }
			 		SetPlayerAttachedObject(playerid, 9, 1578, 1, 0.242999, 0.324000, 0.012000, -17.200078, 20.699993, 9.800034, 0.579999, 0.617999, 0.676999);
					SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);
					ApplyAnimation(playerid, "CARRY", "liftup", 4.1, 0, 0, 0, 0, 0, 1);
				    PlayerInfo[playerid][pSmuggleDrugs] = 1;
				    DisablePlayerCheckpoint(playerid);
				    SendClientMessageEx(playerid, COLOR_YELLOW, "* Text from 555: Alright fella' good job, you got my pack! Bring it hea' to get your part!");
				    SendClientMessageEx(playerid, COLOR_AQUA, "You have got a package of {00AA00}marijuana seeds{33CCFF}. Load it to your vehicle's trunk (/loadpack).");
				}
				case 2:
				{
				    if(gCocaineStock + 10 > 500)
				    {
				        return SendClientMessage(playerid, COLOR_GREY, "The crack house can't hold anymore cocaine. Therefore you can't smuggle it.");
				    }
					SetPlayerAttachedObject(playerid, 9, 1575, 1, 0.242999, 0.324000, 0.012000, -17.200078, 20.699993, 9.800034, 0.579999, 0.617999, 0.676999);
					SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);
					ApplyAnimation(playerid, "CARRY", "liftup", 4.1, 0, 0, 0, 0, 0, 1);
				    PlayerInfo[playerid][pSmuggleDrugs] = 2;
				    DisablePlayerCheckpoint(playerid);
				    SendClientMessageEx(playerid, COLOR_YELLOW, "* Text from 555: Alright fella' good job, you got my pack! Bring it hea' to get your part!");
				    SendClientMessageEx(playerid, COLOR_AQUA, "You have got a package of {00AA00}cocaine{33CCFF}. Load it to your vehicle's trunk (/loadpack).");
				}
				case 3:
				{
				    if(gEphedrineStock + 10 > 250)
				    {
				        return SendClientMessage(playerid, COLOR_GREY, "The drug house can't hold anymore ephedrine. Therefore you can't smuggle ir.");
				    }
					SetPlayerAttachedObject(playerid, 9, 1576, 1, 0.242999, 0.324000, 0.012000, -17.200078, 20.699993, 9.800034, 0.579999, 0.617999, 0.676999);
					SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);
					ApplyAnimation(playerid, "CARRY", "liftup", 4.1, 0, 0, 0, 0, 0, 1);
				    PlayerInfo[playerid][pSmuggleDrugs] = 3;
				    DisablePlayerCheckpoint(playerid);
				    SendClientMessageEx(playerid, COLOR_YELLOW, "* Text from 555: Alright fella' good job, you got my pack! Bring it hea' to get your part!");
				    SendClientMessageEx(playerid, COLOR_AQUA, "You have got a package of {00AA00}ephedrine{33CCFF}. Load it to your vehicle's trunk (/loadpack).");
				}
				case 4:
				{
				    if(gEphedrineStock + 10 > 250)
				    {
				        return SendClientMessage(playerid, COLOR_GREY, "The drug house can't hold anymore ecstasy. Therefore you can't smuggle ir.");
				    }
					SetPlayerAttachedObject(playerid, 9, 1576, 1, 0.242999, 0.324000, 0.012000, -17.200078, 20.699993, 9.800034, 0.579999, 0.617999, 0.676999);
					SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);
					ApplyAnimation(playerid, "CARRY", "liftup", 4.1, 0, 0, 0, 0, 0, 1);
				    PlayerInfo[playerid][pSmuggleDrugs] = 4;
				    DisablePlayerCheckpoint(playerid);
				    SendClientMessageEx(playerid, COLOR_YELLOW, "* Text from 555: Alright fella' good job, you got my pack! Bring it hea' to get your part!");
				    SendClientMessageEx(playerid, COLOR_AQUA, "You have got a package of {00AA00}ecstasy{33CCFF}. Load it to your vehicle's trunk (/loadpack).");
				}
			}
	    }
	    case CHECKPOINT_DRUGLAB:
	    {
	        new amount = 25 + (GetJobLevel(playerid, JOB_DRUGDEALER) * 25), Float:x, Float:y, Float:z;
			GetActorPos(DrugActor, x, y, z);
			switch(PlayerInfo[playerid][pSmuggleDrugs])
			{
				case 1:
				{
				    if(!IsPlayerInRangeOfPoint(playerid, 5.0, x, y, z))
				    {
			    	    return SendClientMessage(playerid, COLOR_GREY, "You aren't at the correct dropoff spot.");
					}
					if(gSeedsStock >= 1000)
					{
					    return SendClientMessage(playerid, COLOR_GREY, "The drug den does not need anymore seeds.");
					}
					gSeedsStock += 10;
                    IncreaseJobSkill(playerid, JOB_DRUGDEALER);
					GivePlayerCash(playerid, amount);
				    SendClientMessageEx(playerid, COLOR_AQUA, "You have earned {00AA00}$%i{33CCFF} for your delivery of marijuana seeds.", amount);
				}
				case 2:
				{
				    if(!IsPlayerInRangeOfPoint(playerid, 5.0, x, y, z))
				    {
			    	    return SendClientMessage(playerid, COLOR_GREY, "You aren't at the correct dropoff spot.");
					}
					if(gCocaineStock >= 500)
					{
					    return SendClientMessage(playerid, COLOR_GREY, "The crack house does not need anymore cocaine.");
					}

					gCocaineStock += 10;
                    IncreaseJobSkill(playerid, JOB_DRUGDEALER);
					GivePlayerCash(playerid, amount);
				    SendClientMessageEx(playerid, COLOR_AQUA, "You have earned {00AA00}$%i{33CCFF} for your delivery of cocaine.", amount);
				}
				case 3:
				{
				    if(!IsPlayerInRangeOfPoint(playerid, 5.0, x, y, z))
				    {
			    	    return SendClientMessage(playerid, COLOR_GREY, "You aren't at the correct dropoff spot.");
					}
					if(gEphedrineStock >= 250)
					{
					    return SendClientMessage(playerid, COLOR_GREY, "The drug den does not need anymore ephedrine.");
					}

					gEphedrineStock += 10;
                    IncreaseJobSkill(playerid, JOB_DRUGDEALER);
					GivePlayerCash(playerid, amount);
				    SendClientMessageEx(playerid, COLOR_AQUA, "You have earned {00AA00}$%i{33CCFF} for your delivery of raw ephedrine.", amount);
				}
				case 4:
				{
				    if(!IsPlayerInRangeOfPoint(playerid, 5.0, x, y, z))
				    {
			    	    return SendClientMessage(playerid, COLOR_GREY, "You aren't at the correct dropoff spot.");
					}
					if(gEphedrineStock >= 250)
					{
					    return SendClientMessage(playerid, COLOR_GREY, "The drug den does not need anymore ecstasy.");
					}
					gEphedrineStock += 10;
                    IncreaseJobSkill(playerid, JOB_DRUGDEALER);
					GivePlayerCash(playerid, amount);
				    SendClientMessageEx(playerid, COLOR_AQUA, "You have earned {00AA00}$%i{33CCFF} for your delivery of ecstasy.", amount);
				}
			}

			if(gettime() - PlayerInfo[playerid][pSmuggleTime] < 60 && PlayerInfo[playerid][pAdmin] < JUNIOR_ADMIN)
		    {
		        PlayerInfo[playerid][pACWarns]++;

		        if(PlayerInfo[playerid][pACWarns] < MAX_ANTICHEAT_WARNINGS)
		        {
		            SendAdminMessage(COLOR_YELLOW, "AdmWarning: %s[%i] is possibly teleport drug smuggling (time: %i).", GetPlayerNameEx(playerid), playerid, gettime() - PlayerInfo[playerid][pSmuggleTime]);
				}
				else if(!PlayerInfo[playerid][pKicked])
				{
				    SendClientMessageToAllEx(COLOR_LIGHTRED, "AdmCmd: %s was autobanned by %s, reason: Teleport drug smuggling", GetPlayerNameEx(playerid), SERVER_ANTICHEAT);
				    BanPlayer(playerid, SERVER_ANTICHEAT, "Teleport drug smuggling");
				}
		    }
		    else
		    {
		        if(PlayerInfo[playerid][pGang] >= 0)
		    	{
		     		GiveGangPoints(PlayerInfo[playerid][pGang], 1);
				}
				PlayerInfo[playerid][pPseudoDecrypter] ++ ;
				if(Random(0, 16) == 8 || PlayerInfo[playerid][pPseudoDecrypter] == 16)
				{
					BitcoinMachines[playerid][btcDecrypter] += 2;
					SendClientMessage(playerid, COLOR_AQUA, "** You found 2 decrypters. They might come in handy later on.");

					mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET decrypters = %i WHERE uid = %i", BitcoinMachines[playerid][btcDecrypter], PlayerInfo[playerid][pID]);
					mysql_tquery(connectionID, queryBuffer);
					PlayerInfo[playerid][pPseudoDecrypter] = 0;
				}
			}

			PlayerInfo[playerid][pSmuggleDrugs] = 0;
			PlayerInfo[playerid][pCP] = CHECKPOINT_NONE;
			DisablePlayerCheckpoint(playerid);

	    }

    }
    return 1;
}

hook OnGameModeInit() {
    LoadDrugActor();
    return 1;
}