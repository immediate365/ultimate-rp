CMD:giveusd(playerid, params[])
{
	new targetid, amount;
	if(PlayerInfo[playerid][pAdmin] < 8)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
	}
	if(sscanf(params, "ud", targetid, amount))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "{FF6347}Usage:{ffffff} /giveusd [playerid] [amount]");
	}
	if(!IsPlayerConnected(targetid))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "The player specified is disconnected.");
	}
	if(!PlayerInfo[targetid][pLogged])
	{
	    return SendClientMessage(playerid, COLOR_GREY, "That player hasn't logged in yet.");
	}
	PlayerInfo[targetid][playerUSD] += amount;
	SendAdminMessage(COLOR_LIGHTRED, "AdmCmd: %s has given $%d.00 USD points to %s.", GetPlayerRPName(playerid), amount, GetPlayerRPName(targetid));
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET playerusd = %i WHERE uid = %i", PlayerInfo[targetid][playerUSD], PlayerInfo[targetid][pID]);
	mysql_tquery(connectionID, queryBuffer);
	return 1;
}
CMD:sellusd(playerid, params[])
{
	new targetid, amount, price;
	if(sscanf(params, "uii", targetid, amount, price))
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "{ff6347}Usage:{ffffff} /sellusd [playerid] [amount] [price]");
	}
	if(PlayerInfo[playerid][pAdminDuty] == 1)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You cannot sell USD as admin on duty!");
	}
	if(!IsPlayerInRangeOfPlayer(playerid, targetid, 5.0))
	{
		return SendClientMessage(playerid, COLOR_GREY, "The specified player is far away from you.");
	}
	if(amount == 0)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "Invalid amount");
	}
	if(PlayerInfo[playerid][playerUSD] < amount)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You don't have that amount.");
	}
	if(amount < 0)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You don't have that amount!");
	}
	if(price < 0)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "Invalid price");
	}
	if(price == 0)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "Invalid price");
	}
	if(PlayerInfo[targetid][pAdminDuty] == 1)
	{
		return SendClientMessageEx(playerid, COLOR_GREY, "You cannot sell USD to an on duty admin!");
	}	
	PlayerInfo[targetid][pUSDOffer] = playerid;
	PlayerInfo[targetid][pUSDOffered] = amount;
	PlayerInfo[targetid][pUSDPrice] = price;
	SendClientMessageEx(targetid, COLOR_AQUA, "* %s offered you $%d.00 USD for %s (/accept usd).", GetPlayerRPName(playerid, 1), amount, FormatNumber(price));
	SendClientMessageEx(playerid, COLOR_AQUA, "* You have offered %s to buy $%d.00 USD for %s.", GetPlayerRPName(targetid, 1), amount, FormatNumber(price));
	return 1;
}
CMD:shop(playerid, params[])
{
	new titlestring[50], shopstring[1056];
	if(PlayerInfo[playerid][playerUSD] == 0)
	{
		return SendClientMessage(playerid, COLOR_GREY, "You don't have any USD and therefore you cannot use this command.");
	}
	format(titlestring, sizeof(titlestring), "USD Shop - You currently have ($%d.00 USD)", PlayerInfo[playerid][playerUSD]);

	shopstring = "Name\tCost";
	format(shopstring, sizeof(shopstring), "%s\n{ffffff}Business\t{00AA00}$14.99\n" \
											"{ffffff}Repair Point\t{00AA00}$11.99\n" \
											"{ffffff}Dynamic Entrance\t{00AA00}$8.99\n" \
											"{ffffff}Custom Interior\t{00AA00}$35.99\n" \
											"{ffffff}Restricted Vehicle\t{00AA00}$9.99\n" \
											"{ffffff}Limited VIP\t{00AA00}$7.00\n" \
											"{ffffff}Ultimate VIP\t{00AA00}$12.99\n" \
											"{ffffff}Legendary VIP\t{00AA00}$19.99\n" \
											"{ffffff}Medium House\t{00AA00}$14.99\n" \
											"{ffffff}Large House\t{00AA00}$14.99\n" \
											"{ffffff}Custom House\t{00AA00}$19.99\n" \
											"{ffffff}Small Land\t{00AA00}$15.99\n" \
											"{ffffff}Medium Land\t{00AA00}$20.99\n" \
											"{ffffff}Large Land\t{00AA00}$25.99\n" \
											"{ffffff}Property Move\t{00AA00}$4.99\n" \
											"{ffffff}Custom Tag\t{00AA00}$7.99\n" \
											"{ffffff}Custom Toy\t{00AA00}$7.99", shopstring);
   	Dialog_Show(playerid, USD_SHOP, DIALOG_STYLE_TABLIST_HEADERS, titlestring, shopstring, "Purchase", "Cancel");
	return 1;
}

