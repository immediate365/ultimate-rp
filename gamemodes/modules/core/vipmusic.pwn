
static sWaitingMusic = false;
static sPlayerID = INVALID_PLAYER_ID;
static RequestsClient:musicEndpoint = RequestsClient: -1;


#define 	MUSIC_AUTH			"REDACTED"

static stock InitMusicEndpoint() 
{
    musicEndpoint = RequestsClient("http://127.0.0.1:3081", .headers = RequestHeaders("Authorization", MUSIC_AUTH));
    return 1;
}

CMD:vipmusic(playerid, params[])
{
	new link[144];
	if(!IsValidRequestsClient(musicEndpoint))
	{
		InitMusicEndpoint();
	}
	if(PlayerInfo[playerid][pVIPPackage] < 1)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You must be a donator to use this command!");
	}
	if(sscanf(params, "s[144]", link))
	{
	 	return SendClientMessage(playerid, COLOR_SYNTAX, "USAGE: /vipmusic [youtube url]");
	}
	if(PlayerInfo[playerid][pGlobalMuted])
	{
	    return SendClientMessage(playerid, COLOR_SYNTAX, "You cannot play songs while you're muted from the global channel.");
	}
	if(gettime() - gLastMusic < 300)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "Music can only be played globally every 5 minutes.");
	}
    if(sWaitingMusic) {
        return SendClientMessage(playerid, COLOR_GREY, "Already processing a URL.");
    }

    Request(musicEndpoint, "dl", HTTP_METHOD_POST, "OnMusicResponse", link, .response = RESPONSE_STRING);
	sPlayerID = playerid;
	gLastMusic = gettime();
	return 1;
}

forward OnMusicResponse(Request:id, E_HTTP_STATUS:status, data[], dataLen);
public OnMusicResponse(Request:id, E_HTTP_STATUS:status, data[], dataLen) 
{
	if(status == HTTP_STATUS_OK)
	{
		new url[128];
		format(url, sizeof url, "http://127.0.0.1:3081/fetch/%s", data);
		foreach(new i : Player)
		{
		    if(!PlayerInfo[i][pToggleMusic] && PlayerInfo[i][pStreamType] == MUSIC_NONE)
	   		{
	    		PlayAudioStreamForPlayer(i, url);
	    		SendClientMessageEx(i, COLOR_VIP, "** %s VIP %s started playback of %s", GetVIPRank(PlayerInfo[sPlayerID][pVIPPackage]), GetPlayerRPName(sPlayerID), data);
			}
		}		
    }
	else {
		SendAdminMessage(COLOR_LIGHTRED, "HTTP Request failed to fetch URL.");
    }
    sWaitingMusic = false;
	return 1;
}