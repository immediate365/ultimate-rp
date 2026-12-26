Dialog:editFurniture(playerid, response, listitem, inputtext[])
{
    if(response) {
        new objectid = PlayerInfo[playerid][pSelected];
        switch(listitem) {
            case 0:
            {
                PlayerInfo[playerid][pEditType] = EDIT_FURNITURE;
                PlayerInfo[playerid][pEditObject] = objectid;
                PlayerInfo[playerid][pFurnitureHouse] = GetInsideHouse(playerid);
                Streamer_Update(playerid);
                //EditDynamicObject(playerid, objectid);
                SetTimerEx("DelayedObjectEdit", 500, false, "ii", playerid, objectid);
                GameTextForPlayer(playerid, "~w~Editing Mode~n~~g~Click disk to save~n~~r~Press ESC to cancel", 5000, 1);
            }
            case 1:
            {
                PlayerInfo[playerid][pSelected] = objectid;
                ListFurnitureTexture(playerid);
            }
        }
    }
    return 1;
}


ListFurnitureTexture(playerid)
{
	new oid = PlayerInfo[playerid][pSelected];

	new list[256], header[64];
	format(header, sizeof(header), "You are now editing ID: %d.", PlayerInfo[playerid][pSelected]);
	format(list, sizeof(list), "Index 1: %s\nIndex 2: %s\nIndex 3: %s\n \nClear Textures", IsDynamicObjectMaterialUsed(oid, 0) ? ("{FFFF00}In Use") : ("{C3C3C3}Empty"), IsDynamicObjectMaterialUsed(oid, 1) ? ("{FFFF00}In Use") : ("{C3C3C3}Empty"), IsDynamicObjectMaterialUsed(oid, 2) ? ("{FFFF00}In Use") : ("{C3C3C3}Empty"));
	Dialog_Show(playerid, FurnitureMaterialHandler, DIALOG_STYLE_LIST, header, list, ">>", "Cancel");
	return 1;
}


Dialog:FurnitureMaterialHandler(playerid, response, listitem, inputtext[])
{
	if(!response) return 1;
	if(listitem == 4)
	{
		for(new i = 0; i != 3; i ++)
		{
			SetDynamicObjectMaterial(PlayerInfo[playerid][pSelected], i, -1, "none", "none", 0);
		}
        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE furniture SET Mat1 = 0, Mat2 = 0, Mat3 = 0, MatColor1 = 0, MatColor2 = 0, MatColor3 = 0 WHERE id = %i", 
            Streamer_GetExtraInt(PlayerInfo[playerid][pSelected], E_OBJECT_INDEX_ID));
        mysql_tquery(connectionID, queryBuffer);
	}
	SetPVarInt(playerid, "MatSlot", listitem);
	FurnitureMaterialRes
	//ShowMaterialList(playerid);
	return true;
}


Dialog:FurnTextureResources(playerid, response, listitem, inputtext[])
{
	if(!response) return 1;
	new gstr[2056], gString[256];
	format(gString, sizeof(gString), " << {F3FF02}Select Color\n");
	strcat(gstr, gString);
	for(new i = 0; i < sizeof(MaterialIDs); i++)
	{
		if(strcmp("None", MaterialIDs[i][Resource], true) == 0) continue;
		if(strcmp(inputtext, MaterialIDs[i][Resource], true) == 0)
		{
			strcat(gstr, MaterialIDs[i][Name]);
			strcat(gstr, "\n");
		}
	}
	Dialog_Show(playerid, FurnitureChangeMat, DIALOG_STYLE_LIST, "Texture List", gstr, ">>", "Cancel");
	return 1;
}

FurnitureObjectShowColorList(playerid)
{
	new list[4056], bigStr[256], gString[256];
	format(gString, sizeof(gString), " << {F3FF02}Select Texture\n");
	strcat(list, gString);
	for(new i = 0; i < sizeof(MaterialColors); i++)
	{
		if(strcmp("none", MaterialColors[i][ColorName], true) == 0) continue;
		format(bigStr, sizeof(bigStr), "%s\n", MaterialColors[i][ColorName]);
		strcat(list, bigStr);
	}
	Dialog_Show(playerid, FurnitureChangeColor, DIALOG_STYLE_LIST, "Color List", list, ">>", "Cancel");
	return 1;
}

