#include <YSI_Coding\y_hooks>

new PlayerText:paycheckTD;

ShowPaycheckCode(playerid, text[]) {
    new string[130];
    format(string, sizeof(string), "~r~~h~Paycheck Code:~w~%s", text);
    PlayerTextDrawSetString(playerid, paycheckTD, string);
    PlayerTextDrawShow(playerid, paycheckTD);
    return 1;
}

DestroyPaycheckCode(playerid) {
    return PlayerTextDrawHide(playerid, paycheckTD);
}


hook OnPlayerSpawn(playerid) {
	PlayerTextDrawHide(playerid, paycheckTD);
	return 1;
}

forward LastAlertPayCheck(playerid);
public LastAlertPayCheck(playerid)
{
	if(PayCheckCode[playerid] != 0)
	{
    	GameTextForPlayer(playerid, "~w~Type /paycheck", 2500, 1);
    	SendClientMessage(playerid, COLOR_WHITE, "You have one minute left before your paycheck code expires. Please type /paycheck to get your paycheck.");
        SetTimerEx("DestroyCheck", 60000, false, "i", playerid);
	}
}
forward DestroyCheck(playerid);
public DestroyCheck(playerid)
{
	if(PayCheckCode[playerid] != 0)
	{
    	PayCheckCode[playerid] = 0;
		DestroyPaycheckCode(playerid);
    	SendClientMessage(playerid, COLOR_WHITE, "Your paycheck code expired. Please remember to use /paycheck next time.");
	}
}




enum IIncomeTax {
	iAmount,
	Float: iRate
};

new const incomeTaxBrackets[][IIncomeTax] = {
	{ 100, 		0.01 }, // 1% for up to 100
	{ 500, 		0.10 }, // 5% for the next 500
	{ 1000, 	0.15 }, // 15% for the next 1000
	{ 1000, 	0.20 }, // 20% for the next 1000
	{ 3000, 	0.30 }, // 30% for the next 3000;
	{ 0, 		0.35 } // 35% for the rest;
};

#define minOf(%0,%1) (%0 < %1 ? %0 : %1)
CalcIncomeTax(const income) {
	new Float:incomeTax = 0, total = income;

	for(new i = 0; i < sizeof(incomeTaxBrackets); i ++) 
	{
		if(i == sizeof(incomeTaxBrackets) - 1) { // Last bracket no upper limit
			incomeTax += floatmul(incomeTaxBrackets[i][iRate], total);
			break;
		}
		else {
			if(total >= incomeTaxBrackets[i][iAmount]) {
				incomeTax += floatmul(incomeTaxBrackets[i][iRate], minOf(total, incomeTaxBrackets[i][iAmount]));
				total -= incomeTaxBrackets[i][iAmount];
			} else { // No reason to check further.
				break;
			}
		}
	}

	return floatround(incomeTax);
}
CalcPropertyTax(playerid) 
{
	new 
		hCost = 0, 
		iCount = 0;

	foreach(new i : House)
	{
	    if(PlayerInfo[playerid][pID] == HouseInfo[i][hOwnerID])
	    {
			iCount++;
	        if(HouseInfo[i][hType] == -1) {
	            hCost += 100 * iCount;
	        }
	        else
	        {
	        	hCost += (HouseInfo[i][hType] + 1) * 3 * iCount;
	        }
	    }
	}
	iCount = 0;
	foreach(new i : Business)
	{
		if(PlayerInfo[playerid][pID] == BusinessInfo[i][bOwnerID])
	    {
			iCount++;
			hCost += 45 * iCount;
		}
	}
	iCount = 0;
	foreach(new i : Garage)
	{
		if(PlayerInfo[playerid][pID] == GarageInfo[i][gOwnerID])
	    {
			iCount++;
	        switch(GarageInfo[i][gType])
	        {
				case 0:
				{
				    hCost += 10 * iCount;
				}
				case 1:
				{
				    hCost += 20 * iCount ;
				}
				case 2:
				{
				    hCost += 25 * iCount;
				}
	        }
		}
	}
	iCount = 0;
	foreach(new i : Land)
	{
		if(PlayerInfo[playerid][pID] == GarageInfo[i][gOwnerID])
	    {
			hCost += 65 * iCount;
		}
	}
	return hCost;
}

