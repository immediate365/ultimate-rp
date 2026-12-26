#include <YSI_Coding\y_hooks>

/*
CREATE TABLE `propertyqueue` (
	`id` INT NOT NULL AUTO_INCREMENT,
    `uid` INT,
    `type` INT,
	`eposx` FLOAT,
	`eposy` FLOAT,
	`eposz` FLOAT,
    `eposa` FLOAT,
	`internalid` INT,
    `approvedby` INT DEFAULT -1,
    `datetime` DATETIME,
	PRIMARY KEY (`id`)
);

CREATE TABLE `financing` (
	`id` INT NOT NULL AUTO_INCREMENT,
    `uid` INT,
    `type` INT,
    `property_id` INT,
    `queue_id` INT,
    `weeklyamount` INT,
    `lastpayment` TIMESTAMP,
    `weeksleft` INT,
    `amountdue` INT,
    `datetime` DATETIME,
	PRIMARY KEY (`id`)
);

CREATE TABLE `log_finance` LIKE `log_admin`;
*/

// header

forward ListPropertyQueue(playerid);
forward OnPropertyQueue(playerid);
forward LoadPropertyDetails(playerid);
forward LocateUserById(playerid);

enum fiTypes {
    FIN_NONE = -1,

    FIN_S_HOUSE,
    FIN_M_HOUSE,
    FIN_L_HOUSE,

    FIN_S_GARAGE,
    FIN_M_GARAGE,
    FIN_L_GARAGE,

    FIN_RESTAURANT,
    FIN_GYMNASIUM,
    FIN_CLUBBAR,
    FIN_SEXSHOP,
    FIN_CLOTHING,
    FIN_247STORE,
    FIN_GUNSHOP,
    FIN_TOOLSHOP,
    FIN_ADSTORE
};

enum fiStates {
    NotStarted,
    SelExterior,
    SelInterior,
    ConfirmBank
};

enum E_Finance {
    fiTypes: fiType,
    fiStates: fiState,
    Float: fiExtPosX,
    Float: fiExtPosY,
    Float: fiExtPosZ,
    Float: fiExtAngle,
    fiInternalID,
};

new financingProperty[MAX_PLAYERS][E_Finance];

enum E_PropertyDesc {
    PropertyName[64],
    PropertyAP,
    PropertyCost,
};

#define PAYMENT_WEEKS 8

new const PropertyInfo[][E_PropertyDesc] = {
    {"Small House", 50, 34375},
    {"Medium House", 120, 61250},
    {"Large House", 180, 137500},

    {"Small Garage", 75, 3750},
    {"Medium Garage", 85, 8125},
    {"Large Garage", 95, 16250},

    {"Restaurant", 200, 62500},
    {"Gymnasium", 200, 67500},
    {"Club/Bar", 200, 70000},
    {"Sex Shop", 200, 75000},
    {"Clothing Store", 200, 80000},
    {"24/7 Covenient Store", 200, 112500},
    {"AmmuNation", 200, 125000},
    {"Tool Shop", 200, 137500},
    {"Advertisement Store", 200, 162500}
};

enum eFinanceInts {
    fiTypes:fi_Type,
    fi_Name[40],
    fi_InteriorID,
    Float: fi_PosX,
    Float: fi_PosY,
    Float: fi_PosZ,
    Float: fi_Angle,
};

