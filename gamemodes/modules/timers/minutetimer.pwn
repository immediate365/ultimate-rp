forward MinuteTimer();
public MinuteTimer()
{
	new hour;

	gettime(.hour = hour);

	RefreshTime();
	if(gacooldown)
	{
		for(new x = 0; x < MAX_GANGS; x++)
		{
		    if(GangInfo[x][gInvCooldown] > 0)
		    {
                GangInfo[x][gInvCooldown]--;
		    }
		}
	}
	if(gHour != hour)
	{
	    SendClientMessageToAllEx(COLOR_WHITE, "Ultimate Roleplay: The time is now {AFAFAF}%02d:00{FFFFFF}.", hour);
	    pushDiscordMessage(msgChannelID, "Ultimate Roleplay: The time is now %02d:00", hour);

		new budget;
		foreach(new i : Player)
		{
		    if(PlayerInfo[i][pFaction] >= 0 && (GetFactionType(i) != FACTION_HITMAN && GetFactionType(i) != FACTION_TERRORIST))
		    {
				budget += FactionInfo[PlayerInfo[i][pFaction]][fPaycheck][PlayerInfo[i][pFactionRank]];
			}
		}
	 	AddToTaxVault(-budget);
		UpdateBitcoin();
    	foreach(new i : Player)
	    {
	        if(PlayerInfo[i][pLogged] && !PlayerInfo[i][pKicked])
	        {
		        if(PlayerInfo[i][pAFK] && PlayerInfo[i][pAFKTime] > 900)
		        {
		            SendClientMessage(i, COLOR_LIGHTRED, "You didn't receive a paycheck this hour as you were AFK for more than 15 minutes.");
		        }
		        else if(PlayerInfo[i][pMinutes] < 25)
		        {
		            SendClientMessage(i, COLOR_LIGHTRED, "You are ineligible for a paycheck as you played less than 25 minutes this hour.");
		        }
		        else
		        {
		            new code = Random(1000, 999999999);
	  				PayCheckCode[i] = code;

					SendClientMessage(i, COLOR_YELLOW,"_______________________________________________________________");
					SendClientMessage(i, COLOR_WHITE,"Information for tax on paychecks: {33CCFF}/taxhelp");
	  				SendClientMessage(i, COLOR_YELLOW,"_______________________________________________________________");
	    			SendClientMessage(i, COLOR_WHITE,"Sign the check to receive your paycheck.");
	    			SendClientMessage(i, COLOR_WHITE,"You have 5 minutes to sign the check before it becomes invalid.");
   					SendClientMessage(i, COLOR_AQUA, "Type /paycheck");
					SendClientMessage(i, COLOR_YELLOW,"_______________________________________________________________");
		    		
					GameTextForPlayer(i, "~w~Type /paycheck", 2500, 1);
		  			SetTimerEx("LastAlertPayCheck", 240000, false, "i", i);
				}
                if(GetFactionType(i) == FACTION_GOVERNMENT)
		  	    {
		  			SendClientMessageEx(i, COLOR_YELLOW2, "-%s were taken out of the tax vault for every faction's paycheck.", FormatNumber(budget));
				}
				if(PlayerInfo[i][pReportMuted])
				{
					PlayerInfo[i][pReportMuted]--;

					if(PlayerInfo[i][pReportMuted] <= 0)
					{
					    PlayerInfo[i][pReportMuted] = 0;
					    PlayerInfo[i][pReportWarns] = 0;

					    SendClientMessage(i, COLOR_YELLOW, "Your report mute has automatically been lifted.");
				    }
				}
			}
	    }
    	for(new i = 0; i < MAX_VEHICLES; i ++)
	    {
	    	if(factionVehicle{i})
			{
				DestroyVehicleEx(i);
			    factionVehicle{i} = false;
			}
	    }
		new bool:activePoint = false;
		for(new i = 0; i < MAX_POINTS; i ++)
		{
		    if(PointInfo[i][pExists] && !PointInfo[i][pTime])
		    {
		        SendClientMessageToAllEx(COLOR_ORANGE, "Point wars: %s is still available to capture.", PointInfo[i][pName]);
		    	activePoint = true;
		    	
 		   		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE points SET time = %i, capturedgang = %i WHERE id = %i", PointInfo[i][pTime], PointInfo[i][pCapturedGang], i);
             	mysql_tquery(connectionID, queryBuffer);
		    }
		}
		if(!activePoint) {
			for(new i = 0; i < MAX_POINTS; i ++)
			{
				if(PointInfo[i][pExists])
				{
					if(PointInfo[i][pTime] > 0)
					{
						PointInfo[i][pTime]--;
						ReloadPoint(i);
					}
					if(!PointInfo[i][pTime])
					{
						SendClientMessageToAllEx(COLOR_YELLOW, "Point wars: %s is now available to capture.", PointInfo[i][pName]);
						PointInfo[i][pCapturedGang] = -1;
					}
					mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE points SET time = %i, capturedgang = %i WHERE id = %i", PointInfo[i][pTime], PointInfo[i][pCapturedGang], i);
					mysql_tquery(connectionID, queryBuffer);
				}
			}
		}
		/*activePoint = false;
		foreach(new i : Turf)
		{
			if(TurfInfo[i][tExists] && !TurfInfo[i][tTime] && TurfInfo[i][tType] != 8)
			{
			    SendTurfMessage(i, COLOR_YELLOW, "Turf wars: %s is still available to capture.", TurfInfo[i][tName]);
	            activePoint = true;
	            
                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE turfs SET time = %i WHERE id = %i", TurfInfo[i][tTime], i);
             	mysql_tquery(connectionID, queryBuffer);
			}
		}*/
		new gangsPayout[MAX_GANGS];
  		foreach(new i : Turf)
	    {
	        if(TurfInfo[i][tExists])
	        {
	            if(TurfInfo[i][tTime] > 0)
	            {
	                TurfInfo[i][tTime]--;
	                ReloadTurf(i);
				}

				if(!TurfInfo[i][tTime] && TurfInfo[i][tType] > 0)
				{
				    SendTurfMessage(i, COLOR_YELLOW, "Turf wars: %s is now available to capture.", TurfInfo[i][tName]);
	            }

	            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE turfs SET time = %i WHERE id = %i", TurfInfo[i][tTime], i);
             	mysql_tquery(connectionID, queryBuffer);
             	
             	//if(TurfInfo[i][tActivity] > 36000) // Min payout.
             	//{
         	    new gangid;
         	    if((gangid = TurfInfo[i][tCapturedGang]) >= 0)
         	    {
					gangsPayout[gangid] += TurfInfo[i][tActivity];
				}
 				TurfInfo[i][tActivity] = 0; // Reset for re-calibration.
             	//}
             	
	        }
		}
		for(new i = 0; i < MAX_GANGS; i ++)
		{
		    if(gangsPayout[i] > 0)
		    {
      			new amt = gangsPayout[i] / 14;
      			
     	    	// Test Payment
     	    	if(GangInfo[i][gCash] >= GetGangStashCapacity(i, STASH_CAPACITY_CASH))
     	    	{
     	    	    SendGangMessage(i, COLOR_AQUA, "[***] Your gang did not earn any money from turfs due to lack of space in Gang Stash.");
     	    	}
     	    	else
     	    	{
	     	    	SendGangMessage(i, COLOR_AQUA, "[***] Your gang earned %s in cash from turfs.", FormatNumber(amt));
	            	GangInfo[i][gCash] += amt;

		            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE gangs SET cash = %i WHERE id = %i", GangInfo[i][gCash], i);
		        	mysql_tquery(connectionID, queryBuffer);
				}
		    }
		}

		/*switch(hour)
		{
		    case 0, 6, 12, 18:
		    {
		        for(new i = 0; i < MAX_GANGS; i ++)
		        {
		            if(GangInfo[i][gSetup] && GangInfo[i][gTurfTokens] < 10)
		            {
		                GangInfo[i][gTurfTokens]++;

		                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE gangs SET turftokens = turftokens + 1 WHERE id = %i", i);
		                mysql_tquery(connectionID, queryBuffer);
		            }
		        }

		        for(new i = 0; i < MAX_FACTIONS; i ++)
		        {
		            if((FactionInfo[i][fType] == FACTION_POLICE || FactionInfo[i][fType] == FACTION_FEDERAL || FactionInfo[i][fType] == FACTION_ARMY) && FactionInfo[i][fTurfTokens] < 3)
		            {
		                FactionInfo[i][fTurfTokens]++;

		                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE factions SET turftokens = turftokens + 1 WHERE id = %i", i);
		                mysql_tquery(connectionID, queryBuffer);
		            }
		        }
		    }
		}*/
		
		// New turf
		
        for(new i = 0; i < MAX_GANGS; i ++)
        {
            if(GangInfo[i][gSetup] && GangInfo[i][gTurfTokens]+GangInfo[i][gLevel] <= 10)
            {
                GangInfo[i][gTurfTokens] += GangInfo[i][gLevel];

                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE gangs SET turftokens = %i WHERE id = %i", GangInfo[i][gTurfTokens], i);
                mysql_tquery(connectionID, queryBuffer);
                SendGangMessage(i, COLOR_AQUA, "** Your gang earned %i turf tokens and now has %i", GangInfo[i][gLevel], GangInfo[i][gTurfTokens]);
            }
        }

        for(new i = 0; i < MAX_FACTIONS; i ++)
        {
            if((FactionInfo[i][fType] == FACTION_POLICE || FactionInfo[i][fType] == FACTION_FEDERAL || FactionInfo[i][fType] == FACTION_ARMY) && FactionInfo[i][fTurfTokens] < 3)
            {
                FactionInfo[i][fTurfTokens]++;

                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE factions SET turftokens = turftokens + 1 WHERE id = %i", i);
                mysql_tquery(connectionID, queryBuffer);
            }
		}

		if(RobberyInfo[rTime] > 0)
		{
		    RobberyInfo[rTime]--;
		}

	    SetWorldTime(hour);

		gWorldTime = hour;
	    gHour = hour;

	    //gCharityHealth = 0;
	    //gCharityArmor = 0;
	}
	else
	{
	    //new virusCheck = 1;
	    foreach(new i : Player)
		{
			if(PlayerInfo[i][pLogged] && !PlayerInfo[i][pAFK] && gettime() - PlayerInfo[i][pLastUpdate] < 3)
			{
				AddToPaycheck(i, PassiveIncome(i));
			}
			if(PlayerInfo[i][pCrackReduction] > 0)
		    {
		        PlayerInfo[i][pCrackReduction]--;
		        if(!PlayerInfo[i][pCrackReduction])
		        {
		            SendClientMessage(i, COLOR_AQUA, "Your damage reduction from crack wore off.");
		        }
		    }
		    if(PlayerInfo[i][pWeedPlanted] && PlayerInfo[i][pWeedTime] > 0)
		    {
		        PlayerInfo[i][pWeedTime]--;

		        if((PlayerInfo[i][pWeedTime] % 2) == 0)
		        {
		            if(HasBotanyPerk(i)) {PlayerInfo[i][pWeedGrams] += 2;} else { PlayerInfo[i][pWeedGrams]++; }
		        }
		    }
		    if(PlayerInfo[i][pLogged] && !PlayerInfo[i][pAFK] && gettime() - PlayerInfo[i][pLastUpdate] < 3)
		    {
		        PlayerInfo[i][pMinutes]++;
		        if(PlayerInfo[i][pDuty] || PlayerInfo[i][pPassport])
		        {
		        	PlayerInfo[i][pFacMinutes]++;
				}
			}
			/*if(PlayerInfo[i][pDisease] == DISEASE_VIRUS && gettime() - PlayerInfo[i][pLastDisease] > 3600)
			{
			    virusCheck = 0;
			}*/
			if(PlayerInfo[i][pDisease] > DISEASE_NONE)
			{
			    // Reduce Health :]
			    if(PlayerInfo[i][pDiseaseIntensity] > 30)
			    {
			        if(!PlayerInfo[i][pInjured] && !PlayerInfo[i][pJoinedEvent] && PlayerInfo[i][pPaintball] == 0 && PlayerInfo[i][pDueling] == INVALID_PLAYER_ID)
			        {
	       				new
			     			Float:health;

						GetPlayerHealth(i, health);
					    SetPlayerHealth(i, health - 1.0);
					}
			    }
			    else
			    {
			    	if(PlayerInfo[i][pDiseaseIntensity] == 30)
			    	{
			    	     SendClientMessage(i, COLOR_LIGHTRED, "** Your disease has become severe. You will now lose health every minute.");
			    	}
			    }
			    PlayerInfo[i][pDiseaseIntensity]++;
			}
		}
		/*if(gDisease && Random(0, 5) == 3 && virusCheck && gettime() - gLastDisease > 3600)
		{
		    for(new j, q = GetPlayerPoolSize(), i = trueRandom(q+1); j <= q; i = trueRandom(q+1), j++) // i = random player id, j = race condition check
		    {
		        if(IsPlayerConnected(i) && !PlayerInfo[i][pAFK] && PlayerInfo[i][pLevel] >= 5 && PlayerInfo[i][pDisease] == DISEASE_NONE && gettime() - PlayerInfo[i][pLastDisease] > 3600) // Make sure infected player isn't a newbie? Also adhere to 60 mins delay of disease infection
		        {
     				// Decide here to Infect with disease/virus/organ?
					InfectPlayer(i);
		            break; // Only infect 1 person for now?
		        }
		    }
		}*/

		for(new i = 0; i < MAX_POINTS; i ++)
	    {
	        if(PointInfo[i][pExists] && PointInfo[i][pCapturer] != INVALID_PLAYER_ID && PointInfo[i][pCaptureTime] > 0)
	        {
	            if(PlayerInfo[PointInfo[i][pCapturer]][pGang] == -1)// || PlayerInfo[PointInfo[i][pCapturer]][pGangRank] < 5)
	            {
	                PointInfo[i][pCapturer] = INVALID_PLAYER_ID;
	                PointInfo[i][pCaptureTime] = 0;
	            }
	            else
	            {
		            PointInfo[i][pCaptureTime]--;

		            if(PointInfo[i][pCaptureTime] <= 0)
		            {
		                GiveGangPoints(PlayerInfo[PointInfo[i][pCapturer]][pGang], 50);

		                GetPlayerName(PointInfo[i][pCapturer], PointInfo[i][pCapturedBy], MAX_PLAYER_NAME);
					    PointInfo[i][pCapturedGang] = PlayerInfo[PointInfo[i][pCapturer]][pGang];

						GangInfo[PointInfo[i][pCapturedGang]][gCash] += PointInfo[i][pProfits];
						GangInfo[PointInfo[i][pCapturedGang]][gTurfTokens] ++;
						SendClientMessageToAllEx(COLOR_YELLOW, "Point wars: %s has successfully captured %s for %s.", GetPlayerRPName(PointInfo[i][pCapturer]), PointInfo[i][pName], GangInfo[PointInfo[i][pCapturedGang]][gName]);
						SendGangMessage(PointInfo[i][pCapturedGang], COLOR_YELLOW, "Your gang has earned $%i, 50 GP, and 1 Turf Token for successfully capturing this point.", PointInfo[i][pProfits]);

                        pushDiscordMessage(msgChannelID, "[Point wars] %s has successfully captured %s for %s.", GetPlayerRPName(PointInfo[i][pCapturer]), PointInfo[i][pName], GangInfo[PointInfo[i][pCapturedGang]][gName]);
						mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE gangs SET turftokens = %i, cash = %i WHERE id = %i", GangInfo[PointInfo[i][pCapturedGang]][gTurfTokens], GangInfo[PointInfo[i][pCapturedGang]][gCash], PointInfo[i][pCapturedGang]);
					    mysql_tquery(connectionID, queryBuffer);

					    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE points SET capturedby = '%s', capturedgang = %i, profits = 0, time = 20 WHERE id = %i", PointInfo[i][pCapturedBy], PointInfo[i][pCapturedGang], i);
					    mysql_tquery(connectionID, queryBuffer);

	                    PointInfo[i][pCapturer] = INVALID_PLAYER_ID;
		                PointInfo[i][pCaptureTime] = 0;
		                PointInfo[i][pProfits] = 0;
		                PointInfo[i][pTime] = 20;

		                ReloadPoint(i);
		                /*
		                	PERK_NONE,
	PERK_WEAPON_BONUS = 1,
	PERK_FUEL_MONOPOLY,
	PERK_ARMORED_CARS,
	PERK_DRUG_INFLUX,
	PERK_BRIBERY,
	PERK_INFLUENCE,
	PERK_BOTANY,
	PERK_OVERDRIVE
		                */
		                switch(PointInfo[i][ptPerk])
		                {
		                    case PERK_WEAPON_BONUS:
		                    {
		                        SendGangMessage(PointInfo[i][pCapturedGang], COLOR_AQUA, "Your gang will now earn additional weapons on claiming weapon turfs.");
		                    }
 		                    case PERK_FUEL_MONOPOLY:
		                    {
		                        SendGangMessage(PointInfo[i][pCapturedGang], COLOR_AQUA, "Your gang will no longer have to pay for refueling.");
		                    }
		                    case PERK_ARMORED_CARS:
		                    {
		                        SendGangMessage(PointInfo[i][pCapturedGang], COLOR_AQUA, "Your gang vehicles will now spawn with additional armor (2.5K hp)");
		                    }
							case PERK_DRUG_INFLUX:
			                {
			                    SendGangMessage(PointInfo[i][pCapturedGang], COLOR_AQUA, "Your gang has earned +25 of ecstasy, painkillers and crack, +100 of cocaine, and weed, +50 of meth.");
								new gangid = PointInfo[i][pCapturedGang];
			                    //PointInfo[i][pCapturedGang] * Capturing Drug Factory point now gives your gang a Drug Influx resulting in +100 of cocaine and weed, +50 of meth, +25 of crack joints, painkillers and ecstasy


								if(GangInfo[gangid][gEcstasy] < GetGangStashCapacity(gangid, STASH_CAPACITY_ECSTASY))
								{
	 								GangInfo[gangid][gEcstasy] += 25;
								}
								if(GangInfo[gangid][gPainkillers] < GetGangStashCapacity(gangid, STASH_CAPACITY_PAINKILLERS))
								{
	 								GangInfo[gangid][gPainkillers] += 25;
								}

								if(GangInfo[gangid][gCocaine] < GetGangStashCapacity(gangid, STASH_CAPACITY_COCAINE))
								{
									GangInfo[gangid][gCocaine] += 100;
								}

								if(GangInfo[gangid][gWeed] < GetGangStashCapacity(gangid, STASH_CAPACITY_WEED))
								{
									GangInfo[gangid][gWeed] += 100;
								}

								if(GangInfo[gangid][gMeth] < GetGangStashCapacity(gangid, STASH_CAPACITY_METH))
								{
									GangInfo[gangid][gMeth] += 50;
								}

							    if(GangInfo[gangid][gCrack] < GetGangStashCapacity(gangid, STASH_CAPACITY_CRACK))
							    {
									GangInfo[gangid][gCrack] += 25;
								}

								mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE gangs SET ecstasy = %i, painkillers = %i, cocaine = %i, weed = %i, crack = %i, meth = %i WHERE id = %i",
									GangInfo[gangid][gEcstasy], GangInfo[gangid][gPainkillers], GangInfo[gangid][gCocaine], GangInfo[gangid][gWeed], GangInfo[gangid][gCrack], GangInfo[gangid][gMeth], gangid);
								mysql_tquery(connectionID, queryBuffer);
			                }
			                case PERK_BRIBERY:
			                {
			                    SendGangMessage(PointInfo[i][pCapturedGang], COLOR_AQUA, "Your gang will now serve 15%% less jail-time and cannot be found by the police.");
			                }
			                case PERK_INFLUENCE:
			                {
			                    SendGangMessage(PointInfo[i][pCapturedGang], COLOR_AQUA, "Your gang can now defend players to zero stars.");
			                }
			                case PERK_BOTANY:
			                {
			                    SendGangMessage(PointInfo[i][pCapturedGang], COLOR_AQUA, "Your gang now grows Weed twice as fast.");
			                }
			                case PERK_OVERDRIVE:
			                {
			                    SendGangMessage(PointInfo[i][pCapturedGang], COLOR_AQUA, "Your gang can now load 75 crates during gang missions.");
			                }
						}
					}
				}
			}
		}

		foreach(new i : Turf)
	    {
	        if(TurfInfo[i][tExists] && TurfInfo[i][tCapturer] != INVALID_PLAYER_ID && TurfInfo[i][tCaptureTime] > 0)
	        {
	          	if(!IsLawEnforcement(TurfInfo[i][tCapturer]) && (PlayerInfo[TurfInfo[i][tCapturer]][pGang] == -1) && GetFactionType(TurfInfo[i][tCapturer]) != FACTION_TERRORIST)
	            {
	                TurfInfo[i][tCapturer] = INVALID_PLAYER_ID;
	                TurfInfo[i][tCaptureTime] = 0;
	                ReloadTurf(i);
	            }
	            else
	            {
		            TurfInfo[i][tCaptureTime]--;

		            if(TurfInfo[i][tCaptureTime] <= 0)
		            {
		                GetPlayerName(TurfInfo[i][tCapturer], TurfInfo[i][tCapturedBy], MAX_PLAYER_NAME);

		                if(IsLawEnforcement(TurfInfo[i][tCapturer]))
		                {
							SendClientMessageToAllEx(COLOR_YELLOW, "Turf wars: %s has been shutdown by the Police.", TurfInfo[i][tName]);
							pushDiscordMessage(msgChannelID, "[Turf wars] The police have shutdown the %s turf!", TurfInfo[i][tName]);
                            GetPlayerName(TurfInfo[i][tCapturer], TurfInfo[i][tCapturedBy], MAX_PLAYER_NAME);
		                    TurfInfo[i][tCapturedGang] = -5;
		                    
							SendTurfMessage(i, COLOR_YELLOW, "%s has been shutdown by officer %s", TurfInfo[i][tName], TurfInfo[i][tCapturedBy]);
							
							foreach(new x: Player)
							{
							    if(IsLawEnforcement(x))
							    {
                                     GivePlayerCash(x, 150);
                                     SendClientMessage(x, COLOR_YELLOW, "TURFS: Your faction has successfully shutdown a turf, You have earned $150 as a bonus.");
							    }
							}

						}
						else if(GetFactionType(TurfInfo[i][tCapturer]) == FACTION_TERRORIST)
						{
							SendClientMessageToAllEx(COLOR_YELLOW, "Turf wars: %s has been claimed by the Terrorists.", TurfInfo[i][tName]);
							pushDiscordMessage(msgChannelID, "[Turf wars] The terrorist have claimed the %s turf!", TurfInfo[i][tName]);
                            GetPlayerName(TurfInfo[i][tCapturer], TurfInfo[i][tCapturedBy], MAX_PLAYER_NAME);
		                    TurfInfo[i][tCapturedGang] = -10;
		                    
							SendTurfMessage(i, COLOR_YELLOW, "%s has been shutdown by terrorist %s", TurfInfo[i][tName], TurfInfo[i][tCapturedBy]);
							
							foreach(new x: Player)
							{
							    if(GetFactionType(x) == FACTION_TERRORIST)
							    {
                                     GivePlayerCash(x, 50);
                                     SendClientMessage(x, COLOR_YELLOW, "TURFS: Your faction has successfully taken over a turf, You have earned $50 as a bonus.");
									 SendClientMessage(x, COLOR_YELLOW, "The terrorists now retain/have access to a wider range of weaponry.");
							    }
							}
						}
						else
						{
						    new gangid = PlayerInfo[TurfInfo[i][tCapturer]][pGang];

						    TurfInfo[i][tCapturedGang] = gangid;

						    GiveGangPoints(gangid, 25);
							
						    SendClientMessageToAllEx(COLOR_YELLOW, "Turf wars: %s has been successfully claimed by %s for %s.", TurfInfo[i][tName], GetPlayerRPName(TurfInfo[i][tCapturer]), GangInfo[gangid][gName]);
                            pushDiscordMessage(msgChannelID, "[Turf wars] %s has been successfully claimed by %s for %s.", TurfInfo[i][tName], GetPlayerRPName(TurfInfo[i][tCapturer]), GangInfo[gangid][gName]);
							OnTurfCapture(gangid, i);
							
						}

					    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE turfs SET capturedby = '%s', capturedgang = %i, time = 12 WHERE id = %i", TurfInfo[i][tCapturedBy], TurfInfo[i][tCapturedGang], i);
					    mysql_tquery(connectionID, queryBuffer);

	                    TurfInfo[i][tCapturer] = INVALID_PLAYER_ID;
		                TurfInfo[i][tCaptureTime] = 0;
		                TurfInfo[i][tTime] = 8;

						ReloadTurf(i);
					}
				}
			}
		}

		for(new i = 0; i < MAX_REPORTS; i ++)
		{
		    if(ReportInfo[i][rExists] && ReportInfo[i][rTime] > 0)
		    {
		        ReportInfo[i][rTime]--;

		        if(ReportInfo[i][rTime] <= 0 && ReportInfo[i][rAccepted] == 0)
		        {
		            SendClientMessage(ReportInfo[i][rReporter], COLOR_GREY, "Your report has expired. You can make an admin request on ultimaterp.net if you still need help.");
		            ReportInfo[i][rExists] = 0;
		        }
			}
	    }
	}

	RefreshLoginScreen();
}


CallMinuteTimer() {
    printf("[%s] Minute Timer Loaded...", SERVER_REVISION);
    return SetTimer("MinuteTimer", 60000, true);
}