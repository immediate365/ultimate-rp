#include <YSI_Coding\Y_hooks>

#define MAX_BUSINESS_EMPLOYEE   5


enum { 
    BUSINESS_PERMISSION_NONE,
    BUSINESS_PERMISSION_MUSIC,
    BUSINESS_PERMISSION_VAULT,
    BUSINESS_PERMISSION_PRODUCTS,
    BUSINESS_PERMISSION_MATS,
    BUSINESS_PERMISSION_NAME
}

new PlayerBusinessPermission[MAX_PLAYERS][6];

/*
ShowBusinessManager(playerid, bizid) {

    if(!IsBusinessOwner(playerid, bizid)) return 0;

    new bizString[52+32], titlestring[52];
    format(titlestring, sizeof(titlestring), "%s - Business Manager", BusinessInfo[bizid][bName]);

    format(bizString, sizeof(bizString), "Manage Products\nManage Employees\nManage Vault\nTransaction Check");
    Dialog_Show(playerid, businessManager, DIALOG_STYLE_LIST, titlestring, bizString, "Select", "Close");
    PlayerInfo[playerid][pSelected] = bizid;
    return 1;
}
*/

Dialog:businessManager(playerid, response, listitem, inputtext[])
{
    
    if(!response) { PlayerInfo[playerid][pSelected] = -1; return 1; }

    if(!IsBusinessOwner(playerid, PlayerInfo[playerid][pSelected])) return 1;

    if(response) {
        switch(listitem)
        {
            case 0: //Manage Products
            {
                ShowProductManager(playerid, PlayerInfo[playerid][pSelected]);
            }
            case 1: {
                ShowEmployeeManager(playerid, PlayerInfo[playerid][pSelected]);
            }
            case 2: {
                ShowBusinessVault(playerid, PlayerInfo[playerid][pSelected]);
            }
            case 3: {
                ShowBusinessLogs(playerid, PlayerInfo[playerid][pSelected]);
            }
            default: return 1;
        }
    }
    return 1;
}

SetDefaultBusinessPrice(businessid)
{
	switch(BusinessInfo[businessid][bType])
	{
	    case BUSINESS_STORE:
	    {
			BusinessInfo[businessid][bItemPrice][0] = 50;
			BusinessInfo[businessid][bItemPrice][1] = 500;
			BusinessInfo[businessid][bItemPrice][2] = 125;
			BusinessInfo[businessid][bItemPrice][3] = 400;
			BusinessInfo[businessid][bItemPrice][4] = 200;
			BusinessInfo[businessid][bItemPrice][5] = 200;
			BusinessInfo[businessid][bItemPrice][6] = 400;
			BusinessInfo[businessid][bItemPrice][7] = 100;
			BusinessInfo[businessid][bItemPrice][8] = 79;
			BusinessInfo[businessid][bItemPrice][9] = 150;
			BusinessInfo[businessid][bItemPrice][10] = 129;
			BusinessInfo[businessid][bItemPrice][11] = 100;
			BusinessInfo[businessid][bItemPrice][12] = 750;
			BusinessInfo[businessid][bItemPrice][13] = 500;
			BusinessInfo[businessid][bItemPrice][14] = 175;
			BusinessInfo[businessid][bItemPrice][15] = 10000;
			BusinessInfo[businessid][bItemPrice][16] = 230;
			BusinessInfo[businessid][bItemPrice][17] = 1000;
		}
		case BUSINESS_GUNSHOP:
		{
			BusinessInfo[businessid][bItemPrice][0] = 1500;
			BusinessInfo[businessid][bItemPrice][1] = 2500;
			BusinessInfo[businessid][bItemPrice][2] = 3000;
			BusinessInfo[businessid][bItemPrice][3] = 3500;
			BusinessInfo[businessid][bItemPrice][4] = 4500;
			BusinessInfo[businessid][bItemPrice][5] = 5700;
			BusinessInfo[businessid][bItemPrice][6] = 6500;
		}
		case BUSINESS_RESTAURANT:
		{
			BusinessInfo[businessid][bItemPrice][0] = 50;
			BusinessInfo[businessid][bItemPrice][1] = 10;
			BusinessInfo[businessid][bItemPrice][2] = 25;
			BusinessInfo[businessid][bItemPrice][3] = 40;
			BusinessInfo[businessid][bItemPrice][4] = 45;
			BusinessInfo[businessid][bItemPrice][5] = 52;
			BusinessInfo[businessid][bItemPrice][6] = 60;
			BusinessInfo[businessid][bItemPrice][7] = 92;
			BusinessInfo[businessid][bItemPrice][8] = 120;
		}
		case BUSINESS_BARCLUB:
		{
		    BusinessInfo[businessid][bItemPrice][0] = 5;
			BusinessInfo[businessid][bItemPrice][1] = 10;
			BusinessInfo[businessid][bItemPrice][2] = 20;
			BusinessInfo[businessid][bItemPrice][3] = 35;
			BusinessInfo[businessid][bItemPrice][4] = 47;
		}
		case BUSINESS_SEX:
		{
		    BusinessInfo[businessid][bItemPrice][0] = 50;
			BusinessInfo[businessid][bItemPrice][1] = 50;
			BusinessInfo[businessid][bItemPrice][2] = 75;
			BusinessInfo[businessid][bItemPrice][3] = 75;
			BusinessInfo[businessid][bItemPrice][4] = 125;
			BusinessInfo[businessid][bItemPrice][5] = 125;
		}
		case BUSINESS_DRUGSTORE:
		{
		    BusinessInfo[businessid][bItemPrice][0] = 500;
			BusinessInfo[businessid][bItemPrice][1] = 750;
			BusinessInfo[businessid][bItemPrice][2] = 500;
		}
	}
    return 1;
}