new const financeInteriors[][eFinanceInts] = {
    {FIN_S_HOUSE, "Apartment", 1,  244.1997, 305.0676, 999.1484, 270.2194},
	{FIN_S_HOUSE, "Apartment", 2,  1434.0806, -1832.7854, 1313.5573, 270.0000},
	{FIN_S_HOUSE, "Apartment", 10, 2259.7649, -1135.8751, 1050.6328, 270.0000},
	{FIN_S_HOUSE, "Apartment", 8,  2008.8319, -1698.8461, 1165.7001, 90.0000},
	{FIN_S_HOUSE, "Apartment", 5,  2233.6501, -1114.7767, 1050.8828, 0.0000},
	{FIN_S_HOUSE, "Apartment", 1,  2217.9814, -1076.2471, 1050.4844, 90.0000},
	{FIN_S_HOUSE, "Low Class", 9,  1178.3398, -419.0833, 1234.7045, 180.0000},

	{FIN_M_HOUSE, "Low Class", 3,  828.6323, -1014.0038, 799.9664, 270.0000},
	{FIN_M_HOUSE, "Low Class",  5,  1320.1091, -167.6174, 1088.0741, 90.0000},
	{FIN_M_HOUSE, "Medium Class", 3,  1363.7614, -2145.6965, 1050.5886, 0.0000},
	{FIN_M_HOUSE, "Medium Class", 5,  2654.4524, -1023.7827, 929.9266, 180.0000},

	{FIN_L_HOUSE, "Medium Class", 11, 2184.1011, -1130.3905, 1128.7655, 270.0000},
	{FIN_L_HOUSE, "Upper Class", 10, 2269.9143, -1210.5028, 1047.5625, 90.0000},
	{FIN_L_HOUSE, "Upper Class", 6,  1749.6356, -1822.4457, 1000.3405, 0.0000},
	{FIN_L_HOUSE, "Upper Class", 12, 2324.3862, -1148.8784, 1050.7101, 0.0000},

    {FIN_S_GARAGE, "Small", 1,  1521.2797, -1639.7163, 1124.5045, 180.0000},
	{FIN_M_GARAGE, "Medium", 2,  1520.6278, -1639.7173, 1374.5045, 180.0000},
	{FIN_L_GARAGE, "Large",  3,  1672.8816, -2363.5818, 1535.4829, 90.0000},

    {FIN_247STORE, "Supermarket", 6, -27.4377, -57.6114, 1003.5469, 0.0000},
	{FIN_GUNSHOP, "Gun Shop", 6, 316.2873, -169.6470, 999.6010, 0.0000},
	{FIN_CLOTHING, "Clothes Shop",14, 204.3860, -168.4586, 1000.5234, 0.0000},
	{FIN_GYMNASIUM, "Gym", 7, 773.7802, -78.2581, 1000.6619, 0.0000},
	{FIN_RESTAURANT, "Restaurant", 10, 363.3276, -74.6505, 1001.5078, 315.0000},
	{FIN_ADSTORE, "Advertisement Agency", 3,  834.1517, 7.4096, 1004.1870, 90.0000},
	{FIN_CLUBBAR, "Club/Bar", 11, 501.8694, -68.0046, 998.7578, 179.6117},
	{FIN_TOOLSHOP, "Tool Shop", 6, -2240.6992, 128.3009, 1035.4141, 270.0000},
	{FIN_SEXSHOP, "Sex Shop", 3, -100.2413, -24.9332, 1000.7188, 0.0000}
};

// implemenation
stock Fi_ResetLocalVariables(playerid)
{
    financingProperty[playerid][fiType] = FIN_NONE;
    financingProperty[playerid][fiState] = fiStates: NotStarted; 
    financingProperty[playerid][fiInternalID] = -1;
    financingProperty[playerid][fiExtPosX] = 0.0;
    financingProperty[playerid][fiExtPosY] = 0.0;
    financingProperty[playerid][fiExtPosZ] = 0.0;
    financingProperty[playerid][fiExtAngle] = 0.0;
    financingProperty[playerid][fiInternalID] = -1;
}
hook OnPlayerConnect(playerid)
{
    Fi_ResetLocalVariables(playerid);
    Fi_ResetAdmin(playerid);
    return 1;
}

stock propertyType(fiTypes: type)
{   
    new ptName[64] = "None";

    if(type != FIN_NONE)
    {
        strcpy(ptName, PropertyInfo[_:type][PropertyName]);
    }
    return ptName;
}

CMD:finance(playerid, params[])
{
    if(!IsPlayerInRangeOfPoint(playerid, 10.0, 1667.4260, -972.6691, 683.6873))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not in range of the bank.");
	}
    if(financingProperty[playerid][fiState] != NotStarted || financingProperty[playerid][fiType] != FIN_NONE)
    {
        return SendClientMessage(playerid, COLOR_GREY, "You are already financing a property. Please use /cancelfinance first.");
    }
    new string[1024] = "Type\tAP Cost\tPayments";

    for(new i = 0; i < sizeof(PropertyInfo); i++)
    {
        format(string, sizeof(string), "%s\n%s\t%i\t%s/week", string, PropertyInfo[i][PropertyName], PropertyInfo[i][PropertyAP], FormatNumber(PropertyInfo[i][PropertyCost]));
    }
    Dialog_Show(playerid, FinanceProperty, DIALOG_STYLE_TABLIST_HEADERS, "Select a property to finance:", string, "Select", "Close");
    return 1;
}

