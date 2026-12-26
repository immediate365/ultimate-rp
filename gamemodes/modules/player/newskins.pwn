#include <YSI_Coding\y_hooks>

new 
    PlayerText:SK0[MAX_PLAYERS], 
    PlayerText:SK1[MAX_PLAYERS], 
    PlayerText:SK2[MAX_PLAYERS], 
    PlayerText:SK3[MAX_PLAYERS],
    PlayerText:SK5[MAX_PLAYERS], 
    PlayerText:SK6[MAX_PLAYERS], 
    PlayerText:SK7[MAX_PLAYERS],
    PlayerText:SK8[MAX_PLAYERS], 
    PlayerText:SK9[MAX_PLAYERS], 
    PlayerText:SK10[MAX_PLAYERS],
    PlayerText:SK11[MAX_PLAYERS],
    PlayerText:SK12[MAX_PLAYERS],
    PlayerText:SK13[MAX_PLAYERS], 
    PlayerText:SK14[MAX_PLAYERS], 
    PlayerText:SK15[MAX_PLAYERS],
    PlayerText:SK16[MAX_PLAYERS],
    PlayerText:SK17[MAX_PLAYERS], 
    PlayerText:SK18[MAX_PLAYERS], 
    PlayerText:SK19[MAX_PLAYERS]
;