ShowProductManager(playerid, businessid) { 

    if(businessid == -1)
	{
	    return SendClientMessageEx(playerid, COLOR_GREY, "You're not inside any business that you own.");
	}
	if(!IsBusinessOwner(playerid, businessid))
	{
	    return SendClientMessageEx(playerid, COLOR_GREY, "You're not inside any business that you own.");
	}
	new bizstring[1224];
    bizstring = "Item\tPrice";
	switch(BusinessInfo[businessid][bType])
	{
	    case BUSINESS_STORE:
	    {
			for(new i = 0; i < 17; i++) {
			    if(BusinessInfo[businessid][bItemPrice][i] <= 0) {
                    SetDefaultBusinessPrice(businessid);
			    }
			}

			format(bizstring, sizeof(bizstring), "%s\n"\
 			"Mobile phone\t%s\n"\
			"Walkie talkie\t%s\n"\
			"Cigars\t%s\n"\
			"Spraycans\t%s\n"\
			"Phonebook\t%s\n"\
			"Camera\t%s\n"\
			"MP3 player\t%s\n"\
			"Fishing rod\t%s\n"\
			"Fish bait\t%s\n"\
			"Muriatic acid\t%s\n"\
			"Baking soda\t%s\n"\
			"Pocket watch\t%s\n"\
			"GPS system\t%s\n"\
			"Gasoline can\t%s\n"\
			"Rope\t%s\n"\
			"Mask\t%s\n"\
			"Blindfold\t%s\n"\
			"Duffle Bag\t%s",
            bizstring,
			FormatNumber(BusinessInfo[businessid][bItemPrice][0]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][1]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][2]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][3]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][4]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][5]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][6]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][7]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][8]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][9]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][10]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][11]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][12]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][13]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][14]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][15]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][16]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][17]));
			Dialog_Show(playerid, DIALOG_BIZPRICE, DIALOG_STYLE_TABLIST_HEADERS, "Item Price Menu", bizstring, "Change", "Cancel");
		}
		case BUSINESS_GUNSHOP:
		{
			for(new i = 0; i < 6; i++) {
			    if(BusinessInfo[businessid][bItemPrice][i] <= 0) {
                    SetDefaultBusinessPrice(businessid);
			    }
			}
		    format(bizstring, sizeof(bizstring), "%s\n"\
			"9mm pistol\t %s\n"\
			"Shotgun\t %s\n"\
			"Rifle\t %s\n"\
			"Desert Eagle\t %s\n"\
			"Light armor\t %s\n"\
			"Medium Armor\t %s\n"\
			"Extra Vest\t %s",
            bizstring,
			FormatNumber(BusinessInfo[businessid][bItemPrice][0]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][1]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][2]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][3]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][4]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][5]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][6]));
        	Dialog_Show(playerid, DIALOG_BIZPRICE, DIALOG_STYLE_TABLIST_HEADERS, "Item Price Menu", bizstring, "Change", "Cancel");
		}

		case BUSINESS_RESTAURANT:
		{
			for(new i = 0; i < 9; i++) {
			    if(BusinessInfo[businessid][bItemPrice][i] <= 0) {
                    SetDefaultBusinessPrice(businessid);
			    }
			}
		    format(bizstring, sizeof(bizstring), "%s\n" \
			"Water\t %s\n" \
			"Sprunk\t %s\n" \
			"French fries\t %s\n" \
			"Hamburger\t %s\n" \
			"Cheeseburger\t %s\n" \
			"Mac & cheese\t %s\n" \
			"Club sandwich\t %s\n" \
			"Fish & chips\t %s\n" \
			"Pan pizza\t %s",
            bizstring,
			FormatNumber(BusinessInfo[businessid][bItemPrice][0]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][1]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][2]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][3]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][4]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][5]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][6]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][7]),
			FormatNumber(BusinessInfo[businessid][bItemPrice][8])
			);
			Dialog_Show(playerid, DIALOG_BIZPRICE, DIALOG_STYLE_TABLIST_HEADERS, "Item Price Menu", bizstring, "Change", "Cancel");
		}
		case BUSINESS_BARCLUB:
		{
			for(new i = 0; i < 5; i++) {
			    if(BusinessInfo[businessid][bItemPrice][i] <= 0) {
                    SetDefaultBusinessPrice(businessid);
			    }
			}
		    format(bizstring, sizeof(bizstring), "%s\n" \
				"Water\t %s\n" \
				"Sprunk\t %s\n" \
				"Beer\t %s\n" \
				"Wine\t %s\n" \
				"Whiskey\t %s",
                bizstring,
				FormatNumber(BusinessInfo[businessid][bItemPrice][0]),
				FormatNumber(BusinessInfo[businessid][bItemPrice][1]),
				FormatNumber(BusinessInfo[businessid][bItemPrice][2]),
				FormatNumber(BusinessInfo[businessid][bItemPrice][3]),
				FormatNumber(BusinessInfo[businessid][bItemPrice][4])
			);
            Dialog_Show(playerid, DIALOG_BIZPRICE, DIALOG_STYLE_TABLIST_HEADERS, "Item Price Menu", bizstring, "Change", "Cancel");
		}
		case BUSINESS_DRUGSTORE:
		{
			for(new i = 0; i < 3; i++) {
			    if(BusinessInfo[businessid][bItemPrice][i] <= 0) {
                    SetDefaultBusinessPrice(businessid);
			    }
			}
		    format(bizstring, sizeof(bizstring), "%s\n" \
				"Painkillers\t %s\n" \
				"Adrenaline\t %s\n" \
				"Antibiotics\t %s",
                bizstring,
				FormatNumber(BusinessInfo[businessid][bItemPrice][0]),
				FormatNumber(BusinessInfo[businessid][bItemPrice][1]),
				FormatNumber(BusinessInfo[businessid][bItemPrice][2])
			);
            Dialog_Show(playerid, DIALOG_BIZPRICE, DIALOG_STYLE_TABLIST_HEADERS, "Item Price Menu", bizstring, "Change", "Cancel");
		}
		case BUSINESS_SEX:
		{
			for(new i = 0; i < 6; i++) {
			    if(BusinessInfo[businessid][bItemPrice][i] <= 0) {
                    SetDefaultBusinessPrice(businessid);
			    }
			}
		    format(bizstring, sizeof(bizstring), "%s\n" \
				"Purple Dildo\t %s\n" \
				"Silver Dildo\t %s\n" \
				"Vibrator\t %s\n" \
				"Silver Vibrator\t %s\n" \
				"Cane Dominatrix\t %s\n" \
				"Perfumed Flowers\t %s",
                bizstring,
				FormatNumber(BusinessInfo[businessid][bItemPrice][0]),
				FormatNumber(BusinessInfo[businessid][bItemPrice][1]),
				FormatNumber(BusinessInfo[businessid][bItemPrice][2]),
				FormatNumber(BusinessInfo[businessid][bItemPrice][3]),
				FormatNumber(BusinessInfo[businessid][bItemPrice][4])
			);
            Dialog_Show(playerid, DIALOG_BIZPRICE, DIALOG_STYLE_TABLIST_HEADERS, "Item Price Menu", bizstring, "Change", "Cancel");
		}
	}
    return 1;
}