Dialog:FinanceProperty(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new downpayment = PAYMENT_WEEKS*PropertyInfo[fiTypes:listitem][PropertyCost] / 10;

        if(PlayerInfo[playerid][pCash] < downpayment)
            return SendClientMessageEx(playerid, COLOR_GREY, "You need atleast %s in hand for the down payment.", FormatNumber(downpayment));

        if(PlayerInfo[playerid][pAssetPoints] < PropertyInfo[fiTypes:listitem][PropertyAP])
            return SendClientMessageEx(playerid, COLOR_GREY, "You need atleast %i asset points to buy this property.", PropertyInfo[fiTypes:listitem][PropertyAP]);

        financingProperty[playerid][fiType] = fiTypes:listitem;
        financingProperty[playerid][fiState] = SelExterior;

        SendClientMessageEx(playerid, COLOR_GREEN, "You have selected to finance a %s.", propertyType(fiTypes:listitem));
        SendClientMessage(playerid, COLOR_WHITE, "Next, please head to a location and confirm your exterior entrance. (use /fmarkexterior)");
        SendClientMessage(playerid, COLOR_WHITE, "Your exterior must be in virtual world 0 and not near any other properties.");
        SendClientMessage(playerid, COLOR_GREY, "If you wish to cancel financing at any time please use /cancelfinance.");

        financingProperty[playerid][fiState] = SelExterior;
    }
    return 1;
}

CMD:fmarkexterior(playerid, params[])
{
    if(financingProperty[playerid][fiState] == NotStarted || financingProperty[playerid][fiType] == FIN_NONE)
        return SendClientMessage(playerid, COLOR_GREY, "You are not financing a property at this time.");
    if(GetPlayerVirtualWorld(playerid) != 0)
       return SendClientMessage(playerid, COLOR_GREY, "You are currently inside another interior. You must be in virtual world 0.");
    if(financingProperty[playerid][fiState] != SelExterior)
        return SendClientMessage(playerid, COLOR_GREY, "You are not ready to select an exterior yet.");

    new id;

	if((id = GetNearbyHouse(playerid)) >= 0)
	{
	    return SendClientMessageEx(playerid, COLOR_GREY2, "You are in range of house ID %i.", id);
	}
	if((id = GetNearbyGarage(playerid)) >= 0)
	{
	    return SendClientMessageEx(playerid, COLOR_GREY2, "You are in range of garage ID %i.", id);
	}
	if((id = GetNearbyBusiness(playerid)) >= 0)
	{
	    return SendClientMessageEx(playerid, COLOR_GREY2, "You are in range of business ID %i.", id);
	}
	if((id = GetNearbyEntrance(playerid)) >= 0)
	{
	    return SendClientMessageEx(playerid, COLOR_GREY2, "You are in range of entrance ID %i.", id);
	}
	if((id = GetNearbyPoint(playerid)) >= 0)
	{
	    return SendClientMessageEx(playerid, COLOR_GREY2, "You are in range of point ID %i.", id);
	}
	if((id = GetNearbyAtm(playerid)) >= 0)
	{
		return SendClientMessageEx(playerid, COLOR_GREY2, "You are in range of atm ID %i", id);
	}
    if((id = GetClosestPayphone(playerid)) >= 0)
    {
        return SendClientMessageEx(playerid, COLOR_GREY2, "You are in range of payphone ID %i", id);
    }

    GetPlayerPos(playerid, financingProperty[playerid][fiExtPosX], financingProperty[playerid][fiExtPosY], financingProperty[playerid][fiExtPosZ]);

    SendClientMessageEx(playerid, COLOR_NAVYBLUE, "Location selected: %s! @ 3DVec: <%.2f, %.2f, %.2f>", 
         GetPlayerZoneName(playerid), financingProperty[playerid][fiExtPosX], financingProperty[playerid][fiExtPosY], financingProperty[playerid][fiExtPosZ]);

    SendClientMessage(playerid, COLOR_WHITE, "Next, please select a interior for your business. You can begin by /fselinterior.");
    SendClientMessage(playerid, COLOR_GREY, "If you wish to cancel financing at any time please use /cancelfinance.");

    financingProperty[playerid][fiState] = SelInterior;

    return 1;
}