LoadPlayerSkins(playerid) {
    SK0[playerid] = CreatePlayerTextDraw(playerid,466.000000, 222.000000, "_");
    PlayerTextDrawBackgroundColor(playerid,SK0[playerid], 0);
    PlayerTextDrawFont(playerid,SK0[playerid], 1);
    PlayerTextDrawLetterSize(playerid,SK0[playerid], 0.500000, 23.800003);
    PlayerTextDrawColor(playerid,SK0[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK0[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK0[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK0[playerid], 1);
    PlayerTextDrawUseBox(playerid,SK0[playerid], 1);
    PlayerTextDrawBoxColor(playerid,SK0[playerid], 155);
    PlayerTextDrawTextSize(playerid,SK0[playerid], 148.000000, 60.000000);
    PlayerTextDrawSetSelectable(playerid,SK0[playerid], 0);

    SK1[playerid] = CreatePlayerTextDraw(playerid,189.000000, 294.000000, "Slot: 1~n~Skin ID: 271~n~Slot Available: Yes");
    PlayerTextDrawAlignment(playerid,SK1[playerid], 2);
    PlayerTextDrawBackgroundColor(playerid,SK1[playerid], 200);
    PlayerTextDrawFont(playerid,SK1[playerid], 2);
    PlayerTextDrawLetterSize(playerid,SK1[playerid], 0.160000, 0.899999);
    PlayerTextDrawColor(playerid,SK1[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK1[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK1[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK1[playerid], 1);
    PlayerTextDrawSetSelectable(playerid,SK1[playerid], 0);

    SK2[playerid] = CreatePlayerTextDraw(playerid,457.000000, 213.000000, "LD_BEAT:cross");
    PlayerTextDrawBackgroundColor(playerid,SK2[playerid], 0);
    PlayerTextDrawFont(playerid,SK2[playerid], 4);
    PlayerTextDrawLetterSize(playerid,SK2[playerid], 0.500000, 1.000000);
    PlayerTextDrawColor(playerid,SK2[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK2[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK2[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK2[playerid], 1);
    PlayerTextDrawUseBox(playerid,SK2[playerid], 1);
    PlayerTextDrawBoxColor(playerid,SK2[playerid], 0);
    PlayerTextDrawTextSize(playerid,SK2[playerid], 14.000000, 14.000000);
    PlayerTextDrawSetSelectable(playerid,SK2[playerid], 1);

    SK3[playerid] = CreatePlayerTextDraw(playerid,144.000000, 227.000000, "211");
    PlayerTextDrawBackgroundColor(playerid,SK3[playerid], 0);
    PlayerTextDrawFont(playerid,SK3[playerid], 5);
    PlayerTextDrawLetterSize(playerid,SK3[playerid], 0.500000, 1.000000);
    PlayerTextDrawColor(playerid,SK3[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK3[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK3[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK3[playerid], 1);
    PlayerTextDrawUseBox(playerid,SK3[playerid], 1);
    PlayerTextDrawBoxColor(playerid,SK3[playerid], 0);
    PlayerTextDrawTextSize(playerid,SK3[playerid], 89.000000, 66.000000);
    PlayerTextDrawSetPreviewModel(playerid, SK3[playerid], 271);
    PlayerTextDrawSetPreviewRot(playerid, SK3[playerid], 0.000000, 0.000000, 0.000000, 1.000000);
    PlayerTextDrawSetSelectable(playerid,SK3[playerid], 1);

    SK5[playerid] = CreatePlayerTextDraw(playerid,223.000000, 227.000000, "211");
    PlayerTextDrawBackgroundColor(playerid,SK5[playerid], 0);
    PlayerTextDrawFont(playerid,SK5[playerid], 5);
    PlayerTextDrawLetterSize(playerid,SK5[playerid], 0.500000, 1.000000);
    PlayerTextDrawColor(playerid,SK5[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK5[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK5[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK5[playerid], 1);
    PlayerTextDrawUseBox(playerid,SK5[playerid], 1);
    PlayerTextDrawBoxColor(playerid,SK5[playerid], 0);
    PlayerTextDrawTextSize(playerid,SK5[playerid], 89.000000, 66.000000);
    PlayerTextDrawSetPreviewModel(playerid, SK5[playerid], 271);
    PlayerTextDrawSetPreviewRot(playerid, SK5[playerid], 0.000000, 0.000000, 0.000000, 1.000000);
    PlayerTextDrawSetSelectable(playerid,SK5[playerid], 1);

    SK6[playerid] = CreatePlayerTextDraw(playerid,268.000000, 294.000000, "Slot: 2~n~Skin ID: 271~n~Slot Available: Yes");
    PlayerTextDrawAlignment(playerid,SK6[playerid], 2);
    PlayerTextDrawBackgroundColor(playerid,SK6[playerid], 200);
    PlayerTextDrawFont(playerid,SK6[playerid], 2);
    PlayerTextDrawLetterSize(playerid,SK6[playerid], 0.160000, 0.899999);
    PlayerTextDrawColor(playerid,SK6[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK6[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK6[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK6[playerid], 1);
    PlayerTextDrawSetSelectable(playerid,SK6[playerid], 0);

    SK7[playerid] = CreatePlayerTextDraw(playerid,301.000000, 227.000000, "211");
    PlayerTextDrawBackgroundColor(playerid,SK7[playerid], 0);
    PlayerTextDrawFont(playerid,SK7[playerid], 5);
    PlayerTextDrawLetterSize(playerid,SK7[playerid], 0.500000, 1.000000);
    PlayerTextDrawColor(playerid,SK7[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK7[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK7[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK7[playerid], 1);
    PlayerTextDrawUseBox(playerid,SK7[playerid], 1);
    PlayerTextDrawBoxColor(playerid,SK7[playerid], 0);
    PlayerTextDrawTextSize(playerid,SK7[playerid], 89.000000, 66.000000);
    PlayerTextDrawSetPreviewModel(playerid, SK7[playerid], 271);
    PlayerTextDrawSetPreviewRot(playerid, SK7[playerid], 0.000000, 0.000000, 0.000000, 1.000000);
    PlayerTextDrawSetSelectable(playerid,SK7[playerid], 1);

    SK8[playerid] = CreatePlayerTextDraw(playerid,347.000000, 294.000000, "Slot: 3~n~Skin ID: 271~n~Slot Available: Yes");
    PlayerTextDrawAlignment(playerid,SK8[playerid], 2);
    PlayerTextDrawBackgroundColor(playerid,SK8[playerid], 200);
    PlayerTextDrawFont(playerid,SK8[playerid], 2);
    PlayerTextDrawLetterSize(playerid,SK8[playerid], 0.160000, 0.899999);
    PlayerTextDrawColor(playerid,SK8[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK8[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK8[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK8[playerid], 1);
    PlayerTextDrawSetSelectable(playerid,SK8[playerid], 0);

    SK9[playerid] = CreatePlayerTextDraw(playerid,379.000000, 227.000000, "211");
    PlayerTextDrawBackgroundColor(playerid,SK9[playerid], 0);
    PlayerTextDrawFont(playerid,SK9[playerid], 5);
    PlayerTextDrawLetterSize(playerid,SK9[playerid], 0.500000, 1.000000);
    PlayerTextDrawColor(playerid,SK9[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK9[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK9[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK9[playerid], 1);
    PlayerTextDrawUseBox(playerid,SK9[playerid], 1);
    PlayerTextDrawBoxColor(playerid,SK9[playerid], 0);
    PlayerTextDrawTextSize(playerid,SK9[playerid], 89.000000, 66.000000);
    PlayerTextDrawSetPreviewModel(playerid, SK9[playerid], 271);
    PlayerTextDrawSetPreviewRot(playerid, SK9[playerid], 0.000000, 0.000000, 0.000000, 1.000000);
    PlayerTextDrawSetSelectable(playerid,SK9[playerid], 1);

    SK10[playerid] = CreatePlayerTextDraw(playerid,425.000000, 294.000000, "Slot: 4~n~Skin ID: 271~n~Slot Available: Yes");
    PlayerTextDrawAlignment(playerid,SK10[playerid], 2);
    PlayerTextDrawBackgroundColor(playerid,SK10[playerid], 200);
    PlayerTextDrawFont(playerid,SK10[playerid], 2);
    PlayerTextDrawLetterSize(playerid,SK10[playerid], 0.160000, 0.899999);
    PlayerTextDrawColor(playerid,SK10[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK10[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK10[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK10[playerid], 1);
    PlayerTextDrawSetSelectable(playerid,SK10[playerid], 0);

    SK11[playerid] = CreatePlayerTextDraw(playerid,144.000000, 335.000000, "200");
    PlayerTextDrawBackgroundColor(playerid,SK11[playerid], 0);
    PlayerTextDrawFont(playerid,SK11[playerid], 5);
    PlayerTextDrawLetterSize(playerid,SK11[playerid], 0.500000, 1.000000);
    PlayerTextDrawColor(playerid,SK11[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK11[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK11[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK11[playerid], 1);
    PlayerTextDrawUseBox(playerid,SK11[playerid], 1);
    PlayerTextDrawBoxColor(playerid,SK11[playerid], 0);
    PlayerTextDrawTextSize(playerid,SK11[playerid], 89.000000, 66.000000);
    PlayerTextDrawSetPreviewModel(playerid, SK11[playerid], 270);
    PlayerTextDrawSetPreviewRot(playerid, SK11[playerid], 0.000000, 0.000000, 0.000000, 1.000000);
    PlayerTextDrawSetSelectable(playerid,SK11[playerid], 1);

    SK12[playerid] = CreatePlayerTextDraw(playerid,189.000000, 402.000000, "Slot: 5~n~Skin ID: 271~n~Slot Available: Yes");
    PlayerTextDrawAlignment(playerid,SK12[playerid], 2);
    PlayerTextDrawBackgroundColor(playerid,SK12[playerid], 200);
    PlayerTextDrawFont(playerid,SK12[playerid], 2);
    PlayerTextDrawLetterSize(playerid,SK12[playerid], 0.160000, 0.899999);
    PlayerTextDrawColor(playerid,SK12[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK12[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK12[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK12[playerid], 1);
    PlayerTextDrawSetSelectable(playerid,SK12[playerid], 0);

    SK13[playerid] = CreatePlayerTextDraw(playerid,223.000000, 335.000000, "211");
    PlayerTextDrawBackgroundColor(playerid,SK13[playerid], 0);
    PlayerTextDrawFont(playerid,SK13[playerid], 5);
    PlayerTextDrawLetterSize(playerid,SK13[playerid], 0.500000, 1.000000);
    PlayerTextDrawColor(playerid,SK13[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK13[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK13[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK13[playerid], 1);
    PlayerTextDrawUseBox(playerid,SK13[playerid], 1);
    PlayerTextDrawBoxColor(playerid,SK13[playerid], 0);
    PlayerTextDrawTextSize(playerid,SK13[playerid], 89.000000, 66.000000);
    PlayerTextDrawSetPreviewModel(playerid, SK13[playerid], 271);
    PlayerTextDrawSetPreviewRot(playerid, SK13[playerid], 0.000000, 0.000000, 0.000000, 1.000000);
    PlayerTextDrawSetSelectable(playerid,SK13[playerid], 1);

    SK14[playerid] = CreatePlayerTextDraw(playerid,268.000000, 402.000000, "Slot: 6~n~Skin ID: 271~n~Slot Available: Yes");
    PlayerTextDrawAlignment(playerid,SK14[playerid], 2);
    PlayerTextDrawBackgroundColor(playerid,SK14[playerid], 200);
    PlayerTextDrawFont(playerid,SK14[playerid], 2);
    PlayerTextDrawLetterSize(playerid,SK14[playerid], 0.160000, 0.899999);
    PlayerTextDrawColor(playerid,SK14[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK14[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK14[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK14[playerid], 1);
    PlayerTextDrawSetSelectable(playerid,SK14[playerid], 0);

    SK15[playerid] = CreatePlayerTextDraw(playerid,301.000000, 335.000000, "211");
    PlayerTextDrawBackgroundColor(playerid,SK15[playerid], 0);
    PlayerTextDrawFont(playerid,SK15[playerid], 5);
    PlayerTextDrawLetterSize(playerid,SK15[playerid], 0.500000, 1.000000);
    PlayerTextDrawColor(playerid,SK15[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK15[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK15[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK15[playerid], 1);
    PlayerTextDrawUseBox(playerid,SK15[playerid], 1);
    PlayerTextDrawBoxColor(playerid,SK15[playerid], 0);
    PlayerTextDrawTextSize(playerid,SK15[playerid], 89.000000, 66.000000);
    PlayerTextDrawSetPreviewModel(playerid, SK15[playerid], 271);
    PlayerTextDrawSetPreviewRot(playerid, SK15[playerid], 0.000000, 0.000000, 0.000000, 1.000000);
    PlayerTextDrawSetSelectable(playerid,SK15[playerid], 1);

    SK16[playerid] = CreatePlayerTextDraw(playerid,347.000000, 402.000000, "Slot: 7~n~Skin ID: 271~n~Slot Available: Yes");
    PlayerTextDrawAlignment(playerid,SK16[playerid], 2);
    PlayerTextDrawBackgroundColor(playerid,SK16[playerid], 200);
    PlayerTextDrawFont(playerid,SK16[playerid], 2);
    PlayerTextDrawLetterSize(playerid,SK16[playerid], 0.160000, 0.899999);
    PlayerTextDrawColor(playerid,SK16[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK16[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK16[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK16[playerid], 1);
    PlayerTextDrawSetSelectable(playerid,SK16[playerid], 0);

    SK17[playerid] = CreatePlayerTextDraw(playerid,379.000000, 335.000000, "211");
    PlayerTextDrawBackgroundColor(playerid,SK17[playerid], 0);
    PlayerTextDrawFont(playerid,SK17[playerid], 5);
    PlayerTextDrawLetterSize(playerid,SK17[playerid], 0.500000, 1.000000);
    PlayerTextDrawColor(playerid,SK17[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK17[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK17[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK17[playerid], 1);
    PlayerTextDrawUseBox(playerid,SK17[playerid], 1);
    PlayerTextDrawBoxColor(playerid,SK17[playerid], 0);
    PlayerTextDrawTextSize(playerid,SK17[playerid], 89.000000, 66.000000);
    PlayerTextDrawSetPreviewModel(playerid, SK17[playerid], 271);
    PlayerTextDrawSetPreviewRot(playerid, SK17[playerid], 0.000000, 0.000000, 0.000000, 1.000000);
    PlayerTextDrawSetSelectable(playerid,SK17[playerid], 1);

    SK18[playerid] = CreatePlayerTextDraw(playerid,425.000000, 402.000000, "Slot: 8~n~Skin ID: 271~n~Slot Available: Yes");
    PlayerTextDrawAlignment(playerid,SK18[playerid], 2);
    PlayerTextDrawBackgroundColor(playerid,SK18[playerid], 200);
    PlayerTextDrawFont(playerid,SK18[playerid], 2);
    PlayerTextDrawLetterSize(playerid,SK18[playerid], 0.160000, 0.899999);
    PlayerTextDrawColor(playerid,SK18[playerid], -1);
    PlayerTextDrawSetOutline(playerid,SK18[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK18[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK18[playerid], 1);
    PlayerTextDrawSetSelectable(playerid,SK18[playerid], 0);

    SK19[playerid] = CreatePlayerTextDraw(playerid,74.000000, 227.000000, "211");
    PlayerTextDrawBackgroundColor(playerid,SK19[playerid], 0);
    PlayerTextDrawFont(playerid,SK19[playerid], 5);
    PlayerTextDrawLetterSize(playerid,SK19[playerid], 0.500000, 1.000000);
    PlayerTextDrawColor(playerid,SK19[playerid], 255);
    PlayerTextDrawSetOutline(playerid,SK19[playerid], 0);
    PlayerTextDrawSetProportional(playerid,SK19[playerid], 1);
    PlayerTextDrawSetShadow(playerid,SK19[playerid], 1);
    PlayerTextDrawUseBox(playerid,SK19[playerid], 1);
    PlayerTextDrawBoxColor(playerid,SK19[playerid], 0);
    PlayerTextDrawTextSize(playerid,SK19[playerid], 89.000000, 66.000000);
    PlayerTextDrawSetPreviewModel(playerid, SK19[playerid], 0);
    PlayerTextDrawSetPreviewRot(playerid, SK19[playerid], 0.000000, 0.000000, 0.000000, 1.000000);
    PlayerTextDrawSetSelectable(playerid,SK19[playerid], 1);


}

CMD:myskins(playerid, params[]) return callcmd::myskin(playerid, params);
CMD:myskin(playerid, params [])
{
    new business = GetInsideBusiness(playerid);
    new factionlocker = GetNearbyLocker(playerid);
    new house = GetInsideHouse(playerid);

    if(business == -1 && house == -1 && factionlocker == -1) return SendClientMessage(playerid, COLOR_GREY, "You are not in a clothes store, your house or at your faction locker.");
    if(house != -1 && !IsHouseOwner(playerid, house)) return SendClientMessage(playerid, COLOR_GREY, "You don't own this house.");
    if(business != -1 && BusinessInfo[business][bType] != BUSINESS_CLOTHES) return SendClientMessage(playerid, COLOR_GREY, "You are not in a clothes shop.");


    PlayerInfo[playerid][pSelected] = 1;
    new string[150];
    SelectTextDraw(playerid, 0x696969AA);
    format(string, 150, "Slot: 1~n~Skin ID: %s~w~~h~~n~Slot Available: ~g~Yes", PlayerInfo[playerid][pSkins][0] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][0], 0))), PlayerTextDrawSetString(playerid, SK1[playerid], string);
    PlayerTextDrawColor(playerid, SK3[playerid], PlayerInfo[playerid][pSkins][0] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK3[playerid], PlayerInfo[playerid][pSkins][0] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK3[playerid], PlayerInfo[playerid][pSkins][0] < 0 ? (0) : (PlayerInfo[playerid][pSkins][0]));
    format(string, 150, "Slot: 2~n~Skin ID: %s~w~~h~~n~Slot Available: ~g~Yes", PlayerInfo[playerid][pSkins][1] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][1], 0))), PlayerTextDrawSetString(playerid, SK6[playerid], string);
    PlayerTextDrawColor(playerid, SK5[playerid], PlayerInfo[playerid][pSkins][1] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK5[playerid], PlayerInfo[playerid][pSkins][1] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK5[playerid], PlayerInfo[playerid][pSkins][1] < 0 ? (0) : (PlayerInfo[playerid][pSkins][1]));
    format(string, 150, "Slot: 3~n~Skin ID: %s~w~~h~~n~Slot Available: %s", PlayerInfo[playerid][pSkins][2] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][2], 0)), PlayerInfo[playerid][pSkins][2] != -2 ? ("~g~Yes") : ("~r~No")), PlayerTextDrawSetString(playerid, SK8[playerid], string);
    PlayerTextDrawColor(playerid, SK7[playerid], PlayerInfo[playerid][pSkins][2] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK7[playerid], PlayerInfo[playerid][pSkins][2] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK7[playerid], PlayerInfo[playerid][pSkins][2] < 0 ? (0) : (PlayerInfo[playerid][pSkins][2]));
    format(string, 150, "Slot: 4~n~Skin ID: %s~w~~h~~n~Slot Available: %s", PlayerInfo[playerid][pSkins][3] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][3], 0)), PlayerInfo[playerid][pSkins][3] != -2 ? ("~g~Yes") : ("~r~No")), PlayerTextDrawSetString(playerid, SK10[playerid], string);
    PlayerTextDrawColor(playerid, SK9[playerid], PlayerInfo[playerid][pSkins][3] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK9[playerid], PlayerInfo[playerid][pSkins][3] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK9[playerid], PlayerInfo[playerid][pSkins][3] < 0 ? (0) : (PlayerInfo[playerid][pSkins][3]));
    format(string, 150, "Slot: 5~n~Skin ID: %s~w~~h~~n~Slot Available: %s", PlayerInfo[playerid][pSkins][4] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][4], 0)), PlayerInfo[playerid][pSkins][4] != -2 ? ("~g~Yes") : ("~r~No")), PlayerTextDrawSetString(playerid, SK12[playerid], string);
    PlayerTextDrawColor(playerid, SK11[playerid], PlayerInfo[playerid][pSkins][4] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK11[playerid], PlayerInfo[playerid][pSkins][4] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK11[playerid], PlayerInfo[playerid][pSkins][4] < 0 ? (0) : (PlayerInfo[playerid][pSkins][4]));
    format(string, 150, "Slot: 6~n~Skin ID: %s~w~~h~~n~Slot Available: %s", PlayerInfo[playerid][pSkins][5] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][5], 0)), PlayerInfo[playerid][pSkins][5] != -2 ? ("~g~Yes") : ("~r~No")), PlayerTextDrawSetString(playerid, SK14[playerid], string);
    PlayerTextDrawColor(playerid, SK13[playerid], PlayerInfo[playerid][pSkins][5] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK13[playerid], PlayerInfo[playerid][pSkins][5] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK13[playerid], PlayerInfo[playerid][pSkins][5] < 0 ? (0) : (PlayerInfo[playerid][pSkins][5]));
    format(string, 150, "Slot: 7~n~Skin ID: %s~w~~h~~n~Slot Available: %s", PlayerInfo[playerid][pSkins][6] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][6], 0)), PlayerInfo[playerid][pSkins][6] != -2 ? ("~g~Yes") : ("~r~No")), PlayerTextDrawSetString(playerid, SK16[playerid], string);
    PlayerTextDrawColor(playerid, SK15[playerid], PlayerInfo[playerid][pSkins][6] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK15[playerid], PlayerInfo[playerid][pSkins][6] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK15[playerid], PlayerInfo[playerid][pSkins][6] < 0 ? (0) : (PlayerInfo[playerid][pSkins][6]));
    format(string, 150, "Slot: 8~n~Skin ID: %s~w~~h~~n~Slot Available: %s", PlayerInfo[playerid][pSkins][7] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][7], 0)), PlayerInfo[playerid][pSkins][7] != -2 ? ("~g~Yes") : ("~r~No")), PlayerTextDrawSetString(playerid, SK18[playerid], string);
    PlayerTextDrawColor(playerid, SK17[playerid], PlayerInfo[playerid][pSkins][7] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK17[playerid], PlayerInfo[playerid][pSkins][7] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK17[playerid], PlayerInfo[playerid][pSkins][7] < 0 ? (0) : (PlayerInfo[playerid][pSkins][7]));
    PlayerTextDrawShow(playerid, SK0[playerid]), PlayerTextDrawShow(playerid, SK1[playerid]), PlayerTextDrawShow(playerid, SK2[playerid]);
    PlayerTextDrawShow(playerid, SK3[playerid]), PlayerTextDrawShow(playerid, SK5[playerid]);
    PlayerTextDrawShow(playerid, SK6[playerid]), PlayerTextDrawShow(playerid, SK7[playerid]), PlayerTextDrawShow(playerid, SK8[playerid]);
    PlayerTextDrawShow(playerid, SK9[playerid]), PlayerTextDrawShow(playerid, SK10[playerid]), PlayerTextDrawShow(playerid, SK11[playerid]);
    PlayerTextDrawShow(playerid, SK12[playerid]), PlayerTextDrawShow(playerid, SK13[playerid]), PlayerTextDrawShow(playerid, SK14[playerid]);
    PlayerTextDrawShow(playerid, SK15[playerid]), PlayerTextDrawShow(playerid, SK16[playerid]), PlayerTextDrawShow(playerid, SK17[playerid]), PlayerTextDrawShow(playerid, SK18[playerid]);
    return 1;
}
CMD:deletemyskins(playerid, params[]) return callcmd::sellmyskin(playerid, params);
CMD:sellmyskins(playerid, params[]) return callcmd::sellmyskin(playerid, params);
CMD:sellmyskin(playerid, params [])
{
    PlayerInfo[playerid][pSelected] = 0;
    new string[150];
    SelectTextDraw(playerid, 0x696969AA);
    format(string, 150, "Slot: 1~n~Skin ID: %s~w~~h~~n~Slot Available: ~g~Yes", PlayerInfo[playerid][pSkins][0] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][0]))), PlayerTextDrawSetString(playerid, SK1[playerid], string);
    PlayerTextDrawColor(playerid, SK3[playerid], PlayerInfo[playerid][pSkins][0] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK3[playerid], PlayerInfo[playerid][pSkins][0] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK3[playerid], PlayerInfo[playerid][pSkins][0] < 0 ? (0) : (PlayerInfo[playerid][pSkins][0]));

    format(string, 150, "Slot: 2~n~Skin ID: %s~w~~h~~n~Slot Available: ~g~Yes", PlayerInfo[playerid][pSkins][1] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][1]))), PlayerTextDrawSetString(playerid, SK6[playerid], string);
    PlayerTextDrawColor(playerid, SK5[playerid], PlayerInfo[playerid][pSkins][1] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK5[playerid], PlayerInfo[playerid][pSkins][1] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK5[playerid], PlayerInfo[playerid][pSkins][1] < 0 ? (0) : (PlayerInfo[playerid][pSkins][1]));

    format(string, 150, "Slot: 3~n~Skin ID: %s~w~~h~~n~Slot Available: %s", PlayerInfo[playerid][pSkins][2] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][2])), PlayerInfo[playerid][pSkins][2] != -2 ? ("~g~Yes") : ("~r~No")), PlayerTextDrawSetString(playerid, SK8[playerid], string);
    PlayerTextDrawColor(playerid, SK7[playerid], PlayerInfo[playerid][pSkins][2] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK7[playerid], PlayerInfo[playerid][pSkins][2] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK7[playerid], PlayerInfo[playerid][pSkins][2] < 0 ? (0) : (PlayerInfo[playerid][pSkins][2]));

    format(string, 150, "Slot: 4~n~Skin ID: %s~w~~h~~n~Slot Available: %s", PlayerInfo[playerid][pSkins][3] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][3])), PlayerInfo[playerid][pSkins][3] != -2 ? ("~g~Yes") : ("~r~No")), PlayerTextDrawSetString(playerid, SK10[playerid], string);
    PlayerTextDrawColor(playerid, SK9[playerid], PlayerInfo[playerid][pSkins][3] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK9[playerid], PlayerInfo[playerid][pSkins][3] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK9[playerid], PlayerInfo[playerid][pSkins][3] < 0 ? (0) : (PlayerInfo[playerid][pSkins][3]));

    format(string, 150, "Slot: 5~n~Skin ID: %s~w~~h~~n~Slot Available: %s", PlayerInfo[playerid][pSkins][4] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][4])), PlayerInfo[playerid][pSkins][4] != -2 ? ("~g~Yes") : ("~r~No")), PlayerTextDrawSetString(playerid, SK12[playerid], string);
    PlayerTextDrawColor(playerid, SK11[playerid], PlayerInfo[playerid][pSkins][4] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK11[playerid], PlayerInfo[playerid][pSkins][4] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK11[playerid], PlayerInfo[playerid][pSkins][4] < 0 ? (0) : (PlayerInfo[playerid][pSkins][4]));

    format(string, 150, "Slot: 6~n~Skin ID: %s~w~~h~~n~Slot Available: %s", PlayerInfo[playerid][pSkins][5] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][5])), PlayerInfo[playerid][pSkins][5] != -2 ? ("~g~Yes") : ("~r~No")), PlayerTextDrawSetString(playerid, SK14[playerid], string);
    PlayerTextDrawColor(playerid, SK13[playerid], PlayerInfo[playerid][pSkins][5] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK13[playerid], PlayerInfo[playerid][pSkins][5] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK13[playerid], PlayerInfo[playerid][pSkins][5] < 0 ? (0) : (PlayerInfo[playerid][pSkins][5]));

    format(string, 150, "Slot: 7~n~Skin ID: %s~w~~h~~n~Slot Available: %s", PlayerInfo[playerid][pSkins][6] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][6])), PlayerInfo[playerid][pSkins][6] != -2 ? ("~g~Yes") : ("~r~No")), PlayerTextDrawSetString(playerid, SK16[playerid], string);
    PlayerTextDrawColor(playerid, SK15[playerid], PlayerInfo[playerid][pSkins][6] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK15[playerid], PlayerInfo[playerid][pSkins][6] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK15[playerid], PlayerInfo[playerid][pSkins][6] < 0 ? (0) : (PlayerInfo[playerid][pSkins][6]));

    format(string, 150, "Slot: 8~n~Skin ID: %s~w~~h~~n~Slot Available: %s", PlayerInfo[playerid][pSkins][7] < 0 ? ("~r~Invalid") : (FormatNumber(PlayerInfo[playerid][pSkins][7])), PlayerInfo[playerid][pSkins][7] != -2 ? ("~g~Yes") : ("~r~No")), PlayerTextDrawSetString(playerid, SK18[playerid], string);
    PlayerTextDrawColor(playerid, SK17[playerid], PlayerInfo[playerid][pSkins][7] < 0 ? (255) : (-1)), PlayerTextDrawSetSelectable(playerid,SK17[playerid], PlayerInfo[playerid][pSkins][7] < 0 ? (0) : (1)), PlayerTextDrawSetPreviewModel(playerid, SK17[playerid], PlayerInfo[playerid][pSkins][7] < 0 ? (0) : (PlayerInfo[playerid][pSkins][7]));

    PlayerTextDrawShow(playerid, SK0[playerid]), PlayerTextDrawShow(playerid, SK1[playerid]), PlayerTextDrawShow(playerid, SK2[playerid]);
    PlayerTextDrawShow(playerid, SK3[playerid]), PlayerTextDrawShow(playerid, SK5[playerid]);
    PlayerTextDrawShow(playerid, SK6[playerid]), PlayerTextDrawShow(playerid, SK7[playerid]), PlayerTextDrawShow(playerid, SK8[playerid]);
    PlayerTextDrawShow(playerid, SK9[playerid]), PlayerTextDrawShow(playerid, SK10[playerid]), PlayerTextDrawShow(playerid, SK11[playerid]);
    PlayerTextDrawShow(playerid, SK12[playerid]), PlayerTextDrawShow(playerid, SK13[playerid]), PlayerTextDrawShow(playerid, SK14[playerid]);
    PlayerTextDrawShow(playerid, SK15[playerid]), PlayerTextDrawShow(playerid, SK16[playerid]), PlayerTextDrawShow(playerid, SK17[playerid]), PlayerTextDrawShow(playerid, SK18[playerid]);
    return 1;
}

SavePlayerSkins(playerid) {
    if(PlayerInfo[playerid][pLogged]) {
        for(new i = 0; i < 8; i++) {
            mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE `users` SET `skin_%d` = %d WHERE uid = %i", i, PlayerInfo[playerid][pSkins][i], PlayerInfo[playerid][pID]);
            mysql_tquery(connectionID, queryBuffer);
        }
    }
    return 1;
}