Dialog:DIALOG_BIZPRICE(playerid, response, listitem, inputtext[])
{
	if(!response)
	{
	    DeletePVar(playerid, "EditingStoreItem");
	}
	if(response)
	{
		SetPVarInt(playerid, "EditingStoreItem", listitem);
		Dialog_Show(playerid, DIALOG_FINALPRICE, DIALOG_STYLE_INPUT, "Change Item Price", "Please input the item price you would like:", "Change", "Cancel");
	}
	return 1;
}
Dialog:DIALOG_FINALPRICE(playerid, response, listitem, inputtext[])
{
    if(!response)
    {
        DeletePVar(playerid, "EditingStoreItem");
    }
	if(response)
	{
		new bizid = GetInsideBusiness(playerid);
		new iPrice = strval(inputtext), item = GetPVarInt(playerid, "EditingStoreItem");

		if (iPrice < 0 || iPrice > 50000) {
			Dialog_Show(playerid, DIALOG_FINALPRICE, DIALOG_STYLE_INPUT, "Change Item Price", "Please input the item price you would like:", "Change", "Cancel");
			return 1;
		}
		BusinessInfo[bizid][bItemPrice][item] = iPrice;
		SendClientMessageEx(playerid, COLOR_GREY, "You've successfully set item price to %s", FormatNumber(iPrice));
		UpdateBizItems(bizid);
		DeletePVar(playerid, "EditingStoreItem");
	}
	return 1;
}