CMD:fselinterior(playerid, params[])
{
    new string [1024] = "ID\tName";
    if(financingProperty[playerid][fiState] != SelInterior)
    {
        return SendClientMessage(playerid, COLOR_GREY, "You are not ready to select an interior yet.");
    }
    if(!IsPlayerInRangeOfPoint(playerid, 5.0, financingProperty[playerid][fiExtPosX], financingProperty[playerid][fiExtPosY], financingProperty[playerid][fiExtPosZ]))
    {
        return SendClientMessage(playerid, COLOR_GREY, "You need to be in range of proposed property's exterior.");
    }
    for(new i = 0; i < sizeof(financeInteriors); i++)
    {
        if(financeInteriors[i][fi_Type] == financingProperty[playerid][fiType])
        {
            format(string, sizeof(string), "%s\n%i\t%s", string, i, financeInteriors[i][fi_Name]);
        }
    }
    strcat(string, "\n{FF0000}Cancel");
    Dialog_Show(playerid, ShowFinanceInteiors, DIALOG_STYLE_TABLIST_HEADERS, "Choose a Interior:", string, "Select", "Close");
    return 1;
}
Dialog:ShowFinanceInteiors(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        if(!strcmp(inputtext, "Cancel", true))
        {
            if(financingProperty[playerid][fiInternalID] >= 0)
            {
                SetPlayerPos(playerid, financingProperty[playerid][fiExtPosX], financingProperty[playerid][fiExtPosY], financingProperty[playerid][fiExtPosZ]);
                SetPlayerInterior(playerid, 0);
                SetPlayerVirtualWorld(playerid, 0);
                SendClientMessage(playerid, COLOR_GREY, "Teleported you back to the exterior.");
            }
            return 1;
        }
        if(financingProperty[playerid][fiState] != SelInterior)
        {
            return SendClientMessage(playerid, COLOR_GREY, "You are not ready to select an interior yet.");
        }

        new int = strval(inputtext);
        if(0 <= int < sizeof(financeInteriors))
        {
            SetPlayerInterior(playerid, financeInteriors[int][fi_InteriorID]);
            SetFreezePos(playerid, financeInteriors[int][fi_PosX], financeInteriors[int][fi_PosY], financeInteriors[int][fi_PosZ]);
            SetPlayerFacingAngle(playerid, financeInteriors[int][fi_Angle]);
            SetPlayerVirtualWorld(playerid, Random(619653, 25321));
            financingProperty[playerid][fiInternalID] = int;
            SendClientMessageEx(playerid, COLOR_AQUA, "You have chosen the %s (%i) interior. If you are ready please head to the bank and /confirmfinance.", financeInteriors[int][fi_Name], int);
        }
    }
    return 1;
}
CMD:cancelfinance(playerid, params[])
{
    /*if(financingProperty[playerid][fiState] == NotStarted)
        return SendClientMessage(playerid, COLOR_GREY, "You are not financing a property at this time.");*/

    if(financingProperty[playerid][fiInternalID] >= 0)
    {
        SetPlayerPos(playerid, financingProperty[playerid][fiExtPosX], financingProperty[playerid][fiExtPosY], financingProperty[playerid][fiExtPosZ]);
        SetPlayerInterior(playerid, 0);
    }
    Fi_ResetLocalVariables(playerid);
    SendClientMessage(playerid, COLOR_GREY, "You are no longer financing a property.");
    return 1;
}
CMD:confirmfinance(playerid, params[])
{
    if(!IsPlayerInRangeOfPoint(playerid, 10.0, 1667.4260, -972.6691, 683.6873))
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You are not in range of the bank.");
	}
    if(financingProperty[playerid][fiState] != SelInterior || financingProperty[playerid][fiInternalID] == -1)
    {
        return SendClientMessage(playerid, COLOR_GREY, "You have not selected an interior yet.");
    }
    financingProperty[playerid][fiState] = ConfirmBank; 
    EnqueueProperty(playerid);
    Fi_ResetLocalVariables(playerid);
    SendClientMessage(playerid, COLOR_AQUA, "Your property request has been sent to Dynamic admins. It must be manually approved.");   
    SendClientMessage(playerid, COLOR_AQUA, "You do not have to be online for it to be processed.");   
    return 1;
}
stock EnqueueProperty(playerid)
{   
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO propertyqueue VALUES (null, %i, %i, %f, %f, %f, %f, %i, -1, NOW())",
        PlayerInfo[playerid][pID],
        financingProperty[playerid][fiType],
        financingProperty[playerid][fiExtPosX], financingProperty[playerid][fiExtPosY], financingProperty[playerid][fiExtPosZ], financingProperty[playerid][fiExtAngle],
        financingProperty[playerid][fiInternalID]
    );
    mysql_tquery(connectionID, queryBuffer, "OnPropertyQueue", "i", playerid);
    
    return 1;
}