#define INTEREST_LIMIT (5000)
CalcInterest(playerid, &Float:rate) 
{
   	if(PlayerInfo[playerid][pVIPPackage] <= 0)
	{
		rate = 2.0;
	}
	else if(PlayerInfo[playerid][pVIPPackage] == 1)
	{
		rate = 2.8;
	}
	else if(PlayerInfo[playerid][pVIPPackage] == 2)
	{
		rate = 3.2;
	}
	else if(PlayerInfo[playerid][pVIPPackage] >= 3)
	{
		rate = 3.6;
	}

	return floatround(PlayerInfo[playerid][pBank] * rate / 100 / 24);

}
CalcRent(playerid) 
{
 	if(PlayerInfo[playerid][pRentingHouse])
	{
		foreach(new i : House)
		{
		    if(HouseInfo[i][hExists] && HouseInfo[i][hID] == PlayerInfo[playerid][pRentingHouse] && HouseInfo[i][hRentPrice] > 0)
		    {
		        return HouseInfo[i][hRentPrice];
			}
		}
	}
	return 0;
}

SendPaycheck(playerid)
{
	
    new paycheck = PlayerInfo[playerid][pPaycheck];

	if(gettime() - PlayerInfo[playerid][pLastJob] > 604800) { // 1 Week.
		SendClientMessage(playerid, COLOR_AQUA, "You received a bonus for keeping the same job for a week.");
		paycheck = paycheck * 3 / 2; // 1.5x income
	}

    new Float:rate, interest = CalcInterest(playerid, rate);
	interest = interest > INTEREST_LIMIT ? INTEREST_LIMIT : interest;
	new income_tax = CalcIncomeTax(paycheck + interest);

	new property_tax = CalcPropertyTax(playerid);
    new rent = CalcRent(playerid);
    new total = interest + paycheck - income_tax - rent - property_tax;


    SendClientMessage(playerid, COLOR_PURPLE1, "_____________ [Paycheck] _______________");
	SendClientMessageEx(playerid, COLOR_GREY2, "Paycheck: {33CC33}+%s", FormatNumber(paycheck));
	SendClientMessageEx(playerid, COLOR_GREY2, "Interest: {33CC33}+%s {C8C8C8}(rate: %.2f%c) (max: %s)", FormatNumber(interest), rate, '%', FormatNumber(INTEREST_LIMIT));
	SendClientMessageEx(playerid, COLOR_GREY2, "Income Tax: {FF6347}-%s {C8C8C8}(eff. %.2f%c) | Property Tax: {FF6347}-%s{C8C8C8}", FormatNumber(income_tax), 100.0 * floatdiv(income_tax, paycheck + interest), '%', FormatNumber(property_tax));
	
	if(rent > 0) {
		SendClientMessageEx(playerid, COLOR_GREY2, "Rent Paid: {FF6347}-%s", FormatNumber(rent));
	}
	FactionPay(playerid, total);

	// Balance sheet
	SendClientMessageEx(playerid, COLOR_GREY2, "Old Balance: %s | New Balance: %s", FormatNumber(PlayerInfo[playerid][pBank]), FormatNumber(PlayerInfo[playerid][pBank] + total));
	SendClientMessage(playerid, COLOR_PURPLE1, "______________________________________");
	SendClientMessageEx(playerid, COLOR_AQUA, "You have played %i/25 minutes this hour and earned your paycheck.", PlayerInfo[playerid][pMinutes]);
	SendClientMessageEx(playerid, COLOR_AQUA, "You have earned one cookie and now have %i.", PlayerInfo[playerid][pCookies]+1);


	GameTextForPlayer(playerid, "~y~Payday~n~~w~Paycheck", 5000, 1);

	AddToTaxVault(income_tax + property_tax);

	if((gDoubleXP) || PlayerInfo[playerid][pDoubleXP] > 0)
		PlayerInfo[playerid][pEXP] += 2;
	else
	    PlayerInfo[playerid][pEXP]++;

	if(PlayerInfo[playerid][pGang] >= 0)
	{
	    GiveGangPoints(PlayerInfo[playerid][pGang], 3);
	}

    PlayerInfo[playerid][pHours]++;
    
    PlayerInfo[playerid][pAssetPoints]++;
	
    PlayerInfo[playerid][pBank] += total;
    PlayerInfo[playerid][pMinutes] = 0;
    PlayerInfo[playerid][pCookies] += 1;
    PlayerInfo[playerid][pFacMinutes] = 0;
    PlayerInfo[playerid][pPaycheck] = 0;
    
	if(PlayerInfo[playerid][pWeaponRestricted] > 0)
	{
		PlayerInfo[playerid][pWeaponRestricted]--;
	}
	if((!gDoubleXP) && PlayerInfo[playerid][pDoubleXP] > 0)
	{
	    PlayerInfo[playerid][pDoubleXP]--;

	    if(PlayerInfo[playerid][pDoubleXP] > 0)
	        SendClientMessageEx(playerid, COLOR_YELLOW, "Your double XP token expires in %i more hours.", PlayerInfo[playerid][pDoubleXP]);
		else
		    SendClientMessage(playerid, COLOR_YELLOW, "Your double XP token has expired.");
	}

	if(PlayerInfo[playerid][pHours] >= 20)
	{
		AwardAchievement(playerid, "Regular");
	}
	if(PlayerInfo[playerid][pHours] >= 40)
	{
	    AwardAchievement(playerid, "Addicted");
	}
	
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET minutes = 0, hours = hours + 1, exp = %i, bank = %i, paycheck = 0, weaponrestricted = %i, doublexp = %i, assetpoints = %i WHERE uid = %i", 
		PlayerInfo[playerid][pEXP], PlayerInfo[playerid][pBank], PlayerInfo[playerid][pWeaponRestricted], PlayerInfo[playerid][pDoubleXP], PlayerInfo[playerid][pAssetPoints], PlayerInfo[playerid][pID]);
    mysql_tquery(connectionID, queryBuffer);

	if(hasInactives{playerid})
	{
	    MarkPropertiesActive(playerid);
	    hasInactives{playerid} = false;
	    SendClientMessage(playerid, COLOR_GREY, "All of your properties have now been marked as active.");
	}

    gTotalHours++;
    SaveServerInfo();
}


