#include <YSI\y_hooks>

new gTargetName[MAX_PLAYERS][MAX_PLAYER_NAME];

//-------------------------------------------------------------------

forward OnPlayerAddOfflineCharge(playerid, name[], charge[]);
public OnPlayerAddOfflineCharge(playerid, name[], charge[])
{
    if(cache_num_rows()) {
        new id;
        cache_get_value_name_int(0, "id", id);
        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO charges VALUES(null, %i, '%s', NOW(), '%e')", id, GetPlayerNameEx(playerid), charge);
        mysql_tquery(connectionID, queryBuffer);
        SendClientMessageEx(playerid, COLOR_WHITE, "Charge '%s' added to %s.", charge, gTargetName[playerid]);
        return 1;
    }
    else {
        SendClientMessageEx(playerid, COLOR_WHITE, "We couldn't find the name in the database.");
    }
    return 1;
}   
//-------------------------------------------------------------------
GetArrestTime(categid, chargeid)
{
	switch (categid)
	{
		case 1:
		{
			switch (chargeid)
			{
				case 1:
					return 5;
				case 2:
					return 10;
				case 3:
					return 10;
				case 4:
					return 15;
				case 5:
					return 15;
				case 6:
					return 20;
				case 7:
					return 25;
				case 8:
					return 25;
				case 9:
					return 30;
				case 10:
					return 20;
				case 11:
					return 10;
				case 12:
					return 15;
				case 13:
					return 30;
				default:
					return 999;
			}
		}
		case 2:
		{
			switch (chargeid)
			{
				case 1:
					return 5;
				case 2:
					return 10;
				case 3:
					return 10;
				case 4:
					return 15;
				case 5:
					return 15;
				case 6:
					return 20;
				case 7:
					return 25;
				case 8:
					return 25;
				case 9:
					return 30;
				case 10:
					return 20;
				case 11:
					return 10;
				case 12:
					return 15;
				case 13:
					return 30;
				default:
					return 999;
			}
		}
		case 3:
		{
			switch (chargeid)
			{
				case 1:
					return 5;
				case 2:
					return 10;
				case 3:
					return 10;
				case 4:
					return 15;
				case 5:
					return 15;
				case 6:
					return 20;
				case 7:
					return 25;
				case 8:
					return 25;
				case 9:
					return 30;
				case 10:
					return 20;
				case 11:
					return 10;
				case 12:
					return 15;
				case 13:
					return 30;
				default:
					return 999;
			}
		}
		case 4:
		{
			switch (chargeid)
			{
				case 1:
					return 5;
				case 2:
					return 10;
				case 3:
					return 10;
				case 4:
					return 15;
				case 5:
					return 15;
				case 6:
					return 20;
				case 7:
					return 25;
				case 8:
					return 25;
				case 9:
					return 30;
				case 10:
					return 20;
				case 11:
					return 10;
				case 12:
					return 15;
				case 13:
					return 30;
				default:
					return 999;
			}
		}
		case 5:
		{
			switch (chargeid)
			{
				case 1:
					return 5;
				case 2:
					return 10;
				case 3:
					return 10;
				case 4:
					return 15;
				case 5:
					return 15;
				case 6:
					return 20;
				case 7:
					return 25;
				case 8:
					return 25;
				case 9:
					return 30;
				case 10:
					return 20;
				case 11:
					return 10;
				case 12:
					return 15;
				case 13:
					return 30;
				default:
					return 30;
			}
		}
		case 6:
		{
			switch (chargeid)
			{
				case 1: return 5;
				case 2: return 10;
				case 3: return 10;
				case 4: return 15;
				case 5: return 15;
				case 6: return 20;
				case 7: return 25;
				case 8: return 25;
				case 9: return 30;
				case 10: return 20;
				case 11: return 10;
				case 12: return 15;
				case 13: return 30;
				default: return 30;
			}
		}
		case 7:
		{
			switch (chargeid)
			{
				case 1: return 5;
				case 2: return 10;
				case 3: return 10;
				case 4: return 15;
				case 5: return 15;
				case 6: return 20;
				case 7: return 25;
				case 8: return 25;
				case 9: return 30;
				case 10: return 20;
				case 11: return 10;
				case 12: return 15;
				case 13: return 30;
				default: return 30;
			}
		}
		case 8:
		{
			switch (chargeid)
			{
				case 1: return 5;
				case 2: return 10;
				case 3: return 10;
				case 4: return 15;
				case 5: return 15;
				case 6: return 20;
				case 7: return 25;
				case 8: return 25;
				case 9: return 30;
				case 10: return 20;
				case 11: return 10;
				case 12: return 15;
				case 13: return 30;
				default: return 30;
			}
		}
		case 9:
		{
			switch (chargeid)
			{
				case 1: return 5;
				case 2: return 10;
				case 3: return 10;
				case 4: return 15;
				case 5: return 15;
				case 6: return 20;
				case 7: return 25;
				case 8: return 25;
				case 9: return 30;
				case 10: return 20;
				case 11: return 10;
				case 12: return 15;
				case 13: return 30;
				default: return 999;
			}
		}
	}
	return 0;
}