UpdateBizItems(businessid)
{
	for(new i = 0; i < 17; i++)
	{
		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `businesses` SET `itemprice%d` = %d WHERE `id` = %i", i, BusinessInfo[businessid][bItemPrice][i], BusinessInfo[businessid][bID]);
		mysql_tquery(connectionID, queryBuffer);
	}
	return 1;
}


ShowBusinessVault(playerid, bizid) {
	if(!IsBusinessOwner(playerid, bizid)) return 1;
	return 1;
}


ShowEmployeeManager(playerid, bizid) {
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT uid, username FROM `users` WHERE `bizemployed`=%d", BusinessInfo[bizid][bID]);
    mysql_tquery(connectionID, queryBuffer, "OnBusinessListEmployees", "ii", playerid, bizid);
    return 1;
}

forward OnBusinessListEmployees(playerid, bizid);
public OnBusinessListEmployees(playerid, bizid) {
    new rows, name[MAX_PLAYER_NAME], string[512];
    cache_get_row_count(rows);

    string = "ID\tName";
    if(rows) {
        for(new i = 0; i < rows; i++) {

            cache_get_value_name_int(i, "uid", gListedItems[playerid][i]);
            cache_get_value_name(i, "username", name);
            format(string, sizeof(string), "%s\n%d\t%s", string, gListedItems[playerid][i], name);
        }
    }

    if(!isnull(string)) {
        Dialog_Show(playerid, businessEmployees, DIALOG_STYLE_TABLIST_HEADERS, "Business Manager - Employees", string, "Manage", "Close");
    } else { return 1; }
    return 1;
}

forward ManageBusinessEmployee(playerid, id);
public ManageBusinessEmployee(playerid, id) {

}

Dialog:businessEmployees(playerid, response, listitem, inputtext[]) {

	if(response) {
		new
			id = gListedItems[playerid][listitem],
			titlestring[74];

		PlayerInfo[playerid][pSelected] = id;
		format(titlestring, sizeof(titlestring), "Editing Employee - %d", id);
		Dialog_Show(playerid, editEmployee, DIALOG_STYLE_LIST, titlestring, "Manage Permissions\nManage Salary\nFire Employee", "Select", "Cancel", id);
	}
	return 1;
}

