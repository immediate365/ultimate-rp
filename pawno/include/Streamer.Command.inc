CMD:streamer(playerid, params[])
{
	new op_1[32], op_2[64];
	if(sscanf(params, "s[32]S[64] ", op_1, op_2))
	{

	}
	if(!strcmp(op_1, "objects", true))
	{
		new op_3[24], op_4[24];
		if(sscanf(op_2, "s[24]S[24] ", op_3, op_4))
		{
			SendClientMessageEx(playerid, COLOR_GREY, "USAGE: /streamer [objects] (nearest/edit/delete/create)");
		}
		if(!strcmp(op_3, "nearest", true))
		{
			for(new i = 0, j = Streamer_GetUpperBound(STREAMER_TYPE_OBJECT); i <= j; i ++)
			{
	    		if(IsValidDynamicObject(i) && IsPlayerInRangeOfPoint(playerid, 100.0, o_pos[0], o_pos[1], o_pos[2]))
	    		{
				}
			}
		}
	}
}