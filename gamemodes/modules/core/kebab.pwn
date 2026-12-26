
CMD:kebab(playerid, params[]) {
    new bizid = GetNearbyBusinessEx(playerid);

    if(bizid == -1 || BusinessInfo[bizid][bType] != BUSINESS_KEBAB)
        return SendClientMessage(playerid, COLOR_GREY, "You aren't in range of a kebab store.");

    Dialog_Show(playerid, KebabShop, DIALOG_STYLE_TABLIST_HEADERS, "Kebab Stand",
        "Item\tPrice\n" \
        "Kebab\t75$\n" \
        "Doner Kebab\t$100\n" \
        "Spicy Kebab\t$125\n" \
        "Indian Seekh Kebab\t$150\n" \
        "Kolkata Kebab\t$175",
    "Purchase", "Cancel");

    return 1;
}

Dialog:KebabShop(playerid, response, listitem, inputtext[]) 
{
    if(response)
    {
        new businessid = GetNearbyBusinessEx(playerid);
        new price;
        if(businessid == -1)
            return 0;

        if(listitem == 0) 
        {
            price = 75;
            if(PlayerInfo[playerid][pCash] < price) {
                return SendClientMessage(playerid, -1, "* You can't afford that!");
            }
    
            ApplyAnimation(playerid, "FOOD", "EAT_Chicken",4.1, 0, 1, 1, 0, 0);
            GivePlayerCash(playerid, -price);
            SendClientMessage(playerid, -1, "You have purchased a Kebab worth $75."); // SendClientMessageEx(playerid, -1, "You have purchased a Kebab worth $75");
            SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "** %s purchases a Kebab from the stand.", GetPlayerRPName(playerid));
            GivePlayerHealth(playerid, 25.0);
        }
        else if(listitem == 1) 
        {
            price = 100;
            if(PlayerInfo[playerid][pCash] < price)
                return SendClientMessage(playerid, -1, "* You can't afford that!");
            
            ApplyAnimation(playerid, "FOOD", "EAT_Chicken",4.1, 0, 1, 1, 0, 0);
            GivePlayerMoney(playerid, -price);
            SendClientMessageEx(playerid, -1, "You have purchased a Doner Kebab worth $%i.", price); // SendClientMessageEx(playerid, -1, "You have purchased a Doner Kebab worth $100");
            SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "** %s purchases a Doner Kebab from the stand.", GetPlayerRPName(playerid));
            GivePlayerHealth(playerid, 30.0);


        }
        else if(listitem == 2) 
        {
            price = 125;
            if(PlayerInfo[playerid][pCash] < price)
                return SendClientMessage(playerid, -1, "* You can't afford that!");
            
            ApplyAnimation(playerid, "FOOD", "EAT_Chicken",4.1, 0, 1, 1, 0, 0);
            GivePlayerMoney(playerid, -price);
            SendClientMessageEx(playerid, -1, "You have purchased a Spicy Kebab worth $%i.", price); // SendClientMessageEx(playerid, -1, "You have purchased a Doner Kebab worth $100");
            SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "** %s purchases a Spicy Kebab from the stand.", GetPlayerRPName(playerid));
            GivePlayerHealth(playerid, 35.0);
        }
        else if(listitem == 3) {
            price = 150;
            if(PlayerInfo[playerid][pCash] < price)
                return SendClientMessage(playerid, -1, "* You can't afford that!");
            
            ApplyAnimation(playerid, "FOOD", "EAT_Chicken",4.1, 0, 1, 1, 0, 0);
            GivePlayerMoney(playerid, -price);
            SendClientMessageEx(playerid, -1, "You have purchased a Indian Kebab worth $%i.", price); // SendClientMessageEx(playerid, -1, "You have purchased a Doner Kebab worth $100");
            SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "** %s purchases a Indian Kebab from the stand.", GetPlayerRPName(playerid));
            GivePlayerHealth(playerid, 40.0);
        }
        else if(listitem == 4) {
            price = 175;
            if(PlayerInfo[playerid][pCash] < price)
                return SendClientMessage(playerid, -1, "* You can't afford that!");
            
            ApplyAnimation(playerid, "FOOD", "EAT_Chicken",4.1, 0, 1, 1, 0, 0);
            GivePlayerMoney(playerid, -price);
            SendClientMessageEx(playerid, -1, "You have purchased a Kolkata Kebab worth $%i.", price); // SendClientMessageEx(playerid, -1, "You have purchased a Doner Kebab worth $100");
            SendProximityMessage(playerid, 20.0, COLOR_PURPLE, "** %s purchases a Kolkata Kebab from the stand.", GetPlayerRPName(playerid));
            GivePlayerHealth(playerid, 50.0);
        }   

        BusinessInfo[businessid][bCash] += price;

        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE businesses SET cash = %i WHERE id = %i", BusinessInfo[businessid][bCash], BusinessInfo[businessid][bID]);
        mysql_tquery(connectionID, queryBuffer);

    }
    return 1;
}