stock ManageSalary(playerid, id) {
	new businessid = GetInsideBusiness(playerid), target = GetPlayerOnlineByID(id);
	if(!IsBusinessOwner(playerid, businessid)) return 1;

	if(target != INVALID_PLAYER_ID) {
		if(PlayerInfo[target][pWorkingBiz] != BusinessInfo[businessid][bID]) return SendClientMessage(playerid, COLOR_GREY, "This player isn't working on your business.");

		new titlestring[MAX_PLAYER_NAME+10];
		format(titlestring, sizeof(titlestring), "Employee Payment - %s", GetPlayerRPName(target));

		PlayerInfo[playerid][pSelected] = id;
		Dialog_Show(playerid, editEmployeePayment, DIALOG_STYLE_INPUT, titlestring, "Input the payment you'd like to specify for this employee", "Submit", "Close");

	}
	return 1;
}
Dialog:editEmployeePayment(playerid, response, listitem, inputtext[]) {

	new businessid = GetInsideBusiness(playerid), target = GetPlayerOnlineByID(PlayerInfo[playerid][pSelected]);
	if(!IsBusinessOwner(playerid, businessid)) return 1;

	if(response) {
		BusinessInfo[businessid][bEmployeePayment][PlayerInfo[target][pID]] = strval(inputtext);
		SendClientMessageEx(playerid, COLOR_YELLOW, "You have successfully set the employee payment for %s to %s", GetPlayerRPName(target), FormatNumber(strval(inputtext)));
	}
	return 1;
}

stock ShowPermissionManager(playerid, id) {

	new businessid = GetInsideBusiness(playerid), permstring[500], target = GetPlayerOnlineByID(id);
	new titlestring[10+MAX_PLAYER_NAME];
	if(target != INVALID_PLAYER_ID) {
		switch(BusinessInfo[businessid][bType]) {

			case BUSINESS_BARCLUB: {
				format(permstring, sizeof(permstring), "Music Permission\t[%s]\nVault Permission\t[%s]\nName Permission\t[%s]", 
					PlayerBusinessPermission[target][BUSINESS_PERMISSION_MUSIC] == 1 ? "{00aa00}Yes{ffffff}" : "{ff0000}No{ffffff}",
					PlayerBusinessPermission[target][BUSINESS_PERMISSION_VAULT] == 1 ? "{00aa00}Yes{ffffff}" : "{ff0000}No{ffffff}",
					PlayerBusinessPermission[target][BUSINESS_PERMISSION_NAME] == 1 ? "{00aa00}Yes{ffffff}" : "{ff0000}No{ffffff}"
				);
			}
			case BUSINESS_STORE:
			{
				format(permstring, sizeof(permstring), "Products Permission\t[%s]\nVault Permission\t[%s]\nName Permission\t[%s]", 
					PlayerBusinessPermission[target][BUSINESS_PERMISSION_PRODUCTS] == 1 ? "{00aa00}Yes{ffffff}" : "{ff0000}No{ffffff}",
					PlayerBusinessPermission[target][BUSINESS_PERMISSION_VAULT] == 1 ? "{00aa00}Yes{ffffff}" : "{ff0000}No{ffffff}",
					PlayerBusinessPermission[target][BUSINESS_PERMISSION_NAME] == 1 ? "{00aa00}Yes{ffffff}" : "{ff0000}No{ffffff}"
				);
			}
			case BUSINESS_GUNSHOP:
			{
				format(permstring, sizeof(permstring), "Products Permission\t[%s]\nVault Permission\t[%s]\nName Permission\t[%s]", 
				PlayerBusinessPermission[target][BUSINESS_PERMISSION_PRODUCTS] == 1 ? "{00aa00}Yes{ffffff}" : "{ff0000}No{ffffff}",
				PlayerBusinessPermission[target][BUSINESS_PERMISSION_VAULT] == 1 ? "{00aa00}Yes{ffffff}" : "{ff0000}No{ffffff}",
				PlayerBusinessPermission[target][BUSINESS_PERMISSION_NAME] == 1 ? "{00aa00}Yes{ffffff}" : "{ff0000}No{ffffff}"
				);
			}

		}
		format(titlestring, sizeof(titlestring), "Business Permission - %s", GetPlayerRPName(target));
		Dialog_Show(playerid, editBizPerm, DIALOG_STYLE_LIST, titlestring, permstring, "Change", "Close");
	}

}