public OnPropertyQueue(playerid)
{
    if(financingProperty[playerid][fiState] != ConfirmBank || financingProperty[playerid][fiType] == FIN_NONE)
        return 0;

    new sql_id = cache_insert_id();
    
    Log_Write("log_finance", "%s (uid: %i) has requested to finance a %s. [queueid: %i, int: %i, type: %i]", 
        GetPlayerRPName(playerid), PlayerInfo[playerid][pID], financeInteriors[financingProperty[playerid][fiInternalID]][fi_Name], sql_id, financeInteriors[financingProperty[playerid][fiInternalID]][fi_InteriorID], financeInteriors[financingProperty[playerid][fiInternalID]][fi_Type]);
    
    foreach(new i : Player)
    {
        if(PlayerInfo[i][pDynamicAdmin] > 0 && PlayerInfo[i][pAdmin] > 0)
        {
            SendClientMessageEx(i, COLOR_YELLOW, "[DynamicAdmin]: A new property has been added to the queue [by %s]", GetPlayerRPName(playerid));
        }
    }
    return 1;
}
stock ApproveProperty(sql_id, playerid)
{
    Log_Write("log_finance", "%s (uid: %i) has approved financing of queueID %i", GetPlayerRPName(playerid), PlayerInfo[playerid][pID], sql_id);
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE propertyqueue SET approvedby = %i WHERE id = %i", PlayerInfo[playerid][pID], sql_id);
    mysql_tquery(connectionID, queryBuffer);
    return 1;
}
stock DequeueProperty(sql_id)
{
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "DELETE FROM propertyqueue WHERE sql_id = %i", sql_id);
    mysql_tquery(connectionID, queryBuffer);
    return 1;
}
enum e_AdminProperty {
    apPage,
    apQueueID,
    Float: apExterior[4],
    apInternalID,
    apFinancerUID,
    apAction
};

new AdminProperty[MAX_PLAYERS][e_AdminProperty];

Fi_ResetAdmin(playerid)
{
    AdminProperty[playerid][apPage] = 0;
    AdminProperty[playerid][apQueueID] = -1;
    AdminProperty[playerid][apExterior][0] = 0.0;
    AdminProperty[playerid][apExterior][1] = 0.0;
    AdminProperty[playerid][apExterior][2] = 0.0;
    AdminProperty[playerid][apExterior][3] = 0.0;
    AdminProperty[playerid][apInternalID] = -1;
    AdminProperty[playerid][apFinancerUID] = -1;
    AdminProperty[playerid][apAction] = -0;
    return 1;
}

#define PROPERTY_PER_PAGE 20

CMD:propertyqueue(playerid, params[])
{
    if(!PlayerInfo[playerid][pDynamicAdmin] && PlayerInfo[playerid][pAdmin] < 7)
    {
        return SendClientMessage(playerid, COLOR_LIGHTRED, "You are not authorized to use this command.");
    }
    Fi_ResetAdmin(playerid);  
    mysql_tquery(connectionID, "SELECT * FROM propertyqueue WHERE approvedby = -1 ORDER BY datetime DESC LIMIT 20", "ListPropertyQueue", "i", playerid); // PROPERTY_PER_PAGE
    return 1;
}

public ListPropertyQueue(playerid)
{
    new rows = cache_num_rows();
    new string [1024] = "QueueID\tValue";
    for(new i = 0; i < rows; i++)
    {
        static id, internalid, Float: epos[3];

        cache_get_value_name_int(i, "id", id);
        cache_get_value_name_float(i, "eposx", epos[0]);
        cache_get_value_name_float(i, "eposy", epos[1]);
        cache_get_value_name_float(i, "eposz", epos[2]);
        cache_get_value_name_int(i, "internalid", internalid);
        if(internalid >= 0)
        {
            format(string, sizeof(string), "%s\n%i\t%s", string, id, financeInteriors[internalid][fi_Name]);
        }
    }
    if(AdminProperty[playerid][apPage] > 0)
    {
        strcat(string, "\n{FF6347}<< Go back{FFFFFF}");
    }
    if(rows == PROPERTY_PER_PAGE)
    {
        strcat(string, "\n{00AA00}>> Next page{FFFFFF}");
    }
    Dialog_Show(playerid, Admin_PropertyQueue, DIALOG_STYLE_TABLIST_HEADERS, "Select a property to review:", string, "Select", "Close");
    return 1;
}
Dialog:Admin_PropertyQueue(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        if(!PlayerInfo[playerid][pDynamicAdmin] && PlayerInfo[playerid][pAdmin] < 7)
        {
            return SendClientMessage(playerid, COLOR_LIGHTRED, "You are not authorized to use this command.");
        }        
        if(!strcmp(inputtext, ">> Next page", true))
        {
            ++AdminProperty[playerid][apPage];

            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM propertyqueue WHERE approvedby = -1 ORDER BY datetime DESC LIMIT %i, %i", 
                AdminProperty[playerid][apPage]*PROPERTY_PER_PAGE, PROPERTY_PER_PAGE);
            mysql_tquery(connectionID, queryBuffer);
        }   
        else if(!strcmp(inputtext, "<< Go back", true))
        {
            if(AdminProperty[playerid][apPage] > 0)
            {
                --AdminProperty[playerid][apPage];
            }
            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM propertyqueue WHERE approvedby = -1 ORDER BY datetime DESC LIMIT %i, %i", 
                AdminProperty[playerid][apPage]*PROPERTY_PER_PAGE, PROPERTY_PER_PAGE);
            mysql_tquery(connectionID, queryBuffer);
        }
        else
        {
            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT * FROM propertyqueue WHERE id = %i LIMIT 1", strval(inputtext));
            mysql_tquery(connectionID, queryBuffer, "LoadPropertyDetails", "i", playerid);                
        }
    }
    return 1;
}
public LoadPropertyDetails(playerid)
{
    new rows = cache_num_rows();
    if(rows > 0)
    {
        cache_get_value_name_int(0, "id", AdminProperty[playerid][apQueueID]);
        cache_get_value_name_int(0, "uid", AdminProperty[playerid][apFinancerUID]);
        cache_get_value_name_float(0, "eposx", AdminProperty[playerid][apExterior][0]);
        cache_get_value_name_float(0, "eposy", AdminProperty[playerid][apExterior][1]);
        cache_get_value_name_float(0, "eposz", AdminProperty[playerid][apExterior][2]);
        cache_get_value_name_float(0, "eposa", AdminProperty[playerid][apExterior][3]);
        cache_get_value_name_int(0, "internalid", AdminProperty[playerid][apInternalID]);  
    }
    if(AdminProperty[playerid][apInternalID] >= 0)
    {
        new string [1024];
        format(string, sizeof(string), "Queue ID: %i\nUID: %i\nGoto Exterior: %s\nView interior: %s\n{00FF00}Approve creation\n{FF0000}Deny creation", 
            AdminProperty[playerid][apQueueID], AdminProperty[playerid][apFinancerUID], GetZoneName(AdminProperty[playerid][apExterior][0], AdminProperty[playerid][apExterior][1], AdminProperty[playerid][apExterior][2]),
            financeInteriors[AdminProperty[playerid][apInternalID]][fi_Name]);
        Dialog_Show(playerid, Admin_ChooseProperty, DIALOG_STYLE_LIST, "Select a action:", string, "Select", "Close");
    }
    else {
        SendClientMessage(playerid, COLOR_GREY, "Unable to parse interior ID?");
    }
    return 1;
}

