

	// House Lights
   	houseLights = TextDrawCreate(0.0, 0.0, "|");
    TextDrawUseBox(houseLights, 1);
    TextDrawBoxColor(houseLights, 0x000000BB);
    TextDrawTextSize(houseLights, 660.000000, 22.000000);
    TextDrawAlignment(houseLights, 0);
    TextDrawBackgroundColor(houseLights, 0x000000FF);
    TextDrawFont(houseLights, 3);
    TextDrawLetterSize(houseLights, 1.000000, 52.200000);
    TextDrawColor(houseLights, 0x000000FF);
    TextDrawSetOutline(houseLights, 1);
    TextDrawSetProportional(houseLights, 1);
    TextDrawSetShadow(houseLights, 1);
    
    EventInfo[ePlayersLeft] = TextDrawCreate(12.999921, 201.199996, "Players_Left_~>~X");
	TextDrawLetterSize(EventInfo[ePlayersLeft], 0.236954, 1.675832);
	TextDrawTextSize(EventInfo[ePlayersLeft], 270.000000, 0.000000);
	TextDrawAlignment(EventInfo[ePlayersLeft], 1);
	TextDrawColor(EventInfo[ePlayersLeft], -1);
	TextDrawSetShadow(EventInfo[ePlayersLeft], 0);
	TextDrawBackgroundColor(EventInfo[ePlayersLeft], 255);
	TextDrawFont(EventInfo[ePlayersLeft], 1);
	TextDrawSetProportional(EventInfo[ePlayersLeft], 1);


	// Blindfold.
	Blind = TextDrawCreate(641.199951, 1.500000, "anything");
	TextDrawLetterSize(Blind, 0.000000, 49.378147);
	TextDrawAlignment(Blind, 3);
	TextDrawUseBox(Blind, true);
	TextDrawBoxColor(Blind, 255);

	// CHRISTMAS
    /*TDEditor_TD[0] = TextDrawCreate(186.000000, 18.888877, "Welcome to Ultimate Roleplay!");
	TextDrawLetterSize(TDEditor_TD[0], 0.400000, 1.600000);
	TextDrawAlignment(TDEditor_TD[0], 1);
	TextDrawColor(TDEditor_TD[0], -1378294017);
	TextDrawSetShadow(TDEditor_TD[0], 0);
	TextDrawSetOutline(TDEditor_TD[0], 0);
	TextDrawBackgroundColor(TDEditor_TD[0], 255);
	TextDrawFont(TDEditor_TD[0], 2);
	TextDrawSetProportional(TDEditor_TD[0], 1);
	TextDrawSetShadow(TDEditor_TD[0], 0);

	TDEditor_TD[1] = TextDrawCreate(-6.000000, 45.644435, "box");
	TextDrawLetterSize(TDEditor_TD[1], 0.000000, -5.400006);
	TextDrawTextSize(TDEditor_TD[1], 640.000000, 0.000000);
	TextDrawAlignment(TDEditor_TD[1], 1);
	TextDrawColor(TDEditor_TD[1], -1);
	TextDrawUseBox(TDEditor_TD[1], 1);
	TextDrawBoxColor(TDEditor_TD[1], -1992100798);
	TextDrawSetShadow(TDEditor_TD[1], 0);
	TextDrawSetOutline(TDEditor_TD[1], 0);
	TextDrawBackgroundColor(TDEditor_TD[1], 255);
	TextDrawFont(TDEditor_TD[1], 1);
	TextDrawSetProportional(TDEditor_TD[1], 1);
	TextDrawSetShadow(TDEditor_TD[1], 0);

	TDEditor_TD[2] = TextDrawCreate(-36.000000, 358.622161, "box");
	TextDrawLetterSize(TDEditor_TD[2], 0.000000, 10.049992);
	TextDrawTextSize(TDEditor_TD[2], 676.000000, 0.000000);
	TextDrawAlignment(TDEditor_TD[2], 1);
	TextDrawColor(TDEditor_TD[2], -1);
	TextDrawUseBox(TDEditor_TD[2], 1);
	TextDrawBoxColor(TDEditor_TD[2], -2139032510);
	TextDrawSetShadow(TDEditor_TD[2], 0);
	TextDrawSetOutline(TDEditor_TD[2], 0);
	TextDrawBackgroundColor(TDEditor_TD[2], 255);
	TextDrawFont(TDEditor_TD[2], 1);
	TextDrawSetProportional(TDEditor_TD[2], 1);
	TextDrawSetShadow(TDEditor_TD[2], 0);

	TDEditor_TD[3] = TextDrawCreate(87.333312, -36.262779, "");
	TextDrawLetterSize(TDEditor_TD[3], 0.000000, 0.000000);
	TextDrawTextSize(TDEditor_TD[3], 90.000000, 90.000000);
	TextDrawAlignment(TDEditor_TD[3], 1);
	TextDrawColor(TDEditor_TD[3], -1);
	TextDrawSetShadow(TDEditor_TD[3], 0);
	TextDrawSetOutline(TDEditor_TD[3], 0);
	TextDrawBackgroundColor(TDEditor_TD[3], -256);
	TextDrawFont(TDEditor_TD[3], 5);
	TextDrawSetProportional(TDEditor_TD[3], 0);
	TextDrawSetShadow(TDEditor_TD[3], 0);
	TextDrawSetPreviewModel(TDEditor_TD[3], 19054);
	TextDrawSetPreviewRot(TDEditor_TD[3], 50.000000, 0.000000, 0.000000, 1.000000);

	TDEditor_TD[4] = TextDrawCreate(438.500000, 348.510894, "");
	TextDrawLetterSize(TDEditor_TD[4], 0.000000, 0.000000);
	TextDrawTextSize(TDEditor_TD[4], 90.000000, 90.000000);
	TextDrawAlignment(TDEditor_TD[4], 1);
	TextDrawColor(TDEditor_TD[4], -1);
	TextDrawSetShadow(TDEditor_TD[4], 0);
	TextDrawSetOutline(TDEditor_TD[4], 0);
	TextDrawBackgroundColor(TDEditor_TD[4], -256);
	TextDrawFont(TDEditor_TD[4], 5);
	TextDrawSetProportional(TDEditor_TD[4], 0);
	TextDrawSetShadow(TDEditor_TD[4], 0);
	TextDrawSetPreviewModel(TDEditor_TD[4], 19076);
	TextDrawSetPreviewRot(TDEditor_TD[4], 0.000000, 0.000000, 0.000000, 1.000000);

	TDEditor_TD[5] = TextDrawCreate(195.500000, 386.622283, "Wish you a very merry Christmas!");
	TextDrawLetterSize(TDEditor_TD[5], 0.400000, 1.600000);
	TextDrawAlignment(TDEditor_TD[5], 1);
	TextDrawColor(TDEditor_TD[5], -1);
	TextDrawSetShadow(TDEditor_TD[5], 0);
	TextDrawSetOutline(TDEditor_TD[5], 0);
	TextDrawBackgroundColor(TDEditor_TD[5], 255);
	TextDrawFont(TDEditor_TD[5], 3);
	TextDrawSetProportional(TDEditor_TD[5], 1);
	TextDrawSetShadow(TDEditor_TD[5], 0);

	TDEditor_TD[6] = TextDrawCreate(86.833328, 348.270538, "");
	TextDrawLetterSize(TDEditor_TD[6], 0.000000, 0.000000);
	TextDrawTextSize(TDEditor_TD[6], 90.000000, 90.000000);
	TextDrawAlignment(TDEditor_TD[6], 1);
	TextDrawColor(TDEditor_TD[6], -1);
	TextDrawSetShadow(TDEditor_TD[6], 0);
	TextDrawSetOutline(TDEditor_TD[6], 0);
	TextDrawBackgroundColor(TDEditor_TD[6], -256);
	TextDrawFont(TDEditor_TD[6], 5);
	TextDrawSetProportional(TDEditor_TD[6], 0);
	TextDrawSetShadow(TDEditor_TD[6], 0);
	TextDrawSetPreviewModel(TDEditor_TD[6], 19076);
	TextDrawSetPreviewRot(TDEditor_TD[6], 0.000000, 0.000000, 0.000000, 1.000000);

	TDEditor_TD[7] = TextDrawCreate(420.333312, -29.418382, "");
	TextDrawLetterSize(TDEditor_TD[7], 0.000000, 0.000000);
	TextDrawTextSize(TDEditor_TD[7], 90.000000, 90.000000);
	TextDrawAlignment(TDEditor_TD[7], 1);
	TextDrawColor(TDEditor_TD[7], -1);
	TextDrawSetShadow(TDEditor_TD[7], 0);
	TextDrawSetOutline(TDEditor_TD[7], 0);
	TextDrawBackgroundColor(TDEditor_TD[7], -256);
	TextDrawFont(TDEditor_TD[7], 5);
	TextDrawSetProportional(TDEditor_TD[7], 0);
	TextDrawSetShadow(TDEditor_TD[7], 0);
	TextDrawSetPreviewModel(TDEditor_TD[7], 19066);
	TextDrawSetPreviewRot(TDEditor_TD[7], 0.000000, 0.000000, 0.000000, 1.000000);
	*/
	// CHRISTMAS LOGIN END

	// New
	//Global TextDraws:

	/*#if !defined BETA
		TDEditor_TD[0] = TextDrawCreate(272.000061, -2.059224, "ULTIMATE ROLEPLAY");
	#else
	    TDEditor_TD[0] = TextDrawCreate(272.000061, -2.059224, "URP BETA");
	#endif
	TextDrawLetterSize(TDEditor_TD[0], 0.000000, 7.399999);
	TextDrawTextSize(TDEditor_TD[0], 0.000000, 801.000000);
	TextDrawAlignment(TDEditor_TD[0], 2);
	TextDrawColor(TDEditor_TD[0], -1);
	TextDrawUseBox(TDEditor_TD[0], 1);
	TextDrawBoxColor(TDEditor_TD[0], 153);
	TextDrawSetShadow(TDEditor_TD[0], 0);
	TextDrawSetOutline(TDEditor_TD[0], 0);
	TextDrawBackgroundColor(TDEditor_TD[0], 55);
	TextDrawFont(TDEditor_TD[0], 1);
	TextDrawSetProportional(TDEditor_TD[0], 1);
	TextDrawSetShadow(TDEditor_TD[0], 0);

    #if !defined BETA
		TDEditor_TD[1] = TextDrawCreate(251.000061, 382.059417, "ULTIMATE ROLEPLAY");
	#else
	    TDEditor_TD[1] = TextDrawCreate(251.000061, 382.059417, "URP BETA");
	#endif
	TextDrawLetterSize(TDEditor_TD[1], 0.000000, 7.399999);
	TextDrawTextSize(TDEditor_TD[1], 0.000000, 801.000000);
	TextDrawAlignment(TDEditor_TD[1], 2);
	TextDrawColor(TDEditor_TD[1], -1);
	TextDrawUseBox(TDEditor_TD[1], 1);
	TextDrawBoxColor(TDEditor_TD[1], 153);
	TextDrawSetShadow(TDEditor_TD[1], 0);
	TextDrawSetOutline(TDEditor_TD[1], 0);
	TextDrawBackgroundColor(TDEditor_TD[1], 55);
	TextDrawFont(TDEditor_TD[1], 1);
	TextDrawSetProportional(TDEditor_TD[1], 1);
	TextDrawSetShadow(TDEditor_TD[1], 0);

	TDEditor_TD[2] = TextDrawCreate(174.333419, -10.511116, "");
	TextDrawLetterSize(TDEditor_TD[2], 0.000000, 0.000000);
	TextDrawTextSize(TDEditor_TD[2], 90.000000, 90.000000);
	TextDrawAlignment(TDEditor_TD[2], 1);
	TextDrawColor(TDEditor_TD[2], -1);
	TextDrawSetShadow(TDEditor_TD[2], 0);
	TextDrawSetOutline(TDEditor_TD[2], 0);
	TextDrawBackgroundColor(TDEditor_TD[2], 0);
	TextDrawFont(TDEditor_TD[2], 5);
	TextDrawSetProportional(TDEditor_TD[2], 0);
	TextDrawSetShadow(TDEditor_TD[2], 0);
	TextDrawSetPreviewModel(TDEditor_TD[2], 356);
	TextDrawSetPreviewRot(TDEditor_TD[2], 0.000000, 0.000000, 50.000000, 2.500000);

	TDEditor_TD[3] = TextDrawCreate(311.666839, 21.585189, "ULTIMATE");
	TextDrawLetterSize(TDEditor_TD[3], 0.400000, 1.600000);
	TextDrawAlignment(TDEditor_TD[3], 2);
	TextDrawColor(TDEditor_TD[3], -16711681);
	TextDrawSetShadow(TDEditor_TD[3], 0);
	TextDrawSetOutline(TDEditor_TD[3], 0);
	TextDrawBackgroundColor(TDEditor_TD[3], 255);
	TextDrawFont(TDEditor_TD[3], 2);
	TextDrawSetProportional(TDEditor_TD[3], 1);
	TextDrawSetShadow(TDEditor_TD[3], 0);

	TDEditor_TD[4] = TextDrawCreate(311.333465, 33.614818, "ROLEPLAY");
	TextDrawLetterSize(TDEditor_TD[4], 0.400000, 1.600000);
	TextDrawAlignment(TDEditor_TD[4], 2);
	TextDrawColor(TDEditor_TD[4], -1);
	TextDrawSetShadow(TDEditor_TD[4], 0);
	TextDrawSetOutline(TDEditor_TD[4], 0);
	TextDrawBackgroundColor(TDEditor_TD[4], 255);
	TextDrawFont(TDEditor_TD[4], 2);
	TextDrawSetProportional(TDEditor_TD[4], 1);
	TextDrawSetShadow(TDEditor_TD[4], 0);

	TDEditor_TD[5] = TextDrawCreate(293.333374, -20.466674, "");
	TextDrawLetterSize(TDEditor_TD[5], 0.000000, 0.000000);
	TextDrawTextSize(TDEditor_TD[5], 90.000000, 90.000000);
	TextDrawAlignment(TDEditor_TD[5], 1);
	TextDrawColor(TDEditor_TD[5], -1);
	TextDrawSetShadow(TDEditor_TD[5], 0);
	TextDrawSetOutline(TDEditor_TD[5], 0);
	TextDrawBackgroundColor(TDEditor_TD[5], 0);
	TextDrawFont(TDEditor_TD[5], 5);
	TextDrawSetProportional(TDEditor_TD[5], 0);
	TextDrawSetShadow(TDEditor_TD[5], 0);
	TextDrawSetPreviewModel(TDEditor_TD[5], 19528);
	TextDrawSetPreviewRot(TDEditor_TD[5], 0.000000, 230.000000, 0.000000, 1.000000);*/
	
	
	// OTHER NEW 2019
	/*
	TDEditor_TD[0] = TextDrawCreate(324.666564, 1.259189, "ULTIMATE~n~ROLEPLAY");
	TextDrawLetterSize(TDEditor_TD[0], 0.400000, 1.600000);
	TextDrawTextSize(TDEditor_TD[0], 0.000000, -3.000000);
	TextDrawAlignment(TDEditor_TD[0], 2);
	TextDrawColor(TDEditor_TD[0], -16711681);
	TextDrawSetShadow(TDEditor_TD[0], 0);
	TextDrawSetOutline(TDEditor_TD[0], 1);
	TextDrawBackgroundColor(TDEditor_TD[0], 255);
	TextDrawFont(TDEditor_TD[0], 3);
	TextDrawSetProportional(TDEditor_TD[0], 1);

	TDEditor_TD[1] = TextDrawCreate(1.000004, 0.014801, SERVER_REVISION);
	TextDrawLetterSize(TDEditor_TD[1], 0.400000, 1.600000);
	TextDrawTextSize(TDEditor_TD[1], 134.000000, 0.000000);
	TextDrawAlignment(TDEditor_TD[1], 1);
	TextDrawColor(TDEditor_TD[1], -1);
	TextDrawSetShadow(TDEditor_TD[1], 0);
	TextDrawSetOutline(TDEditor_TD[1], 1);
	TextDrawBackgroundColor(TDEditor_TD[1], 255);
	TextDrawFont(TDEditor_TD[1], 1);
	TextDrawSetProportional(TDEditor_TD[1], 1);

	TDEditor_TD[2] = TextDrawCreate(-3.999988, 274.881469, "");
	TextDrawTextSize(TDEditor_TD[2], 69.000000, 67.000000);
	TextDrawAlignment(TDEditor_TD[2], 1);
	TextDrawColor(TDEditor_TD[2], -1);
	TextDrawSetShadow(TDEditor_TD[2], 0);
	TextDrawFont(TDEditor_TD[2], 5);
	TextDrawSetProportional(TDEditor_TD[2], 0);
	TextDrawSetPreviewModel(TDEditor_TD[2], 11737);
 	TextDrawBoxColor(TDEditor_TD[2], 0xFFFFFF00);
	TextDrawSetPreviewRot(TDEditor_TD[2], -90.000000, 0.000000, 180.000000, 1.000000);
	TextDrawBackgroundColor(TDEditor_TD[2], 0xFFFFFF00);

	TDEditor_TD[3] = TextDrawCreate(234.333312, -7.192594, "");
	TextDrawTextSize(TDEditor_TD[3], 54.000000, 46.000000);
	TextDrawAlignment(TDEditor_TD[3], 1);
	TextDrawColor(TDEditor_TD[3], -1);
	TextDrawSetShadow(TDEditor_TD[3], 0);
	TextDrawFont(TDEditor_TD[3], 5);
	TextDrawSetProportional(TDEditor_TD[3], 0);
	TextDrawSetPreviewModel(TDEditor_TD[3], 1313);
	TextDrawBoxColor(TDEditor_TD[3], 0xFFFFFF00);
	TextDrawSetPreviewRot(TDEditor_TD[3], 0.000000, 0.000000, 0.000000, 1.000000);
	TextDrawBackgroundColor(TDEditor_TD[3], 0xFFFFFF00);

	TDEditor_TD[4] = TextDrawCreate(226.666671, 36.933330, "box");
	TextDrawLetterSize(TDEditor_TD[4], 0.000000, 0.099999);
	TextDrawTextSize(TDEditor_TD[4], 395.000000, 0.000000);
	TextDrawAlignment(TDEditor_TD[4], 1);
	TextDrawColor(TDEditor_TD[4], -1);
	TextDrawUseBox(TDEditor_TD[4], 1);
	TextDrawBoxColor(TDEditor_TD[4], 255);
	TextDrawSetShadow(TDEditor_TD[4], 0);
	TextDrawBackgroundColor(TDEditor_TD[4], 255);
	TextDrawFont(TDEditor_TD[4], 1);
	TextDrawSetProportional(TDEditor_TD[4], 1);
*/

	//Textdraws
	PublicTD[0] = TextDrawCreate(318.000000, -3.000000, "_");
	TextDrawFont(PublicTD[0], 1);
	TextDrawLetterSize(PublicTD[0], 0.600000, 11.250005);
	TextDrawTextSize(PublicTD[0], 298.500000, 701.500000);
	TextDrawSetOutline(PublicTD[0], 1);
	TextDrawSetShadow(PublicTD[0], 0);
	TextDrawAlignment(PublicTD[0], 2);
	TextDrawColor(PublicTD[0], -1);
	TextDrawBackgroundColor(PublicTD[0], 255);
	TextDrawBoxColor(PublicTD[0], 255);
	TextDrawUseBox(PublicTD[0], 1);
	TextDrawSetProportional(PublicTD[0], 1);
	TextDrawSetSelectable(PublicTD[0], 0);

	PublicTD[1] = TextDrawCreate(318.000000, 339.000000, "_");
	TextDrawFont(PublicTD[1], 0);
	TextDrawLetterSize(PublicTD[1], 0.600000, 12.750003);
	TextDrawTextSize(PublicTD[1], 298.500000, 701.500000);
	TextDrawSetOutline(PublicTD[1], 1);
	TextDrawSetShadow(PublicTD[1], 0);
	TextDrawAlignment(PublicTD[1], 2);
	TextDrawColor(PublicTD[1], -1);
	TextDrawBackgroundColor(PublicTD[1], 255);
	TextDrawBoxColor(PublicTD[1], 255);
	TextDrawUseBox(PublicTD[1], 1);
	TextDrawSetProportional(PublicTD[1], 1);
	TextDrawSetSelectable(PublicTD[1], 0);

	PublicTD[2] = TextDrawCreate(235.000000, 72.000000, "Welcome to");
	TextDrawFont(PublicTD[2], 3);
	TextDrawLetterSize(PublicTD[2], 0.300000, 1.299999);
	TextDrawTextSize(PublicTD[2], 400.000000, 17.000000);
	TextDrawSetOutline(PublicTD[2], 1);
	TextDrawSetShadow(PublicTD[2], 0);
	TextDrawAlignment(PublicTD[2], 1);
	TextDrawColor(PublicTD[2], -1);
	TextDrawBackgroundColor(PublicTD[2], 255);
	TextDrawBoxColor(PublicTD[2], 50);
	TextDrawUseBox(PublicTD[2], 1);
	TextDrawSetProportional(PublicTD[2], 1);
	TextDrawSetSelectable(PublicTD[2], 0);

	PublicTD[3] = TextDrawCreate(363.000000, 80.000000, "Ultimate Roleplay");
	TextDrawFont(PublicTD[3], 3);
	TextDrawLetterSize(PublicTD[3], 0.395833, 2.000000);
	TextDrawTextSize(PublicTD[3], 400.000000, 17.000000);
	TextDrawSetOutline(PublicTD[3], 1);
	TextDrawSetShadow(PublicTD[3], 0);
	TextDrawAlignment(PublicTD[3], 3);
	TextDrawColor(PublicTD[3], -1);
	TextDrawBackgroundColor(PublicTD[3], 255);
	TextDrawBoxColor(PublicTD[3], 50);
	TextDrawUseBox(PublicTD[3], 0);
	TextDrawSetProportional(PublicTD[3], 1);
	TextDrawSetSelectable(PublicTD[3], 0);

	PublicTD[4] = TextDrawCreate(295.000000, 99.000000, "_");
	TextDrawFont(PublicTD[4], 1);
	TextDrawLetterSize(PublicTD[4], 0.600000, 0.000001);
	TextDrawTextSize(PublicTD[4], 298.500000, 694.500000);
	TextDrawSetOutline(PublicTD[4], 1);
	TextDrawSetShadow(PublicTD[4], 0);
	TextDrawAlignment(PublicTD[4], 2);
	TextDrawColor(PublicTD[4], -1378294017);
	TextDrawBackgroundColor(PublicTD[4], 255);
	TextDrawBoxColor(PublicTD[4], -16776961);
	TextDrawUseBox(PublicTD[4], 1);
	TextDrawSetProportional(PublicTD[4], 1);
	TextDrawSetSelectable(PublicTD[4], 0);

	PublicTD[5] = TextDrawCreate(295.000000, 338.000000, "_");
	TextDrawFont(PublicTD[5], 1);
	TextDrawLetterSize(PublicTD[5], 0.600000, 0.000001);
	TextDrawTextSize(PublicTD[5], 298.500000, 694.500000);
	TextDrawSetOutline(PublicTD[5], 1);
	TextDrawSetShadow(PublicTD[5], 0);
	TextDrawAlignment(PublicTD[5], 2);
	TextDrawColor(PublicTD[5], -1378294017);
	TextDrawBackgroundColor(PublicTD[5], 255);
	TextDrawBoxColor(PublicTD[5], -16776961);
	TextDrawUseBox(PublicTD[5], 1);
	TextDrawSetProportional(PublicTD[5], 1);
	TextDrawSetSelectable(PublicTD[5], 0);

	// WELCOME SCREEN
 /*   welcomepm = TextDrawCreate(204.743530, 134.166641, "Welcome to");
    TextDrawLetterSize(welcomepm, 0.449999, 1.600000);
    TextDrawAlignment(welcomepm, 1);
    TextDrawColor(welcomepm, -1);
    TextDrawSetShadow(welcomepm, 0);
    TextDrawSetOutline(welcomepm, 1);
    TextDrawBackgroundColor(welcomepm, 51);
    TextDrawFont(welcomepm, 1);
    TextDrawSetProportional(welcomepm, 1);

    welcomepm1 = TextDrawCreate(301.258972, 134.750045, "Ultimate");
    TextDrawLetterSize(welcomepm1, 0.449999, 1.600000);
    TextDrawAlignment(welcomepm1, 1);
    TextDrawColor(welcomepm1, -5963521);
    TextDrawSetShadow(welcomepm1, 0);
    TextDrawSetOutline(welcomepm1, 1);
    TextDrawBackgroundColor(welcomepm1, 51);
    TextDrawFont(welcomepm1, 1);
    TextDrawSetProportional(welcomepm1, 1);

    welcomepm2 = TextDrawCreate(371.068969, 134.749969, "Roleplay~w~!");
    TextDrawLetterSize(welcomepm2, 0.449999, 1.600000);
    TextDrawAlignment(welcomepm2, 1);
    TextDrawColor(welcomepm2, 16777215);
    TextDrawSetShadow(welcomepm2, 0);
    TextDrawSetOutline(welcomepm2, 1);
    TextDrawBackgroundColor(welcomepm2, 51);
    TextDrawFont(welcomepm2, 1);
    TextDrawSetProportional(welcomepm2, 1);

    welcomepm3 = TextDrawCreate(265.183105, 277.083312, "Enjoy your stay!");
    TextDrawLetterSize(welcomepm3, 0.449999, 1.600000);
    TextDrawAlignment(welcomepm3, 1);
    TextDrawColor(welcomepm3, -1);
    TextDrawSetShadow(welcomepm3, 0);
    TextDrawSetOutline(welcomepm3, 1);
    TextDrawBackgroundColor(welcomepm3, 51);
    TextDrawFont(welcomepm3, 1);
    TextDrawSetProportional(welcomepm3, 1);*/