Dialog:editEmployee(playerid, response, listitem, inputtext[]) {
	if(response) {
		new id = PlayerInfo[playerid][pSelected];
		switch(listitem) {
			case 0: ShowPermissionManager(playerid, id);
			case 1: ManageSalary(playerid, id);
			case 2: FireEmployee(playerid, id, GetInsideBusiness(playerid));
			default: return 1;
		}
	}
	return 1;
}
Dialog:editBizPerm(playerid, response, listitem, inputtext[]) {
	new businessid = GetInsideBusiness(playerid), target = GetPlayerOnlineByID(PlayerInfo[playerid][pSelected]);
	if(response) {
		switch(BusinessInfo[businessid][bType]) {
			case BUSINESS_BARCLUB: {
				if(listitem == 0) {
					SetEmployeePermission(playerid, target, businessid, BUSINESS_PERMISSION_MUSIC);
				}
				else if(listitem == 1) {
					SetEmployeePermission(playerid, target, businessid, BUSINESS_PERMISSION_VAULT);
				}
				else if(listitem == 2) {
					SetEmployeePermission(playerid, target, businessid, BUSINESS_PERMISSION_NAME);

				}
			}
			case BUSINESS_STORE: {
				if(listitem == 0) {
					SetEmployeePermission(playerid, target, businessid, BUSINESS_PERMISSION_PRODUCTS);
				}
				else if(listitem == 1) {
					SetEmployeePermission(playerid, target, businessid, BUSINESS_PERMISSION_VAULT);
				}
				else if(listitem == 2) {
					SetEmployeePermission(playerid, target, businessid, BUSINESS_PERMISSION_NAME);

				}
			}
			case BUSINESS_GUNSHOP: {
				if(listitem == 0) {
					SetEmployeePermission(playerid, target, businessid, BUSINESS_PERMISSION_PRODUCTS);
				}
				else if(listitem == 1) {
					SetEmployeePermission(playerid, target, businessid, BUSINESS_PERMISSION_VAULT);
				}
				else if(listitem == 2) {
					SetEmployeePermission(playerid, target, businessid, BUSINESS_PERMISSION_NAME);
				}
			}
		}
	}
	return 1;
}



stock ShowBusinessLogs(playerid, bizid) {
	if(!IsBusinessOwner(playerid, bizid)) return 1;

	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM `business_logs` WHERE id = %d ORDER BY `date`", BusinessInfo[bizid][bID]);
	mysql_tquery(connectionID, queryBuffer, "OnPlayerCheckBusinessLogs", "i", playerid);
	return 1;
}


forward OnPlayerCheckBusinessLogs(playerid);
public OnPlayerCheckBusinessLogs(playerid) {
	new rows, date[24], desc[230];
	cache_get_row_count(rows);
	if(!rows) return SendClientMessage(playerid, COLOR_GREY, "There are no logs in this business.");
	if(rows) {
		SendClientMessage(playerid, COLOR_GREEN, "Listing business logs...");
		for(new i = 0; i < rows; i++) {
			cache_get_value_name(i, "date", date);
			cache_get_value_name(i, "description", desc);
			SendClientMessageEx(playerid, COLOR_GREEN, "> %s %s", date, desc);
		}
	}
	return 1;
}

stock FindBizEmplyeeSlot(bizid) {
	new found = -1;
	for(new i = 0; i < 5; i++) {
		if(BusinessInfo[bizid][bEmployees][i] == 0) found = i; break;
	}
	return found;
}

stock HireEmployee(playerid, target, biz) {
	if(!IsBusinessOwner(playerid, bizid)) return 1;

	new slot = FindBizEmplyeeSlot(bizid);
	if(slot != -1) {

	}
	return 1;
}

