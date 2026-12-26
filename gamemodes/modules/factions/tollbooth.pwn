new 
    tollBooth3,
    tollBooth33,
    tollBooth333,

    tollBooth4,
    tollBooth44,
    tollBooth444,

    tollBooth1,
    tollBooth11,
    tollBooth111,

    tollBooth2,
    tollBooth22,
    tollBooth222,

    tollBooth5,
    tollBooth55,
    tollBooth555,

    tollBooth6,
    tollBooth66,
    tollBooth666,

    tollBooth7,
    tollBooth77,
    tollBooth777,

    tollBooth8,
    tollBooth88,
    tollBooth888,

    tollBooth9,
    tollBooth99,
    tollBooth999,

    tollBooth0,
    tollBooth00,
    tollBooth000;


stock tollbothStatus = 0;

/*
stock TollBooth(playerid, which, bool:status) // later i'll add this cba tbh
*/

forward TollBooth10();
public TollBooth10()
{
      DestroyDynamicObject( tollBooth000 );
      tollBooth0 = CreateDynamicObject(968,-173.392,374.704,11.722,0.000,90.000,344.634);
      tollBooth00 = 0;
      return 1;
}
forward TollBooth9();
public TollBooth9()
{
      DestroyDynamicObject( tollBooth999 );
      tollBooth9 = CreateDynamicObject(968,-159.520,371.172,11.722,0.000,90.000,166.787);
      tollBooth99 = 0;
      return 1;
}
forward TollBooth8();
public TollBooth8()
{
      DestroyDynamicObject( tollBooth888 );
      tollBooth8 = CreateDynamicObject(968,525.827,477.249,18.799,0.000,90.000,217.985);
      tollBooth88 = 0;
      return 1;
}
forward TollBooth7();
public  TollBooth7()
{
      DestroyDynamicObject( tollBooth777 );
      tollBooth7 = CreateDynamicObject(968,514.546,468.370,18.759,0.000,90.000,38.485);
      tollBooth77 = 0;
      return 1;
}
forward TollBooth5();
public TollBooth5()
{
      DestroyDynamicObject( tollBooth555 );
      tollBooth5 = CreateDynamicObject(968,51.067,-1286.589,13.659,0.000,-90.200,-54.806);
      tollBooth55 = 0;
      return 1;
}
forward TollBooth6();
public TollBooth6()
{
      DestroyDynamicObject( tollBooth666 );
      tollBooth6 = CreateDynamicObject(968,71.514,-1305.882,12.010,0.000,-89.399,-49.406);
      tollBooth66 = 0;
      return 1;
}
forward TollBooth3();
public TollBooth3()
{
      DestroyDynamicObject( tollBooth333 );
      tollBooth3 = CreateDynamicObject(968,53.587,-1541.730,4.809,0.000,-90.000,263.597);
      tollBooth33 = 0;
      return 1;
}
forward TollBooth4();
public TollBooth4()
{
      DestroyDynamicObject( tollBooth444 );
      tollBooth4 = CreateDynamicObject(968,55.194,-1522.403,4.809,0.000,-90.000,89.192);
      tollBooth44 = 0;
      return 1;
}
forward TollBooth2();
public TollBooth2()
{
      DestroyDynamicObject( tollBooth222 );
      tollBooth2 = CreateDynamicObject(968, 1780.06458, 802.22620, 10.66680,   0.00000, 270.00000, 900.00000);
      tollBooth22 = 0;
      return 1;
}
forward TollBooth();
public TollBooth()
{
      DestroyDynamicObject( tollBooth111 );
	  tollBooth1 = CreateDynamicObject(968, 1813.34851, 813.63531, 10.66680,   0.00000, 270.00000, 0.00000);//
      tollBooth11 = 0;
      return 1;
}