Dialog:FurnitureChangeColor(playerid, response, listitem, inputtext[])
{
	if(!response) return 1;
	if(listitem == 0 || listitem == 1) return FurnitureMaterialRes
    
	AttemptFurnitureObjectChange(playerid, PlayerInfo[playerid][pSelected], GetPVarInt(playerid, "MatSlot"), listitem, 2);
	return true;
}
Dialog:FurnitureChangeMat(playerid, response, listitem, inputtext[])
{
	if(!response) return 1;
	if(listitem == 0 || listitem == 1) return FurnitureObjectShowColorList(playerid);
	new t = -1;
	for(new x = 0; x < sizeof(MaterialIDs); x++)
	{
		if(strcmp(inputtext, MaterialIDs[x][Name], true) == 0)
		{
			t = x;
			break;
		}
	}
	if(t == -1) return SendClientMessage(playerid, COLOR_RED, "An error has occurred, please try it later! (DEBUG: \"ChangeMatHandler\")");
	AttemptFurnitureObjectChange(playerid, PlayerInfo[playerid][pSelected], GetPVarInt(playerid, "MatSlot"), t, 1);
	return true;
}

AttemptFurnitureObjectChange(playerid, objectid, index, list, status = 1)
{
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT Mat1, Mat2, Mat3, MatColor1, MatColor2, MatColor3 FROM furniture WHERE id = %i LIMIT 1", Streamer_GetExtraInt(objectid, E_OBJECT_INDEX_ID));
    mysql_tquery(connectionID, queryBuffer, "FurnitureObjectChange", "iiiii", playerid, objectid, index, list, status);
    return 1;
}

forward FurnitureObjectChange(playerid, objectid, index, list, status);
public FurnitureObjectChange(playerid, objectid, index, list, status)
{
    new houseid = GetInsideHouse(playerid);
    if(cache_num_rows())
    {
        new matIdx, matColorIdx;
        if(index == 0)
        {
            cache_get_value_name_int(0, "Mat1", matIdx);
            cache_get_value_name_int(0, "MatColor1", matColorIdx);
        }
        else if(index == 1)
        {
            cache_get_value_name_int(0, "Mat2", matIdx);
            cache_get_value_name_int(0, "MatColor2", matColorIdx);
        }
        else if(index == 2)
        {
            cache_get_value_name_int(0, "Mat3", matIdx);
            cache_get_value_name_int(0, "MatColor3", matColorIdx);
        }


        switch(status)
        {
            case 1:
            {
                SendClientMessage(playerid, -1, "Furniture object texture has been updated.");
                SetDynamicObjectMaterial(objectid, index, MaterialIDs[list][ModelID], MaterialIDs[list][TxdName], MaterialIDs[list][TextureName], MaterialColors[matColorIdx][ColorHex]);
                UpdateFurnitureTexture(objectid, index, list, matColorIdx);
            }
            case 2:
            {
                if(list == 0)
                {
                    SetDynamicObjectMaterial(objectid, index, -1, MaterialIDs[matIdx][TxdName], MaterialIDs[matIdx][TextureName], MaterialColors[list][ColorHex]);
                    UpdateFurnitureTexture(objectid, index, matIdx, list);
                }
                else
                {
                    new model, txd[24], texture[24], color;

                    SendClientMessage(playerid, -1, "Furniture object color has been updated.");
                    GetDynamicObjectMaterial(objectid, index, model, txd, texture, color);
                    SetDynamicObjectMaterial(objectid, index, model, txd, texture, MaterialColors[list][ColorHex]);
                    UpdateFurnitureTexture(objectid, index, matIdx, list);
                }
            }
        }            
        ReloadFurniture(objectid, HouseInfo[houseid][hLabels]);
    }
}


UpdateFurnitureTexture(objectid, index, matID, matColorID)
{
    if(index == 0)
    {
        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE furniture SET Mat1 = %i, MatColor1 = %i WHERE id = %i", 
            matID, matColorID, Streamer_GetExtraInt(objectid, E_OBJECT_INDEX_ID)
        );
        mysql_tquery(connectionID, queryBuffer);
    }
    else if(index == 1)
    {
        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE furniture SET Mat2 = %i, MatColor2 = %i WHERE id = %i", 
            matID, matColorID, Streamer_GetExtraInt(objectid, E_OBJECT_INDEX_ID)
        );
        mysql_tquery(connectionID, queryBuffer);
    }
    else if(index == 2)
    {
        mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE furniture SET Mat3 = %i, MatColor3 = %i WHERE id = %i", 
            matID, matColorID, Streamer_GetExtraInt(objectid, E_OBJECT_INDEX_ID)
        );
        mysql_tquery(connectionID, queryBuffer);
    }

    return 1;
}