FactionPay(playerid, &total) 
{
	if(PlayerInfo[playerid][pFaction] >= 0 && FactionInfo[PlayerInfo[playerid][pFaction]][fPaycheck][PlayerInfo[playerid][pFactionRank]] > 0)
	{
	    if(PlayerInfo[playerid][pFacMinutes] >= 40)
	    {
		    SendClientMessageEx(playerid, COLOR_GREY2, "Faction Pay: {33CC33}+%s", FormatNumber(FactionInfo[PlayerInfo[playerid][pFaction]][fPaycheck][PlayerInfo[playerid][pFactionRank]]));
			new pay = FactionInfo[PlayerInfo[playerid][pFaction]][fPaycheck][PlayerInfo[playerid][pFactionRank]];
			total += pay;
			AddToTaxVault(-pay);
			return 1;
		}
		else
		{
		    SendClientMessage(playerid, COLOR_LIGHTRED, "You weren't on faction duty for atleast 40 minutes.");
		}
	}
	return 0;
}

stock PassiveIncome(playerid) {
	new income = 0;
	switch(PlayerInfo[playerid][pJob]) {

		case JOB_NONE:
			income += 0;
		case JOB_PIZZAMAN:
			income += 6;
		case JOB_COURIER:
			income += 5;
		case JOB_FISHERMAN:
			income += 14;
		case JOB_BODYGUARD:
			income += 8;
		case JOB_WEAPONDEALER:
			income += 8;
		case JOB_MECHANIC:
			income += 10;
		case JOB_MINER:
			income += 9;
		case JOB_SWEEPER:
			income += 12;
		case JOB_TAXIDRIVER:
			income += 19;
		case JOB_DRUGDEALER:
			income += 9;
		case JOB_LAWYER:
			income += 21;
		case JOB_DETECTIVE:
			income += 19;
		case JOB_THIEF:
			income += 17;
		case JOB_GARBAGEMAN:
			income += 13;
		case JOB_FARMER:
			income += 24;
		case JOB_TRUCKER:
			income += 23;
		case JOB_PILOT:
			income += 26;
		
	}
	return income;
}