Dialog:Admin_ChooseProperty(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        static string[128];
        format(string, sizeof(string), "UID: %i\nQueue ID: %i\nInt ID: %i", AdminProperty[playerid][apFinancerUID], AdminProperty[playerid][apQueueID], AdminProperty[playerid][apInternalID]);
        switch(listitem)
        {
            case 1:
            {
                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT username FROM users WHERE uid = %i LIMIT 1", AdminProperty[playerid][apFinancerUID]);
                mysql_tquery(connectionID, queryBuffer, "LocateUserById", "i", playerid);
            }
            case 2:
            {
                SetPlayerPos(playerid, AdminProperty[playerid][apExterior][0], AdminProperty[playerid][apExterior][1], AdminProperty[playerid][apExterior][2]);
                SetPlayerVirtualWorld(playerid, 0);
                SetPlayerInterior(playerid, 0);
                SetPlayerFacingAngle(playerid, AdminProperty[playerid][apExterior][3]);
                SendClientMessageEx(playerid, COLOR_AQUA, "Teleported to queue id %i's exterior", AdminProperty[playerid][apQueueID]);
            }
            case 3:
            {
                new int = AdminProperty[playerid][apInternalID];
                SetPlayerPos(playerid, financeInteriors[int][fi_PosX], financeInteriors[int][fi_PosY], financeInteriors[int][fi_PosZ]);
                SetPlayerVirtualWorld(playerid, 12639 + playerid);
                SetPlayerInterior(playerid, financeInteriors[int][fi_InteriorID]);
                SetPlayerFacingAngle(playerid, financeInteriors[int][fi_Angle]);
                SendClientMessageEx(playerid, COLOR_AQUA, "Teleported to queue id %i's interior", AdminProperty[playerid][apQueueID]);
            }
            case 4:
            {
                AdminProperty[playerid][apAction] = 1;
                // approve
                Dialog_Show(playerid, Admin_PropertyAction, DIALOG_STYLE_INPUT, "Enter queue ID to confirm approval: ", string, "Select", "Close");
            }
            case 5:
            {
                AdminProperty[playerid][apAction] = 2;
                // deny
                Dialog_Show(playerid, Admin_PropertyAction, DIALOG_STYLE_INPUT, "Enter queue ID to confirm denial: ", string, "Select", "Close");
            }
        }
    }
    return 1;
}