stock FireEmployee(playerid, target, biz) {
	if(!IsBusinessOwner(playerid, biz)) return 1;
	#pragma unused target
	return 1;
}
stock SetEmployeePermission(playerid, target, biz, permission) {

	if(biz == -1) return 1;

	if(target == INVALID_PLAYER_ID) return 1;

	if(!IsBusinessOwner(playerid, biz)) return 1;

	switch(permission) {
		case BUSINESS_PERMISSION_MUSIC: {
			PlayerBusinessPermission[target][BUSINESS_PERMISSION_MUSIC] = !PlayerBusinessPermission[target][BUSINESS_PERMISSION_MUSIC];
			SendClientMessageEx(playerid, COLOR_GREEN, "You have set %s music permission to %s", GetPlayerRPName(target), PlayerBusinessPermission[target][BUSINESS_PERMISSION_MUSIC] == 1 ? "Yes" : "No");
		}
		case BUSINESS_PERMISSION_VAULT: {
			PlayerBusinessPermission[target][BUSINESS_PERMISSION_VAULT] = !PlayerBusinessPermission[target][BUSINESS_PERMISSION_VAULT];
			SendClientMessageEx(playerid, COLOR_GREEN, "You have set %s vault permission to %s", GetPlayerRPName(target), PlayerBusinessPermission[target][BUSINESS_PERMISSION_VAULT] == 1 ? "Yes" : "No");
		}
		case BUSINESS_PERMISSION_NAME: {
			PlayerBusinessPermission[target][BUSINESS_PERMISSION_NAME] = !PlayerBusinessPermission[target][BUSINESS_PERMISSION_NAME];
			SendClientMessageEx(playerid, COLOR_GREEN, "You have set %s name permission to %s", GetPlayerRPName(target), PlayerBusinessPermission[target][BUSINESS_PERMISSION_NAME] == 1 ? "Yes" : "No");

		}
		case BUSINESS_PERMISSION_PRODUCTS: {
			PlayerBusinessPermission[target][BUSINESS_PERMISSION_PRODUCTS] = !PlayerBusinessPermission[target][BUSINESS_PERMISSION_PRODUCTS];
			SendClientMessageEx(playerid, COLOR_GREEN, "You have set %s products permission to %s", GetPlayerRPName(target), PlayerBusinessPermission[target][BUSINESS_PERMISSION_PRODUCTS] == 1 ? "Yes" : "No");
		}
		default: return 1;
	}
	return 1;
}

stock HasBusinessPermission(playerid, biz, which) {
	return 1;
}

/*
CMD:testbiz(playerid, params[])
{
    ShowBusinessManager(playerid, GetInsideBusiness(playerid));
    return 1;
}

CMD:bizhire(playerid, params[])
{
	new businessid = GetInsideBusiness(playerid), target;
	if(businessid == -1) return SendClientMessage(playerid, COLOR_GREY, "You must be inside a business you own to use this command.");
	if(!IsBusinessOwner(playerid, businessid)) return SendClientMessage(playerid, COLOR_GREY, "You don't own this business.");
	if(sscanf(params, "u", target)) return SendClientMessage(playerid, COLOR_SYNTAX, "Usage: /bizhire [playerid]");

	if(!IsPlayerConnected(target) || !IsPlayerInRangeOfPlayer(playerid, target, 5.0))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "The player specified is disconnected or out of range.");
	}
	if(target == playerid) //beta
	{
	    //return SendClientMessage(playerid, COLOR_GREY, "You can't hire yourself.");
	}
	//if(PlayerInfo[target][pWorkingBiz] != -1) return SendClientMessage(playerid, COLOR_GREY, "That player is already working in a business.");

	PlayerInfo[playerid][pWorkingBiz] = BusinessInfo[businessid][bID];

	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `users` SET `bizemployed` = %d WHERE uid = %d", BusinessInfo[businessid][bID], PlayerInfo[playerid][pID]);
	mysql_tquery(connectionID, queryBuffer);

	SendClientMessageEx(target, COLOR_AQUA, "** %s has offered to hire you in his business. (/accept job)", GetPlayerRPName(playerid, 1));
	SendClientMessageEx(playerid, COLOR_AQUA, "** You have sent %s a business invite offer.", GetPlayerRPName(target, 1));
	return 1;
}

*/
hook OnPlayerConnect(playerid) {
	for(new i = 0; i < 6; i++) {
		PlayerBusinessPermission[playerid][i] = 0;
	}
	return 1;
}