Dialog:USD_SHOP(playerid, response, listitem, inputtext[])
{
	if(PlayerInfo[playerid][playerUSD] == 0)
	{
	    return 0;
	}

	if(response)
	{
	    switch(listitem)
	    {
			case 0:
			{
			    if(PlayerInfo[playerid][playerUSD] < 15)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				//biz
				PlayerInfo[playerid][playerUSD] -= 15;
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Shop System', NOW(), 'Business (AnyType)')", PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased Business in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased a Business, contact a {ff0000}Dynamic Admin{ffffff} to set it up.");

			}
			case 1:
			{
			    if(PlayerInfo[playerid][playerUSD] < 12)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				PlayerInfo[playerid][playerUSD] -= 12;
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Shop System', NOW(), 'Repair Point')", PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased Entrance in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased a Repair Point, contact a {ff0000}Dynamic Admin{ffffff} to set it up.");

			}
			case 2:
			{
			    if(PlayerInfo[playerid][playerUSD] < 9)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				PlayerInfo[playerid][playerUSD] -= 9;
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Shop System', NOW(), 'Entrance')", PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased Entrance in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased a Dynamic Entrance, contact a {ff0000}Dynamic Admin{ffffff} to set it up.");

			}
			case 3:
			{
			    if(PlayerInfo[playerid][playerUSD] < 36)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				PlayerInfo[playerid][playerUSD] -= 36;
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Shop System', NOW(), 'Custom Interior')", PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased Custom Interior in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased a Custom Interior, contact a {ff0000}Dynamic Admin{ffffff} to set it up.");

			}
			case 4:
			{
			    if(PlayerInfo[playerid][playerUSD] < 10)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				PlayerInfo[playerid][playerUSD] -= 10;
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Shop System', NOW(), 'Restricted Vehicle')", PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased Restricted Vehicle in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased a Restricted Vehicle, contact a {ff0000}Dynamic Admin{ffffff} to receive it.");

			}
			case 5:
			{
			    if(PlayerInfo[playerid][playerUSD] < 7)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				new days = 30;
				PlayerInfo[playerid][pVIPPackage] = 1;
				PlayerInfo[playerid][pVIPTime] = gettime() + (days * 86400);
				PlayerInfo[playerid][pVIPCooldown] = 0;
				PlayerInfo[playerid][playerUSD] -= 7;
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased Limited VIP in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased Silver VIP, {ff0000}/vipinfo{ffffff} for more details.");

			}
			case 6:
			{
			    if(PlayerInfo[playerid][playerUSD] < 13)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				new days = 30;
				PlayerInfo[playerid][pVIPPackage] = 2;
				PlayerInfo[playerid][pVIPTime] = gettime() + (days * 86400);
				PlayerInfo[playerid][pVIPCooldown] = 0;
				PlayerInfo[playerid][playerUSD] -= 13;
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased Ultimate VIP in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased Ultimate VIP, {ff0000}/vipinfo{ffffff} for more details.");

			}
			case 7:
			{
			    if(PlayerInfo[playerid][playerUSD] < 20)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				new days = 30;
				PlayerInfo[playerid][pVIPPackage] = 3;
				PlayerInfo[playerid][pVIPTime] = gettime() + (days * 86400);
				PlayerInfo[playerid][pVIPCooldown] = 0;
				PlayerInfo[playerid][playerUSD] -= 20;
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased Legendary VIP in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased Legendary VIP, {ff0000}/vipinfo{ffffff} for more details.");

			}
			case 8:
			{
			    if(PlayerInfo[playerid][playerUSD] < 15)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Shop System', NOW(), 'Medium House')", PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);
				PlayerInfo[playerid][playerUSD] -= 15;
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased a Medium house in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased a Medium House, contact a {ff0000}Dynamic Admin{ffffff} to set it up.");

			}
			case 9:
			{
			    if(PlayerInfo[playerid][playerUSD] < 15)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Shop System', NOW(), 'Large House')", PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);
				PlayerInfo[playerid][playerUSD] -= 15;
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased a Large House in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased a Large House, contact a {ff0000}Dynamic Admin{ffffff} to receive it.");

			}
			case 10:
			{
			    if(PlayerInfo[playerid][playerUSD] < 20)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				PlayerInfo[playerid][playerUSD] -= 20;
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Shop System', NOW(), 'Custom House')", PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased a Custom House in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased a Custom House, contact a {ff0000}Dynamic Admin{ffffff} to receive it.");

			}
			case 11:
			{
			    if(PlayerInfo[playerid][playerUSD] < 16)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Shop System', NOW(), 'Small Land')", PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);
				PlayerInfo[playerid][playerUSD] -= 16;
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased a small land in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased a Small Land, please contact a {ff0000}Dynamic Admin{ffffff}.");

			}
			case 12:
			{
			    if(PlayerInfo[playerid][playerUSD] < 21)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Shop System', NOW(), 'Medium Land')", PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);
				PlayerInfo[playerid][playerUSD] -= 21;
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased a medium land in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased a Medium Land, please contact a {ff0000}Dynamic Admin{ffffff}.");

			}
			case 13:
			{
			    if(PlayerInfo[playerid][playerUSD] < 26)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Shop System', NOW(), 'Large Land')", PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);
				PlayerInfo[playerid][playerUSD] -= 26;
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased a large land in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased a Large Land, please contact a {ff0000}Dynamic Admin{ffffff}.");

			}
			case 14:
			{
			    if(PlayerInfo[playerid][playerUSD] < 5)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Shop System', NOW(), 'Property Move')", PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);
				PlayerInfo[playerid][playerUSD] -= 5;
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased a property move in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased a property move, please contact a {ff0000}Dynamic Admin{ffffff}.");
			}
			case 15:
			{
			    if(PlayerInfo[playerid][playerUSD] < 8)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Shop System', NOW(), 'Custom Tag')", PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);
				PlayerInfo[playerid][playerUSD] -= 8;
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased a property move in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased a custom tag, please contact a {ff0000}Dynamic Admin{ffffff}.");
			}
			case 16:
			{
			    if(PlayerInfo[playerid][playerUSD] < 8)
			    {
			        return SendClientMessage(playerid, COLOR_GREY, "You don't have enough USD to purchase this item.");
			    }
				mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO flags VALUES(null, %i, 'Shop System', NOW(), 'Custom Toy')", PlayerInfo[playerid][pID]);
				mysql_tquery(connectionID, queryBuffer);
				PlayerInfo[playerid][playerUSD] -= 8;
				SendAdminMessage(COLOR_YELLOW, "AdmCMD: %s has purchased a property move in the shop.", GetPlayerRPName(playerid));
				SendClientMessageEx(playerid, COLOR_GREEN, "UL-RP:{ffffff} You've succesfully puchased a Custom Toy, please contact a {ff0000}Dynamic Admin{ffffff}.");
			}
	    }
	}
	return 1;
}