Dialog:Admin_PropertyAction(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new string[32];
        new bool: created = false;
        valstr(string, AdminProperty[playerid][apQueueID]);
        if(!strcmp(inputtext, string, true))
        {
            if(AdminProperty[playerid][apAction] == 1)
            {
                ApproveProperty(AdminProperty[playerid][apQueueID], playerid);
                SendClientMessageEx(playerid, COLOR_GREY, "You have approved queue ID %i. Creating property...", AdminProperty[playerid][apQueueID]);
                new int = AdminProperty[playerid][apInternalID];
                switch(financeInteriors[int][fi_Type])
                {
                    case FIN_S_HOUSE, FIN_M_HOUSE, FIN_L_HOUSE:
                    {
                        for(new i = 0; i < MAX_HOUSES; i++)
                        {
                            if(!HouseInfo[i][hExists])
                            {
                                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO houses (type, price, pos_x, pos_y, pos_z, pos_a, int_x, int_y, int_z, int_a, interior, outsideint, outsidevw) VALUES(%i, %i, '%f', '%f', '%f', '%f', '%f', '%f', '%f', '%f', %i, %i, %i)", 
                                    int, 0, 
                                    AdminProperty[playerid][apExterior][0], AdminProperty[playerid][apExterior][1], AdminProperty[playerid][apExterior][2], AdminProperty[playerid][apExterior][3] - 180.0,
                                    financeInteriors[int][fi_PosX], financeInteriors[int][fi_PosY], financeInteriors[int][fi_PosZ], financeInteriors[int][fi_Angle], 
                                    houseInteriors[int][intID], financeInteriors[int][fi_InteriorID], trueRandom(696969)+AdminProperty[playerid][apFinancerUID]
                                );

                                mysql_tquery(connectionID, queryBuffer, "OnAdminCreateHouse", "iiiffff", playerid, i, int, AdminProperty[playerid][apExterior][0], AdminProperty[playerid][apExterior][1], AdminProperty[playerid][apExterior][2], AdminProperty[playerid][apExterior][3]);
                                SendAdminMessage(COLOR_YELLOW, "[PROPERTY-QUEUE]{FF6347} %s has approved a new house (ID: %i)", GetAdminRank1(playerid), GetPlayerRPName(playerid), i);
                                Log_Write("log_dynamic", "%s (uid: %i) has created a new house (ID: %i) [queue]", GetPlayerNameEx(playerid), PlayerInfo[playerid][pID], i);
                                created = true;
                                break;
                            }
                        }
                        if(created)
                        {
                            // Set Ownership.
                            mysql_format(connectionID, queryBuffer, sizeof queryBuffer, "SELECT username FROM users WHERE uid = %i", AdminProperty[playerid][apFinancerUID]);
                            mysql_tquery(connectionID, queryBuffer, "AP_HouseAction", "ii", AdminProperty[playerid][apFinancerUID], true);
                        }
                        else {
                            return SendClientMessage(playerid, COLOR_GREY, "No slots available to create a house.");
                        }
                    }
                    case FIN_S_GARAGE, FIN_M_GARAGE, FIN_L_GARAGE:
                    {
                        new type;
                        switch(financeInteriors[int][fi_Type])
                        {
                            case FIN_S_GARAGE:
                                type = 0;
                            case FIN_M_GARAGE:
                                type = 1;
                            case FIN_L_GARAGE:
                                type = 2; 
                        }
                        for(new i = 0; i < MAX_GARAGES; i ++)
                        {
                            if(!GarageInfo[i][gExists])
                            {
                                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO garages (type, price, pos_x, pos_y, pos_z, pos_a, exit_x, exit_y, exit_z, exit_a) VALUES(%i, %i, '%f', '%f', '%f', '%f', '%f', '%f', '%f', '%f')", 
                                    type, garageInteriors[type][intPrice], 
                                    AdminProperty[playerid][apExterior][0], AdminProperty[playerid][apExterior][1], AdminProperty[playerid][apExterior][2], AdminProperty[playerid][apExterior][3],
                                    AdminProperty[playerid][apExterior][0] - 3.0 * floatsin(-AdminProperty[playerid][apExterior][3], degrees), 
                                    AdminProperty[playerid][apExterior][1] - 3.0 * floatcos(-AdminProperty[playerid][apExterior][3], degrees), 
                                    AdminProperty[playerid][apExterior][2], 
                                    AdminProperty[playerid][apExterior][3] - 180.0
                                );
                                
                                mysql_tquery(connectionID, queryBuffer, "OnAdminCreateGarage", "iiiffff", playerid, i, type, AdminProperty[playerid][apExterior][0], AdminProperty[playerid][apExterior][1], AdminProperty[playerid][apExterior][2], AdminProperty[playerid][apExterior][3]);
                                SendAdminMessage(COLOR_YELLOW, "[PROPERTY-QUEUE]{FF6347} %s has created a new garage (ID: %i)", GetAdminRank1(playerid), GetPlayerRPName(playerid), i);
                                Log_Write("log_dynamic", "%s (uid: %i) has created a new garage (ID: %i) [queue]", GetPlayerNameEx(playerid), PlayerInfo[playerid][pID], i);
                                created = true;
                                break;
                            }
                        }
                        if(created)
                        {
                            // Set Ownership.
                            mysql_format(connectionID, queryBuffer, sizeof queryBuffer, "SELECT username FROM users WHERE uid = %i", AdminProperty[playerid][apFinancerUID]);
                            mysql_tquery(connectionID, queryBuffer, "AP_GarageAction", "ii", AdminProperty[playerid][apFinancerUID], true);
                        }
                        else {
                            return SendClientMessage(playerid, COLOR_GREY, "No slots available to create a garage.");
                        }                        
                    }
                    case FIN_RESTAURANT, FIN_GYMNASIUM, FIN_CLUBBAR, FIN_SEXSHOP, FIN_CLOTHING, FIN_247STORE, FIN_GUNSHOP, FIN_TOOLSHOP, FIN_ADSTORE:
                    {
                        new type = -1;

                        switch(financeInteriors[int][fi_Type])
                        {
                            case FIN_RESTAURANT: type = 4;
                            case FIN_GYMNASIUM: type = 3;
                            case FIN_CLUBBAR: type = 6;
                            case FIN_SEXSHOP: type = 12;
                            case FIN_CLOTHING: type = 2;
                            case FIN_247STORE: type = 0;
                            case FIN_GUNSHOP: type = 1;
                            case FIN_TOOLSHOP: type = 7; 
                            case FIN_ADSTORE: type = 5;
                        }

                        if(!(0 <= type < sizeof(bizInteriors)))
                        {
                            return SendClientMessage(playerid, COLOR_GREY, "Invalid type.");
                        }
                        if(type == 11 && PlayerInfo[playerid][pAdmin] < 8)
                        {
                            return SendClientMessage(playerid, COLOR_GREY, "You must be Server Management to approve a casino.");
                        }



                        for(new i = 0; i < MAX_BUSINESSES; i ++)
                        {
                            if(!BusinessInfo[i][bExists])
                            {
                                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO businesses (type, price, pos_x, pos_y, pos_z, pos_a, int_x, int_y, int_z, int_a, interior, outsideint, outsidevw) VALUES(%i, %i, '%f', '%f', '%f', '%f', '%f', '%f', '%f', '%f', %i, %i, %i)", 
                                    type, bizInteriors[type][intPrice], AdminProperty[playerid][apExterior][0], AdminProperty[playerid][apExterior][1], AdminProperty[playerid][apExterior][2], AdminProperty[playerid][apExterior][3] - 180.0,
                                    bizInteriors[type][intX], bizInteriors[type][intY], bizInteriors[type][intZ], 
                                    bizInteriors[type][intA], bizInteriors[type][intID], GetPlayerInterior(playerid), GetPlayerVirtualWorld(playerid));
                                mysql_tquery(connectionID, queryBuffer, "OnAdminCreateBusiness", "iiiffff", playerid, i, type, AdminProperty[playerid][apExterior][0], AdminProperty[playerid][apExterior][1], AdminProperty[playerid][apExterior][2], AdminProperty[playerid][apExterior][3]);
                                SendAdminMessage(COLOR_LIGHTRED, "> %s{FF6347} %s has created a new business (ID: %i)", GetAdminRank1(playerid), GetPlayerRPName(playerid), i);
                                Log_Write("log_dynamic", "%s (uid: %i) has created a new business (ID: %i)", GetPlayerNameEx(playerid), PlayerInfo[playerid][pID], i);
                                created = true;
                                break;
                            }
                        }
                        if(created)
                        {
                            // set ownership
                        }
                        else{
                            SendClientMessage(playerid, COLOR_GREY, "No slots available to create a business.");
                        }
                    }
                }
            }
            else if(AdminProperty[playerid][apAction] == 2)
            {
                DequeueProperty(AdminProperty[playerid][apQueueID]);
                SendClientMessageEx(playerid, COLOR_GREY, "You have denied queue ID %i. It will be removed from the queue.", AdminProperty[playerid][apQueueID]);
            }
        }
        else {
            SendClientMessage(playerid, COLOR_GREY, "queue IDs do not match.");
        }
    }
    AdminProperty[playerid][apAction] = 0;
    return 1;
}
public LocateUserById(playerid)
{
    if(cache_num_rows())
    {
        static dest[MAX_PLAYER_NAME];
        cache_get_value_index(0, 0, dest);
        SendClientMessage(playerid, COLOR_GREY, dest);
    }
    return 1;
}