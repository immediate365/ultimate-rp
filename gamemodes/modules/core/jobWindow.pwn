#include <YSI_Coding\y_hooks>

new attemptingJob[MAX_PLAYERS];

hook OnPlayerConnect(playerid)
{
    attemptingJob[playerid] = -1;
}

CMD:join(playerid, params[])
{
	for(new i = 0; i < sizeof(jobLocations); i ++)
	{
	    if(IsPlayerInRangeOfPoint(playerid, 3.0, jobLocations[i][jobX], jobLocations[i][jobY], jobLocations[i][jobZ]))
	    {
			attemptingJob[playerid] = i;
            return Dialog_Show(playerid, Dialog_Job_Description, DIALOG_STYLE_MSGBOX, jobLocations[i][jobName], jobDescriptions[i], "Select", "Cancel");
		}
	}

	SendClientMessage(playerid, COLOR_GREY, "You are not in range of any job icon.");
	return 1;
}



Dialog:Dialog_Job_Description(playerid, response, listitem, inputtext[])
{
    if(response)
    {
        if(attemptingJob[playerid] == -1)
        {
            return SendClientMessage(playerid, COLOR_GREY, "You are not attempting to get a job.");
        }
        if(!IsPlayerInRangeOfPoint(playerid, 3.0, jobLocations[attemptingJob[playerid]][jobX], jobLocations[attemptingJob[playerid]][jobY], jobLocations[attemptingJob[playerid]][jobZ]))
        {
            return SendClientMessage(playerid, COLOR_GREY, "You are not in range of that job icon.");
        }

        if(PlayerInfo[playerid][pJob] == JOB_NONE)
        {
            PlayerInfo[playerid][pLastJob] = gettime();
            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET job = %i, job_ts = %i WHERE uid = %i", attemptingJob[playerid], PlayerInfo[playerid][pLastJob], PlayerInfo[playerid][pID]);
            mysql_tquery(connectionID, queryBuffer);

            PlayerInfo[playerid][pJob] = attemptingJob[playerid];
            SendClientMessageEx(playerid, COLOR_AQUA, "You are now a {FF6347}%s{33CCFF}. Use /jobhelp for a list of commands related to your new job.", jobLocations[attemptingJob[playerid]][jobName]);
        }
        else if(PlayerInfo[playerid][pVIPPackage] >= 2 || PlayerInfo[playerid][pLevel] >= 25)
        {
            if(PlayerInfo[playerid][pSecondJob] != JOB_NONE)
            {
                return SendClientMessage(playerid, COLOR_GREY, "You have two jobs already. Please quit one of them before getting another one.");
            }
            if(PlayerInfo[playerid][pJob] == attemptingJob[playerid])
            {
                return SendClientMessage(playerid, COLOR_GREY, "You have this job already.");
            }

            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE users SET secondjob = %i WHERE uid = %i", attemptingJob[playerid], PlayerInfo[playerid][pID]);
            mysql_tquery(connectionID, queryBuffer);

            PlayerInfo[playerid][pSecondJob] = attemptingJob[playerid];
            SendClientMessageEx(playerid, COLOR_AQUA, "You are now a {FF6347}%s{33CCFF}. Use /jobhelp for a list of commands related to your new job.", jobLocations[attemptingJob[playerid]][jobName]);
        }
        else
        {
            SendClientMessage(playerid, COLOR_AQUA, "You already have a job. Use /quitjob first.");
        }
        attemptingJob[playerid] = -1;
        return 1;
    }
    return 1;
}