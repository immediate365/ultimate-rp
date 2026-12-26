#include <YSI_Coding\y_hooks>

new 
    m_tagId[MAX_PLAYERS],
    m_PlayerTag[MAX_PLAYERS][45], 
    availableTags[MAX_PLAYERS][10][45];

hook OnPlayerConnect(playerid)
{
    m_PlayerTag[playerid][0] = EOS;

    for(new i = 0; i < 10; i ++)
        availableTags[playerid][i][0] = EOS;

    m_tagId[playerid] = -1;

    return 1;
}

ForceUpdateTag(playerid)
{
    for(new i = 0; i < sizeof(availableTags[]); i ++)
        availableTags[playerid][i][0] = EOS;

    UpdatePlayerTags(playerid);
    if(0 <= m_tagId[playerid] < sizeof(availableTags[]))
    {
        if(!isnull(availableTags[playerid][m_tagId[playerid]]))
        {
            strcpy(m_PlayerTag[playerid], availableTags[playerid][m_tagId[playerid]]);
            return 1;
        }
    }
    
    m_PlayerTag[playerid][0] = EOS;
    m_tagId[playerid] = -1;
    
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET display_tag_id = -1 WHERE uid = %i LIMIT 1", PlayerInfo[playerid][pID]);
    mysql_tquery(connectionID, queryBuffer);

    return 1;
}

UpdatePlayerTags(playerid)
{
    if(!PlayerInfo[playerid][pTogTitle] && (!isnull(PlayerInfo[playerid][pCustomTitle]) && strcmp(PlayerInfo[playerid][pCustomTitle], "None", true) != 0)) 
    {
	    new color;
		if(PlayerInfo[playerid][pCustomTColor] == -1 || PlayerInfo[playerid][pCustomTColor] == -256)
		{
	    	color = 0xC8C8C8FF;
		}
		else
		{
		    color = PlayerInfo[playerid][pCustomTColor];
		}
        
	    format(availableTags[playerid][0], sizeof(availableTags[][]), "{%06x}%s", color >>> 8, PlayerInfo[playerid][pCustomTitle]);
	}

	if(PlayerInfo[playerid][pAdmin] > 0) {
	  format(availableTags[playerid][1], sizeof(availableTags[][]), "{FF6347}%s", GetAdminRank(playerid));
	}

	if(PlayerInfo[playerid][pModerator] > 0) {
		strcpy(availableTags[playerid][2], "{FFFF00}Moderator");
	}
	if(PlayerInfo[playerid][pHelper] > 0) {
	    format(availableTags[playerid][3], sizeof(availableTags[][]), "{33CCFF}%s", GetHelperRank(playerid));
	}
	if(PlayerInfo[playerid][pVIPPackage] > 0) {
	    format(availableTags[playerid][4], sizeof(availableTags[][]), "{D909D9}%s VIP", GetVIPRank(PlayerInfo[playerid][pVIPPackage]));
	}
	if(PlayerInfo[playerid][pFormerAdmin]) {
	    strcpy(availableTags[playerid][5], "{FF69B5}Former Admin");
	}
	if(pOldSchool[playerid]) {
	    strcpy(availableTags[playerid][6], "{0BB15C}Old School");
	}
	if(PlayerInfo[playerid][pHours] >= 250) {
        strcpy(availableTags[playerid][7], "{138D75}Dedicated Player");
	}

	if(PlayerInfo[playerid][pLevel] >= 3) {
	    format(availableTags[playerid][8], sizeof(availableTags[][]), "Level %i Player", PlayerInfo[playerid][pLevel]);
	}
	else {
	    strcpy(availableTags[playerid][8], "Newbie");
	}
}
/*hook OnPlayerLogin(playerid, Cache:cache_id)
{
    cache_set_active(cache_id);
    cache_get_value_name(0, "display_tag", m_PlayerTag[playerid]);
    cache_unset_active();
    return 1;
}*/

stock GetPlayerTag(playerid)
{
    return m_PlayerTag[playerid];
}
CMD:debugtag(playerid, params[])
{
    if(PlayerInfo[playerid][pAdmin] >= 8)
    {
        SendClientMessageEx(playerid, COLOR_WHITE, "display_tag: %s (%i)", m_PlayerTag[playerid], m_tagId[playerid]);
        for(new i = 0; i < sizeof(availableTags[]); i++)
        {
            if(!isnull(availableTags[playerid][i]))
            {
                SendClientMessageEx(playerid, COLOR_WHITE, "%i\t%s", i, availableTags[playerid][i]);
            }
        }
    }
    return 1;
}

CMD:tag(playerid, params[])
{
    UpdatePlayerTags(playerid);

    new dialogStr[1024] = "ID\tTag\n";
    for(new i = 0; i < sizeof(availableTags[]); i++)
    {
        if(!isnull(availableTags[playerid][i]))
        {
            format(dialogStr, sizeof(dialogStr), "%s%i\t%s\n", dialogStr, i, availableTags[playerid][i]);
        }
    }

    Dialog_Show(playerid, SelectPlayerTag, DIALOG_STYLE_TABLIST_HEADERS, "Select your Tag", dialogStr, "Select", "Cancel");

}


Dialog:SelectPlayerTag(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        new tagId = strval(inputtext);
        if(0 <= tagId < sizeof(availableTags[]))
        {
            if(!isnull(availableTags[playerid][tagId]))
            {
                strcpy(m_PlayerTag[playerid], availableTags[playerid][tagId]);
                m_tagId[playerid] = tagId;
                SendClientMessageEx(playerid, COLOR_WHITE, "You have set your display tag to %s.", m_PlayerTag[playerid]);
                mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET display_tag_id = %i WHERE uid = %i LIMIT 1", tagId, PlayerInfo[playerid][pID]);
                mysql_tquery(connectionID, queryBuffer);
            }
            else {
                return SendClientMessage(playerid, COLOR_GREY, "Invalid tag ID specified.");
            }
        }
        else
        {
            return SendClientMessage(playerid, COLOR_GREY, "Invalid tag ID specified.");
        }
    }
    return 1;
}