Dialog:ChargesCategory(playerid, response, listitem, inputtext[])
{
	if (response)
	{
		switch (listitem)
		{
			case 0://Crimes Against The Person
			{
				PlayerInfo[playerid][pAddCharges] = 1;
				Dialog_Show(playerid, AddCharges, DIALOG_STYLE_TABLIST_HEADERS, "{FFFFFF}Add Charges",
					"Penal Code\tTime In Jail\n(1)01. Intimidation\t%i Minutes\n(1)02. Assault\t%i Minutes\n(1)03. Assault With A Deadly Weapon\t%i Minutes\n(1)04. Mutual Combat\t%i Minutes\n(1)05. Battery\t%i Minutes\n(1)06. Aggravated Battery\t%i Minutes\n(1)07. Attempted Murder\t%i Minutes\n(1)08. Manslaughter\t%i Minutes\n(1)09. Murder\t%i Minutes\n(1)10. False Imprisonment\t%i Minutes\n(1)11. Kidnapping\t%i Minutes\n(1)12. Mayhem\t%i Minutes\n(1)13. Vehicular Murder\t%i Minutes",
				"Submit", "Back",
					GetArrestTime(1, 1),
					GetArrestTime(1, 2),
					GetArrestTime(1, 3),
					GetArrestTime(1, 4),
					GetArrestTime(1, 5),
					GetArrestTime(1, 6),
					GetArrestTime(1, 7),
					GetArrestTime(1, 8),
					GetArrestTime(1, 9),
					GetArrestTime(1, 10),
					GetArrestTime(1, 11),
					GetArrestTime(1, 12),
					GetArrestTime(1, 13)
				);
			}
			case 1://Crimes Against Property And Criminal Profiteering
			{
				PlayerInfo[playerid][pAddCharges] = 2;
				new string[2048];
				format(string, sizeof(string), "Penal Code\tTime In Jail\n(2)01. Arson\t%i Minutes\n(2)02. Trespassing\t%i Minutes\n(2)03. Trespassing within a Restricted Facility\t%i Minutes\n(2)04. Burglary\t%i Minutes\n(2)05. Possession Of Burglary Tools\t%i Minutes\n(2)06. Robbery\t%i Minutes\n(2)07. Armed Robbery\t%i Minutes\n(2)08. Petty Theft\t%i Minutes\n(2)09. Theft\t%i Minutes\n",
					GetArrestTime(2, 1),
					GetArrestTime(2, 2),
					GetArrestTime(2, 3),
					GetArrestTime(2, 4),
					GetArrestTime(2, 5),
					GetArrestTime(2, 6),
					GetArrestTime(2, 7),
					GetArrestTime(2, 8),
					GetArrestTime(2, 9)
				);
				format(string, sizeof(string), "%s(2)10. Grand Theft\t%i Minutes\n(2)11. Grand Theft Auto\t%i Minutes\n(2)12. Grand Theft Of A Firearm\t%i Minutes\n(2)13. Receiving Stolen Property\t%i Minutes\n(2)14. Extortion\t%i Minutes\n(2)15. Forgery\t%i Minutes\n(2)16. Fraud\t%i Minutes\n(2)17. Vandalism\t%i Minutes",
					string,
					GetArrestTime(2, 10),
					GetArrestTime(2, 11),
					GetArrestTime(2, 12),
					GetArrestTime(2, 13),
					GetArrestTime(2, 14),
					GetArrestTime(2, 15),
					GetArrestTime(2, 16),
					GetArrestTime(2, 17)
				);
				Dialog_Show(playerid, AddCharges, DIALOG_STYLE_TABLIST_HEADERS, "{FFFFFF}Add Charges",
					string,
				"Submit", "Back");
			}
			case 2://Crimes Against Public Decency
			{
				PlayerInfo[playerid][pAddCharges] = 3;
				Dialog_Show(playerid, AddCharges, DIALOG_STYLE_TABLIST_HEADERS, "{FFFFFF}Add Charges",
					"Penal Code\tTime In Jail\n(3)01. Lewd Or Dissolute Conduct In Public\t%i Minutes\n(3)02. Indecent Exposure\t%i Minutes\n(3)03. Prostitution\t%i Minutes\n(3)04. Pandering / Pimping\t%i Minutes\n(3)05. Sexual Assault\t%i Minutes\n(3)06. Sexual Battery\t%i Minutes\n(3)07. Rape\t%i Minutes\n(3)08. Statutory Rape\t%i Minutes\n(3)09. Stalking\t%i Minutes",
				"Submit", "Back",
					GetArrestTime(3, 1),
					GetArrestTime(3, 2),
					GetArrestTime(3, 3),
					GetArrestTime(3, 4),
					GetArrestTime(3, 5),
					GetArrestTime(3, 6),
					GetArrestTime(3, 7),
					GetArrestTime(3, 8),
					GetArrestTime(3, 9)
				);
			}
			case 3://Crimes Against Public Justice
			{
				PlayerInfo[playerid][pAddCharges] = 4;
				new string[2048];
				format(string, sizeof(string), "Penal Code\tTime In Jail\n(4)01. Bribery\t%i Minutes\n(4)02. Failure To Pay A Fine\t%i Minutes\n(4)03. Contempt of Court\t%i Minutes\n(4)04. Subpoena Violation\t%i Minutes\n(4)05. Dissuading A Witness Or Victim\t%i Minutes\n(4)06. False Information To A Government Employee\t%i Minutes\n(4)07. Filing A False Complaint\t%i Minutes\n(4)08. Perjury\t%i Minutes",
					GetArrestTime(4, 1),
					GetArrestTime(4, 2),
					GetArrestTime(4, 3),
					GetArrestTime(4, 4),
					GetArrestTime(4, 5),
					GetArrestTime(4, 6),
					GetArrestTime(4, 7),
					GetArrestTime(4, 8)
				);

				format(string, sizeof(string), "%s\n(4)09. Failure To Identify To A Peace Officer\t%i Minutes\n(4)10. Impersonation Of A Government Employee\t%i Minutes\n(4)11. Obstruction Of A Government Employee\t%i Minutes\n",
					string,
					GetArrestTime(4, 9),
					GetArrestTime(4, 10),
					GetArrestTime(4, 11)
				);

				format(string, sizeof(string), "%s(4)12. Resisting A Peace Officer\t%i Minutes\n(4)13. Escape From Custody\t%i Minutes\n(4)14. Escape\t%i Minutes\n(4)15. Prisoner Brekaout\t%i Minutes\n(4)16. Human Trafficking\t%i Minutes\n(4)17. Misuse Of A Government Hotline\t%i Minutes\n(4)18. Tampering With Evidence\t%i Minutes",
					string,
					GetArrestTime(4, 12),
					GetArrestTime(4, 13),
					GetArrestTime(4, 14),
					GetArrestTime(4, 15),
					GetArrestTime(4, 16),
					GetArrestTime(4, 17),
					GetArrestTime(4, 18)
				);

				format(string, sizeof(string), "%s\n(4)19. Introduction Of Contraband\t%i Minutes\n(4)20. Violation Of Parole Or Probation\t%i Minutes\n(4)21. Voter Fraud / Voter Pandering\t%i Minutes\n(4)22. Corruption Of Public Duty\t%i Minutes\n(4)23. Corruption Of Public Office\t%i Minutes",
					string,
					GetArrestTime(4, 19),
					GetArrestTime(4, 20),
					GetArrestTime(4, 21),
					GetArrestTime(4, 22),
					GetArrestTime(4, 23)
				);

				Dialog_Show(playerid, AddCharges, DIALOG_STYLE_TABLIST_HEADERS, "{FFFFFF}Add Charges",
					string,
				"Submit", "Back");
			}
			case 4://Crimes Against Public Peace
			{
				PlayerInfo[playerid][pAddCharges] = 5;
				Dialog_Show(playerid, AddCharges, DIALOG_STYLE_TABLIST_HEADERS, "{FFFFFF}Add Charges",
					"Penal Code\tTime In Jail\n(5)01. Disturbing The Peace\t%i Minutes\n(5)02. Unlawful Assembly\t%i Minutes\n(5)03. Incitement To Riot\t%i Minutes\n(5)04. Vigilantism\t%i Minutes",
				"Submit", "Back",
					GetArrestTime(5, 1),
					GetArrestTime(5, 2),
					GetArrestTime(5, 3),
					GetArrestTime(5, 4)
				);
			}
			case 5://Crimes Against Public Health And Safety
			{
				PlayerInfo[playerid][pAddCharges] = 6;
				new string[2048];

				format(string, sizeof(string), "Penal Code\tTime In Jail\n(6)01. Possession Of A Controlled Substance\t%i Minutes\n(6)02. Possession Of A Controlled Substance With Intent To Sell\t%i Minutes\n(6)03. Possession Of Drug Paraphernalia\t%i Minutes\n(6)04. Maintaining A Place For The Purpose Of Distribution\t%i Minutes\n(6)05. Manufacture Of A Controlled Substance\t%i Minutes\n(6)06. Sale Of A Controlled Substance\t%i Minutes\n",
					GetArrestTime(6, 1),
					GetArrestTime(6, 2),
					GetArrestTime(6, 3),
					GetArrestTime(6, 4),
					GetArrestTime(6, 5),
					GetArrestTime(6, 6)
				);

				format(string, sizeof(string), "%s(6)07. Possession Of An Open Container\t%i Minutes\n(6)08. Public Intoxication\t%i Minutes\n(6)09. Under The Influence Of A Controlled Substance\t%i Minutes\n(6)10. Facial Obstruction While Committing A Crime\t%i Minutes\n(6)11. Terrorism\t%i Minutes\n(6)12. Possession Of Marijuana\t%i Minutes",
					string,
					GetArrestTime(6, 7),
					GetArrestTime(6, 8),
					GetArrestTime(6, 9),
					GetArrestTime(6, 10),
					GetArrestTime(6, 11),
					GetArrestTime(6, 12)
				);

				Dialog_Show(playerid, AddCharges, DIALOG_STYLE_TABLIST_HEADERS, "{FFFFFF}Add Charges",
					string,
				"Submit", "Back");
			}
			case 6://Crimes Against State Dependents
			{
				PlayerInfo[playerid][pAddCharges] = 7;
				Dialog_Show(playerid, AddCharges, DIALOG_STYLE_TABLIST_HEADERS, "{FFFFFF}Add Charges",
					"Penal Code\tTime In Jail\n(7)01. Animal Abuse / Cruelty\t%i Minutes\n(7)02. Child Abuse\t%i Minutes\n(7)03. Sale Of Alcohol To A Minor\t%i Minutes\n(7)04. Minor Alcohol Violation\t%i Minutes",
				"Submit", "Back",
					GetArrestTime(7, 1),
					GetArrestTime(7, 2),
					GetArrestTime(7, 3),
					GetArrestTime(7, 4)
				);
			}
			case 7://Vehicular Offenses
			{
				PlayerInfo[playerid][pAddCharges] = 8;
				new string[2048];

				format(string, sizeof(string), "Penal Code\tTime In Jail\n(8)01. Driving With A Suspended License\t%i Minutes\n(8)02. Eluding A Peace Officer\t%i Minutes\n(8)03. Flying Without A Pilot's License\t%i Minutes\n(8)04. Hit And Run\t%i Minutes\n(8)05. Reckless Operation Of An Aircraft\t%i Minutes\n",
					GetArrestTime(8, 1),
					GetArrestTime(8, 2),
					GetArrestTime(8, 3),
					GetArrestTime(8, 4),
					GetArrestTime(8, 5),
					GetArrestTime(8, 6),
					GetArrestTime(8, 7)
				);

				format(string, sizeof(string), "%s(8)06. Reckless Operation Of An Off-Road Or Naval Vehicle\t%i Minutes\n(8)07. Failure To Adhere To ATC Protocols\t%i Minutes\n(8)08. Failure To Adhere To Flight Protocols\t%i Minutes\n(8)09. Aerial Evasion\t%i Minutes\n(8)10. Restricted Airspace Violation\t%i Minutes",
					string,
					GetArrestTime(8, 8),
					GetArrestTime(8, 9),
					GetArrestTime(8, 10),
					GetArrestTime(8, 9),
					GetArrestTime(8, 10)
				);

				Dialog_Show(playerid, AddCharges, DIALOG_STYLE_TABLIST_HEADERS, "{FFFFFF}Add Charges", string, "Submit", "Back");
			}
			case 8://Conttrol Of Deadly Weapons And Equipment
			{
				PlayerInfo[playerid][pAddCharges] = 9;
				new string[2048];

				format(string, sizeof(string), "Penal Code\tTime In Jail\n(9)01. Possession Of An Illegal Blade\t%i Minutes\n(9)02. Possession Of An Unlicensed Firearm\t%i Minutes\n(9)03. Possession Of An Illegal Firearm\t%i Minutes\n(9)04. Possession Of An Assault Weapon\t%i Minutes\n(9)05. Unlicensed Sale Of A Firearm\t%i Minutes\n(9)06. Possession Of An Explosive Device\t%i Minutes\n",
					GetArrestTime(9, 1),
					GetArrestTime(9, 2),
					GetArrestTime(9, 3),
					GetArrestTime(9, 4),
					GetArrestTime(9, 5),
					GetArrestTime(9, 6),
					GetArrestTime(9, 7),
					GetArrestTime(9, 8)
				);

				format(string, sizeof(string), "%s(9)07. Manufacture or Possession of an Improvised Device\t%i Minutes\n(9)08. Possession of Weaponry With Intent To Sell\t%i Minutes\n(9)09. Possession Of Explosive Devices With Intent To Sell\t%i Minutes\n(9)10. Brandishing A Firearm\t%i Minutes\n(9)11. Weapons Discharge Violation\t%i Minutes\n(9)12. Drive-By Shooting\t%i Minutes\n(9)13. CCW / FPC Violation\t%i Minutes",
					string,
					GetArrestTime(9, 9),
					GetArrestTime(9, 10),
					GetArrestTime(9, 11),
					GetArrestTime(9, 12),
					GetArrestTime(9, 13),
					GetArrestTime(9, 12),
					GetArrestTime(9, 13)
				);

				Dialog_Show(playerid, AddCharges, DIALOG_STYLE_TABLIST_HEADERS, "{FFFFFF}Add Charges", string, "Submit", "Back");
			}
		}
	}
	else
	{
        ShowPlayerDialog(playerid, DIALOG_MDCPLAYER2, DIALOG_STYLE_LIST, "Options", "Add Charges\nShow active charges\nClear charges", "Select", "Cancel");
	}
	return 1;
}

