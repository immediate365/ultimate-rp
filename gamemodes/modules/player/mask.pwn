HasPlayerMask(player) {
    for(new i = 0; i < MAX_PLAYER_CLOTHING; i ++)
    {
        if(ClothingInfo[playerid][i][cExists])
        {
            if(ClothingInfo[playerid][i][cAttached] && IsMaskModel(ClothingInfo[playerid][i][cModel]))
            {
                return true;
            }
        }
    }
    return false;
}

IsMaskModel(model) {
    switch(model) {
        case 1: return 1;
        default: return 0;
    }
}