LoadTollBooth() {
	tollBooth5 = CreateDynamicObject(968,51.067,-1286.589,13.659,0.000,-90.200,-54.806);
    tollBooth6 = CreateDynamicObject(968,71.514,-1305.882,12.010,0.000,-89.399,-49.406);
    tollBooth7 = CreateDynamicObject(968,514.546,468.370,18.759,0.000,90.000,38.485);
    tollBooth8 = CreateDynamicObject(968,525.827,477.249,18.799,0.000,90.000,217.985);
    tollBooth9 = CreateDynamicObject(968,-159.520,371.172,11.722,0.000,90.000,166.787);
    tollBooth0 = CreateDynamicObject(968,-173.392,374.704,11.722,0.000,90.000,344.634);
    tollBooth4 = CreateDynamicObject(968,55.194,-1522.403,4.809,0.000,-90.000,89.192);
    tollBooth3 = CreateDynamicObject(968,53.587,-1541.730,4.809,0.000,-90.000,263.597);
	tollBooth1 = CreateDynamicObject(968, 1813.34851, 813.63531, 10.66680, 0.00000, 270.00000, 0.00000);
	tollBooth2 = CreateDynamicObject(968, 1780.06458, 802.22620, 10.66680, 0.00000, 270.00000, 900.00000);

    CreateDynamic3DTextLabel("{0A9DC9}[{FFFFFF}TOLL{0A9DC9}]\n{FFFFFF}To open the gate use {0A9DC9}/pass",0x33CCFFFF, 52.789,-1538.231,5.003,15, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, -1, -1, -1, 30.0);
	CreateDynamic3DTextLabel("{0A9DC9}[{FFFFFF}TOLL{0A9DC9}]\n{FFFFFF}To open the gate use {0A9DC9}/pass",0x33CCFFFF, 56.351,-1526.141,4.884,15, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, -1, -1, -1, 30.0);
	CreateDynamic3DTextLabel("{0A9DC9}[{FFFFFF}TOLL{0A9DC9}]\n{FFFFFF}To open the gate use {0A9DC9}/pass",0x33CCFFFF, 1809.4454,811.5417,10.8997,15, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, -1, -1, -1, 30.0);
	CreateDynamic3DTextLabel("{0A9DC9}[{FFFFFF}TOLL{0A9DC9}]\n{FFFFFF}To open the gate use {0A9DC9}/pass",0x33CCFFFF, 1783.6510,803.8441,11.0599,15, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, -1, -1, -1, 30.0);
	CreateDynamic3DTextLabel("{0A9DC9}[{FFFFFF}TOLL{0A9DC9}]\n{FFFFFF}To open the gate use {0A9DC9}/pass",0x33CCFFFF, 50.1882,-1282.9015,14.0709,15, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, -1, -1, -1, 30.0);
	CreateDynamic3DTextLabel("{0A9DC9}[{FFFFFF}TOLL{0A9DC9}]\n{FFFFFF}To open the gate use {0A9DC9}/pass",0x33CCFFFF, 68.1923,-1304.1959,12.4487,15, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, -1, -1, -1, 30.0);
	CreateDynamic3DTextLabel("{0A9DC9}[{FFFFFF}TOLL{0A9DC9}]\n{FFFFFF}To open the gate use {0A9DC9}/pass",0x33CCFFFF, 517.2233,472.0292,18.9297,15, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, -1, -1, -1, 30.0);
	CreateDynamic3DTextLabel("{0A9DC9}[{FFFFFF}TOLL{0A9DC9}]\n{FFFFFF}To open the gate use {0A9DC9}/pass",0x33CCFFFF, 523.5045,473.5910,18.9297,15, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, -1, -1, -1, 30.0);
	CreateDynamic3DTextLabel("{0A9DC9}[{FFFFFF}TOLL{0A9DC9}]\n{FFFFFF}To open the gate use {0A9DC9}/pass",0x33CCFFFF, -169.2154,374.7297,12.0781,15, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, -1, -1, -1, 30.0);
	CreateDynamic3DTextLabel("{0A9DC9}[{FFFFFF}TOLL{0A9DC9}]\n{FFFFFF}To open the gate use {0A9DC9}/pass",0x33CCFFFF, -163.9199,370.8330,12.0781,15, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, -1, -1, -1, 30.0);

	new tmpobjid;
	tmpobjid = CreateDynamicObject(18766,70.748,-1306.056,16.045,90.000,90.000,37.497);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18762,54.956,-1288.669,15.315,0.000,0.000,37.866);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,45.729,-1276.558,15.315,0.000,0.000,37.866);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18766,46.969,-1281.114,17.903,90.000,90.000,37.496);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18762,42.827,-1278.711,15.315,0.000,0.000,37.866);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,72.016,-1310.522,13.554,0.000,0.000,37.866);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,52.047,-1290.854,15.315,0.000,0.000,37.866);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18766,51.033,-1286.384,17.903,90.000,90.000,37.496);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18762,63.031,-1298.765,13.554,0.000,0.000,37.866);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18766,66.926,-1301.117,16.045,90.000,90.000,37.497);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18762,65.597,-1296.385,13.554,0.000,0.000,37.866);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,74.939,-1308.251,13.554,0.000,0.000,37.866);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(966,71.390,-1305.729,11.374,0.000,0.000,-49.339);
	tmpobjid = CreateDynamicObject(4642,45.687,-1279.371,14.450,0.000,0.000,306.604);
	tmpobjid = CreateDynamicObject(4642,72.817,-1307.641,12.724,0.000,0.000,306.604);
	tmpobjid = CreateDynamicObject(4642,52.394,-1288.195,14.450,0.000,0.000,306.604);
	tmpobjid = CreateDynamicObject(4642,65.381,-1298.697,12.724,0.000,0.000,306.604);
	tmpobjid = CreateDynamicObject(966,50.972,-1286.448,12.811,0.000,0.000,305.521);

	tmpobjid = CreateDynamicObject(18762,528.709,472.548,21.722,0.000,0.000,35.681);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18766,520.149,478.753,24.532,90.000,0.000,35.039);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18762,512.488,472.244,21.551,0.000,0.000,35.681);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18766,515.241,475.290,24.558,90.000,0.000,35.039);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,518.088,471.233,24.573,90.000,0.000,35.039);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18762,512.479,472.262,20.272,0.000,0.000,35.681);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18766,520.911,467.199,24.579,90.000,0.000,35.039);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18762,517.779,464.663,20.272,0.000,0.000,35.681);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,517.768,464.680,21.783,0.000,0.000,35.681);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,523.539,480.218,20.272,0.000,0.000,35.681);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,528.709,472.528,20.272,0.000,0.000,35.681);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,523.525,480.231,21.913,0.000,0.000,35.681);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18766,525.837,470.665,24.565,90.000,0.000,35.039);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,522.995,474.713,24.559,90.000,0.000,35.039);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(4642,526.546,475.264,19.328,0.000,0.000,127.839);
	tmpobjid = CreateDynamicObject(4642,513.856,470.669,19.328,0.000,0.000,307.676);
	tmpobjid = CreateDynamicObject(966,514.699,468.479,17.927,0.000,0.000,218.256);
	tmpobjid = CreateDynamicObject(966,525.697,477.131,17.927,0.000,0.000,38.170);
	tmpobjid = CreateDynamicObject(3785,529.058,472.096,20.172,0.000,0.000,311.995);
	tmpobjid = CreateDynamicObject(3785,518.181,464.204,20.172,0.000,0.000,314.744);
	tmpobjid = CreateDynamicObject(14699,527.491,469.917,22.644,0.000,0.000,31.781);
	tmpobjid = CreateDynamicObject(14699,519.045,471.209,22.644,0.000,0.000,29.281);
	tmpobjid = CreateDynamicObject(14699,521.971,466.295,22.644,0.000,0.000,29.281);
	tmpobjid = CreateDynamicObject(14699,523.986,475.240,22.644,0.000,0.000,29.281);
	tmpobjid = CreateDynamicObject(19121,524.896,478.571,18.432,0.000,0.000,0.000);
	tmpobjid = CreateDynamicObject(19121,516.247,466.653,18.432,0.000,0.000,0.000);

	tmpobjid = CreateDynamicObject(18762,-174.415,369.180,15.000,0.000,0.000,344.615);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18766,-162.478,368.772,17.086,90.000,0.000,73.950);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18762,-159.026,375.341,14.732,0.000,0.000,344.615);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,-174.413,369.160,13.607,0.000,0.000,344.615);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18766,-167.718,377.790,17.106,90.000,0.000,164.753);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,-167.272,370.147,17.086,90.000,0.000,73.950);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,-172.066,371.521,17.086,90.000,0.000,73.950);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,-162.906,376.464,17.086,90.000,0.000,164.753);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18762,-161.526,365.598,14.111,0.000,0.000,344.615);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,-161.545,365.605,13.607,0.000,0.000,344.615);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,-171.902,378.478,13.607,0.000,0.000,344.615);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,-159.028,375.315,13.607,0.000,0.000,344.615);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,-171.907,378.506,14.881,0.000,0.000,344.615);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(4642,-173.404,372.267,12.282,0.000,0.000,256.216);
	tmpobjid = CreateDynamicObject(966,-173.223,374.666,10.971,0.000,0.000,164.770);
	tmpobjid = CreateDynamicObject(4642,-160.784,369.254,12.282,0.000,0.000,74.593);
	tmpobjid = CreateDynamicObject(966,-159.701,371.221,10.971,0.000,0.000,346.603);
	tmpobjid = CreateDynamicObject(19121,-173.342,368.963,11.392,0.000,0.000,0.000);
	tmpobjid = CreateDynamicObject(19121,-162.446,366.341,11.392,0.000,0.000,0.000);
	tmpobjid = CreateDynamicObject(14680,-162.359,366.875,15.100,0.000,0.000,349.729);
	tmpobjid = CreateDynamicObject(14680,-168.301,367.673,15.100,0.000,0.000,349.729);
	tmpobjid = CreateDynamicObject(14680,-167.511,372.740,15.100,0.000,0.000,349.729);
	tmpobjid = CreateDynamicObject(14680,-160.851,371.996,15.100,0.000,0.000,349.729);

	tmpobjid = CreateDynamicObject(18766,65.275,-1525.567,11.132,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,64.275,-1532.036,11.061,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,40.683,-1538.132,11.085,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,56.121,-1530.577,11.043,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,42.118,-1528.339,11.079,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,43.076,-1522.761,11.064,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,45.581,-1538.900,11.081,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,50.323,-1539.604,11.064,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,46.863,-1529.010,11.080,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,51.274,-1529.712,11.021,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,55.144,-1540.337,11.048,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,60.467,-1531.164,11.101,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,47.993,-1523.542,11.060,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,52.668,-1524.232,11.061,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,57.179,-1524.975,11.142,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,61.017,-1525.462,11.043,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18762,55.137,-1530.958,4.237,0.000,0.000,352.001);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(4638,55.337,-1521.070,5.615,0.000,0.000,171.834);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	SetDynamicObjectMaterial(tmpobjid, 2, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(4638,53.546,-1543.133,5.615,0.000,0.000,358.505);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	SetDynamicObjectMaterial(tmpobjid, 2, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18766,55.991,-1540.373,11.038,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,60.467,-1531.164,11.043,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,60.050,-1540.918,11.088,90.000,90.000,351.282);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18766,62.963,-1541.336,11.200,90.000,90.000,352.731);
	SetDynamicObjectMaterial(tmpobjid, 0, 9515, "bigboxtemp1", "redbrickground256", 0);
	tmpobjid = CreateDynamicObject(18762,54.889,-1532.820,8.426,0.000,0.000,352.001);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,55.015,-1531.875,4.237,0.000,0.000,352.001);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,54.869,-1532.820,6.620,0.000,0.000,352.001);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,54.995,-1531.873,8.517,0.000,0.000,352.001);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(18762,55.137,-1530.958,8.936,0.000,0.000,352.001);
	SetDynamicObjectMaterial(tmpobjid, 0, 13691, "bevcunto2_lahills", "crazypave", 0);
	tmpobjid = CreateDynamicObject(966,53.604,-1541.573,4.054,0.000,0.000,263.574);
	tmpobjid = CreateDynamicObject(966,55.162,-1522.364,4.054,0.000,0.000,90.000);
	tmpobjid = CreateDynamicObject(1237,55.022,-1529.924,4.251,0.000,0.000,0.000);
	tmpobjid = CreateDynamicObject(1237,54.654,-1534.033,4.251,0.000,0.000,0.000);

	CreateDynamicObject(1569, 1798.83069, 801.99518, 10.99730,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(14411, 1799.51111, 799.42389, 7.84370,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(957, 1801.28760, 799.66632, 10.89630,   0.00000, 900.00000, 0.00000);
	CreateDynamicObject(957, 1801.28760, 800.66632, 11.39630,   0.00000, 900.00000, 0.00000);
	CreateDynamicObject(957, 1801.28760, 801.66632, 11.89630,   0.00000, 900.00000, 0.00000);
	CreateDynamicObject(957, 1797.78760, 801.66632, 11.89630,   0.00000, 900.00000, 0.00000);
	CreateDynamicObject(957, 1797.78760, 800.66632, 11.39630,   0.00000, 900.00000, 0.00000);
	CreateDynamicObject(957, 1797.78760, 799.66632, 10.89630,   0.00000, 900.00000, 0.00000);
	CreateDynamicObject(1569, 1798.83069, 803.33319, 11.13330,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19325, 1795.80859, 802.65051, 13.36218,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19466, 1801.32300, 803.58691, 13.90050,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1801.39990, 805.82648, 13.90050,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1801.32300, 803.58691, 11.96550,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1801.47681, 808.06641, 13.90050,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1801.39990, 805.82648, 11.96550,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1801.55566, 810.30511, 13.90050,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1801.63354, 812.54498, 13.90050,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1801.55566, 810.30511, 11.96550,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1801.63354, 812.54498, 11.96550,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19325, 1797.14197, 813.66656, 13.36218,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19466, 1792.63354, 812.54498, 11.96550,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1792.55652, 810.30713, 11.96550,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1792.55652, 810.30713, 13.90050,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1792.63354, 812.54498, 13.90050,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1792.47852, 808.06842, 13.90050,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1792.40051, 805.82849, 13.90050,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1792.40051, 805.82849, 11.96550,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1792.32251, 803.59088, 13.90050,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(19466, 1792.32251, 803.59088, 11.96550,   0.00000, 0.00000, 358.01700);
	CreateDynamicObject(2208, 1800.49890, 809.39258, 11.16090,   0.00000, 0.00000, -92.00000);
	CreateDynamicObject(1714, 1794.76489, 807.90405, 11.16100,   0.00000, 0.00000, -90.00000);
	CreateDynamicObject(2208, 1793.50171, 809.28235, 11.16090,   0.00000, 0.00000, -92.00000);
	CreateDynamicObject(1714, 1799.16028, 808.10992, 11.16100,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(2164, 1794.12524, 813.07373, 11.14740,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2161, 1795.89136, 813.08191, 11.15520,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2161, 1797.22144, 813.08191, 11.15520,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2164, 1798.55725, 813.07172, 11.14740,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2250, 1795.71606, 812.93738, 12.95650,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2249, 1797.67432, 812.87671, 13.17230,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2196, 1800.72632, 808.66833, 12.02570,   0.00000, 0.00000, 234.06738);
	CreateDynamicObject(2167, 1800.32825, 813.07520, 11.16140,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2291, 1797.01111, 804.32043, 11.16080,   0.00000, 0.00000, 207.18959);
	CreateDynamicObject(2291, 1794.41711, 804.03638, 11.16080,   0.00000, 0.00000, 139.95801);
	CreateDynamicObject(1822, 1794.75635, 803.27527, 11.16040,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2690, 1797.86804, 803.28003, 13.02330,   0.00000, 0.00000, 900.00000);
	CreateDynamicObject(19893, 1793.61072, 807.93860, 12.02560,   0.00000, 0.00000, -268.15701);
	CreateDynamicObject(19893, 1800.46680, 808.13391, 12.02560,   0.00000, 0.00000, 268.15695);
	CreateDynamicObject(2261, 1793.54199, 812.59583, 13.11710,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2264, 1799.81006, 812.59583, 13.59590,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2195, 1800.51172, 810.36987, 11.77330,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2195, 1800.37708, 805.81140, 11.77330,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19820, 1793.90881, 812.88220, 12.99409,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19821, 1794.59070, 812.90698, 12.99350,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19822, 1795.24365, 812.90179, 12.99350,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19624, 1793.60681, 809.12292, 12.11340,   90.00000, 90.00000, 0.00000);
	CreateDynamicObject(19786, 1796.78467, 813.14948, 14.70290,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(957, 1793.74365, 808.18109, 14.77000,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(957, 1795.74365, 808.18109, 14.77000,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(957, 1796.74365, 808.18109, 14.77000,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(957, 1797.74365, 808.18109, 14.77000,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(957, 1799.74365, 808.18109, 14.77000,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(957, 1788.29858, 797.43903, 18.45520,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(957, 1788.29858, 797.43903, 26.45520,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(957, 1788.29858, 797.43903, 22.45520,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(957, 1805.79858, 797.43903, 26.45520,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(957, 1797.29858, 797.43903, 26.45520,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(957, 1805.79858, 797.43903, 22.45520,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(957, 1805.79858, 797.43903, 18.45520,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(957, 1797.29858, 797.43903, 18.45520,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(957, 1801.87317, 805.07361, 11.02360,   0.00000, 90.00000, 900.00000);
	CreateDynamicObject(957, 1801.97119, 807.91559, 11.02360,   0.00000, 90.00000, 900.00000);
	CreateDynamicObject(957, 1802.08215, 811.07361, 11.02360,   0.00000, 90.00000, 900.00000);
	CreateDynamicObject(957, 1786.30493, 790.84229, 15.96940,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(957, 1803.30493, 790.84229, 15.96940,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(957, 1798.30493, 790.84229, 15.96940,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(957, 1791.30493, 790.84229, 15.96940,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(957, 1794.80493, 790.84229, 15.96940,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(2813, 1795.27014, 803.76202, 11.63821,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2824, 1800.36816, 806.95227, 12.02553,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2825, 1793.44287, 806.80835, 12.02590,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(2966, 1793.53369, 808.50897, 12.05570,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(966, 1813.42493, 813.62769, 9.85020,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(967, 1789.18030, 802.35437, 9.85930,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(966, 1780.07898, 802.22949, 9.85020,   0.00000, 0.00000, 900.00000);
	CreateDynamicObject(967, 1804.39075, 813.58795, 9.85930,   0.00000, 0.00000, -90.00000);
	CreateDynamicObject(957, 1818.43018, 820.81952, 16.85590,   0.00000, 90.00000, -90.00000);
	CreateDynamicObject(957, 1813.43018, 820.81952, 16.85590,   0.00000, 90.00000, -90.00000);
	CreateDynamicObject(957, 1808.43018, 820.81952, 16.85590,   0.00000, 90.00000, -90.00000);
	CreateDynamicObject(957, 1803.43018, 820.81952, 16.85590,   0.00000, 90.00000, -90.00000);
	CreateDynamicObject(957, 1798.43018, 820.81952, 16.85590,   0.00000, 90.00000, -90.00000);
	CreateDynamicObject(957, 1793.43018, 820.81952, 16.85590,   0.00000, 90.00000, -90.00000);
	CreateDynamicObject(957, 1788.43018, 820.81952, 16.85590,   0.00000, 90.00000, -90.00000);
	CreateDynamicObject(957, 1783.43018, 820.81952, 16.85590,   0.00000, 90.00000, -90.00000);
	CreateDynamicObject(957, 1778.43018, 820.81952, 16.85590,   0.00000, 90.00000, -90.00000);
	CreateDynamicObject(957, 1774.43018, 820.81952, 16.85590,   0.00000, 90.00000, -90.00000);
	CreateDynamicObject(957, 1794.17053, 802.16858, 10.93660,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(957, 1792.14331, 812.86047, 10.87000,   0.00000, 90.00000, 0.00000);
	CreateDynamicObject(957, 1791.96130, 807.86047, 10.87000,   0.00000, 90.00000, 0.00000);
	CreateDynamicObject(957, 1791.80127, 802.86047, 10.87000,   0.00000, 90.00000, 0.00000);
	CreateDynamicObject(957, 1792.14331, 812.86047, 15.31560,   0.00000, 90.00000, 0.00000);
	CreateDynamicObject(957, 1791.97327, 807.86047, 15.31560,   0.00000, 90.00000, 0.00000);
	CreateDynamicObject(957, 1791.80127, 802.86047, 15.31560,   0.00000, 90.00000, 0.00000);
	CreateDynamicObject(957, 1801.87317, 805.07361, 15.31560,   0.00000, 90.00000, 900.00000);
	CreateDynamicObject(957, 1802.08215, 811.07361, 15.31560,   0.00000, 90.00000, 900.00000);
	CreateDynamicObject(957, 1801.97119, 807.91559, 15.31560,   0.00000, 90.00000, 900.00000);
	CreateDynamicObject(957, 1794.46436, 813.09723, 14.94110,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(957, 1798.96436, 813.09723, 14.94110,   0.00000, 90.00000, 90.00000);
	CreateDynamicObject(957, 1792.14331, 812.86047, 15.31560,   0.00000, 90.00000, 0.00000);
	CreateDynamicObject(957, 1791.97327, 807.86047, 15.31560,   0.00000, 90.00000, 0.00000);
	CreateDynamicObject(957, 1791.80127, 802.86047, 15.31560,   0.00000, 90.00000, 0.00000);
	CreateDynamicObject(957, 1808.30493, 790.84229, 15.96940,   0.00000, 90.00000, 90.00000);
	/////////////////////////////////////////texture na TollBooth////////////////////////////////////
	new bsa = CreateObject(4238, 1797.1707, 797.2317, 22.4085, 0.0000, 0.0000, 30.2910);
	SetObjectMaterialText(bsa, "LS - LV", 0, 140, "Arial Black", 65, 1, -16777216, 0, 1);
	new naTollBooth = CreateDynamicObject(18981, 1796.92712, 806.85156, -1.49230,   -1.50000, 0.00000, 358.60599);
	SetDynamicObjectMaterial(naTollBooth, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFD9D9D9);
	new naTollBooth1 = CreateDynamicObject(18980, 1797.24255, 819.80359, 4.32060,   0.00000, 0.00000, 358.60599);
	SetDynamicObjectMaterial(naTollBooth1, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFD9D9D9);
	new naTollBooth2 = CreateDynamicObject(18980, 1796.63855, 795.05359, 4.32060,   0.00000, 0.00000, 358.60599);
	SetDynamicObjectMaterial(naTollBooth2, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFD9D9D9);
	new naTollBooth3 = CreateDynamicObject(18981, 1778.29114, 806.85162, -1.49230,   -1.50000, 0.00000, 358.66199);
	SetDynamicObjectMaterial(naTollBooth3, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFD9D9D9);
	new naTollBooth4 = CreateDynamicObject(18980, 1778.01648, 795.05359, 4.32060,   0.00000, 0.00000, 358.66199);
	SetDynamicObjectMaterial(naTollBooth4, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFD9D9D9);
	new naTollBooth5 = CreateDynamicObject(18980, 1778.59009, 819.59009, 4.32060,   0.00000, 0.00000, 358.66199);
	SetDynamicObjectMaterial(naTollBooth5, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFD9D9D9);
	new naTollBooth6 = CreateDynamicObject(18981, 1815.79114, 806.85162, -1.49230,   -1.50000, 0.00000, 358.66199);
	SetDynamicObjectMaterial(naTollBooth6, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFD9D9D9);
	new naTollBooth7 = CreateDynamicObject(18980, 1815.51648, 795.05359, 4.32060,   0.00000, 0.00000, 358.66199);
	SetDynamicObjectMaterial(naTollBooth7, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFD9D9D9);
	new naTollBooth8 = CreateDynamicObject(18980, 1816.08850, 819.59009, 4.32060,   0.00000, 0.00000, 358.66199);
	SetDynamicObjectMaterial(naTollBooth8, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFD9D9D9);
	new naTollBooth9 = CreateDynamicObject(18981, 1786.04749, 808.31702, 16.79760,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(naTollBooth9, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFD9D9D9);
	new naTollBooth10 = CreateDynamicObject(18981, 1808.04749, 808.31897, 16.79960,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(naTollBooth10, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFD9D9D9);
	new naTollBooth11 = CreateDynamicObject(18981, 1786.04956, 804.31702, 16.79560,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(naTollBooth11, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFD9D9D9);
	new naTollBooth12 = CreateDynamicObject(18981, 1808.04553, 804.31500, 16.79760,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(naTollBooth12, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFD9D9D9);
	new naTollBooth13 = CreateDynamicObject(18762, 1787.06384, 791.34332, 15.85530,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(naTollBooth13, 0, 13066, "sw_fact01a", "corugwall1", 0xFFFFFFFF);
	new naTollBooth14 = CreateDynamicObject(18762, 1792.06384, 791.34332, 15.85530,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(naTollBooth14, 0, 13066, "sw_fact01a", "corugwall1", 0xFFFFFFFF);
	new naTollBooth15 = CreateDynamicObject(18762, 1797.06384, 791.34332, 15.85530,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(naTollBooth15, 0, 13066, "sw_fact01a", "corugwall1", 0xFFFFFFFF);
	new naTollBooth16 = CreateDynamicObject(18762, 1802.06384, 791.34332, 15.85530,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(naTollBooth16, 0, 13066, "sw_fact01a", "corugwall1", 0xFFFFFFFF);
	new naTollBooth17 = CreateDynamicObject(18762, 1807.06384, 791.34332, 15.85530,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(naTollBooth17, 0, 13066, "sw_fact01a", "corugwall1", 0xFFFFFFFF);
	new tollboothTexture = CreateDynamicObject(18762, 1799.65405, 813.59711, 10.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture1 = CreateDynamicObject(18762, 1792.56580, 810.61511, 10.27150,   0.00000, 90.00000, -92.00000);
	SetDynamicObjectMaterial(tollboothTexture1, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture2 = CreateDynamicObject(18762, 1794.65405, 813.59711, 10.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture2, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture3 = CreateDynamicObject(18762, 1794.30371, 802.66937, 10.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture3, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture4 = CreateDynamicObject(18762, 1799.30408, 802.67108, 10.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture4, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture5 = CreateDynamicObject(18762, 1792.39111, 805.61981, 10.27150,   0.00000, 90.00000, -92.00000);
	SetDynamicObjectMaterial(tollboothTexture5, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture6 = CreateDynamicObject(18762, 1801.56628, 810.65088, 10.27150,   0.00000, 90.00000, -92.00000);
	SetDynamicObjectMaterial(tollboothTexture6, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture7 = CreateDynamicObject(18762, 1801.39221, 805.65552, 10.27150,   0.00000, 90.00000, -92.00000);
	SetDynamicObjectMaterial(tollboothTexture7, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture8 = CreateDynamicObject(18762, 1794.65405, 813.59711, 11.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture8, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture9 = CreateDynamicObject(18762, 1799.65405, 813.59711, 11.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture9, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture10 = CreateDynamicObject(18762, 1792.56580, 810.61511, 11.27150,   0.00000, 90.00000, -92.00000);
	SetDynamicObjectMaterial(tollboothTexture10, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture11 = CreateDynamicObject(18762, 1792.39111, 805.61981, 11.27150,   0.00000, 90.00000, -92.00000);
	SetDynamicObjectMaterial(tollboothTexture11, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture12 = CreateDynamicObject(18762, 1794.30371, 802.66937, 11.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture12, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture13 = CreateDynamicObject(18762, 1799.30408, 802.66913, 11.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture13, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture14 = CreateDynamicObject(18762, 1801.39221, 805.65552, 11.27150,   0.00000, 90.00000, -92.00000);
	SetDynamicObjectMaterial(tollboothTexture14, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture15 = CreateDynamicObject(18762, 1799.30408, 802.66913, 12.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture15, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture16 = CreateDynamicObject(18762, 1799.30408, 802.66913, 13.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture16, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture17 = CreateDynamicObject(18762, 1799.30408, 802.66913, 14.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture17, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture18 = CreateDynamicObject(18762, 1799.30408, 802.66913, 15.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture18, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture19 = CreateDynamicObject(18762, 1792.30212, 802.66772, 13.27290,   0.00000, 0.00000, -90.00000);
	SetDynamicObjectMaterial(tollboothTexture19, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture20 = CreateDynamicObject(18762, 1794.30371, 802.66913, 15.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture20, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture21 = CreateDynamicObject(18762, 1797.79712, 801.65271, 9.39690,   0.00000, 0.00000, 358.60599);
	SetDynamicObjectMaterial(tollboothTexture21, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture22 = CreateDynamicObject(18762, 1801.30408, 801.68268, 9.39690,   0.00000, 0.00000, -90.00000);
	SetDynamicObjectMaterial(tollboothTexture22, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture23 = CreateDynamicObject(14411, 1799.51111, 799.42389, 7.84370,   0.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture23, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture24 = CreateDynamicObject(18762, 1801.30408, 800.68268, 8.89690,   0.00000, 0.00000, -90.00000);
	SetDynamicObjectMaterial(tollboothTexture24, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture25 = CreateDynamicObject(18762, 1797.77112, 800.65271, 8.89690,   0.00000, 0.00000, 358.60599);
	SetDynamicObjectMaterial(tollboothTexture25, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture26 = CreateDynamicObject(18762, 1797.74707, 799.65271, 8.39690,   0.00000, 0.00000, 358.60599);
	SetDynamicObjectMaterial(tollboothTexture26, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture27 = CreateDynamicObject(18762, 1801.30408, 799.68268, 8.39690,   0.00000, 0.00000, -90.00000);
	SetDynamicObjectMaterial(tollboothTexture27, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture28 = CreateDynamicObject(19325, 1797.14197, 813.66656, 13.36218,   0.00000, 0.00000, 90.00000);
	SetDynamicObjectMaterial(tollboothTexture28, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture29 = CreateDynamicObject(18762, 1801.56628, 810.65088, 11.27150,   0.00000, 90.00000, -92.00000);
	SetDynamicObjectMaterial(tollboothTexture29, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture30 = CreateDynamicObject(18762, 1799.65405, 813.59711, 12.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture30, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture31 = CreateDynamicObject(18762, 1799.65405, 813.59711, 13.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture31, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture32 = CreateDynamicObject(18762, 1799.65405, 813.59711, 14.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture32, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture33 = CreateDynamicObject(18762, 1799.65405, 813.59711, 15.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture33, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture34 = CreateDynamicObject(18762, 1794.65405, 813.59711, 12.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture34, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture35 = CreateDynamicObject(18762, 1794.65405, 813.59711, 13.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture35, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture36 = CreateDynamicObject(18762, 1794.65405, 813.59711, 14.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture36, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture37 = CreateDynamicObject(18762, 1794.65405, 813.59711, 15.27150,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture37, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture38 = CreateDynamicObject(18762, 1792.56580, 810.61511, 15.27150,   0.00000, 90.00000, -92.00000);
	SetDynamicObjectMaterial(tollboothTexture38, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture39 = CreateDynamicObject(18762, 1792.39111, 805.61981, 15.27150,   0.00000, 90.00000, -92.00000);
	SetDynamicObjectMaterial(tollboothTexture39, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture40 = CreateDynamicObject(18762, 1801.56628, 810.65088, 15.27150,   0.00000, 90.00000, -92.00000);
	SetDynamicObjectMaterial(tollboothTexture40, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new tollboothTexture41 = CreateDynamicObject(18762, 1794.57971, 808.16913, 15.27550,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture41, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new tollboothTexture42 = CreateDynamicObject(18762, 1799.30371, 808.16913, 15.27350,   0.00000, 90.00000, 0.00000);
	SetDynamicObjectMaterial(tollboothTexture42, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new tollboothTexture43 = CreateDynamicObject(18762, 1801.39221, 805.65552, 15.27150,   0.00000, 90.00000, -92.00000);
	SetDynamicObjectMaterial(tollboothTexture43, 0, 8399, "vgs_shops", "vgsclubwall05_128", 0xFFFFFFFF);
	new podunutra = CreateDynamicObject(19377, 1797.13623, 808.20093, 11.07260,   0.00000, 90.00000, -92.00000);
	SetDynamicObjectMaterial(podunutra, 0, 13007, "sw_bankint", "woodfloor1", 0xFFFFFFFF);
	new plafon = CreateDynamicObject(19377, 1797.13623, 808.20093, 15.64960,   0.00000, 90.00000, -92.00000);
	SetDynamicObjectMaterial(plafon, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFFAFAFA);
	new gorevelikozanatpis = CreateDynamicObject(19378, 1792.00879, 797.52972, 21.74050,   0.00000, 0.00000, 90.00000);
	SetDynamicObjectMaterial(gorevelikozanatpis, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new gorevelikozanatpis1 = CreateDynamicObject(19378, 1801.64282, 797.52972, 21.74050,   0.00000, 0.00000, 90.00000);
	SetDynamicObjectMaterial(gorevelikozanatpis1, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new ovdedrugaboja = CreateDynamicObject(19461, 1797.27893, 797.40369, 22.29540,   0.00000, 0.00000, 90.00000);
	SetDynamicObjectMaterial(ovdedrugaboja, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFFAFAFA);
	new okvirzavrataa = CreateDynamicObject(19429, 1799.57825, 802.12469, 11.79630,   0.00000, 0.00000, 90.00000);
	SetDynamicObjectMaterial(okvirzavrataa, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new okvirzavrataar = CreateDynamicObject(19429, 1799.57825, 803.19470, 11.89830,   0.00000, 0.00000, 90.00000);
	SetDynamicObjectMaterial(okvirzavrataar, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new nekimalinatpis = CreateDynamicObject(11737, 1798.97925, 802.16919, 14.34610,   90.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial(nekimalinatpis, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new nekimalinatpis1 = CreateDynamicObject(11737, 1799.99622, 802.16919, 14.35010,   90.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial(nekimalinatpis1, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new nzm = CreateDynamicObject(19366, 1801.57080, 810.76837, 10.08080,   0.00000, 0.00000, 358.01700);
	SetDynamicObjectMaterial(nzm, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new nzm1 = CreateDynamicObject(19366, 1801.63086, 812.45038, 10.08280,   0.00000, 0.00000, 358.01700);
	SetDynamicObjectMaterial(nzm1, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new nzm2 = CreateDynamicObject(19366, 1801.38440, 805.35760, 10.08080,   0.00000, 0.00000, 358.01700);
	SetDynamicObjectMaterial(nzm2, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new nzm3 = CreateDynamicObject(19366, 1801.35840, 804.66162, 10.08280,   0.00000, 0.00000, 358.01700);
	SetDynamicObjectMaterial(nzm3, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new nzm4 = CreateDynamicObject(19366, 1792.39514, 805.38019, 10.08280,   0.00000, 0.00000, 358.01700);
	SetDynamicObjectMaterial(nzm4, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new nzm5 = CreateDynamicObject(19366, 1792.36292, 804.41882, 10.08480,   0.00000, 0.00000, 358.01700);
	SetDynamicObjectMaterial(nzm5, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new nzm6 = CreateDynamicObject(19366, 1792.56824, 810.75220, 10.08480,   0.00000, 0.00000, 358.01700);
	SetDynamicObjectMaterial(nzm6, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new nzm7 = CreateDynamicObject(19366, 1792.60315, 811.81732, 10.08680,   0.00000, 0.00000, 358.01700);
	SetDynamicObjectMaterial(nzm7, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFCCCCCC);
	new dugackalinijag = CreateDynamicObject(19089, 1801.51819, 809.19092, 12.93160,   0.00000, 0.00000, 0.00000);
   	SetDynamicObjectMaterial(dugackalinijag, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFFAFAFA);
	new dugackalinijag1 = CreateDynamicObject(19089, 1801.43555, 806.93030, 12.93160,   0.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial(dugackalinijag1, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFFAFAFA);
	new dugackalinijag2 = CreateDynamicObject(19089, 1792.51770, 809.18988, 12.93160,   0.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial(dugackalinijag2, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFFAFAFA);
	new dugackalinijag3 = CreateDynamicObject(19089, 1792.43811, 806.95740, 12.93160,   0.00000, 0.00000, 0.00000);
	SetDynamicObjectMaterial(dugackalinijag3, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFFAFAFA);
	new dugackalinijag4 = CreateDynamicObject(19089, 1792.68616, 813.96399, 12.92180,   0.00000, 90.00000, 88.00000);
	SetDynamicObjectMaterial(dugackalinijag4, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFFAFAFA);
	new dugackalinijag5 = CreateDynamicObject(19089, 1801.54578, 810.16998, 12.92180,   0.00000, 90.00000, 88.00000);
	SetDynamicObjectMaterial(dugackalinijag5, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFFAFAFA);
	new dugackalinijag6 = CreateDynamicObject(19089, 1792.56226, 810.46399, 12.92180,   0.00000, 90.00000, 88.00000);
	SetDynamicObjectMaterial(dugackalinijag6, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFFAFAFA);
	new dugackalinijag7 = CreateDynamicObject(19089, 1801.66797, 813.66998, 12.92180,   0.00000, 90.00000, 88.00000);
	SetDynamicObjectMaterial(dugackalinijag7, 0, 8839, "vgsecarshow", "lightblue_64", 0xFFFAFAFA);

}


CMD:pass(playerid, params[])
{
    if(tollbothStatus == 1 && !IsLawEnforcement(playerid)) {
        return SendClientMessage(playerid, COLOR_GREY, "The tolls are currently shut down and you cannot pass through.");
    }
	if(PlayerInfo[playerid][pCash] < 85)
	{
	    return SendClientMessage(playerid, COLOR_GREY, "You don't have enough money to pay for the toll");
	}
 	if (IsPlayerInRangeOfPoint(playerid, 7, 1813.34851, 813.63531, 10.66680))
	{
		if(tollBooth11 == 1) { SCM(playerid, COLOR_GREY, "** Contact a developer"); return 1; }
   		DestroyDynamicObject( tollBooth1 );
 		tollBooth111 = CreateDynamicObject(968, 1813.34851, 813.63531, 10.66680,   0.00000, 0.00000, 0.00000);
 		SetTimerEx("TollBooth", 5000, false, "i", playerid);
   		SCM(playerid, COLOR_WHITE,"{0A9DC9}Toll Guard: {FFFFFF}The toll is now open, you have 5 seconds to pass through it.");
		tollBooth11 = 1;
		GivePlayerCash(playerid, -15);
	}
	else if (IsPlayerInRangeOfPoint(playerid, 7, -173.392,374.704,11.722))
	{
		if(tollBooth00 == 1) { SCM(playerid, COLOR_GREY, "** The tool is open."); return 1; }
   		DestroyDynamicObject( tollBooth0 );
 		tollBooth000 = CreateDynamicObject(968,-173.392,374.704,11.722,0.000,0.000,0.00);
 		SetTimerEx("TollBooth10", 5000, false, "i", playerid);
   		SCM(playerid, COLOR_WHITE,"{0A9DC9}Toll Guard: {FFFFFF}The toll is now open, you have 5 seconds to pass through it.");
		tollBooth00 = 1;
		GivePlayerCash(playerid, -15);
	}
    else if (IsPlayerInRangeOfPoint(playerid, 7, -159.520,371.172,11.722))
	{
		if(tollBooth99 == 1) { SCM(playerid, COLOR_GREY, "** The tool is open."); return 1; }
   		DestroyDynamicObject( tollBooth9 );
 		tollBooth999 = CreateDynamicObject(968,-159.520,371.172,11.722,0.000,0.000,0);
 		SetTimerEx("TollBooth9", 5000, false, "i", playerid);
   		SCM(playerid, COLOR_WHITE,"{0A9DC9}Toll Guard: {FFFFFF}The toll is now open, you have 5 seconds to pass through it.");
		tollBooth99 = 1;
		GivePlayerCash(playerid, -15);
	}
	else if (IsPlayerInRangeOfPoint(playerid, 7, 525.827,477.249,18.799))
	{
		if(tollBooth88 == 1) { SCM(playerid, COLOR_GREY, "** The tool is open."); return 1; }
   		DestroyDynamicObject( tollBooth8 );
 		tollBooth888 = CreateDynamicObject(968,525.827,477.249,18.799,0.000,0.000,0);
 		SetTimerEx("TollBooth8", 5000, false, "i", playerid);
   		SCM(playerid, COLOR_WHITE,"{0A9DC9}Toll Guard: {FFFFFF}The toll is now open, you have 5 seconds to pass through it.");
		tollBooth88 = 1;
	}
    else if (IsPlayerInRangeOfPoint(playerid, 7, 514.546,468.370,18.759))
	{
		if(tollBooth77 == 1) { SCM(playerid, COLOR_GREY, "** The tool is open."); return 1; }
   		DestroyDynamicObject( tollBooth7 );
 		tollBooth777 = CreateDynamicObject(968,514.546,468.370,18.759,0.000,0.000,0);
 		SetTimerEx("TollBooth7", 5000, false, "i", playerid);
   		SCM(playerid, COLOR_WHITE,"{0A9DC9}Toll Guard: {FFFFFF}The toll is now open, you have 5 seconds to pass through it.");
		tollBooth77 = 1;
		GivePlayerCash(playerid, -15);
	}
	else if (IsPlayerInRangeOfPoint(playerid, 7, 71.514,-1305.882,12.010))
	{
		if(tollBooth66 == 1) { SCM(playerid, COLOR_GREY, "** The tool is open."); return 1; }
   		DestroyDynamicObject( tollBooth6 );
 		tollBooth666 = CreateDynamicObject(968,71.514,-1305.882,12.010,0.000,0.000,0);
 		SetTimerEx("TollBooth6", 5000, false, "i", playerid);
   		SCM(playerid, COLOR_WHITE,"{0A9DC9}Toll Guard: {FFFFFF}The toll is now open, you have 5 seconds to pass through it.");
		tollBooth66 = 1;
		GivePlayerCash(playerid, -15);
	}
	else if (IsPlayerInRangeOfPoint(playerid, 7, 51.067,-1286.589,13.659))
	{
		if(tollBooth55 == 1) { SCM(playerid, COLOR_GREY, "** The tool is open."); return 1; }
   		DestroyDynamicObject( tollBooth5 );
 		tollBooth555 = CreateDynamicObject(968,51.067,-1286.589,13.659,0.000,0.000,0);
 		SetTimerEx("TollBooth5", 5000, false, "i", playerid);
   		SCM(playerid, COLOR_WHITE,"{0A9DC9}Toll Guard: {FFFFFF}The toll is now open, you have 5 seconds to pass through it.");
		tollBooth55 = 1;
		GivePlayerCash(playerid, -15);
	}
	else if (IsPlayerInRangeOfPoint(playerid, 7, 53.587,-1541.730,4.809))
	{
		if(tollBooth33 == 1) { SCM(playerid, COLOR_GREY, "** The tool is open."); return 1; }
   		DestroyDynamicObject( tollBooth3 );
 		tollBooth333 = CreateDynamicObject(968,53.587,-1541.730,4.809,0.000,0.000,0);
 		SetTimerEx("TollBooth3", 5000, false, "i", playerid);
   		SCM(playerid, COLOR_WHITE,"{0A9DC9}Toll Guard: {FFFFFF}The toll is now open, you have 5 seconds to pass through it.");
		tollBooth33 = 1;
		GivePlayerCash(playerid, -15);
	}
	else if (IsPlayerInRangeOfPoint(playerid, 7, 1780.06458, 802.22620, 10.66680))
	{
		if(tollBooth22 == 1) { SCM(playerid, COLOR_GREY, "** The tool is open."); return 1; }
   		DestroyDynamicObject( tollBooth2 );
 		tollBooth222 = CreateDynamicObject(968, 1780.06458, 802.22620, 10.66680,   0.00000, 0.00000, 900.00000);
 		SetTimerEx("TollBooth2", 5000, false, "i", playerid);
   		SCM(playerid, COLOR_WHITE,"{0A9DC9}Toll Guard: {FFFFFF}The toll is now open, you have 5 seconds to pass through it.");
		tollBooth22 = 1;
		GivePlayerCash(playerid, -15);
	}
	else if (IsPlayerInRangeOfPoint(playerid, 7, 55.194,-1522.403,4.809))
	{
		if(tollBooth44 == 1) { SCM(playerid, COLOR_GREY, "** The tool is open."); return 1; }
   		DestroyDynamicObject( tollBooth4 );
 		tollBooth444 = CreateDynamicObject(968,55.194,-1522.403,4.809,0.000,0.000,0);
 		SetTimerEx("TollBooth4", 5000, false, "i", playerid);
   		SCM(playerid, COLOR_WHITE,"{0A9DC9}Toll Guard: {FFFFFF}The toll is now open, you have 5 seconds to pass through it.");
		tollBooth44 = 1;
		GivePlayerCash(playerid, -15);
	}
 	return 1;
}

CMD:shutdowntoll(playerid, params[]) {

    new faction = PlayerInfo[playerid][pFaction];
    if(faction != -1 && GetFactionType(playerid) != FACTION_GOVERNMENT) {
        return SendClientMessageEx(playerid, COLOR_GREY, "You are not authorized to use this command.");
    }
    tollbothStatus = !tollbothStatus;

    for(new i = 0; i < MAX_FACTIONS; i++) {
        if(FactionInfo[i][fType] == FACTION_GOVERNMENT || FactionInfo[i][fType] == FACTION_POLICE || FactionInfo[i][fType] == FACTION_FEDERAL
        || FactionInfo[i][fType] == FACTION_ARMY || FactionInfo[i][fType] == FACTION_SHERIFF) {
            SendFactionMessage(i, COLOR_YELLOW, "Dept: The government has %s all country tollbooths", tollbothStatus == 1 ? "locked" : "unlocked");
        }
    }
    SendClientMessageEx(playerid, COLOR_GREY, "You have %s tollbooth", tollbothStatus == 1 ? "locked" : "unlocked");
    return 1;
}