Dialog:AddCharges(playerid, response, listitem, inputtext[])
{
	if (response)
	{
		new targetid = IsPlayerOnline(gTargetName[playerid]);

		new time = GetArrestTime(PlayerInfo[playerid][pAddCharges], listitem+1);

        foreach(new i : Player)
        {
            if(IsLawEnforcement(i) || GetFactionType(i) == FACTION_JUDICIAL)
            {
                SendClientMessageEx(i, COLOR_ROYALBLUE, "** HQ: %s %s has charged %s with {FF6347}%s{9999FF}. **", FactionRanks[PlayerInfo[playerid][pFaction]][PlayerInfo[playerid][pFactionRank]], GetPlayerRPName(playerid), gTargetName[playerid], inputtext);
            }
        }
		SendClientMessageEx(playerid, COLOR_WHITE, "Charge '%s' added to %s for %i minutes.", inputtext, gTargetName[playerid], time);

		Dialog_Show(playerid, ChargesCategory, DIALOG_STYLE_LIST, "{FFFFFF}Add Charges", "1. Crimes Against The Person\n2. Crimes Against Property And Criminal Profiteering\n3. Crimes Against Public Decency\n4. Crimes Against Public Justice\n5. Crimes Against Public Peace\n6. Crimes Against Public Health And Safety\n7. Crimes Against State Dependents\n8. Vehicular Offenses\n9. Control Of Deadly Weapons And Equipment",
		"Submit", "Back");

		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `users` SET crimes = crimes + 1 WHERE `username` = '%s'", gTargetName[playerid]);
		mysql_tquery(connectionID, queryBuffer);

	//	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO "#TABLE_CHARGES" (Player, Suspect, Reason, ChargeCat, ChargeID, Time) VALUES('%s', '%s', '%s', %i, %i, %i)", ReturnName(playerid), gTargetName[playerid], mysql_escaped(inputtext), chargecat, listitem+1, time);
	//	mysql_tquery(connectionID, queryBuffer, "OnChargeAdded", "");
        new online = IsPlayerOnline(gTargetName[playerid]);
        if(online)
        {
            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO charges VALUES(null, %i, '%s', NOW(), '%e')", PlayerInfo[online][pID], GetPlayerNameEx(playerid), inputtext);
            mysql_tquery(connectionID, queryBuffer);
        } else {
            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT uid FROM `users` WHERE `username` = '%s'", gTargetName[playerid]);
            mysql_tquery(connectionID, queryBuffer, "OnPlayerAddOfflineCharge", "iss", playerid, gTargetName[playerid], inputtext);
        }
		if (IsPlayerConnected(targetid))
		{
			PlayerInfo[targetid][pCrimes]++;
		}
	}
	else
	{
		Dialog_Show(playerid, ChargesCategory, DIALOG_STYLE_LIST, "{FFFFFF}Add Charges", "1. Crimes Against The Person\n2. Crimes Against Property And Criminal Profiteering\n3. Crimes Against Public Decency\n4. Crimes Against Public Justice\n5. Crimes Against Public Peace\n6. Crimes Against Public Health And Safety\n7. Crimes Against State Dependents\n8. Vehicular Offenses\n9. Control Of Deadly Weapons And Equipment",
		"Submit", "Back");
	}
	return 1;
}