/*
	loginwb1 = TextDrawCreate(320.332702, 435.570617, motd);
	TextDrawLetterSize(loginwb1, 0.248999, 1.172739);
	TextDrawTextSize(loginwb1, 0.000000, 755.000000);
	TextDrawAlignment(loginwb1, 2);
	TextDrawColor(loginwb1, -1);
	TextDrawUseBox(loginwb1, 1);
	TextDrawBoxColor(loginwb1, 50);
	TextDrawSetShadow(loginwb1, 0);
	TextDrawSetOutline(loginwb1, 0);
	TextDrawBackgroundColor(loginwb1, 255);
	TextDrawFont(loginwb1, 3);
	TextDrawSetProportional(loginwb1, 1);
	TextDrawSetShadow(loginwb1, 0);

    loginwb = TextDrawCreate(174.758453, 117.833328, "Welcome back to ~r~~h~Ultimate ~w~Roleplay!");
    TextDrawLetterSize(loginwb, 0.449999, 1.600000);
    TextDrawAlignment(loginwb, 1);
    TextDrawColor(loginwb, -1);
    TextDrawSetShadow(loginwb, 0);
    TextDrawSetOutline(loginwb, 1);
    TextDrawBackgroundColor(loginwb, 51);
    TextDrawFont(loginwb, 3);
    TextDrawSetProportional(loginwb, 1);

    loginwb1 = TextDrawCreate(267.994049, 314.999847, "~h~Enjoy your stay!");
    TextDrawLetterSize(loginwb1, 0.449999, 1.600000);
    TextDrawAlignment(loginwb1, 1);
    TextDrawColor(loginwb1, -1);
    TextDrawSetShadow(loginwb1, 0);
    TextDrawSetOutline(loginwb1, 1);
    TextDrawBackgroundColor(loginwb1, 51);
    TextDrawFont(loginwb1, 3);
    TextDrawSetProportional(loginwb1, 1);

	LoginScreen[0] = TextDrawCreate(653.666687, 1.500000, "usebox");
	TextDrawLetterSize(LoginScreen[0], 0.000000, 50.415019);
	TextDrawTextSize(LoginScreen[0], -4.000000, 4.000000);
	TextDrawAlignment(LoginScreen[0], 1);
	TextDrawColor(LoginScreen[0], 0);
	TextDrawUseBox(LoginScreen[0], true);
	TextDrawBoxColor(LoginScreen[0], 102);
	TextDrawSetShadow(LoginScreen[0], 0);
	TextDrawSetOutline(LoginScreen[0], 0);
	TextDrawFont(LoginScreen[0], 0);

	LoginScreen[1] = TextDrawCreate(653.000000, 1.500000, "usebox");
	TextDrawLetterSize(LoginScreen[1], 0.000000, 14.662756);
	TextDrawTextSize(LoginScreen[1], -4.000000, 4.000000);
	TextDrawAlignment(LoginScreen[1], 1);
	TextDrawColor(LoginScreen[1], 0);
	TextDrawUseBox(LoginScreen[1], true);
	TextDrawBoxColor(LoginScreen[1], 0x00000077);
	TextDrawSetShadow(LoginScreen[1], 0);
	TextDrawSetOutline(LoginScreen[1], 0);
	TextDrawFont(LoginScreen[1], 0);

    LoginScreen[2] = TextDrawCreate(655.333312, 458.211181, "usebox");
	TextDrawLetterSize(LoginScreen[2], 0.000000, -17.838474);
	TextDrawTextSize(LoginScreen[2], -4, 4.000000);
	TextDrawAlignment(LoginScreen[2], 1);
	TextDrawColor(LoginScreen[2], 0);
	TextDrawUseBox(LoginScreen[2], true);
	TextDrawBoxColor(LoginScreen[2], 0x00000077);
	TextDrawSetShadow(LoginScreen[2], 0);
	TextDrawSetOutline(LoginScreen[2], 0);
	TextDrawFont(LoginScreen[2], 0);

	LoginScreen[3] = TextDrawCreate(145.000152, 65.125953, "Ultimate Roleplay");
	TextDrawLetterSize(LoginScreen[3], 0.816331, 3.790220);
	TextDrawAlignment(LoginScreen[3], 1);
	TextDrawColor(LoginScreen[3], 144559871);
	TextDrawSetShadow(LoginScreen[3], 0);
	TextDrawSetOutline(LoginScreen[3], 0);
	TextDrawBackgroundColor(LoginScreen[3], 255);
	TextDrawFont(LoginScreen[3], 2);
	TextDrawSetProportional(LoginScreen[3], 1);

	LoginScreen[4] = TextDrawCreate(242.333526, 423.110961, "Script Revision: "SERVER_REVISION);
	TextDrawLetterSize(LoginScreen[4], 0.466666, 2.110223);
	TextDrawAlignment(LoginScreen[4], 1);
	TextDrawColor(LoginScreen[4], 144559871);
	TextDrawSetShadow(LoginScreen[4], 0);
	TextDrawSetOutline(LoginScreen[4], 1);
	TextDrawBackgroundColor(LoginScreen[4], 51);
	TextDrawFont(LoginScreen[4], 1);
	TextDrawSetProportional(LoginScreen[4], 1);

	LoginScreen[6] = TextDrawCreate(5.333335, 321.066680, "Fackin' updates");
	TextDrawLetterSize(LoginScreen[6], 0.241332, 1.210072);
	TextDrawTextSize(LoginScreen[6], 281.333374, -14.518516);
	TextDrawAlignment(LoginScreen[6], 1);
	TextDrawColor(LoginScreen[6], -1);
	TextDrawUseBox(LoginScreen[6], true);
	TextDrawBoxColor(LoginScreen[6], 0);
	TextDrawSetShadow(LoginScreen[6], 0);
	TextDrawSetOutline(LoginScreen[6], 1);
	TextDrawBackgroundColor(LoginScreen[6], 51);
	TextDrawFont(LoginScreen[6], 1);
	TextDrawSetProportional(LoginScreen[6], 1);

	LoginScreen[8] = TextDrawCreate(324.333282, 122.540786, "The player record");
	TextDrawLetterSize(LoginScreen[8], 0.241332, 1.210072);
	TextDrawTextSize(LoginScreen[8], 1305.333374, 372.503692);
	TextDrawAlignment(LoginScreen[8], 2);
	TextDrawColor(LoginScreen[8], -1);
	TextDrawUseBox(LoginScreen[8], true);
	TextDrawBoxColor(LoginScreen[8], 0);
	TextDrawSetShadow(LoginScreen[8], 0);
	TextDrawSetOutline(LoginScreen[8], 1);
	TextDrawBackgroundColor(LoginScreen[8], 51);
	TextDrawFont(LoginScreen[8], 1);
	TextDrawSetProportional(LoginScreen[8], 1);

    LoginScreen[10] = TextDrawCreate(318.999725, 33.599990, "Welcome To");
	TextDrawLetterSize(LoginScreen[10], 0.730665, 2.827851);
	TextDrawTextSize(LoginScreen[10], 305.666656, 277.925872);
	TextDrawAlignment(LoginScreen[10], 2);
	TextDrawColor(LoginScreen[10], -1);
	TextDrawBackgroundColor(LoginScreen[10], 255);
	TextDrawFont(LoginScreen[10], 2);
	TextDrawSetProportional(LoginScreen[10], 1);*/

	Tutorial[0] = TextDrawCreate(529.000366, 396.818450, "usebox");
	TextDrawLetterSize(Tutorial[0], 0.000000, -14.743003);
	TextDrawTextSize(Tutorial[0], 106.999954, 0.000000);
	TextDrawAlignment(Tutorial[0], 1);
	TextDrawColor(Tutorial[0], 0);
	TextDrawUseBox(Tutorial[0], true);
	TextDrawBoxColor(Tutorial[0], 102);
	TextDrawSetShadow(Tutorial[0], 0);
	TextDrawSetOutline(Tutorial[0], 0);
	TextDrawBackgroundColor(Tutorial[0], 255);
	TextDrawFont(Tutorial[0], 0);

	Tutorial[1] = TextDrawCreate(232.666809, 265.896209, "Ultimate Roleplay - Tutorial");
	TextDrawLetterSize(Tutorial[1], 0.335000, 1.616592);
	TextDrawAlignment(Tutorial[1], 1);
	TextDrawColor(Tutorial[1], 144559871);
	TextDrawSetShadow(Tutorial[1], 0);
	TextDrawSetOutline(Tutorial[1], 1);
	TextDrawBackgroundColor(Tutorial[1], 51);
	TextDrawFont(Tutorial[1], 1);
	TextDrawSetProportional(Tutorial[1], 1);

	Tutorial[2] = TextDrawCreate(318.666717, 290.370208, "Welcome to Ultimate Roleplay! Thanks for choosing us as your Roleplay destination. We hope you enjoy our community.");
	TextDrawLetterSize(Tutorial[2], 0.195333, 1.052444);
	TextDrawAlignment(Tutorial[2], 2);
	TextDrawColor(Tutorial[2], -1);
	TextDrawSetShadow(Tutorial[2], 0);
	TextDrawSetOutline(Tutorial[2], 1);
	TextDrawBackgroundColor(Tutorial[2], 51);
	TextDrawFont(Tutorial[2], 1);
	TextDrawSetProportional(Tutorial[2], 1);



	// Website textdraw
 	/*WebsiteTD = TextDrawCreate(501.000000, 6.000000, "~b~~h~~h~Ultimate ~w~Roleplay ~r~"SERVER_REVISION);
	TextDrawBackgroundColor(WebsiteTD, 255);
	TextDrawFont(WebsiteTD, 2);
	TextDrawLetterSize(WebsiteTD, 0.250000, 1.000000);
	TextDrawColor(WebsiteTD, -1);
	TextDrawSetOutline(WebsiteTD, 1);
	TextDrawSetProportional(WebsiteTD, 1);*/
	#if !defined BETA
		WebsiteTD = TextDrawCreate(600.0000, 2.500, "Ultimate_Roleplay");
	#else
	    WebsiteTD = TextDrawCreate(600.0000, 2.500, "ULRP_Beta");
	#endif
	TextDrawFont(WebsiteTD, 3);
	TextDrawLetterSize(WebsiteTD, 0.287499, 1.200000);
	TextDrawTextSize(WebsiteTD, 400.000000, 17.000000);
	TextDrawSetOutline(WebsiteTD, 1);
	TextDrawAlignment(WebsiteTD, 3);
	TextDrawColor(WebsiteTD, -1);
	TextDrawBackgroundColor(WebsiteTD, 255);
	TextDrawBoxColor(WebsiteTD, 50);
	TextDrawSetProportional(WebsiteTD, 1);



	// Time textdraw
	TimeTD = TextDrawCreate(575.000000, 20.000000, "12:34");
	TextDrawAlignment(TimeTD, 2);
	TextDrawBackgroundColor(TimeTD, 255);
	TextDrawFont(TimeTD, 3);
	TextDrawLetterSize(TimeTD, 0.430000, 1.790000);
	TextDrawColor(TimeTD, -1);
	TextDrawSetOutline(TimeTD, 1);
	TextDrawSetProportional(TimeTD, 1);

	// Animation textdraw
	AnimationTD = TextDrawCreate(435.000000, 426.000000, "Press ~r~~k~~PED_SPRINT~~w~ to stop animation");
	TextDrawBackgroundColor(AnimationTD, 255);
	TextDrawFont(AnimationTD, 2);
	TextDrawLetterSize(AnimationTD, 0.260000, 1.299999);
	TextDrawColor(AnimationTD, -1);
	TextDrawSetOutline(AnimationTD, 1);
	TextDrawSetProportional(AnimationTD, 1);

	// Damage Informer Textdraw
	for(new i; i < MAX_PLAYERS; ++i)
	{
		Damage[i] = TextDrawCreate(198.000015, 382.874114, "Damage: You were shot by");
		TextDrawLetterSize(Damage[i], 0.213333, 1.110517);
		TextDrawAlignment(Damage[i], 1);
		TextDrawColor(Damage[i], -1);
		TextDrawSetShadow(Damage[i], 0);
		TextDrawSetOutline(Damage[i], 1);
		TextDrawBackgroundColor(Damage[i], 51);
		TextDrawFont(Damage[i], 1);
		TextDrawSetProportional(Damage[i], 1);
	}

	#if defined SERVER_INTRO
		// Server intro by Leone
		introTextdraws[0] = TextDrawCreate(660.000000, -59.000000, "_");
		TextDrawBackgroundColor(introTextdraws[0], 255);
		TextDrawFont(introTextdraws[0], 1);
		TextDrawLetterSize(introTextdraws[0], 0.500000, 19.000000);
		TextDrawColor(introTextdraws[0], -1);
		TextDrawSetOutline(introTextdraws[0], 0);
		TextDrawSetProportional(introTextdraws[0], 1);
		TextDrawSetShadow(introTextdraws[0], 1);
		TextDrawUseBox(introTextdraws[0], 1);
		TextDrawBoxColor(introTextdraws[0], 255);
		TextDrawTextSize(introTextdraws[0], -50.000000, 0.000000);

		introTextdraws[1] = TextDrawCreate(651.000000, 338.000000, "_");
		TextDrawBackgroundColor(introTextdraws[1], 255);
		TextDrawFont(introTextdraws[1], 1);
		TextDrawLetterSize(introTextdraws[1], 0.500000, 19.000000);
		TextDrawColor(introTextdraws[1], -1);
		TextDrawSetOutline(introTextdraws[1], 0);
		TextDrawSetProportional(introTextdraws[1], 1);
		TextDrawSetShadow(introTextdraws[1], 1);
		TextDrawUseBox(introTextdraws[1], 1);
		TextDrawBoxColor(introTextdraws[1], 255);
		TextDrawTextSize(introTextdraws[1], -50.000000, 0.000000);

		introTextdraws[2] = TextDrawCreate(249.000000, 144.000000, "Ultimate Roleplay");
		TextDrawBackgroundColor(introTextdraws[2], 255);
		TextDrawFont(introTextdraws[2], 2);
		TextDrawLetterSize(introTextdraws[2], 0.400000, 2.099999);
		TextDrawColor(introTextdraws[2], 144559871);
		TextDrawSetOutline(introTextdraws[2], 1);
		TextDrawSetProportional(introTextdraws[2], 1);

		introTextdraws[3] = TextDrawCreate(331.000000, 161.000000, "Presents...");
		TextDrawBackgroundColor(introTextdraws[3], 255);
		TextDrawFont(introTextdraws[3], 2);
		TextDrawLetterSize(introTextdraws[3], 0.300000, 1.799999);
		TextDrawColor(introTextdraws[3], -1);
		TextDrawSetOutline(introTextdraws[3], 1);
		TextDrawSetProportional(introTextdraws[3], 1);

		introTextdraws[4] = TextDrawCreate(288.000000, 156.000000, "Grand~n~ Theft~n~Auto");
		TextDrawBackgroundColor(introTextdraws[4], 255);
		TextDrawFont(introTextdraws[4], 3);
		TextDrawLetterSize(introTextdraws[4], 0.750000, 2.999999);
		TextDrawColor(introTextdraws[4], -1);
		TextDrawSetOutline(introTextdraws[4], 1);
		TextDrawSetProportional(introTextdraws[4], 1);

		introTextdraws[5] = TextDrawCreate(261.000000, 233.000000, "San Andreas");
		TextDrawBackgroundColor(introTextdraws[5], 255);
		TextDrawFont(introTextdraws[5], 0);
		TextDrawLetterSize(introTextdraws[5], 0.599999, 2.699999);
		TextDrawColor(introTextdraws[5], 144559871);
		TextDrawSetOutline(introTextdraws[5], 1);
		TextDrawSetProportional(introTextdraws[5], 1);

		introTextdraws[6] = TextDrawCreate(513.000000, 176.000000, "Management");
		TextDrawBackgroundColor(introTextdraws[6], 255);
		TextDrawFont(introTextdraws[6], 0);
		TextDrawLetterSize(introTextdraws[6], 0.579999, 2.399997);
		TextDrawColor(introTextdraws[6], 144559871);
		TextDrawSetOutline(introTextdraws[6], 1);
		TextDrawSetProportional(introTextdraws[6], 1);

		introTextdraws[7] = TextDrawCreate(555.000000, 201.000000, "Leone");
		TextDrawAlignment(introTextdraws[7], 2);
		TextDrawBackgroundColor(introTextdraws[7], 255);
		TextDrawFont(introTextdraws[7], 2);
		TextDrawLetterSize(introTextdraws[7], 0.189999, 1.399997);
		TextDrawColor(introTextdraws[7], -1);
		TextDrawSetOutline(introTextdraws[7], 1);
		TextDrawSetProportional(introTextdraws[7], 1);

		introTextdraws[8] = TextDrawCreate(26.000000, 153.000000, "Development");
		TextDrawBackgroundColor(introTextdraws[8], 255);
		TextDrawFont(introTextdraws[8], 0);
		TextDrawLetterSize(introTextdraws[8], 0.579999, 2.399997);
		TextDrawColor(introTextdraws[8], 144559871);
		TextDrawSetOutline(introTextdraws[8], 1);
		TextDrawSetProportional(introTextdraws[8], 1);

		introTextdraws[9] = TextDrawCreate(44.000000, 178.000000, "Emmet_~n~Leone");
		TextDrawBackgroundColor(introTextdraws[9], 255);
		TextDrawFont(introTextdraws[9], 2);
		TextDrawLetterSize(introTextdraws[9], 0.189999, 1.399997);
		TextDrawColor(introTextdraws[9], -1);
		TextDrawSetOutline(introTextdraws[9], 1);
		TextDrawSetProportional(introTextdraws[9], 1);

		introTextdraws[10] = TextDrawCreate(33.000000, 219.000000, "Mapping");
		TextDrawBackgroundColor(introTextdraws[10], 255);
		TextDrawFont(introTextdraws[10], 0);
		TextDrawLetterSize(introTextdraws[10], 0.579999, 2.399997);
		TextDrawColor(introTextdraws[10], 144559871);
		TextDrawSetOutline(introTextdraws[10], 1);
		TextDrawSetProportional(introTextdraws[10], 1);

		introTextdraws[11] = TextDrawCreate(65.000000, 246.000000, "Jack~n~Helena");
		TextDrawAlignment(introTextdraws[11], 2);
		TextDrawBackgroundColor(introTextdraws[11], 255);
		TextDrawFont(introTextdraws[11], 2);
		TextDrawLetterSize(introTextdraws[11], 0.189999, 1.399997);
		TextDrawColor(introTextdraws[11], -1);
		TextDrawSetOutline(introTextdraws[11], 1);
		TextDrawSetProportional(introTextdraws[11], 1);

		introTextdraws[12] = TextDrawCreate(145.000000, 144.000000, "Beta Testing");
		TextDrawBackgroundColor(introTextdraws[12], 255);
		TextDrawFont(introTextdraws[12], 0);
		TextDrawLetterSize(introTextdraws[12], 0.579999, 2.399997);
		TextDrawColor(introTextdraws[12], 144559871);
		TextDrawSetOutline(introTextdraws[12], 1);
		TextDrawSetProportional(introTextdraws[12], 1);

		introTextdraws[13] = TextDrawCreate(192.000000, 168.000000, "Michael~n~Leone~n~Helena");
		TextDrawAlignment(introTextdraws[13], 2);
		TextDrawBackgroundColor(introTextdraws[13], 255);
		TextDrawFont(introTextdraws[13], 2);
		TextDrawLetterSize(introTextdraws[13], 0.189999, 1.399997);
		TextDrawColor(introTextdraws[13], -1);
		TextDrawSetOutline(introTextdraws[13], 1);
		TextDrawSetProportional(introTextdraws[13], 1);

		introTextdraws[14] = TextDrawCreate(428.000000, 208.000000, "Suggestions");
		TextDrawBackgroundColor(introTextdraws[14], 255);
		TextDrawFont(introTextdraws[14], 0);
		TextDrawLetterSize(introTextdraws[14], 0.579999, 2.399997);
		TextDrawColor(introTextdraws[14], 144559871);
		TextDrawSetOutline(introTextdraws[14], 1);
		TextDrawSetProportional(introTextdraws[14], 1);

		introTextdraws[15] = TextDrawCreate(469.000000, 233.000000, "Hank~n~Mike");
		TextDrawAlignment(introTextdraws[15], 2);
		TextDrawBackgroundColor(introTextdraws[15], 255);
		TextDrawFont(introTextdraws[15], 2);
		TextDrawLetterSize(introTextdraws[15], 0.189999, 1.399997);
		TextDrawColor(introTextdraws[15], -1);
		TextDrawSetOutline(introTextdraws[15], 1);
		TextDrawSetProportional(introTextdraws[15], 1);

		introTextdraws[16] = TextDrawCreate(293.000000, 140.000000, "Credits");
		TextDrawBackgroundColor(introTextdraws[16], 255);
		TextDrawFont(introTextdraws[16], 0);
		TextDrawLetterSize(introTextdraws[16], 0.639998, 2.599997);
		TextDrawColor(introTextdraws[16], 144559871);
		TextDrawSetOutline(introTextdraws[16], 1);
		TextDrawSetProportional(introTextdraws[16], 1);

		introTextdraws[17] = TextDrawCreate(321.000000, 165.000000, "Incognito~n~BlueG~n~Y_Less~n~Leone~n~Admin team~n~Helper team~n~Beta testers~n~Our players!");
		TextDrawAlignment(introTextdraws[17], 2);
		TextDrawBackgroundColor(introTextdraws[17], 255);
		TextDrawFont(introTextdraws[17], 2);
		TextDrawLetterSize(introTextdraws[17], 0.189999, 1.399997);
		TextDrawColor(introTextdraws[17], -1);
		TextDrawSetOutline(introTextdraws[17], 1);
		TextDrawSetProportional(introTextdraws[17], 1);

		introTextdraws[18] = TextDrawCreate(391.000000, 161.000000, "Several months of development...");
		TextDrawBackgroundColor(introTextdraws[18], 255);
		TextDrawFont(introTextdraws[18], 2);
		TextDrawLetterSize(introTextdraws[18], 0.240000, 1.599999);
		TextDrawColor(introTextdraws[18], 144559871);
		TextDrawSetOutline(introTextdraws[18], 1);
		TextDrawSetProportional(introTextdraws[18], 1);

		introTextdraws[19] = TextDrawCreate(421.000000, 175.000000, "To make this script possible");
		TextDrawBackgroundColor(introTextdraws[19], 255);
		TextDrawFont(introTextdraws[19], 2);
		TextDrawLetterSize(introTextdraws[19], 0.240000, 1.599999);
		TextDrawColor(introTextdraws[19], -1);
		TextDrawSetOutline(introTextdraws[19], 1);
		TextDrawSetProportional(introTextdraws[19], 1);

		introTextdraws[20] = TextDrawCreate(29.000000, 161.000000, "Happiness is realizing that nothing is too important");
		TextDrawBackgroundColor(introTextdraws[20], 255);
		TextDrawFont(introTextdraws[20], 2);
		TextDrawLetterSize(introTextdraws[20], 0.240000, 1.599999);
		TextDrawColor(introTextdraws[20], 144559871);
		TextDrawSetOutline(introTextdraws[20], 1);
		TextDrawSetProportional(introTextdraws[20], 1);

		introTextdraws[21] = TextDrawCreate(29.000000, 175.000000, "One update at a time.");
		TextDrawBackgroundColor(introTextdraws[21], 255);
		TextDrawFont(introTextdraws[21], 2);
		TextDrawLetterSize(introTextdraws[21], 0.240000, 1.599999);
		TextDrawColor(introTextdraws[21], -1);
		TextDrawSetOutline(introTextdraws[21], 1);
		TextDrawSetProportional(introTextdraws[21], 1);

		introTextdraws[22] = TextDrawCreate(204.000000, 152.000000, "Standards of Excellence");
		TextDrawBackgroundColor(introTextdraws[22], 255);
		TextDrawFont(introTextdraws[22], 2);
		TextDrawLetterSize(introTextdraws[22], 0.240000, 1.599999);
		TextDrawColor(introTextdraws[22], 144559871);
		TextDrawSetOutline(introTextdraws[22], 1);
		TextDrawSetProportional(introTextdraws[22], 1);

		introTextdraws[23] = TextDrawCreate(281.000000, 125.000000, "~w~Welcome to..."); // 258.00
		TextDrawBackgroundColor(introTextdraws[23], 255);
		TextDrawFont(introTextdraws[23], 0);
		TextDrawLetterSize(introTextdraws[23], 0.649998, 2.699997);
		TextDrawColor(introTextdraws[23], 144559871);
		TextDrawSetOutline(introTextdraws[23], 1);
		TextDrawSetProportional(introTextdraws[23], 1);

		introTextdraws[24] = TextDrawCreate(258.000000, 146.000000, "Ultimate Roleplay");
		TextDrawBackgroundColor(introTextdraws[24], 255);
		TextDrawFont(introTextdraws[24], 0);
		TextDrawLetterSize(introTextdraws[24], 0.649998, 2.699997);
		TextDrawColor(introTextdraws[24], 144559871);
		TextDrawSetOutline(introTextdraws[24], 1);
		TextDrawSetProportional(introTextdraws[24], 1);

		introTextdraws[25] = TextDrawCreate(202.000000, 342.000000, "Thank you for watching this quick introduction.~n~Let's wrap this up, then you can register.");
		TextDrawBackgroundColor(introTextdraws[25], 255);
		TextDrawFont(introTextdraws[25], 2);
		TextDrawLetterSize(introTextdraws[25], 0.240000, 1.599999);
		TextDrawColor(introTextdraws[25], -1);
		TextDrawSetOutline(introTextdraws[25], 1);
		TextDrawSetProportional(introTextdraws[25], 1);
	#endif
	