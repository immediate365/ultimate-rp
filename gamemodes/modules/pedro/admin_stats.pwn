CMD:adminstats(playerid, params[]) {
    if(PlayerInfo[playerid][pAdmin] < 7 && !PlayerInfo[playerid][pAdminPersonnel] && !PlayerInfo[playerid][pHumanResources])
    {
        return SendClientMessage(playerid, COLOR_GREY, "You are not authorized to use this command.");
    }
    mysql_tquery(connectionID, "SELECT username, adminlevel, reports, hours FROM users WHERE adminlevel > 1", "OnListAdminStats", "i", playerid);
    return 1;
}

forward OnListAdminStats(playerid);
public OnListAdminStats(playerid) {
    new rows;
    cache_get_row_count(rows);
    if(rows) {
        new name[MAX_PLAYER_NAME], adminlevel, reports, hours;
 
        
        for(new i = 0; i < rows; i++) {
            cache_get_value_name(i, "username", name);
            cache_get_value_name_int(i, "adminlevel", adminlevel);
            cache_get_value_name_int(i, "reports", reports);
            cache_get_value_name_int(i, "hours", hours);
            SendClientMessageEx(playerid, COLOR_GREY, "Name: %s | Admin Level: %d | Total Reports: %d | Playing Hours: %d", name, adminlevel, reports, hours);
        }
    }
    return 1;
}
