#include <a_samp>
#undef MAX_PLAYERS
#define MAX_PLAYERS 200
#include <streamer>

public OnFilterScriptInit()
{
	//benches
	new tmpobjid;
	tmpobjid = CreateDynamicObject(1256, 1181.161987, -1315.250000, 13.232000, 0.000000, 0.000000, 179.994995, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 5708, "hospital_lawn", "allsaints_law", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 13364, "cetown3cs_t", "ws_sandstone2", 0x00000000);
	tmpobjid = CreateDynamicObject(1256, 1181.161132, -1332.149414, 13.217000, 0.000000, 0.000000, 179.994995, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 5708, "hospital_lawn", "allsaints_law", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 13364, "cetown3cs_t", "ws_sandstone2", 0x00000000);
	tmpobjid = CreateDynamicObject(1256, 1215.363159, -1309.771118, 13.227000, 0.000000, 0.000000, -0.305002, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 3475, "vgsn_fncelec_pst", "ws_oldpainted_64", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 13364, "cetown3cs_t", "ws_sandstone2", 0x00000000);
	tmpobjid = CreateDynamicObject(1256, 1215.103149, -1358.731689, 13.227000, 0.000000, 0.000000, -0.305002, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 3475, "vgsn_fncelec_pst", "ws_oldpainted_64", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 13364, "cetown3cs_t", "ws_sandstone2", 0x00000000);
	tmpobjid = CreateDynamicObject(19482, 1177.410766, -1309.142211, 12.902890, 0.503423, -85.498916, 0.120425, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterialText(tmpobjid, 0, "{ffff00} c", 100, "Webdings", 199, 1, 0x00000000, 0x00000000, 2);
	tmpobjid = CreateDynamicObject(19482, 1176.709594, -1308.591308, 12.941343, -0.095910, -84.899024, 0.148692, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterialText(tmpobjid, 0, "{FFFF00} AMBULANCE", 120, "Ariel", 40, 1, 0x00000000, 0x00000000, 1);
	tmpobjid = CreateDynamicObject(19482, 1177.410400, -1339.624267, 12.987483, -0.100925, -87.597663, 0.116799, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterialText(tmpobjid, 0, "{ffff00} c", 100, "Webdings", 199, 1, 0x00000000, 0x00000000, 2);
	tmpobjid = CreateDynamicObject(19482, 1176.708496, -1339.073120, 12.994450, -0.700892, -86.997627, 0.123100, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterialText(tmpobjid, 0, "{FFFF00} AMBULANCE", 120, "Ariel", 40, 1, 0x00000000, 0x00000000, 1);
	tmpobjid = CreateDynamicObject(19482, 1177.468261, -1339.072875, 12.954651, -0.700892, -86.997627, 0.123100, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterialText(tmpobjid, 0, "{ffff00} ONLY", 120, "Ariel", 40, 1, 0x00000000, 0x00000000, 1);
	tmpobjid = CreateDynamicObject(19482, 1177.478027, -1308.572387, 12.885726, -0.124278, -87.177108, -0.450193, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterialText(tmpobjid, 0, "{ffff00} ONLY", 120, "Ariel", 40, 1, 0x00000000, 0x00000000, 1);

	/* parking lot market
	Exported on "2019-07-21 20:58:01" by "Benny_Smith_Wallace"
	Created by "Benny_Smith_Wallace"
	*/
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////

	//Objects////////////////////////////////////////////////////////////////////////////////////////////////////////
	/*tmpobjid = CreateDynamicObject(8947, 1238.446289, -1303.348632, 9.300000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 2, 16640, "a51", "concretemanky", 0x00000000);
	tmpobjid = CreateDynamicObject(8947, 1238.446289, -1327.909179, 9.300000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 2, 16640, "a51", "concretemanky", 0x00000000);
	tmpobjid = CreateDynamicObject(8947, 1238.446289, -1352.472656, 9.300000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 2, 16640, "a51", "concretemanky", 0x00000000);
	tmpobjid = CreateDynamicObject(8947, 1238.446289, -1377.040039, 9.300000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 2, 16640, "a51", "concretemanky", 0x00000000);
	tmpobjid = CreateDynamicObject(8947, 1226.234008, -1377.843017, 9.300000, 0.200000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 2, 16640, "a51", "concretemanky", 0x00000000);
	tmpobjid = CreateDynamicObject(8947, 1226.233398, -1363.099609, 9.300000, 0.197999, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 2, 16640, "a51", "concretemanky", 0x00000000);
	tmpobjid = CreateDynamicObject(8947, 1226.233398, -1348.359375, 9.300000, 0.197999, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 2, 16640, "a51", "concretemanky", 0x00000000);
	tmpobjid = CreateDynamicObject(8947, 1226.233398, -1333.619140, 9.300000, 0.197999, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 2, 16640, "a51", "concretemanky", 0x00000000);
	tmpobjid = CreateDynamicObject(8947, 1226.233398, -1318.879882, 9.300000, 0.197999, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 2, 16640, "a51", "concretemanky", 0x00000000);
	tmpobjid = CreateDynamicObject(8947, 1226.233398, -1304.149414, 9.300000, 0.197999, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 2, 16640, "a51", "concretemanky", 0x00000000);
	tmpobjid = CreateDynamicObject(8947, 1226.233398, -1295.000000, 9.300000, 0.197999, 0.100000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 2, 16640, "a51", "concretemanky", 0x00000000);
	tmpobjid = CreateDynamicObject(8648, 1246.050781, -1306.213867, 13.208000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 4552, "ammu_lan2", "sl_lavicdtwall1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 18065, "ab_sfammumain", "breezewall", 0x00000000);
	tmpobjid = CreateDynamicObject(8648, 1230.791992, -1385.166992, 13.208200, 0.000000, 0.000000, 270.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 4552, "ammu_lan2", "sl_lavicdtwall1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 18065, "ab_sfammumain", "breezewall", 0x00000000);
	tmpobjid = CreateDynamicObject(8648, 1216.180664, -1305.547851, 13.208000, 0.000000, 0.000000, 180.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 4552, "ammu_lan2", "sl_lavicdtwall1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 18065, "ab_sfammumain", "breezewall", 0x00000000);
	tmpobjid = CreateDynamicObject(8648, 1246.052001, -1329.233032, 13.208200, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 4552, "ammu_lan2", "sl_lavicdtwall1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 18065, "ab_sfammumain", "breezewall", 0x00000000);
	tmpobjid = CreateDynamicObject(8648, 1246.050781, -1370.577148, 13.208000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 4552, "ammu_lan2", "sl_lavicdtwall1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 18065, "ab_sfammumain", "breezewall", 0x00000000);
	tmpobjid = CreateDynamicObject(8648, 1216.181030, -1347.161010, 13.208200, 0.000000, 0.000000, 179.994995, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 4552, "ammu_lan2", "sl_lavicdtwall1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 18065, "ab_sfammumain", "breezewall", 0x00000000);
	tmpobjid = CreateDynamicObject(8648, 1216.181030, -1370.186035, 13.208000, 0.000000, 0.000000, 179.994995, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 4552, "ammu_lan2", "sl_lavicdtwall1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 18065, "ab_sfammumain", "breezewall", 0x00000000);
	tmpobjid = CreateDynamicObject(8648, 1231.474609, -1290.953125, 13.208000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 4552, "ammu_lan2", "sl_lavicdtwall1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 18065, "ab_sfammumain", "breezewall", 0x00000000);
	tmpobjid = CreateDynamicObject(4642, 1218.233032, -1319.900024, 14.076998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 3, 14534, "ab_wooziea", "mcstraps_window", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 4, 1569, "adam_v_doort", "ws_guardhousedoor", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1245.921875, -1345.827148, 12.329000, 2.999000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1245.920043, -1349.077026, 12.329000, 2.999000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1245.915039, -1352.376953, 12.329000, 2.999000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1245.915039, -1354.276000, 12.328100, 2.999000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1216.129882, -1321.495971, 12.414999, 10.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1216.130859, -1330.535156, 12.418000, 9.998000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1216.134765, -1327.257812, 12.418000, 9.998000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1216.129882, -1323.959960, 12.418000, 9.998000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1217.880004, -1313.741943, 12.371000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1221.176025, -1313.754028, 12.371000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1217.822021, -1308.093017, 12.371000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(5837, 1218.670898, -1336.365234, 14.095998, 0.000000, 0.000000, 270.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 4833, "airprtrunway_las", "asandockw", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 4714, "lanlacma_tr_lan2", "sl_galleryrail1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 4833, "airprtrunway_las", "asandockw", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 5397, "barrio1_lae", "concretenewgery256", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 4, 10756, "airportroads_sfse", "Heliconcrete", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1218.021484, -1302.407226, 12.371000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1218.074951, -1296.796997, 12.383998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1221.118041, -1308.093017, 12.371000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1221.264038, -1302.411010, 12.371000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1244.099609, -1363.115966, 12.354000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1244.099609, -1368.614990, 12.354000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1244.099609, -1379.536987, 12.354000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1244.099609, -1374.055664, 12.354000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1240.795043, -1363.116943, 12.354000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1240.795043, -1368.614013, 12.354000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1240.795043, -1374.057006, 12.354000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1221.374389, -1296.796997, 12.383997, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(19425, 1240.795043, -1379.537231, 12.354000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "ws_yellowline", 0x00000000);
	tmpobjid = CreateDynamicObject(8406, 1214.947265, -1324.435546, 18.066999, 0.000000, 0.000000, 270.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 15041, "bigsfsave", "ah_greencarp", 0x00000000);
	tmpobjid = CreateDynamicObject(8406, 1247.177001, -1352.090942, 17.822998, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 15041, "bigsfsave", "ah_greencarp", 0x00000000);
	tmpobjid = CreateDynamicObject(8841, 1231.093994, -1323.500000, 15.666000, 0.000000, 0.000000, 270.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 4552, "ammu_lan2", "sl_dtrufrear2wall1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 7555, "bballcpark1", "ws_carparknew2", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 3629, "arprtxxref_las", "corrRoof_64HV", 0x00000000);
	tmpobjid = CreateDynamicObject(8841, 1231.093750, -1355.000000, 15.668998, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 4552, "ammu_lan2", "sl_dtrufrear2wall1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 7555, "bballcpark1", "ws_carparknew2", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 3629, "arprtxxref_las", "corrRoof_64HV", 0x00000000);
	tmpobjid = CreateDynamicObject(1415, 1246.816406, -1358.500000, 12.446998, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 14652, "ab_trukstpa", "mp_diner_wood", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 1227, "dynbuket", "Metal4_256", 0x00000000);*/
	
	
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	/*tmpobjid = CreateDynamicObject(1250, 1245.406250, -1344.012695, 13.227000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(8407, 1244.520629, -1356.385131, 13.803997, 0.000000, 0.000000, 79.997001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3864, 1243.500000, -1293.533203, 18.326000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(1231, 1245.202026, -1342.317016, 15.008998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(1231, 1216.749023, -1340.813964, 15.065999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1257, 1247.540039, -1318.118041, 13.673000, 0.000000, 0.000000, 180.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1712, 1217.960449, -1338.240722, 12.651000, 0.000000, 0.000000, 90.500061, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1765, 1219.108032, -1339.510375, 12.645998, 0.000000, 0.000000, 172.299926, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3119, 1219.729614, -1338.155761, 12.942998, 0.000000, 0.000000, 116.699058, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(10183, 1220.385742, -1363.504882, 12.413000, 0.000000, 0.000000, 135.500000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(10183, 1241.791992, -1321.030273, 12.362998, 0.000000, 0.000000, 315.247009, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 1276.228027, -1290.675048, 12.505000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(997, 1271.534057, -1291.000000, 12.480998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(997, 1283.900024, -1291.000000, 12.480998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 1276.227539, -1385.199218, 12.505000, 0.000000, 0.000000, 1.500000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(997, 1283.900024, -1384.750000, 12.480998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(997, 1271.533203, -1384.854980, 12.480998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(996, 1287.276977, -1384.150024, 13.510000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(996, 1287.276367, -1375.969970, 13.510000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1294, 1264.926757, -1379.637695, 16.722999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1297, 1265.527343, -1324.000000, 15.817998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1297, 1265.527343, -1354.981445, 15.817998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1294, 1264.926757, -1300.000000, 16.799999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1270.355468, -1345.000000, 13.064000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1270.355468, -1330.339843, 13.064000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1272.349609, -1329.599975, 13.064000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1272.355468, -1345.899414, 13.064000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1273.900024, -1347.699951, 13.064000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1274.300048, -1350.300048, 13.064000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1266.199951, -1350.300048, 13.064000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1266.599975, -1347.699218, 13.064000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1268.099975, -1345.899414, 13.064000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1268.349609, -1329.599609, 13.064000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1273.900024, -1327.699951, 13.064000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1266.799804, -1327.699218, 13.064000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1266.199218, -1325.250000, 13.064000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1274.300048, -1325.250000, 13.064000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1231.062011, -1369.000000, 13.222000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1231.061523, -1343.000000, 13.222000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 1231.062011, -1366.500000, 12.699998, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1231.061523, -1353.000000, 13.222000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 1231.061523, -1351.000000, 12.699998, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1231.061523, -1357.699951, 13.222000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1231.061523, -1335.500000, 13.222000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 1231.061523, -1333.750000, 12.699998, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1231.061523, -1325.750000, 13.222000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1449, 1217.569824, -1335.037963, 13.157998, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1231.061523, -1320.500000, 13.222000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 1231.061523, -1318.250000, 12.699998, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(19121, 1231.061523, -1309.750000, 13.222000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(1232, 1231.062011, -1339.302978, 13.550000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);*/


	// Benny Pizza
	tmpobjid = CreateDynamicObject(1257, 2195.143066, -1690.885986, 14.000000, 2.000000, 0.000000, 352.743988, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1613, "alleyprop", "stuffdirtcol", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 14584, "ab_abbatoir01", "ab_ceiling1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 10891, "bakery_sfse", "ws_altz_wall4", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 18065, "ab_sfammumain", "carp20S", 0x00000000);
	tmpobjid = CreateDynamicObject(1438, 2231.447998, -1679.892944, 13.496000, 0.000000, 3.000000, 252.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 2567, "ab", "Box_Texturepage", 0x00000000);
	tmpobjid = CreateDynamicObject(1256, 2198.591064, -1675.331054, 13.923000, 3.000000, 0.000000, 348.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 14534, "ab_wooziea", "ab_wuziwillow", 0x00000000);
	tmpobjid = CreateDynamicObject(1344, 2173.321044, -1729.187011, 13.324998, 0.000000, 0.000000, 180.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1419, "break_fence3", "CJ_DUMP", 0x00000000);
	tmpobjid = CreateDynamicObject(2670, 2176.472656, -1731.592163, 12.623998, 0.000000, 0.000000, 108.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 19897, "cigarettepacks", "cigarettepack1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 15048, "labigsave", "AH_fancyceil", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 2221, "donut_tray", "cupside_rb", 0x00000000);
	tmpobjid = CreateDynamicObject(2672, 2167.835937, -1727.703979, 12.819998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 2212, "burger_tray", "sprunk_cb", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 2767, "cb_details", "cluckinbig_cb", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 2514, "cj_bathroom", "CJ_PILLOWCASE", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 4, 1257, "bustopm", "CJ_BS_MENU5", 0x00000000);
	tmpobjid = CreateDynamicObject(2671, 2135.146240, -1725.650268, 12.539999, 0.000000, 0.000000, 260.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 2, 3922, "bistro", "BistroMenu", 0x00000000);
	tmpobjid = CreateDynamicObject(2674, 2165.406982, -1723.759033, 12.559000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 5818, "billbrdlawn", "semi3Dirty", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 4230, "billbrd01_lan", "heat_02", 0x00000000);
	tmpobjid = CreateDynamicObject(2676, 2161.297119, -1728.016845, 12.642998, 0.000000, 0.000000, 171.000045, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1443, "break_s_fillers", "CJ_SEX_SIGN1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 4, 17526, "eastls1_lae2", "comptsign3_LAe", 0x00000000);
	tmpobjid = CreateDynamicObject(2673, 2173.602539, -1723.882568, 12.625000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 2212, "burger_tray", "sprinkler", 0x00000000);
	tmpobjid = CreateDynamicObject(1440, 2138.019042, -1729.001953, 13.054999, 0.000000, 0.000000, 180.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1495, "ext_doors2", "CJ_SCOR_DOOR", 0x00000000);
	tmpobjid = CreateDynamicObject(1450, 2152.072509, -1729.130981, 13.116998, 0.000000, 0.000000, 180.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1495, "ext_doors2", "CJ_SCOR_DOOR", 0x00000000);
	tmpobjid = CreateDynamicObject(2674, 2142.589111, -1728.613037, 12.562998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 10023, "bigwhitesfe", "zombotech1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 5818, "billbrdlawn", "semi2Dirty", 0x00000000);
	tmpobjid = CreateDynamicObject(2673, 2150.926025, -1723.688964, 12.625000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 2212, "burger_tray", "sprunk_cb", 0x00000000);
	tmpobjid = CreateDynamicObject(2675, 2148.721435, -1727.949096, 12.604998, 0.000000, 0.000000, 148.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10765, "airportgnd_sfse", "bobo_3", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 10778, "airportcpark_sfse", "ws_aircarparksign1", 0x00000000);
	tmpobjid = CreateDynamicObject(2670, 2127.429931, -1723.869018, 12.633000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 19897, "cigarettepacks", "cigarettepack1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 14526, "sweetsmain", "ab_tilekitch", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 14812, "lee_studhall", "Papercup", 0x00000000);
	tmpobjid = CreateDynamicObject(2671, 2118.649902, -1726.062988, 12.552000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1348, "cj_street_props", "CJ_o2Tank", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 16175, "des2vegas_join", "des_redrockbot", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 5810, "lawnstripm", "papercuts", 0x00000000);
	tmpobjid = CreateDynamicObject(1368, 2331.081054, -1742.974609, 13.237000, 0.000000, 0.000000, 333.994995, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 16322, "a51_stores", "des_ghotwood1", 0x00000000);
	tmpobjid = CreateDynamicObject(1256, 2404.291992, -1742.150390, 13.206000, 0.000000, 0.000000, 185.998992, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 5142, "lashops1b_las2", "mural03_LA", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 13139, "cecuntetunnel", "Pave04_128", 0x00000000);
	tmpobjid = CreateDynamicObject(1359, 2384.831054, -1742.369018, 13.220000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 14788, "ab_sfgymbits01", "lockers", 0x00000000);
	tmpobjid = CreateDynamicObject(1359, 2348.732421, -1742.368041, 13.220000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1419, "break_fence3", "CJ_DUMP", 0x00000000);
	tmpobjid = CreateDynamicObject(3862, 2376.148925, -1742.151977, 13.718998, 0.000000, 0.000000, 180.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 3820, "boxhses_sfsx", "hilcouwall1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 16322, "a51_stores", "des_ghotwood1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 4811, "beach_las", "sandstonemixb", 0x00000000);
	tmpobjid = CreateDynamicObject(2675, 2293.926025, -1741.869628, 12.611000, 0.000000, 0.000000, 159.600036, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 5132, "imstuff_las2", "cardbrdirty128", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 14534, "ab_wooziea", "light_full", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 14500, "imm_roomss", "mp_motel_wallpaper", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 14526, "sweetsmain", "ah_wpaper12", 0x00000000);
	tmpobjid = CreateDynamicObject(2673, 2253.954833, -1741.520874, 12.635000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 1220, "boxes", "cardboxes_128", 0x00000000);
	tmpobjid = CreateDynamicObject(2670, 2360.419921, -1743.637939, 12.638998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 19897, "cigarettepacks", "cigarettepack1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 10765, "airportgnd_sfse", "ws_oldpainted2rusty", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 2221, "donut_tray", "cupside_rb", 0x00000000);
	tmpobjid = CreateDynamicObject(2671, 2398.543945, -1740.754028, 12.546998, 0.000000, 0.000000, 20.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 1700, "cj_beds", "kbedhead", 0x00000000);
	tmpobjid = CreateDynamicObject(2677, 2378.291015, -1744.124023, 12.819000, 0.000000, 0.000000, 318.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 14812, "lee_studhall", "Papercup", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 5142, "lashops1b_las2", "sjmhoodaab", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 4, 19332, "balloon_texts", "balloon_basket01", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 5, 11748, "bandages", "bandagepack1", 0x00000000);
	tmpobjid = CreateDynamicObject(2676, 2341.895019, -1744.708984, 12.649998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 4, 15040, "cuntcuts", "csnewspaper", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 5, 18888, "forcefields", "white", 0x00000000);
	tmpobjid = CreateDynamicObject(2675, 2326.112060, -1741.062988, 12.611000, 0.000000, 0.000000, 314.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 5132, "imstuff_las2", "cardbrdirty128", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 15040, "cuntcuts", "csnewspaper02", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 15040, "cuntcuts", "newspaper1", 0x00000000);
	tmpobjid = CreateDynamicObject(2674, 2350.242431, -1741.317993, 12.569000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 15040, "cuntcuts", "csnewspaper02", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 15040, "cuntcuts", "csnewspaper02", 0x00000000);
	tmpobjid = CreateDynamicObject(2676, 2369.670898, -1741.770996, 12.649998, 0.000000, 0.000000, 316.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1550, "cj_money_bags", "CJ_KIT_BAG", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 4, 14706, "labig2int2", "mp_apt1_kitchwallpaper", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 5, 2221, "donut_tray", "cupside_rb", 0x00000000);
	tmpobjid = CreateDynamicObject(3522, 2390.943359, -1741.688476, 12.625000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 17081, "cuntwlandcent", "grassdeep1", 0x00000000);
	tmpobjid = CreateDynamicObject(3522, 2390.929931, -1743.110473, 12.625000, 0.000000, 0.000000, 270.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 17081, "cuntwlandcent", "grassdeep1", 0x00000000);
	tmpobjid = CreateDynamicObject(8292, 2112.894775, -1594.486938, 15.542491, 0.000000, 0.000000, -124.799980, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 5142, "lashops1b_las2", "mural03_LA", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 18888, "forcefields", "white", 0x00000000);
	tmpobjid = CreateDynamicObject(1280, 2363.813476, -1741.565429, 12.923000, 0.000000, 0.000000, 309.996002, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 14652, "ab_trukstpa", "CJ_WOOD6", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 3881, "apsecurity_sfxrf", "CJ_WOOD1", 0x00000000);
	tmpobjid = CreateDynamicObject(2670, 2347.755615, -1742.981567, 12.638998, 0.000000, 0.000000, 154.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 19897, "cigarettepacks", "cigarettepack1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 3988, "civic06_lan", "downtshop4_LAn", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 14812, "lee_studhall", "Papercup", 0x00000000);
	tmpobjid = CreateDynamicObject(2670, 2383.647949, -1741.842041, 12.638998, 0.000000, 0.000000, 52.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 19897, "cigarettepacks", "cigarettepack1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 15048, "labigsave", "AH_fancyceil", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 4, 10101, "2notherbuildsfe", "gz_vicdoor1", 0x00000000);
	tmpobjid = CreateDynamicObject(2670, 2328.486083, -1753.385009, 12.477998, 0.000000, 0.000000, 176.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 19897, "cigarettepacks", "cigarettepack1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 15048, "labigsave", "AH_fancyceil", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 2221, "donut_tray", "cupside_rb", 0x00000000);
	tmpobjid = CreateDynamicObject(18244, 2238.475341, -1687.008056, 15.044540, 90.000015, -0.099999, 0.100000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 5114, "beach_las2", "ganggraf04_LA", 0x00000000);
	tmpobjid = CreateDynamicObject(2675, 2381.622314, -1752.863281, 12.446997, 0.000000, 0.000000, 88.500007, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 2212, "burger_tray", "burgerfries", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 2212, "burger_tray", "btdeck256", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 1443, "break_s_fillers", "CJ_SEX_SIGN1", 0x00000000);
	tmpobjid = CreateDynamicObject(2674, 2271.262939, -1756.479003, 12.569000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 18888, "forcefields", "white", 0x00000000);
	tmpobjid = CreateDynamicObject(2671, 2227.214111, -1703.868041, 12.744000, 0.000000, 0.000000, 96.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1348, "cj_street_props", "CJ_o2Tank", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 16175, "des2vegas_join", "des_redrockbot", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 5810, "lawnstripm", "papercuts", 0x00000000);
	tmpobjid = CreateDynamicObject(1440, 2037.626953, -1631.555053, 13.065999, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 2567, "ab", "Box_Texturepage", 0x00000000);
	tmpobjid = CreateDynamicObject(2671, 2041.947021, -1645.376953, 12.546998, 0.000000, 0.000000, 28.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 13364, "cetown3cs_t", "sw_slate01", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 15040, "cuntcuts", "csnewspaper", 0x00000000);
	tmpobjid = CreateDynamicObject(2674, 2044.845947, -1628.982055, 12.569000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 15040, "cuntcuts", "csnewspaper02", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 15040, "cuntcuts", "csnewspaper", 0x00000000);
	tmpobjid = CreateDynamicObject(2677, 2038.620971, -1634.698974, 12.819000, 0.000000, 0.000000, 248.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 2221, "donut_tray", "cupside_rb", 0x00000000);
	tmpobjid = CreateDynamicObject(3335, 2036.686767, -1642.353637, 11.426854, 0.000000, 0.000000, 89.999992, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 6985, "vgnfremnt2", "vgs_casino_neon", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 14801, "lee_bdupsmain", "Bdup_graf1", 0x00000000);
	tmpobjid = CreateDynamicObject(2672, 2038.560058, -1696.977050, 12.826000, 0.000000, 0.000000, 324.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 14812, "lee_studhall", "Papercup", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 1598, "beachball", "beachball", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 4, 19332, "balloon_texts", "balloon_basket01", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 5, 11748, "bandages", "bandagepack1", 0x00000000);
	tmpobjid = CreateDynamicObject(2676, 2044.473388, -1723.078247, 12.657999, 0.000000, 0.000000, 152.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 2212, "burger_tray", "burgerfries", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 14742, "mp3", "GB_rapposter02", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 14495, "sweetshall", "ah_wpaper13", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 4, 14759, "sfhsmedium1", "ah_wpaper1", 0x00000000);
	tmpobjid = CreateDynamicObject(2675, 2038.619018, -1732.958007, 12.611000, 0.000000, 0.000000, 340.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 2212, "burger_tray", "burgerside", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 2212, "burger_tray", "btdeck256", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 1443, "break_s_fillers", "CJ_SEX_SIGN1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 3820, "boxhses_sfsx", "hilcouwall1", 0x00000000);
	tmpobjid = CreateDynamicObject(2674, 2045.067993, -1700.741943, 12.576000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 15040, "cuntcuts", "csnewspaper02", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 15040, "cuntcuts", "csnewspaper02", 0x00000000);
	tmpobjid = CreateDynamicObject(2671, 2038.494018, -1707.614013, 12.555000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1348, "cj_street_props", "CJ_o2Tank", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 16175, "des2vegas_join", "des_redrockbot", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 14636, "mafcas_signs", "sign_notice", 0x00000000);
	tmpobjid = CreateDynamicObject(2673, 2038.141967, -1726.630004, 12.635000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 1220, "boxes", "cardboxes_128", 0x00000000);
	tmpobjid = CreateDynamicObject(924, 2037.511962, -1658.760009, 12.727998, 0.000000, 0.000000, 20.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 14581, "ab_mafiasuitea", "cof_wood2", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 4, 16322, "a51_stores", "des_ghotwood1", 0x00000000);
	tmpobjid = CreateDynamicObject(2675, 2045.130004, -1657.826049, 12.611000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 5132, "imstuff_las2", "cardbrdirty128", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 14534, "ab_wooziea", "light_full", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 14500, "imm_roomss", "mp_motel_wallpaper", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 14526, "sweetsmain", "ah_wpaper12", 0x00000000);
	tmpobjid = CreateDynamicObject(1220, 2045.900024, -1625.516967, 12.899000, 0.000000, 0.000000, 336.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 14612, "ab_abattoir_box", "ab_boxStack2", 0x00000000);
	tmpobjid = CreateDynamicObject(2674, 2037.133056, -1719.949951, 12.569000, 0.000000, 0.000000, 260.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 15040, "cuntcuts", "csnewspaper02", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 15040, "cuntcuts", "csnewspaper", 0x00000000);
	tmpobjid = CreateDynamicObject(1230, 2045.987060, -1733.730957, 12.963998, 0.000000, 0.000000, 78.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 2567, "ab", "Box_Texturepage", 0x00000000);
	tmpobjid = CreateDynamicObject(1230, 2045.724975, -1732.108032, 12.963998, 270.000000, 180.000000, 319.997009, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1355, "break_s_bins", "Gen_Box", 0x00000000);
	tmpobjid = CreateDynamicObject(1410, 2091.789062, -1681.953125, 13.265998, 0.000000, 0.000000, 270.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1448, "break_pallet", "slated", 0x00000000);
	tmpobjid = CreateDynamicObject(1410, 2101.726074, -1683.430053, 13.265998, 0.000000, 0.000000, 81.996002, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1448, "break_pallet", "slated", 0x00000000);
	tmpobjid = CreateDynamicObject(1410, 2101.076904, -1688.055053, 13.265998, 0.000000, 0.000000, 81.996002, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1448, "break_pallet", "slated", 0x00000000);
	tmpobjid = CreateDynamicObject(1410, 2099.379882, -1697.203979, 13.265998, 0.000000, 0.000000, 71.996002, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1448, "break_pallet", "slated", 0x00000000);
	tmpobjid = CreateDynamicObject(1410, 2096.518066, -1706.081054, 13.265998, 0.000000, 0.000000, 73.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1448, "break_pallet", "slated", 0x00000000);
	tmpobjid = CreateDynamicObject(1410, 2092.417968, -1719.468017, 13.265998, 0.000000, 0.000000, 72.999000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1448, "break_pallet", "slated", 0x00000000);
	tmpobjid = CreateDynamicObject(1410, 2091.763671, -1714.602539, 13.265998, 0.000000, 0.000000, 271.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1448, "break_pallet", "slated", 0x00000000);
	tmpobjid = CreateDynamicObject(1410, 2091.733398, -1700.606445, 13.265998, 0.000000, 0.000000, 270.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1448, "break_pallet", "slated", 0x00000000);
	tmpobjid = CreateDynamicObject(1410, 2091.704101, -1695.942382, 13.265998, 0.000000, 0.000000, 270.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 1448, "break_pallet", "slated", 0x00000000);
	tmpobjid = CreateDynamicObject(3335, 2172.114013, -1713.554931, 13.468324, 0.000000, 0.000000, 89.900001, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 6282, "beafron2_law2", "shutter03LA", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 5069, "ctscene_las", "cleargraf02_LA", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 4, 10101, "2notherbuildsfe", "gz_vicdoor1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 5, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	tmpobjid = CreateDynamicObject(8326, 2126.346923, -1734.855834, 13.815297, 0.000000, 0.000000, -179.899993, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 7094, "vgnretail5", "vegasclub02_128", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 19426, "all_walls", "mirror01", 0x00000000);
	tmpobjid = CreateDynamicObject(11435, 2036.650634, -1716.368408, 11.545920, 0.000000, 0.000000, -89.999969, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 17504, "eastlstr_lae2", "comptfurnitsign2", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 4, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 5, 18888, "forcefields", "white", 0x00000000);
	tmpobjid = CreateDynamicObject(11435, 2137.202392, -1718.123901, 13.605932, 0.000000, 0.000000, -89.899971, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 4227, "graffiti_lan01", "cleargraf01_LA", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 4, 18888, "forcefields", "white", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 5, 18888, "forcefields", "white", 0x00000000);
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	tmpobjid = CreateDynamicObject(994, 2194.765625, -1712.907226, 12.576998, 0.000000, 359.242004, 85.897003, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(996, 2194.633056, -1720.438964, 13.236000, 0.000000, 0.000000, 88.995002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2207.960937, -1706.772460, 12.631999, 0.000000, 359.242004, 83.490997, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2195.653076, -1700.348022, 12.730998, 0.000000, 359.242004, 85.886001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2196.112060, -1694.055053, 12.817998, 0.000000, 359.242004, 83.500000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2196.843994, -1687.781005, 12.899998, 0.000000, 358.395996, 80.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2211.841796, -1678.745483, 13.288000, 0.000000, 357.494995, 78.497001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2213.083984, -1672.581176, 13.559000, 0.000000, 357.994995, 75.498001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2214.666015, -1666.491943, 13.734000, 0.000000, 357.994995, 75.498001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2197.944335, -1681.563476, 13.067998, 0.000000, 357.390991, 77.745002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2199.280029, -1675.415039, 13.338000, 0.000000, 357.390991, 77.745002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2200.613281, -1669.275390, 13.609000, 0.000000, 357.390991, 77.498001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2201.968994, -1663.131958, 13.909000, 0.000000, 357.390991, 75.800003, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2210.857910, -1684.974975, 13.057000, 0.000000, 358.000000, 80.986000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2209.380371, -1694.243530, 12.793000, 0.000000, 358.296997, 80.986000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2208.666503, -1700.520507, 12.706000, 0.000000, 359.242004, 83.391998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2195.208007, -1706.620971, 12.652000, 0.000000, 359.242004, 85.886001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2207.253417, -1713.028320, 12.517000, 0.000000, 358.994995, 83.490997, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(996, 2206.939941, -1720.546020, 13.166000, 0.000000, 0.000000, 87.489997, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(994, 2209.858886, -1691.196044, 12.883000, 0.000000, 358.291992, 80.986000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1449, 2235.791015, -1666.374023, 14.800000, 0.000000, 3.000000, 256.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1319, 2219.070068, -1660.826049, 14.736000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1319, 2201.571289, -1655.953125, 14.798998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1319, 2209.167968, -1720.811035, 12.970000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1319, 2192.569335, -1720.934570, 13.123998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1490, 2234.293945, -1673.389038, 16.322998, 10.000000, 0.000000, 346.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1375, 2193.864990, -1722.843994, 14.263998, 0.000000, 0.000000, 292.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1375, 2221.423828, -1640.768554, 16.121999, 0.000000, 0.000000, 69.999000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1324, 2231.294921, -1725.823974, 13.958998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1357, 2165.517333, -1728.941040, 12.807998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1334, 2169.726074, -1728.899047, 13.604000, 0.000000, 0.000000, 352.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1328, 2159.560791, -1729.145019, 13.031000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1227, 2155.010009, -1729.020019, 13.368000, 0.000000, 0.000000, 180.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1264, 2157.226074, -1729.042968, 12.987998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1265, 2171.502929, -1729.036987, 12.984998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1265, 2158.393554, -1729.067382, 12.960000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(2838, 2138.162109, -1723.353027, 12.536998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1368, 2194.504882, -1706.677978, 13.211998, 0.000000, 0.000000, 266.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2326.465820, -1746.847045, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2331.739990, -1746.847045, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2358.180664, -1746.866210, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2363.446289, -1746.866210, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2368.719726, -1746.866210, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2401.090820, -1746.847045, 12.595998, 0.000000, 0.000000, 179.994995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2395.815917, -1746.857421, 12.595998, 0.000000, 0.000000, 180.244995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2373.994140, -1746.866210, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2379.318359, -1746.866210, 12.595998, 0.000000, 0.000000, 179.994995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2384.526367, -1746.887695, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2326.465820, -1737.807617, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2331.739990, -1737.807617, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2341.000976, -1737.807617, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2346.266601, -1737.807617, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2351.540039, -1737.807617, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2360.897460, -1737.807617, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2401.090820, -1737.807617, 12.595998, 0.000000, 0.000000, 179.994995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2395.815917, -1737.817993, 12.595998, 0.000000, 0.000000, 180.244995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2386.343994, -1737.807617, 12.595998, 0.000000, 0.000000, 179.994995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2381.070068, -1737.807617, 12.595998, 0.000000, 0.000000, 179.994995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2375.800048, -1737.807617, 12.595998, 0.000000, 0.000000, 179.994995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2366.169921, -1737.807617, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2342.370117, -1746.867187, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2347.635742, -1746.867187, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 2352.909179, -1746.867187, 12.595998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1258, 2365.996093, -1742.064941, 13.208998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1285, 2322.568115, -1740.368041, 13.126000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1289, 2322.571044, -1741.061035, 13.126000, 0.000000, 35.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1288, 2321.352050, -1743.390991, 12.800998, 90.000000, 315.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1287, 2323.258056, -1744.785034, 13.126000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1286, 2322.418945, -1742.358032, 13.126000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(933, 2333.632568, -1742.296020, 12.496998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3119, 2375.035888, -1741.652954, 12.826000, 0.000000, 0.000000, 188.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1369, 2331.039062, -1741.135986, 13.144000, 0.000000, 0.000000, 196.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1265, 2384.500000, -1743.180053, 12.991000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(2673, 2386.413085, -1741.708007, 12.635000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1286, 2402.844970, -1738.306030, 13.126000, 0.000000, 325.000000, 270.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1285, 2403.135009, -1746.167968, 12.800998, 90.000000, 180.000000, 317.998992, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(2671, 2309.311035, -1739.416992, 12.390998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(2673, 2362.705078, -1748.475952, 12.470998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(2673, 2226.350097, -1753.318969, 12.477998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(4597, 2278.874023, -1300.836059, 23.405000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(817, 2390.860107, -1742.406982, 13.156998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(1410, 2092.087646, -1679.600708, 13.240191, 165.500015, 179.998992, 99.804031, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1343, 2045.920043, -1646.427978, 13.303000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1344, 2045.686035, -1710.448974, 13.354998, 0.000000, 0.000000, 270.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1265, 2037.220947, -1702.791015, 13.543998, 352.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1264, 2037.327026, -1703.437988, 13.019000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1221, 2037.418945, -1701.156005, 13.008998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1328, 2037.295043, -1730.576049, 13.062000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1441, 2046.053955, -1717.485961, 13.199000, 0.000000, 0.000000, 270.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1328, 2037.400024, -1729.479980, 12.836998, 90.000000, 180.000000, 160.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1328, 2037.256958, -1731.599975, 13.112000, 340.000000, 0.000000, 88.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1265, 2037.515991, -1702.462036, 13.015998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1343, 2045.767944, -1648.130004, 12.953000, 86.000000, 0.000000, 8.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1264, 2045.880981, -1645.050048, 12.994000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1264, 2045.213012, -1646.910034, 12.994000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1220, 2046.011962, -1626.744995, 12.899000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(2670, 2043.855957, -1650.104003, 12.638998, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(2670, 2045.613037, -1737.089965, 12.638998, 0.000000, 0.000000, 278.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(2670, 2045.623046, -1709.719970, 12.647000, 0.000000, 0.000000, 148.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1343, 2045.905273, -1649.374023, 13.328000, 35.997001, 0.000000, 183.994003, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(2674, 2037.588989, -1652.974975, 12.569000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1737, 2036.881958, -1657.156982, 12.840000, 76.000000, 0.000000, 84.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1781, 2037.753906, -1654.840209, 12.546998, 0.000000, 0.000000, 314.000000, -1, -1, -1, 300.00, 300.00);
	/*tmpobjid = CreateDynamicObject(1410, 2091.689208, -1691.280029, 13.265998, 0.000000, 0.000000, 270.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1410, 2091.770507, -1686.620727, 13.265998, 0.000000, 0.000000, 270.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1410, 2102.375976, -1678.807983, 13.265998, 0.000000, 0.000000, 82.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1410, 2100.437011, -1692.680053, 13.265998, 0.000000, 0.000000, 81.996002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1410, 2097.919921, -1701.630004, 13.265998, 0.000000, 0.000000, 72.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1410, 2095.142089, -1710.540039, 13.265998, 0.000000, 0.000000, 72.999000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1410, 2093.773925, -1715.005004, 13.265998, 0.000000, 0.000000, 72.999000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1410, 2091.708007, -1719.270996, 13.265998, 0.000000, 0.000000, 269.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1410, 2091.758789, -1709.942382, 13.265998, 0.000000, 0.000000, 270.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1410, 2091.751220, -1705.276245, 13.265998, 0.000000, 0.000000, 270.000000, -1, -1, -1, 300.00, 300.00);*/


	// Benny Ganton
	CreateDynamicObject(1415,2294.3359400,-1697.6910400,12.6470000,0.0000000,0.0000000,90.0000000); //object(dyn_dumpster) (1)
	CreateDynamicObject(1372,2327.7241200,-1693.6860400,12.5050000,0.0000000,0.0000000,0.0000000); //object(cj_dump2_low) (1)
	CreateDynamicObject(2671,2295.2629400,-1695.2910200,12.5630000,0.0000000,0.0000000,306.0000000); //object(proc_rubbish_3) (1)
	CreateDynamicObject(2670,2330.3769500,-1694.3809800,12.5240000,0.0000000,0.0000000,0.0000000); //object(proc_rubbish_1) (1)
	CreateDynamicObject(1558,2294.3630400,-1699.6619900,13.1210000,0.0000000,0.0000000,0.0000000); //object(cj_cardbrd_pickup) (1)
	CreateDynamicObject(1219,2279.0529800,-1695.2469500,13.7600000,0.0000000,70.0000000,92.0000000); //object(palette) (1)
	CreateDynamicObject(1264,2281.0400400,-1695.2530500,13.0070000,0.0000000,0.0000000,359.7500000); //object(blackbag1) (1)
	CreateDynamicObject(12957,2297.2490200,-1629.7750200,14.4520000,0.0000000,0.0000000,90.0000000); //object(sw_pickupwreck01) (1)
	CreateDynamicObject(1299,2283.1899400,-1695.3160400,13.0550000,0.0000000,0.0000000,0.0000000); //object(smashboxpile) (1)
	CreateDynamicObject(2675,2247.4250500,-1690.8139600,12.8370000,0.0000000,0.0000000,84.0000000); //object(proc_rubbish_6) (2)
	CreateDynamicObject(2676,2277.4279800,-1688.6729700,12.7340000,0.0000000,0.0000000,34.0000000); //object(proc_rubbish_8) (1)
	CreateDynamicObject(2676,2375.8090800,-1696.6140100,12.7110000,356.0000000,0.0000000,0.0000000); //object(proc_rubbish_8) (2)
	CreateDynamicObject(1227,2367.5070800,-1693.8630400,13.3930000,0.0000000,0.0000000,0.0000000); //object(dump1) (1)
	CreateDynamicObject(1331,2407.6149900,-1697.4589800,13.5590000,358.0000000,0.0000000,0.0000000); //object(binnt01_la) (1)
	CreateDynamicObject(1334,2381.9838900,-1697.4179700,13.6920000,358.0000000,0.0000000,0.0000000); //object(binnt04_la) (1)
	CreateDynamicObject(1343,2313.4890100,-1693.7209500,13.2110000,0.0000000,0.0000000,0.0000000); //object(cj_dumpster3) (1)
	CreateDynamicObject(1265,2311.4260300,-1693.7340100,12.9700000,0.0000000,0.0000000,0.0000000); //object(blackbag2) (2)
	CreateDynamicObject(2675,2311.6840800,-1695.8360600,12.4830000,0.0000000,0.0000000,0.0000000); //object(proc_rubbish_6) (3)
	CreateDynamicObject(1280,2242.0000000,-1742.4410400,12.9440000,0.0000000,0.0000000,270.0000000); //object(parkbench1) (1)
	CreateDynamicObject(1256,2261.0000000,-1741.6309800,13.2060000,0.0000000,0.0000000,270.0000000); //object(stonebench1) (1)
	CreateDynamicObject(1256,2261.0000000,-1742.4410400,13.2060000,0.0000000,0.0000000,90.0000000); //object(stonebench1) (2)
	CreateDynamicObject(3927,2231.4008800,-1692.0379600,15.2240000,0.0000000,0.0000000,0.0000000); //object(d_sign01) (2)
	CreateDynamicObject(1211,2227.0280800,-1744.9880400,13.1560000,0.0000000,0.0000000,0.0000000); //object(fire_hydrant) (1)
	CreateDynamicObject(1257,2231.9231000,-1742.0030500,13.8320000,0.0000000,0.0000000,270.0000000); //object(bustopm) (1)
	CreateDynamicObject(1258,2264.7609900,-1741.8499800,13.2090000,0.0000000,0.0000000,0.0000000); //object(mpostbox1) (1)
	CreateDynamicObject(1363,2247.7880900,-1740.5129400,13.3830000,0.0000000,0.0000000,0.0000000); //object(cj_phone_kiosk) (1)
	CreateDynamicObject(3627,2285.0693400,-1745.1142600,16.3860000,0.0000000,0.0000000,270.0000000); //object(dckcanpy) (4)
	CreateDynamicObject(3627,2242.7060500,-1745.1142600,16.3860000,0.0000000,0.0000000,269.9950000); //object(dckcanpy) (6)
	CreateDynamicObject(1257,2303.3068800,-1742.4539800,13.8260000,0.0000000,0.0000000,180.0000000); //object(bustopm) (2)
	CreateDynamicObject(792,2247.7209500,-1743.7139900,12.8220000,0.0000000,0.0000000,0.0000000); //object(aw_streettree1) (1)
	CreateDynamicObject(792,2279.9279800,-1743.7139900,12.8220000,0.0000000,0.0000000,0.0000000); //object(aw_streettree1) (2)
	CreateDynamicObject(1368,2285.0000000,-1741.6309800,13.2370000,0.0000000,0.0000000,180.0000000); //object(cj_blocker_bench) (1)
	CreateDynamicObject(1368,2285.0000000,-1742.4410400,13.2370000,0.0000000,0.0000000,0.0000000); //object(cj_blocker_bench) (2)
	CreateDynamicObject(3757,2234.9580100,-1730.1779800,16.0470000,0.0000000,0.0000000,180.0000000); //object(lamotsig2_la) (2)
	CreateDynamicObject(18762,2235.0300300,-1751.3007800,20.3390000,9.0000000,90.0000000,90.0000000); //object(concrete1mx1mx5m) (2)
	CreateDynamicObject(18762,2234.9040500,-1738.8330100,19.0890000,9.0000000,90.0000000,90.0000000); //object(concrete1mx1mx5m) (3)
	CreateDynamicObject(18762,2234.9040500,-1743.8249500,19.0890000,8.9980000,90.0000000,90.0000000); //object(concrete1mx1mx5m) (4)
	CreateDynamicObject(18762,2235.0090300,-1748.8249500,19.6890000,9.0000000,90.0000000,90.0000000); //object(concrete1mx1mx5m) (5)
	CreateDynamicObject(18762,2235.0090300,-1751.3010300,19.6890000,8.9980000,90.0000000,90.0000000); //object(concrete1mx1mx5m) (6)
	CreateDynamicObject(18762,2235.0090300,-1738.8509500,19.6890000,8.9980000,90.0000000,90.0000000); //object(concrete1mx1mx5m) (7)
	CreateDynamicObject(18762,2235.0090300,-1743.8239700,19.6890000,8.9980000,90.0000000,90.0000000); //object(concrete1mx1mx5m) (8)
	CreateDynamicObject(18762,2234.9040500,-1748.8242200,19.0890000,8.9980000,90.0000000,90.0000000); //object(concrete1mx1mx5m) (9)
	CreateDynamicObject(18762,2234.9040500,-1748.8242200,19.0890000,8.9980000,90.0000000,90.0000000); //object(concrete1mx1mx5m) (10)
	CreateDynamicObject(18762,2234.9040500,-1751.3007800,19.0890000,9.0000000,90.0000000,90.0000000); //object(concrete1mx1mx5m) (11)
	CreateDynamicObject(18762,2235.0400400,-1738.8649900,20.3390000,8.9980000,90.0000000,90.0000000); //object(concrete1mx1mx5m) (12)
	CreateDynamicObject(18762,2234.7399900,-1738.8398400,18.5890000,0.0000000,90.0000000,90.0000000); //object(concrete1mx1mx5m) (13)
	CreateDynamicObject(996,2071.6779800,-1762.5059800,13.1820000,0.0000000,0.0000000,0.0000000); //object(lhouse_barrier1) (1)
	CreateDynamicObject(997,2066.0739700,-1762.5059800,12.5190000,0.0000000,0.0000000,0.0000000); //object(lhouse_barrier3) (1)
	CreateDynamicObject(994,2078.6201200,-1764.4902300,12.5610000,0.0000000,0.0000000,254.4980000); //object(lhouse_barrier2) (3)
	CreateDynamicObject(994,2074.4289600,-1778.5670200,12.5610000,0.0000000,0.0000000,252.4990000); //object(lhouse_barrier2) (4)
	CreateDynamicObject(994,2076.3359400,-1772.5670200,12.5610000,0.0000000,0.0000000,252.4990000); //object(lhouse_barrier2) (5)
	
	// Benny SWAT
	CreateDynamicObject(19357,24.1940000,-41.1450000,960.7180200,0.0000000,0.0000000,270.0000000); //object(wall005) (1)
	CreateDynamicObject(19371,24.3630000,-39.3270000,959.0720200,0.0000000,90.0000000,90.0000000); //object(wall019) (1)
	CreateDynamicObject(19357,26.9500000,-39.4820000,960.7180200,0.0000000,0.0000000,0.0000000); //object(wall005) (2)
	CreateDynamicObject(19371,27.5720000,-39.3270000,962.1740100,0.0000000,90.0000000,90.0000000); //object(wall019) (2)
	CreateDynamicObject(19371,24.3630000,-35.8270000,959.0720200,0.0000000,90.0000000,270.0000000); //object(wall019) (3)
	CreateDynamicObject(19371,27.5720000,-35.8270000,959.0720200,0.0000000,90.0000000,270.0000000); //object(wall019) (4)
	CreateDynamicObject(19357,23.4000000,-36.2700000,960.7180200,0.0000000,0.0000000,0.0000000); //object(wall005) (3)
	CreateDynamicObject(19357,26.9500000,-36.2695300,960.7180200,0.0000000,0.0000000,0.0000000); //object(wall005) (5)
	CreateDynamicObject(3117,23.2380000,-38.3250000,959.7999900,0.0000000,0.0000000,270.0000000); //object(a51_ventcoverb) (1)
	CreateDynamicObject(2949,26.6620000,-40.9840000,959.1330000,0.0000000,0.0000000,270.0000000); //object(kmb_lockeddoor) (1)
	CreateDynamicObject(19357,23.4000000,-39.4560500,960.7180200,0.0000000,0.0000000,0.0000000); //object(wall005) (6)
	CreateDynamicObject(19357,27.4000000,-41.1450000,960.7180200,0.0000000,0.0000000,270.0000000); //object(wall005) (7)
	CreateDynamicObject(2949,25.1535000,-40.9840000,959.1330000,0.0000000,0.0000000,270.0000000); //object(kmb_lockeddoor) (3)
	CreateDynamicObject(3117,27.0980000,-38.3250000,959.7999900,0.0000000,0.0000000,90.0000000); //object(a51_ventcoverb) (2)
	CreateDynamicObject(19403,25.2500000,-34.7380000,960.7180200,0.0000000,0.0000000,90.0000000); //object(wall051) (1)
	CreateDynamicObject(19357,22.0380000,-34.7330000,960.7180200,0.0000000,0.0000000,270.0000000); //object(wall005) (8)
	CreateDynamicObject(19357,28.4610000,-34.7360000,960.7180200,0.0000000,0.0000000,270.0000000); //object(wall005) (9)
	CreateDynamicObject(3117,26.1740000,-38.3250000,958.8490000,90.0000000,180.0000000,90.0000000); //object(a51_ventcoverb) (3)
	CreateDynamicObject(3117,24.1630000,-38.3250000,958.8490000,90.0000000,180.0000000,270.0000000); //object(a51_ventcoverb) (4)
	CreateDynamicObject(3017,26.3140000,-37.1620000,959.9470200,0.0000000,0.0000000,270.0000000); //object(arch_plans) (1)
	CreateDynamicObject(3111,23.5370000,-38.8620000,961.1710200,88.0000000,90.0000000,359.9990000); //object(st_arch_plan) (2)
	CreateDynamicObject(3052,23.8600000,-35.0960000,959.2840000,0.0000000,0.0000000,0.0000000); //object(db_ammo) (1)
	CreateDynamicObject(3052,23.8584000,-35.0957000,959.5089700,0.0000000,0.0000000,0.0000000); //object(db_ammo) (3)
	CreateDynamicObject(3052,23.8950000,-36.3420000,959.2840000,0.0000000,0.0000000,0.0000000); //object(db_ammo) (4)
	CreateDynamicObject(3052,23.8380000,-35.9970000,959.5089700,0.0000000,0.0000000,100.0000000); //object(db_ammo) (5)
	CreateDynamicObject(3016,23.8530000,-35.1300000,959.8140300,0.0000000,0.0000000,0.0000000); //object(cr_ammobox_nonbrk) (1)
	CreateDynamicObject(3015,24.3820000,-35.0570000,959.2329700,0.0000000,0.0000000,0.0000000); //object(cr_cratestack) (2)
	CreateDynamicObject(2969,23.7820000,-39.7680000,959.3090200,0.0000000,0.0000000,90.0000000); //object(level_ammobox) (2)
	CreateDynamicObject(2358,23.9070000,-40.3520000,959.2750200,0.0000000,0.0000000,0.0000000); //object(ammo_box_c2) (1)
	CreateDynamicObject(2921,26.9140000,-40.8930000,961.4010000,0.0000000,0.0000000,322.0000000); //object(kmb_cam) (1)
	CreateDynamicObject(2985,26.3400000,-35.2080000,959.1580200,0.0000000,0.0000000,286.0000000); //object(minigun_base) (2)
	CreateDynamicObject(353,24.2930000,-35.1970000,959.8620000,279.0520000,62.1970000,71.8990000); //object(5)
	CreateDynamicObject(356,23.8260000,-35.8020000,959.6170000,84.8530000,298.9970000,358.9050000); //object(6)
	CreateDynamicObject(3014,24.8632800,-35.1162100,959.3939800,0.0000000,0.0000000,0.0000000); //object(cr_guncrate) (2)
	CreateDynamicObject(368,23.8530000,-35.2220000,960.0540200,0.0520000,91.9990000,7.9990000); //object(8)
	CreateDynamicObject(356,26.6170000,-36.0010000,959.3830000,16.8800000,277.0420000,72.4540000); //object(9)
	CreateDynamicObject(356,26.6350000,-35.6910000,959.3830000,15.9540000,276.6300000,71.8140000); //object(12)
	CreateDynamicObject(356,26.6090000,-36.3010000,959.3830000,16.8750000,277.0370000,72.4490000); //object(13)
	CreateDynamicObject(353,25.8100000,-34.9300000,959.2399900,342.1200000,6.8310000,4.1070000); //object(15)
	CreateDynamicObject(2359,25.7197300,-35.3291000,959.3679800,0.0000000,0.0000000,127.9960000); //object(ammo_box_c5) (3)
	CreateDynamicObject(18641,23.5690000,-36.5830000,959.9359700,90.0000000,179.9240000,194.0760000); //object(flashlight1) (1)
	CreateDynamicObject(3052,23.8652300,-35.6904300,959.2840000,0.0000000,0.0000000,64.9950000); //object(db_ammo) (6)
	CreateDynamicObject(18641,23.9420000,-36.6740000,959.9359700,82.6520000,215.4100000,48.8090000); //object(flashlight1) (2)
	CreateDynamicObject(18637,26.8630000,-38.6050000,961.3700000,82.0000000,90.0000000,180.0000000); //object(policeshield1) (1)
	CreateDynamicObject(18637,26.8630000,-37.0180000,961.3480200,85.5290000,243.4770000,26.5870000); //object(policeshield1) (2)
	CreateDynamicObject(18637,23.5350000,-37.0910000,961.3230000,25.0000000,90.0000000,0.0000000); //object(policeshield1) (4)
	CreateDynamicObject(2058,26.3380000,-40.4720000,959.1859700,0.0000000,0.0000000,66.0000000); //object(cj_gun_docs) (1)
	CreateDynamicObject(2057,23.7930000,-37.0990000,960.0949700,0.0000000,0.0000000,74.0000000); //object(flame_tins) (1)
	CreateDynamicObject(2044,25.9050000,-35.4420000,959.3140300,0.0000000,0.0000000,124.0000000); //object(cj_mp5k) (1)
	CreateDynamicObject(2036,24.8130000,-35.4060000,959.2919900,66.0000000,0.0000000,0.0000000); //object(cj_psg1) (1)
	CreateDynamicObject(1672,26.6760000,-36.8340000,960.0200200,0.0000000,0.0000000,0.0000000); //object(gasgrenade) (1)
	CreateDynamicObject(1672,26.7402300,-36.6718700,960.0200200,0.0000000,0.0000000,0.0000000); //object(gasgrenade) (2)
	CreateDynamicObject(1672,26.4660000,-36.6650000,960.0200200,0.0000000,0.0000000,0.0000000); //object(gasgrenade) (3)
	CreateDynamicObject(2044,24.9760000,-35.1040000,959.6900000,0.0000000,0.0000000,0.0000000); //object(cj_mp5k) (2)
	CreateDynamicObject(2035,23.9580000,-34.9210000,960.3880000,0.3480000,280.9940000,89.9660000); //object(cj_m16) (3)
	CreateDynamicObject(2060,26.6640000,-39.6900000,960.4320100,0.0000000,72.0000000,180.0000000); //object(cj_sandbag) (2)
	CreateDynamicObject(19371,24.3620000,-39.3260000,962.1740100,0.0000000,90.0000000,90.0000000); //object(wall019) (5)
	CreateDynamicObject(19371,27.5712900,-39.3261700,959.0720200,0.0000000,90.0000000,90.0000000); //object(wall019) (7)
	CreateDynamicObject(19371,24.3620000,-35.8260000,962.1740100,0.0000000,90.0000000,270.0000000); //object(wall019) (8)
	CreateDynamicObject(19371,27.5710000,-35.8260000,962.1740100,0.0000000,90.0000000,270.0000000); //object(wall019) (9)
	CreateDynamicObject(3280,24.4410000,-34.7350000,960.8660300,90.0000000,0.0000000,0.0000000); //object(a51_panel) (1)
	CreateDynamicObject(3280,26.0400000,-34.7350000,960.8660300,90.0000000,0.0000000,0.0000000); //object(a51_panel) (2)
	CreateDynamicObject(11130,19.3190000,40.7020000,951.5289900,0.0000000,0.0000000,0.0000000); //object(roadssfse77) (1)
	
	// Sheriff HQ - Gunter
	/*CreateDynamicObject(19360, 239.70686, 115.17228, 1001.59912,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19360, 239.71780, 119.84460, 1002.99982,   0.00000, 0.00000, 0.00000);

	CreateDynamicObject(19360, 253.08141, 111.38700, 1003.38757,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19360, 253.08141, 106.68700, 1003.38757,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19325, 249.68550, 119.45450, 1005.72198,   -360.00000, -360.00000, 90.00000);
	CreateDynamicObject(19325, 243.06551, 119.45450, 1005.72198,   -360.00000, -360.00000, 90.00000);
	CreateDynamicObject(19360, 239.71021, 115.18340, 1003.23529,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19360, 239.71620, 110.42370, 1003.21527,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19325, 239.79401, 111.83720, 1005.69940,   0.00000, 0.00000, 360.00000);
	CreateDynamicObject(19325, 252.98779, 117.18700, 1005.69873,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19922, 7282.45068, 1208.18762, -6199.23291,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(2115, 267.44769, 117.88860, 1003.58600,   0.00000, 0.00000, 89.78360);
	CreateDynamicObject(19996, 268.29510, 118.88580, 1003.57788,   0.00000, 0.00000, 269.64899);
	CreateDynamicObject(19996, 266.59821, 117.83340, 1003.57788,   0.00000, 0.00000, 90.41010);
	CreateDynamicObject(19996, 266.60611, 118.87490, 1003.57788,   0.00000, 0.00000, 90.41010);
	CreateDynamicObject(19996, 268.29510, 117.88580, 1003.57788,   0.00000, 0.00000, 269.64899);
	CreateDynamicObject(1492, 264.93369, 115.75270, 1003.60321,   0.00000, 0.00000, 360.00000);
	CreateDynamicObject(19325, 269.72769, 115.85440, 1005.53918,   0.00000, 0.00000, 90.29850);
	CreateDynamicObject(11729, 260.75641, 107.42730, 1003.57068,   0.00000, 0.00000, 91.37634);
	CreateDynamicObject(11729, 260.71329, 109.43300, 1003.57068,   0.00000, 0.00000, 91.37630);
	CreateDynamicObject(11730, 260.72891, 108.77320, 1003.56232,   0.00000, 0.00000, 91.83500);
	CreateDynamicObject(11729, 260.74789, 108.09570, 1003.57068,   0.00000, 0.00000, 91.37630);
	CreateDynamicObject(19141, 260.79276, 107.60519, 1005.69678,   0.00000, -93.00000, 275.11459);
	CreateDynamicObject(19141, 260.80429, 107.30240, 1005.69678,   0.00000, -93.00000, 275.11459);
	CreateDynamicObject(19141, 260.80542, 107.90959, 1005.69678,   0.00000, -93.00000, 275.11459);
	CreateDynamicObject(19141, 260.79813, 108.21149, 1005.69678,   0.00000, -93.00000, 275.11459);
	CreateDynamicObject(18636, 260.74329, 108.82117, 1005.65051,   0.00000, 0.00000, 52.17490);
	CreateDynamicObject(18637, 304.29724, 282.43573, 1038.40430,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(18637, 260.64490, 109.56400, 1005.65698,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(18646, 260.79440, 108.74080, 1003.87000,   0.00000, 0.00000, 0.00000);

	CreateDynamicObject(19325, 233.02840, 124.84750, 1010.62488,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(970, 1806.77429, -1722.25281, 13.05326,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(970, 1800.95435, -1722.25281, 13.05330,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(970, 1798.89221, -1720.17212, 13.05330,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(3437, 1760.36780, -1696.06055, 14.49700,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19425, 1761.31055, -1701.80359, 12.42690,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19425, 1761.31055, -1698.70361, 12.42690,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19425, 1761.31055, -1693.18359, 12.42690,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19425, 1761.31055, -1690.08362, 12.42690,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(1318, 1758.94165, -1700.26953, 12.42530,   0.00000, 90.00000, 180.00000);
	CreateDynamicObject(1318, 1758.94165, -1692.00952, 12.42530,   0.00000, 90.00000, 0.00000);
	CreateDynamicObject(19966, 1756.37195, -1688.85217, 12.52640,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(717, 1809.52844, -1720.26123, 12.67986,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(717, 1809.50610, -1688.69336, 12.67986,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(717, 1762.96387, -1696.03125, 12.67986,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19425, 1778.68042, -1688.44568, 12.40690,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19425, 1785.62036, -1688.44568, 12.40690,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19425, 1792.46045, -1688.44568, 12.42690,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19425, 1799.32043, -1688.44568, 12.44690,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19983, 1759.51416, -1703.51660, 12.45220,   0.00000, 0.00000, -90.00000);
	CreateDynamicObject(1597, 1769.35925, -1696.19128, 14.94440,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(1597, 1781.65125, -1696.16125, 14.94440,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19425, 618.02075, -602.04956, 16.16998,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19425, 618.03326, -598.92950, 16.16998,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19425, 618.02808, -595.80182, 16.16998,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(3802, 619.00287, -594.14392, 18.83378,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(3802, 619.01843, -599.26794, 18.83378,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(3802, 619.00092, -603.77142, 18.83378,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(3802, 619.00372, -608.27777, 18.83378,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(3802, 619.01178, -613.37299, 18.83378,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(640, 615.70697, -593.15057, 16.87700,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(640, 610.22693, -593.14380, 16.87700,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(970, 644.06592, -611.43848, 15.87390,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19969, 636.04254, -583.36835, 15.26520,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19968, 636.06348, -543.10004, 15.33320,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19978, 636.05121, -543.89746, 15.33280,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19978, 636.00330, -582.35791, 15.33280,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(1257, 634.63287, -557.15863, 16.39410,   0.00000, 0.00000, 180.00000);
	CreateDynamicObject(1229, 635.72522, -560.76227, 16.65898,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19810, 612.46600, -582.32330, 19.18670,   0.00000, 0.00000, 180.00000);
	CreateDynamicObject(19810, 609.72321, -582.29980, 19.18670,   0.00000, 0.00000, 180.00000);
	CreateDynamicObject(19872, 612.77429, -606.05298, 14.32030,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19899, 614.63062, -611.96411, 16.22310,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(19900, 612.59503, -611.99957, 16.22440,   0.00000, 0.00000, 25.38460);
	CreateDynamicObject(19903, 608.69653, -607.93427, 16.22360,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19917, 610.64777, -611.47375, 16.22300,   0.00000, 0.00000, 62.00000);
	CreateDynamicObject(19918, 612.61871, -611.99347, 17.09892,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19420, 608.52869, -609.17480, 16.96420,   0.00000, 77.12000, 0.00000);
	CreateDynamicObject(19420, 608.50690, -609.55853, 16.96420,   0.00000, 77.12000, 0.00000);
	CreateDynamicObject(19420, 608.49841, -609.92743, 16.96420,   0.00000, 77.12000, 0.00000);
	CreateDynamicObject(19121, 618.51813, -608.26782, 16.72549,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19121, 618.50555, -603.74811, 16.72549,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19121, 618.51398, -599.26373, 16.72549,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19121, 630.00769, -573.62616, 15.83911,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19121, 630.06091, -569.92651, 15.83911,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(3532, 630.05438, -576.60901, 15.70928,   0.00000, 0.00000, 352.77109);
	CreateDynamicObject(3532, 629.97943, -581.06793, 15.70928,   0.00000, 0.00000, 352.77109);
	CreateDynamicObject(3532, 630.04089, -566.87921, 15.70928,   0.00000, 0.00000, 352.77109);
	CreateDynamicObject(3532, 629.83765, -560.84216, 15.70930,   0.00000, 0.00000, 200.00000);
	CreateDynamicObject(3532, 626.36475, -557.76459, 15.70930,   0.00000, 0.00000, 200.00000);
	CreateDynamicObject(3532, 629.43933, -555.34735, 15.70930,   0.00000, 0.00000, 200.00000);
	CreateDynamicObject(1281, 609.11853, -547.72131, 16.57230,   0.00000, 0.00000, 69.00000);
	CreateDynamicObject(1281, 608.47412, -555.97650, 16.57230,   0.00000, 0.00000, -76.00000);
	CreateDynamicObject(1280, 604.98993, -580.35706, 15.91340,   0.00000, 0.00000, 180.00000);
	CreateDynamicObject(1280, 605.23419, -573.41040, 15.91340,   0.00000, 0.00000, 180.00000);
	CreateDynamicObject(1280, 605.19983, -566.50836, 15.91340,   0.00000, 0.00000, 180.00000);
	CreateDynamicObject(1280, 605.10522, -559.68292, 15.91340,   0.00000, 0.00000, 180.00000);
	CreateDynamicObject(1280, 605.13983, -552.78302, 15.91340,   0.00000, 0.00000, 180.00000);
	CreateDynamicObject(1280, 605.00555, -546.08411, 15.91340,   0.00000, 0.00000, 180.00000);
	CreateDynamicObject(1574, 605.08392, -549.43579, 15.40345,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1574, 605.19250, -556.29437, 15.40345,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1574, 605.22150, -563.17682, 15.40345,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1574, 605.29578, -569.91510, 15.40345,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1574, 605.32074, -576.92102, 15.40345,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(1340, 607.95178, -551.81970, 16.74280,   0.00000, 7.72000, 180.00000);
	CreateDynamicObject(19121, 607.12158, -544.37152, 16.01141,   0.00000, 0.00000, 0.00000);
	CreateDynamicObject(19987, 635.86816, -540.72632, 15.33090,   0.00000, 0.00000, 180.00000);
	CreateDynamicObject(19987, 654.35754, -608.50769, 15.17180,   0.00000, 0.00000, 340.41779);
	CreateDynamicObject(19987, 670.14374, -594.28900, 15.28430,   0.00000, 0.00000, 90.00000);
	CreateDynamicObject(11453, 630.27087, -576.13916, 17.13152,   0.00000, 0.00000, 106.82938);*/
	
	// PB Exterior
	//tmpobjid = CreateDynamicObject(19121, 1294.149414, -1371.801757, 13.199999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	//SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);
	//tmpobjid = CreateDynamicObject(717, 1291.000000, -1382.300048, 13.571999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	//SetDynamicObjectMaterial(tmpobjid, 0, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	//tmpobjid = CreateDynamicObject(19121, 1295.849975, -1371.802001, 13.199999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	//SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);
	/*tmpobjid = CreateDynamicObject(19121, 1295.849609, -1384.750000, 13.199999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);
	tmpobjid = CreateDynamicObject(19121, 1294.149414, -1384.750000, 13.199999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);
	tmpobjid = CreateDynamicObject(19121, 1326.000000, -1384.750000, 13.364999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);
	tmpobjid = CreateDynamicObject(19121, 1324.300048, -1384.750000, 13.364999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);
	tmpobjid = CreateDynamicObject(19121, 1324.300048, -1371.802001, 13.289999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);
	tmpobjid = CreateDynamicObject(19121, 1326.000000, -1371.802001, 13.289999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);
	tmpobjid = CreateDynamicObject(19121, 1330.488281, -1369.254882, 13.095000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);
	tmpobjid = CreateDynamicObject(19121, 1289.557006, -1369.500000, 13.239999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);*/
	/*tmpobjid = CreateDynamicObject(717, 1321.383789, -1374.000000, 13.614000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	tmpobjid = CreateDynamicObject(717, 1329.162109, -1382.299804, 13.696999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	tmpobjid = CreateDynamicObject(717, 1298.849609, -1374.000000, 13.571999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	tmpobjid = CreateDynamicObject(738, 1291.000000, -1374.000000, 13.609000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	tmpobjid = CreateDynamicObject(738, 1298.849609, -1382.299804, 13.609000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	tmpobjid = CreateDynamicObject(738, 1329.161987, -1374.000000, 13.659999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	tmpobjid = CreateDynamicObject(738, 1321.383789, -1382.299804, 13.760000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	tmpobjid = CreateDynamicObject(1256, 1318.993164, -1378.120117, 13.467000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 17542, "eastls1b_lae2", "bricksign1_LAe", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 14668, "711c", "CJ_7_11_win", 0x00000000);
	tmpobjid = CreateDynamicObject(1256, 1301.299804, -1378.119140, 13.366999, 0.000000, 0.000000, 180.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 17542, "eastls1b_lae2", "bricksign1_LAe", 0x00000000);
	tmpobjid = CreateDynamicObject(644, 1314.837036, -1368.480957, 12.847999, 0.000000, 0.000000, 180.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 2, 9514, "711_sfw", "rebrckwall_128", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 4811, "beach_las", "grifnewtex2x_LAS", 0x00000000);
	tmpobjid = CreateDynamicObject(644, 1305.500000, -1368.480957, 12.847999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 2, 9514, "711_sfw", "rebrckwall_128", 0x00000000);*/
	
	/*tmpobjid = CreateDynamicObject(19121, 1306.368041, -1374.000000, 13.095000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);
	tmpobjid = CreateDynamicObject(19121, 1306.368041, -1382.299804, 13.095000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);
	tmpobjid = CreateDynamicObject(19121, 1306.368041, -1378.119140, 13.095000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);
	tmpobjid = CreateDynamicObject(19121, 1313.974609, -1382.299804, 13.095000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);
	tmpobjid = CreateDynamicObject(19121, 1313.974609, -1378.120971, 13.095000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);
	tmpobjid = CreateDynamicObject(19121, 1313.974609, -1374.000000, 13.095000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3603, "bevmans01_la", "sjmlahus26", 0x00000000);*/

	/*tmpobjid = CreateDynamicObject(970, 1287.263671, -1328.320068, 18.412000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3314, "ce_burbhouse", "shingles4", 0x00000000);
	tmpobjid = CreateDynamicObject(970, 1287.263671, -1332.475341, 18.412000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3314, "ce_burbhouse", "shingles4", 0x00000000);
	tmpobjid = CreateDynamicObject(970, 1287.263671, -1336.644531, 18.412000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3314, "ce_burbhouse", "shingles4", 0x00000000);
	tmpobjid = CreateDynamicObject(970, 1287.263671, -1324.150146, 18.412000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3314, "ce_burbhouse", "shingles4", 0x00000000);
	tmpobjid = CreateDynamicObject(970, 1287.263671, -1344.987670, 18.412000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3314, "ce_burbhouse", "shingles4", 0x00000000);
	tmpobjid = CreateDynamicObject(970, 1287.263671, -1349.192749, 18.412000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3314, "ce_burbhouse", "shingles4", 0x00000000);
	tmpobjid = CreateDynamicObject(970, 1287.263671, -1319.995117, 18.412000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3314, "ce_burbhouse", "shingles4", 0x00000000);
	tmpobjid = CreateDynamicObject(970, 1287.263671, -1340.817749, 18.412000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3314, "ce_burbhouse", "shingles4", 0x00000000);
	tmpobjid = CreateDynamicObject(970, 1287.263671, -1311.669921, 18.412000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3314, "ce_burbhouse", "shingles4", 0x00000000);
	tmpobjid = CreateDynamicObject(970, 1287.263671, -1315.825195, 18.412000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3314, "ce_burbhouse", "shingles4", 0x00000000);
	tmpobjid = CreateDynamicObject(970, 1287.263671, -1307.500000, 18.412000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 3314, "ce_burbhouse", "shingles4", 0x00000000);
	tmpobjid = CreateDynamicObject(1498, 1293.150024, -1320.500000, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, -1, "none", "none", 0xFF999999);
	tmpobjid = CreateDynamicObject(14537, 1296.427001, -1336.552001, 19.806999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 3620, "lasxrefdock", "ws_goldengate5b", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 3314, "ce_burbhouse", "shingles4", 0x00000000);

	tmpobjid = CreateDynamicObject(11489, 1293.147949, -1308.482055, 17.861000, 0.000000, 0.000000, 315.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 18065, "ab_sfammumain", "pavea256", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 3314, "ce_burbhouse", "sw_wallbrick_06", 0x00000000);
	tmpobjid = CreateDynamicObject(1437, 1295.209960, -1309.064941, 17.861000, 0.000000, 0.000000, 270.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 4830, "airport2", "LASLACMA93", 0x00000000);
	tmpobjid = CreateDynamicObject(1433, 1288.224975, -1328.241943, 18.040000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 14652, "ab_trukstpa", "mp_diner_wood", 0x00000000);
	tmpobjid = CreateDynamicObject(2310, 1288.011962, -1342.119995, 18.360000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 14650, "ab_trukstpc", "sa_wood08_128", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	tmpobjid = CreateDynamicObject(2315, 1288.119995, -1321.047973, 17.861000, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 14652, "ab_trukstpa", "mp_diner_wood", 0x00000000);
	tmpobjid = CreateDynamicObject(1716, 1294.392944, -1330.545043, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	tmpobjid = CreateDynamicObject(1716, 1292.421997, -1330.595947, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	tmpobjid = CreateDynamicObject(1716, 1291.043945, -1333.151977, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	tmpobjid = CreateDynamicObject(1716, 1291.043945, -1340.958984, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	tmpobjid = CreateDynamicObject(1716, 1291.043945, -1338.390014, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	tmpobjid = CreateDynamicObject(1716, 1293.081054, -1341.864013, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	tmpobjid = CreateDynamicObject(2310, 1288.011962, -1346.274047, 18.360000, 0.000000, 0.000000, 270.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 14650, "ab_trukstpc", "sa_wood08_128", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	tmpobjid = CreateDynamicObject(2310, 1289.421997, -1343.855957, 18.360000, 0.000000, 0.000000, 10.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 14650, "ab_trukstpc", "sa_wood08_128", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	tmpobjid = CreateDynamicObject(2195, 1295.677978, -1319.996948, 18.478000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 9514, "711_sfw", "rebrckwall_128", 0x00000000);

	//tmpobjid = CreateDynamicObject(2001, 1287.806030, -1331.723022, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	//SetDynamicObjectMaterial(tmpobjid, 1, 9514, "711_sfw", "rebrckwall_128", 0x00000000);
	//tmpobjid = CreateDynamicObject(2001, 1287.805664, -1324.349609, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	//SetDynamicObjectMaterial(tmpobjid, 1, 9514, "711_sfw", "rebrckwall_128", 0x00000000);
	//tmpobjid = CreateDynamicObject(2001, 1287.806030, -1316.150024, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	//SetDynamicObjectMaterial(tmpobjid, 1, 9514, "711_sfw", "rebrckwall_128", 0x00000000);
	//tmpobjid = CreateDynamicObject(950, 1292.230957, -1346.660034, 18.403999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	//SetDynamicObjectMaterial(tmpobjid, 1, 14652, "ab_trukstpa", "mp_diner_wood", 0x00000000);
	//tmpobjid = CreateDynamicObject(950, 1289.182983, -1346.660034, 18.403999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	//SetDynamicObjectMaterial(tmpobjid, 1, 14652, "ab_trukstpa", "mp_diner_wood", 0x00000000);
	//tmpobjid = CreateDynamicObject(950, 1287.708984, -1339.822998, 18.403999, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	//SetDynamicObjectMaterial(tmpobjid, 1, 14652, "ab_trukstpa", "mp_diner_wood", 0x00000000);
	//tmpobjid = CreateDynamicObject(950, 1287.708984, -1337.671997, 18.403999, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	//SetDynamicObjectMaterial(tmpobjid, 1, 14652, "ab_trukstpa", "mp_diner_wood", 0x00000000);
	//tmpobjid = CreateDynamicObject(950, 1287.708984, -1335.628051, 18.403999, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	//SetDynamicObjectMaterial(tmpobjid, 1, 14652, "ab_trukstpa", "mp_diner_wood", 0x00000000);
	//tmpobjid = CreateDynamicObject(950, 1287.708984, -1333.475952, 18.403999, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);
	//SetDynamicObjectMaterial(tmpobjid, 1, 14652, "ab_trukstpa", "mp_diner_wood", 0x00000000);

	//tmpobjid = CreateDynamicObject(949, 1287.708984, -1313.739990, 18.496999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	//SetDynamicObjectMaterial(tmpobjid, 1, 14652, "ab_trukstpa", "mp_diner_wood", 0x00000000);
	//tmpobjid = CreateDynamicObject(949, 1287.708984, -1311.717041, 18.496999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	//SetDynamicObjectMaterial(tmpobjid, 1, 14652, "ab_trukstpa", "mp_diner_wood", 0x00000000);
	//tmpobjid = CreateDynamicObject(949, 1287.708984, -1309.588012, 18.496999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	//SetDynamicObjectMaterial(tmpobjid, 1, 14652, "ab_trukstpa", "mp_diner_wood", 0x00000000);


	tmpobjid = CreateDynamicObject(2001, 1292.645019, -1327.802001, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 9514, "711_sfw", "rebrckwall_128", 0x00000000);
	tmpobjid = CreateDynamicObject(2001, 1292.645019, -1322.010986, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 9514, "711_sfw", "rebrckwall_128", 0x00000000);
	tmpobjid = CreateDynamicObject(1368, 1292.449951, -1324.897949, 18.549999, 0.000000, 0.000000, 270.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 14650, "ab_trukstpc", "mp_CJ_WOOD5", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 14650, "ab_trukstpc", "sa_wood08_128", 0x00000000);
	tmpobjid = CreateDynamicObject(2001, 1295.959960, -1329.624023, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 9514, "711_sfw", "rebrckwall_128", 0x00000000);
	tmpobjid = CreateDynamicObject(1347, 1295.442016, -1314.737060, 18.427000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 3314, "ce_burbhouse", "sw_wallbrick_06", 0x00000000);
	tmpobjid = CreateDynamicObject(3521, 1310.542968, -1366.284057, 19.416000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 12855, "cunte_cop", "ws_bigstones", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 2, 3820, "boxhses_sfsx", "stonewall_la", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 3, 13364, "cetown3cs_t", "ws_sandstone2", 0x00000000);
	tmpobjid = CreateDynamicObject(19483, 1310.005371, -1366.425415, 20.438222, 0.000000, 0.000000, -89.799995, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterialText(tmpobjid, 0, "{5B5B5B} Market", 90, "Ariel", 80, 1, 0x00000000, 0x00000000, 1);
	tmpobjid = CreateDynamicObject(19483, 1310.132812, -1366.467285, 19.214149, 0.000000, 0.000000, -90.000007, -1, -1, -1, 1000.00, 1000.00);
	SetDynamicObjectMaterialText(tmpobjid, 0, "{5B5B5B} Complex", 90, "Ariel", 70, 1, 0x00000000, 0x00000000, 2);
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	tmpobjid = CreateDynamicObject(994, 1300.956054, -1384.750000, 12.781999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	tmpobjid = CreateDynamicObject(994, 1313.000000, -1384.750000, 12.781999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	//tmpobjid = CreateDynamicObject(1232, 1316.078002, -1368.218017, 15.189999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	//tmpobjid = CreateDynamicObject(1232, 1304.099975, -1368.218017, 15.178999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	tmpobjid = CreateDynamicObject(640, 1316.199951, -1384.000000, 13.527000, 1.250000, 0.000000, 270.000000, -1, -1, -1, 1000.00, 1000.00);
	tmpobjid = CreateDynamicObject(640, 1304.000000, -1384.000000, 13.458999, 0.750000, 0.000000, 270.000000, -1, -1, -1, 1000.00, 1000.00);
	tmpobjid = CreateDynamicObject(16152, 1295.359985, -1345.699951, 17.861000, 0.000000, 0.000000, 180.000000, -1, -1, -1, 1000.00, 1000.00);
	tmpobjid = CreateDynamicObject(2103, 1288.162963, -1320.114013, 18.357000, 0.000000, 0.000000, 100.000000, -1, -1, -1, 1000.00, 1000.00);
	tmpobjid = CreateDynamicObject(2229, 1294.199951, -1334.796997, 19.246000, 0.000000, 0.000000, 220.000000, -1, -1, -1, 1000.00, 1000.00);
	tmpobjid = CreateDynamicObject(2231, 1291.343017, -1335.298950, 17.861000, 0.000000, 0.000000, 240.000000, -1, -1, -1, 1000.00, 1000.00);
	tmpobjid = CreateDynamicObject(1670, 1288.211059, -1328.203002, 18.597999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	tmpobjid = CreateDynamicObject(1704, 1287.660034, -1326.400024, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	tmpobjid = CreateDynamicObject(1705, 1288.605957, -1330.000000, 17.861000, 0.000000, 0.000000, 180.000000, -1, -1, -1, 1000.00, 1000.00);
	tmpobjid = CreateDynamicObject(2229, 1294.670043, -1338.844970, 19.246000, 0.000000, 0.000000, 315.000000, -1, -1, -1, 1000.00, 1000.00);
	tmpobjid = CreateDynamicObject(1727, 1287.660034, -1317.901977, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	tmpobjid = CreateDynamicObject(1729, 1288.119995, -1322.644042, 17.861000, 0.000000, 0.000000, 180.000000, -1, -1, -1, 1000.00, 1000.00);
	tmpobjid = CreateDynamicObject(1746, 1289.805053, -1320.384033, 17.861000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 1000.00, 1000.00);
	tmpobjid = CreateDynamicObject(2637, 1288.066040, -1344.175048, 18.264999, 0.000000, 0.000000, 90.000000, -1, -1, -1, 1000.00, 1000.00);*/

	/*// Snow Porject
	// Created by "Benny_Smith_Wallace"

	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////

	//Objects////////////////////////////////////////////////////////////////////////////////////////////////////////
	tmpobjid = CreateDynamicObject(19076, 1129.006835, -1450.000000, 14.741000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 701, "badlands", "newtreeleaves128", 0x00000000);
	tmpobjid = CreateDynamicObject(19055, 1127.633056, -1449.630981, 15.453000, 0.000000, 0.000000, 14.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 2964, "k_pool", "pool_table_cloth", 0x00000000);
	tmpobjid = CreateDynamicObject(19057, 1129.395996, -1451.354003, 15.453000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 18787, "matramps", "knot_woodpaint128", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 18646, "matcolours", "lightblue", 0x00000000);
	tmpobjid = CreateDynamicObject(19058, 1129.343017, -1460.162963, 15.453000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 18025, "genintclothessport", "mp_cloth_pwall", 0x00000000);
	tmpobjid = CreateDynamicObject(19054, 1127.994018, -1462.296997, 15.449000, 0.000000, 0.000000, 26.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 18901, "matclothes", "bowlergang", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 3922, "bistro", "StainedGlass", 0x00000000);
	tmpobjid = CreateDynamicObject(19054, 1129.890014, -1440.025024, 15.449000, 0.000000, 0.000000, 288.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 19058, "xmasboxes", "silk7-128x128", 0x00000000);
	tmpobjid = CreateDynamicObject(19056, 1127.723022, -1438.751953, 15.453000, 0.000000, 0.000000, 22.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 18901, "matclothes", "bandanawash1", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 19058, "xmasboxes", "silk6-128x128", 0x00000000);
	tmpobjid = CreateDynamicObject(19055, 1129.211059, -1437.826049, 15.453000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 18901, "matclothes", "bandanaleaf", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 19058, "xmasboxes", "silk5-128x128", 0x00000000);
	tmpobjid = CreateDynamicObject(19055, 1180.147460, -1361.212890, 13.788000, 0.000000, 0.000000, 345.997985, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 19307, "goflagx2", "goflag3", 0x00000000);
	tmpobjid = CreateDynamicObject(19054, 1177.753051, -1359.995971, 13.732000, 0.000000, 0.000000, 18.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 19344, "egg_texts", "easter_egg03", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 19332, "balloon_texts", "balloon01", 0x00000000);
	tmpobjid = CreateDynamicObject(19056, 1179.291015, -1359.543945, 13.777000, 0.000000, 0.000000, 344.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 8130, "vgsschurch", "vgschurchmural01_256", 0x00000000);
	tmpobjid = CreateDynamicObject(19057, 1178.651977, -1362.327026, 13.753000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 19344, "egg_texts", "easter_egg01", 0x00000000);
	SetDynamicObjectMaterial(tmpobjid, 1, 19344, "egg_texts", "easter_egg02", 0x00000000);
	tmpobjid = CreateDynamicObject(19058, 1177.295043, -1361.463989, 13.713000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 19624, "case1", "cj_case_brown", 0x00000000);
	tmpobjid = CreateDynamicObject(3016, 1127.176025, -1449.390625, 16.086891, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 19058, "xmasboxes", "wrappingpaper16", 0x00000000);
	tmpobjid = CreateDynamicObject(2040, 1129.683471, -1459.790771, 16.056888, 0.000000, 0.000000, 57.700000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 19058, "xmasboxes", "wrappingpaper20", 0x00000000);
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	tmpobjid = CreateDynamicObject(3915, 1385.375976, -1921.161987, 12.982999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1430.818969, -1778.712036, 13.232999, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1391.172973, -1637.892944, 10.732999, 2.000000, 0.000000, 84.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1339.087036, -1526.189941, 10.482999, 2.000000, 0.000000, 75.996002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1270.258056, -1602.475952, 10.982999, 2.000000, 0.000000, 89.996002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1270.355957, -1592.215942, 10.982999, 2.000000, 0.000000, 89.995002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1242.266967, -1602.516967, 10.982999, 2.000000, 0.000000, 89.995002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1214.779296, -1601.075195, 10.982999, 2.000000, 0.000000, 85.989997, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1169.062011, -1553.223999, 10.982999, 2.000000, 0.000000, 89.989997, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1169.047851, -1543.240234, 10.982999, 2.000000, 0.000000, 89.988998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1169.062011, -1532.963989, 10.982999, 2.000000, 0.000000, 89.988998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1169.046875, -1522.714843, 10.982999, 2.000000, 0.000000, 89.984001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1169.056640, -1512.415039, 10.982999, 2.000000, 0.000000, 89.984001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1169.052001, -1502.161987, 10.982999, 2.000000, 0.000000, 89.988998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1214.426025, -1811.847045, 10.732999, 2.000000, 0.000000, 89.995002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1214.334960, -1817.347045, 10.708000, 2.000000, 0.000000, 87.995002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1379.621093, -1378.966796, 11.232999, 2.000000, 0.000000, 84.742996, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1413.010009, -1276.212036, 11.232999, 4.000000, 0.000000, 180.742996, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1328.003051, -1126.520996, 17.732999, 13.989999, 2.061000, 258.243011, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1173.992187, -1251.476562, 11.732999, 3.993999, 0.000000, 179.988998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1194.494995, -1201.088989, 17.482999, 1.983000, 6.004000, 269.781005, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1194.917968, -1673.296020, 10.342000, 2.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1203.899047, -1673.254028, 10.342000, 2.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1324.625976, -1708.187011, 5.794000, 20.000000, 0.000000, 89.500000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1015.127929, -1563.351562, 10.482999, 1.000000, 0.000000, 173.990005, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1010.618164, -1549.100585, 10.982999, 0.989000, 0.000000, 275.988006, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1038.563476, -1358.935546, 10.842000, 2.000000, 0.000000, 357.994995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1030.453125, -1390.657226, 7.617000, 15.248999, 0.000000, 2.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 897.230468, -1356.765625, 11.092000, 2.000000, 0.000000, 270.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 882.752990, -1184.358032, 15.092000, 4.000000, 0.000000, 178.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1116.925781, -1244.935546, 11.842000, 353.996002, 0.000000, 179.994995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1009.210937, -1007.669921, 30.038000, 3.999000, 0.000000, 355.994995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1123.695312, -1004.515625, 27.788000, 3.993999, 0.000000, 89.995002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1054.876953, -1121.996948, 20.538000, 359.998992, 0.000000, 89.995002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1054.906982, -1112.104003, 20.788000, 359.994995, 0.000000, 87.995002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1335.092773, -903.355468, 34.263999, 0.000000, 353.996002, 182.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1472.579956, -1017.494018, 21.184000, 4.000000, 0.000000, 92.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1449.649047, -1017.810974, 21.208999, 3.999000, 0.000000, 86.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 968.828979, -1431.561035, 10.758000, 4.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 754.093017, -1382.336059, 10.758000, 3.999000, 0.000000, 180.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 753.668029, -1367.592041, 10.732999, 3.993999, 0.000000, 179.994995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 743.945983, -1362.234985, 10.758000, 3.993999, 0.000000, 269.994995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 663.965026, -1367.392944, 11.982999, 3.993999, 0.000000, 179.994995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 711.291992, -1367.349975, 11.958000, 3.993999, 0.000000, 179.994995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 599.494995, -1557.093994, 13.958000, 3.993000, 358.747009, 270.082000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 822.096984, -1571.555053, 10.472000, 8.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 865.611022, -1576.816040, 9.046999, 11.998999, 0.000000, 350.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 815.416015, -1293.141967, 11.560999, 4.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 825.179016, -1293.302978, 11.560999, 3.999000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 834.932983, -1293.214965, 11.560999, 3.999000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 844.728027, -1293.168945, 11.560999, 3.999000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 494.915008, -1636.090942, 14.552000, 7.985000, 356.466003, 270.492004, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 775.203979, -1034.675048, 21.149000, 1.995000, 355.997985, 276.140014, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 762.325012, -1007.127014, 21.399000, 1.993999, 355.994995, 28.135999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 949.721008, -953.257995, 36.625999, 3.997999, 2.005000, 275.859985, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 923.265014, -956.781982, 36.201000, 3.993999, 2.000000, 283.855987, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1135.921020, -899.820007, 40.881000, 1.995000, 4.001999, 359.859985, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1113.545043, -917.575012, 40.881000, 1.998999, 359.997009, 89.997001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1449.509765, -910.050781, 35.032001, 3.999000, 0.000000, 351.996002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1437.487304, -903.581054, 35.032001, 3.246000, 2.000000, 349.881988, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1462.000000, -1136.687988, 20.819000, 1.995000, 4.001999, 309.859985, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1095.327026, -1834.692993, 11.269000, 1.998999, 357.998992, 84.069999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 462.174011, -1285.366943, 12.706000, 4.000000, 0.000000, 312.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 990.375976, -1364.137939, 9.706000, 0.000000, 0.000000, 44.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19076, 2335.320068, -1742.312011, 12.546999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19076, 1129.006835, -1461.500000, 14.741000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19076, 1129.006835, -1439.000000, 14.741000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19076, 2398.993896, -1742.312011, 12.546999, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19056, 1130.213012, -1462.141967, 15.453000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1151.843994, -1362.619995, 11.189999, 3.246999, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1141.489257, -1334.647460, 10.689999, 3.240999, 2.000000, 349.881988, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1136.319946, -1296.166992, 10.664999, 3.233999, 357.997009, 88.102996, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1077.948242, -1312.150390, 9.939999, 359.242004, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1809.172851, -1578.713867, 10.529999, 1.246999, 0.000000, 309.996002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1957.560546, -1610.990234, 11.204999, 1.235999, 0.000000, 207.992996, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1997.524414, -1593.244140, 10.704999, 1.235999, 0.000000, 333.989990, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2031.253906, -1641.269531, 10.779999, 1.235999, 0.000000, 87.736999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2040.173950, -1704.837036, 10.779999, 3.236000, 0.000000, 179.742004, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2040.151000, -1741.317993, 10.279999, 1.233000, 355.998992, 179.828002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2158.180908, -1726.458007, 10.529999, 3.233999, 357.997009, 95.855003, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2130.094970, -1730.318969, 10.779999, 3.236000, 0.000000, 93.741996, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2100.135986, -1631.250000, 11.204999, 1.235999, 0.000000, 358.236999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2094.072021, -1558.248046, 9.704999, 359.235992, 358.000000, 0.203999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1947.545898, -1776.526367, 10.479999, 3.234999, 0.000000, 180.231002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1898.949951, -1786.337036, 10.954999, 1.233000, 355.998992, 180.317001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1897.750000, -1651.506958, 11.854999, 359.235992, 2.000000, 180.246002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1707.428710, -1837.687500, 10.829999, 1.235999, 0.000000, 0.224999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1672.643554, -1914.611328, 13.104999, 1.235999, 0.000000, 276.223999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1721.277954, -1686.922973, 11.255000, 1.241000, 0.000000, 90.228996, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1723.636718, -1716.249023, 11.255000, 1.235999, 0.000000, 270.220001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1734.649414, -1693.886718, 11.255000, 1.235999, 0.000000, 0.219999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1641.120971, -1639.607055, 13.274999, 1.235999, 0.000000, 180.220001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1728.482055, -1561.168945, 12.774999, 1.235999, 0.000000, 180.214004, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1849.531982, -1883.541992, 11.305000, 3.236000, 0.000000, 90.220001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2138.853027, -1827.078002, 3.555000, 359.984985, 0.000000, 90.213996, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1682.688964, -1800.095947, 3.555000, 359.984008, 0.000000, 254.208999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1624.875976, -1782.095947, 3.555000, 359.977996, 0.000000, 258.207000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1997.568969, -1915.583984, 7.304999, 359.977996, 0.000000, 224.205993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2177.217041, -2047.795043, 7.554999, 359.977996, 0.000000, 224.205993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2275.636962, -2209.363037, 5.554999, 359.977996, 0.000000, 314.203002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1986.847045, -1975.990966, 11.255000, 3.234999, 0.000000, 90.213996, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2071.117919, -2074.408935, 13.232999, 0.000000, 0.750000, 269.500000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2368.470947, -2080.867919, 12.305000, 3.234999, 0.000000, 178.214004, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2280.758056, -1795.754028, 12.854999, 0.234999, 0.000000, 180.214004, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2355.379882, -1784.229003, 12.930000, 0.731000, 0.000000, 0.209000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2144.764892, -1808.120971, 13.053000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1912.973022, -2125.520019, 11.305000, 3.234999, 0.000000, 180.214004, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1932.202026, -2022.536987, 11.555000, 3.230000, 0.000000, 180.964004, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1881.317993, -1987.884033, 11.329999, 5.223999, 0.000000, 178.960998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1820.072021, -2035.706054, 10.654999, 1.223999, 0.000000, 180.960998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1851.743041, -2105.176025, 11.380000, 5.223999, 0.000000, 268.960998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1763.081054, -2178.436035, 11.055000, 1.223999, 0.000000, 88.960998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1750.836059, -2182.364013, 11.055000, 1.218999, 0.000000, 268.455993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1682.243041, -2110.892089, 11.305000, 5.223999, 0.000000, 90.960998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1721.722656, -2049.819335, 13.281999, 358.747985, 0.000000, 179.994995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2119.246093, -1912.124023, 11.005000, 2.484999, 0.000000, 2.213999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2247.821044, -1925.551025, 11.305000, 3.223999, 0.000000, 180.960998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2295.062988, -1929.534057, 11.305000, 3.223999, 0.000000, 174.710998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2372.346923, -1908.511962, 11.305000, 5.223999, 0.000000, 180.960998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2346.431884, -1999.249023, 11.305000, 5.223999, 0.000000, 180.955993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2266.214111, -2018.895019, 11.305000, 3.223999, 0.000000, 270.955993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2177.174072, -1970.379028, 11.805000, 2.469000, 0.000000, 270.950012, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2168.321044, -1915.293945, 10.779999, 0.465999, 0.000000, 86.944999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2439.433105, -1772.599975, 11.305000, 3.219000, 0.000000, 90.709999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2495.591064, -1774.989013, 11.305000, 3.213999, 0.000000, 90.708999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2471.541992, -1777.593994, 11.055000, 3.213999, 0.000000, 260.709014, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2477.381103, -1711.811035, 11.055000, 3.213999, 0.000000, 177.958999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2438.934082, -1647.605957, 10.305000, 3.207999, 0.000000, 88.704002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2411.860107, -1707.154052, 11.055000, 3.207999, 0.000000, 177.957000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2373.239013, -1695.411987, 10.555000, 3.207999, 0.000000, 269.957000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2252.613037, -1690.829956, 11.555000, 3.203000, 0.000000, 269.955993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2186.658935, -1772.564941, 10.555000, 3.200999, 357.997009, 2.068000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2297.966064, -1648.584960, 11.555000, 3.203000, 0.000000, 169.455993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2643.982910, -2002.076049, 10.454999, 1.235999, 0.000000, 90.220001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2731.086914, -1942.355957, 10.454999, 1.235999, 0.000000, 90.213996, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2790.652099, -1992.227050, 10.305000, 1.235999, 0.000000, 90.213996, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2778.979980, -1581.258056, 10.505000, 359.235992, 0.000000, 180.214004, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2409.614990, -1475.911010, 21.375000, 3.236000, 0.000000, 270.213989, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2474.169921, -1551.993041, 21.375000, 3.234999, 0.000000, 270.209014, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2526.668945, -1468.374023, 21.625000, 3.234999, 0.000000, 252.208999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2408.450927, -1376.368041, 21.350000, 3.230000, 0.000000, 2.207999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2337.087890, -1352.741943, 21.600000, 3.223999, 0.000000, 2.203000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2410.142089, -1290.884033, 21.600000, 3.223999, 0.000000, 2.203000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2339.443115, -1241.732055, 19.850000, 3.223999, 0.000000, 2.203000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2419.419921, -1225.672973, 22.725000, 5.443999, 6.026999, 263.628997, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2490.885009, -1389.333007, 25.850000, 3.223999, 0.000000, 270.203002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2657.762939, -1440.780029, 28.350000, 1.218999, 0.000000, 180.197998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2687.257080, -1107.026977, 66.519996, 3.219000, 0.000000, 2.197999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2822.159912, -1184.925048, 22.270000, 1.213999, 0.000000, 184.197006, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2215.018066, -1180.699951, 22.850000, 359.463989, 0.000000, 180.197998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2248.341064, -1260.479980, 21.100000, 3.213999, 0.000000, 270.197998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2196.618896, -1265.312011, 21.100000, 3.213999, 0.000000, 258.197998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2111.372070, -1265.483032, 21.600000, 3.207999, 0.000000, 270.195007, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2117.760986, -1345.166015, 21.350000, 3.203000, 0.000000, 270.191986, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2191.804931, -1338.397949, 21.350000, 3.203000, 0.000000, 92.192001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2104.183105, -1198.234985, 21.600000, 3.203000, 0.000000, 270.191986, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2011.198974, -1099.011962, 22.600000, 3.203000, 0.000000, 256.191986, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1989.951049, -1262.823974, 19.450000, 359.203002, 0.000000, 270.191986, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2098.589111, -1066.328979, 23.100000, 3.194999, 2.003000, 334.078002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2177.948974, -1074.328979, 24.110000, 1.197000, 0.750000, 164.173995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2158.792968, -1474.980957, 22.600000, 3.197000, 0.000000, 180.190002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2252.260986, -1402.912963, 21.549999, 3.203000, 0.000000, 270.191986, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2000.228027, -1449.312011, 10.600000, 3.191999, 0.000000, 180.186996, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1871.599975, -1395.987060, 9.350000, 3.191999, 0.000000, 160.186996, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1959.625000, -1402.019042, 9.350000, 3.191999, 0.000000, 98.185997, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 2167.167968, -1600.105957, 11.600000, 3.190000, 2.003000, 148.072998, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1808.625976, -1313.936035, 11.100000, 3.191999, 0.000000, 90.184997, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1730.707031, -1383.916992, 11.100000, 3.191999, 0.000000, 180.186004, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1584.595947, -1255.750000, 16.100000, 3.191999, 0.000000, 180.180999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1724.787963, -1142.579956, 21.760000, 3.191999, 0.000000, 272.180999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1749.163940, -1138.930053, 21.709999, 3.190999, 358.747985, 86.500999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1622.880004, -1043.188964, 21.260000, 3.191999, 0.000000, 220.180999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1744.249023, -1063.975952, 21.260000, 3.191999, 0.000000, 288.177001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1869.475952, -1035.281005, 21.760000, 3.688999, 2.003999, 294.048004, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19076, 1178.968017, -1361.000000, 13.034000, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1168.150024, -1377.031982, 10.781999, 2.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1168.373046, -1367.286010, 10.781999, 2.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1168.472045, -1357.587036, 10.781999, 2.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(3915, 1168.297973, -1348.667968, 10.781999, 2.000000, 0.000000, 92.000000, -1, -1, -1, 300.00, 300.00);*/


	/*for(new playerid = 0; playerid < GetPlayerPoolSize(); playerid++)
	{
		if(IsPlayerConnected(playerid))
		{
 			RemoveBuildingForPlayer(playerid, 1311, 2234.75, -1737.47656, 16.55469, 13.571714401245); // removeWorldObject (gen_roadsign1) (1)
			RemoveBuildingForPlayer(playerid, 1311, 2234.75, -1737.47656, 16.55469, 13.571714401245); // removeWorldObject (gen_roadsign1) (2)
			RemoveBuildingForPlayer(playerid, 1311, 2234.75, -1737.47656, 16.55469, 13.571714401245); // removeWorldObject (gen_roadsign1) (3)
		}
	}*/
	Load_BilalElMahdaoui();
	Load_BennyDay15Month3Year20();
	return 1;
}
public OnPlayerConnect(playerid)
{
	// Benny Ganton
    RemoveBuildingForPlayer(playerid, 1311, 2234.75, -1737.47656, 16.55469, 13.571714401245); // removeWorldObject (gen_roadsign1) (1)
	RemoveBuildingForPlayer(playerid, 1311, 2234.75, -1737.47656, 16.55469, 13.571714401245); // removeWorldObject (gen_roadsign1) (2)
	RemoveBuildingForPlayer(playerid, 1311, 2234.75, -1737.47656, 16.55469, 13.571714401245); // removeWorldObject (gen_roadsign1) (3)
	RemoveBuildingForPlayer(playerid, 620, 1300.58594, -1374.29687, 12.36719, 22.657041549683); // removeWorldObject (veg_palm04) (2)
	RemoveBuildingForPlayer(playerid, 620, 1292, -1374.29687, 12.36719, 22.657041549683); // removeWorldObject (veg_palm04) (3)
    RemoveBuildingForPlayer(playerid, 1266, 1805.0234, -1692.4453, 25.1484, 0.25);
	RemoveBuildingForPlayer(playerid, 1260, 1805.0234, -1692.4453, 25.1484, 0.25);
	
	// market parking lot
	/*RemoveBuildingForPlayer(playerid, 620, 1222.66406, -1374.60937, 12.29688, 22.657041549683); // removeWorldObject (veg_palm04) (1)
	RemoveBuildingForPlayer(playerid, 620, 1222.66406, -1335.05469, 12.29688, 22.657041549683); // removeWorldObject (veg_palm04) (2)
	RemoveBuildingForPlayer(playerid, 620, 1222.66406, -1300.92187, 12.29688, 22.657041549683); // removeWorldObject (veg_palm04) (3)
	RemoveBuildingForPlayer(playerid, 620, 1240.92188, -1317.74219, 12.29688, 22.657041549683); // removeWorldObject (veg_palm04) (4)
	RemoveBuildingForPlayer(playerid, 620, 1240.92188, -1356.55469, 12.29688, 22.657041549683); // removeWorldObject (veg_palm04) (5)
	RemoveBuildingForPlayer(playerid, 739, 1231.14063, -1356.21094, 12.73438, 40.473133087158); // removeWorldObject (sjmpalmtall) (1)
	RemoveBuildingForPlayer(playerid, 5812, 1230.89063, -1337.98437, 12.53906, 51.441638946533); // removeWorldObject (grasspatchlawn) (1)
	RemoveBuildingForPlayer(playerid, 5929, 1230.89063, -1337.98437, 12.53906, 51.441638946533); // (LOD) removeWorldObject (grasspatchlawn) (1)*/
	
	// benches
	RemoveBuildingForPlayer(playerid, 620, 1329.476, -1374.429, 12.585, 22.657);
	
	//Load_BennyDay15Month3Year20()
	RemoveBuildingForPlayer(playerid, 713, 1304.77344, -1729.9375, 12.4375, 27.496490478516); // removeWorldObject (veg_bevtree1) (1)
	RemoveBuildingForPlayer(playerid, 620, 1304.11719, -1696.79687, 12.28906, 22.657041549683); // removeWorldObject (veg_palm04) (1)

	return 1;
}
stock Load_BennyDay15Month3Year20()
{
	//Map Exported with Texture Studio By: [uL]Pottus////////////////////////////////////////////////////////////////
	//////////////////////////////////////////////and Crayder////////////////////////////////////////////////////////
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////

	//Map Information////////////////////////////////////////////////////////////////////////////////////////////////
	/*
		Exported on "2020-03-15 15:26:14" by "Benny_Smith_Wallace"
		Created by "Benny_Smith_Wallace"
	*/
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////

	//Objects////////////////////////////////////////////////////////////////////////////////////////////////////////
	new tmpobjid;
	tmpobjid = CreateDynamicObject(19428, 1779.439819, -2183.950195, 12.469388, 0.000000, 90.099990, 180.000000, -1, -1, -1, 300.00, 300.00); // 0
	SetDynamicObjectMaterial(tmpobjid, 0, 17562, "coast_apts", "stonewalls1", 0x00000000);
	tmpobjid = CreateDynamicObject(19428, 1765.321777, -2178.644287, 12.471697, 0.000000, 90.000000, 0.000000, -1, -1, -1, 300.00, 300.00); // 0
	SetDynamicObjectMaterial(tmpobjid, 0, 17562, "coast_apts", "stonewalls1", 0x00000000);
	tmpobjid = CreateDynamicObject(19428, 1768.382690, -2179.243652, 12.469697, 0.000000, 90.099998, 158.000000, -1, -1, -1, 300.00, 300.00); // 0
	SetDynamicObjectMaterial(tmpobjid, 0, 17562, "coast_apts", "stonewalls1", 0x00000000);
	tmpobjid = CreateDynamicObject(19428, 1771.090087, -2180.784423, 12.471697, 0.000000, 90.000000, 322.000000, -1, -1, -1, 300.00, 300.00); // 0
	SetDynamicObjectMaterial(tmpobjid, 0, 17562, "coast_apts", "stonewalls1", 0x00000000);
	tmpobjid = CreateDynamicObject(19428, 1773.906616, -2182.469238, 12.469697, 0.000000, 89.800003, 156.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 17562, "coast_apts", "stonewalls1", 0x00000000);
	tmpobjid = CreateDynamicObject(19428, 1776.495727, -2183.454345, 12.478121, 0.000000, 89.400009, -17.500007, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 17562, "coast_apts", "stonewalls1", 0x00000000);
	tmpobjid = CreateDynamicObject(19428, 1780.369873, -2183.950195, 12.482632, 0.000000, 90.199996, 180.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 17562, "coast_apts", "stonewalls1", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1307.108032, -1546.607055, 8.310000, 0.000000, 0.000000, 352.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1310.936035, -1532.199951, 8.310000, 0.000000, 0.000000, 339.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1313.348022, -1525.892944, 8.310000, 0.200000, 0.000000, 339.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1320.260009, -1512.786010, 8.310000, 0.000000, 0.000000, 326.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1325.578979, -1504.895019, 8.310000, 0.200000, 0.000000, 325.997009, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1333.186035, -1492.019042, 8.310000, 0.000000, 0.000000, 333.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1337.729003, -1483.097045, 8.310000, 0.200000, 0.000000, 332.996002, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1342.843994, -1469.189941, 8.310000, 0.000000, 0.000000, 346.996002, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1345.879028, -1456.029052, 8.310000, 0.200000, 0.000000, 346.992004, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1348.368041, -1439.706054, 8.310000, 0.000000, 0.000000, 356.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1349.305053, -1426.234008, 8.310000, 0.200000, 0.000000, 355.994995, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1304.906005, -1694.594604, 8.310000, 0.000000, 0.000000, -0.099993, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1304.879272, -1710.234497, 8.310000, 0.000000, 0.000000, -0.099993, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1304.879272, -1721.314208, 8.309439, -0.099999, 0.000000, 0.100005, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7017, 1302.350219, -1724.627197, 8.430603, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 14668, "711c", "cj_white_wall2", 0x00000000);
	tmpobjid = CreateDynamicObject(19427, 1304.996459, -1731.819580, 12.475776, 0.000000, 90.000022, -18.400003, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10778, "airportcpark_sfse", "ws_roadarrow1", 0x00000000);
	tmpobjid = CreateDynamicObject(19427, 1305.057128, -1740.156616, 12.475776, 0.000000, 90.000022, -18.400003, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10778, "airportcpark_sfse", "ws_roadarrow1", 0x00000000);
	tmpobjid = CreateDynamicObject(19427, 1305.026611, -1749.146728, 12.475776, 0.000000, 90.000022, -18.400003, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 10778, "airportcpark_sfse", "ws_roadarrow1", 0x00000000);
	tmpobjid = CreateDynamicObject(7017, 1307.618896, -1739.287231, 8.430603, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 1, 16640, "a51", "concreteyellow256 copy", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1304.909912, -1761.905151, 8.310000, 0.000000, 0.000000, -0.099992, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1304.902832, -1771.255004, 8.310000, -0.199999, 0.000000, -0.099992, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1304.863159, -1788.744384, 8.310000, 0.000000, 0.000000, -0.099992, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1304.853759, -1799.964477, 8.310000, -0.099999, 0.000000, -0.099992, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1304.813842, -1817.655517, 8.310000, 0.000000, 0.000000, -0.099992, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	tmpobjid = CreateDynamicObject(7606, 1304.800903, -1830.404663, 8.310000, -0.099999, 0.000000, -0.099992, -1, -1, -1, 300.00, 300.00);
	SetDynamicObjectMaterial(tmpobjid, 0, 13014, "sw_block04", "sw_wallbrick_03", 0x00000000);
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	tmpobjid = CreateDynamicObject(18765, 1758.585327, -2179.013671, 7.575300, 90.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18765, 1751.568969, -2182.260742, 7.576817, 90.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1780.000244, -2176.991943, 12.959400, 0.199999, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1775.372436, -2177.000000, 12.959400, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1770.720825, -2177.001220, 12.959400, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1766.076171, -2176.996826, 12.959400, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19387, 1762.076293, -2183.151367, 10.833700, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19387, 1762.076293, -2180.860595, 10.843700, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19387, 1762.076293, -2178.119140, 10.833700, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19387, 1748.213623, -2180.137695, 10.843700, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19387, 1748.213623, -2183.151367, 10.833700, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19387, 1748.213623, -2178.119140, 10.833700, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18765, 1758.588378, -2182.260742, 7.576817, 90.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18765, 1751.574829, -2179.013671, 7.575300, 90.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1734.935302, -2184.337158, 12.959400, 0.000000, 0.299997, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1732.947265, -2178.986572, 12.959400, 0.000000, 0.499998, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(817, 1766.319458, -2181.173095, 12.934900, 0.000000, 0.000000, 222.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(8843, 1757.033569, -2186.723632, 12.484540, 1.500000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19966, 1748.307006, -2176.181640, 12.562197, 0.000000, 0.000000, 136.200012, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(8843, 1753.309082, -2174.106201, 12.470877, 1.500000, 0.000000, 179.800048, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19966, 1761.995483, -2185.038330, 12.562197, 0.000000, 0.000000, -54.999984, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19969, 1762.006713, -2185.021728, 11.709788, 0.000000, 0.000000, 150.900131, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(1215, 1748.199829, -2178.609130, 13.086874, 0.000000, 0.000000, -1.499999, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(1215, 1762.056396, -2182.392822, 13.086874, 0.000000, 0.000000, -1.499999, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(1215, 1748.198852, -2181.719726, 13.086874, 0.000000, 0.000000, -1.499999, -1, -1, -1, 300.00, 300.00);
	//tmpobjid = CreateDynamicObject(1215, 1762.058715, -2179.251220, 13.086874, 0.000000, 0.000000, -1.499999, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 1729.863159, -2184.703613, 12.646866, 0.000000, 0.000000, 179.899993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(638, 1739.772827, -2180.746582, 13.221400, 0.000000, 0.000000, 89.799980, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 1724.603027, -2184.694335, 12.646866, 0.000000, 0.000000, 179.899993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1766.087768, -2184.303222, 12.959400, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1764.106201, -2181.786865, 12.959400, 0.199999, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18286, 1710.349487, -2172.093994, 13.319167, -12.000000, 0.000000, -107.800003, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1770.731201, -2184.309326, 12.959400, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1782.399169, -2182.420898, 12.959400, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1782.415771, -2178.970458, 12.959400, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(14469, 1773.805541, -2179.340332, 13.038497, 0.000000, 0.000000, -25.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1319, 1732.449096, -2184.725830, 13.496874, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(14469, 1777.976074, -2181.026367, 13.038497, 0.000000, 0.000000, 171.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(14469, 1780.078247, -2180.682617, 13.038497, 0.000000, 0.000000, 84.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(647, 1766.636840, -2181.949462, 13.755900, 0.000000, 0.000000, 76.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(817, 1776.986328, -2178.498291, 12.934900, 0.000000, 0.000000, -108.000099, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(817, 1770.176269, -2182.571044, 12.934900, 0.000000, 0.000000, 222.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(781, 1768.183471, -2183.020507, 12.542730, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1368, 1769.417724, -2178.404785, 13.221890, 0.000000, 0.000000, -22.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 1719.322998, -2184.685058, 12.646866, 0.000000, 0.000000, 179.899993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19969, 1748.298339, -2176.196044, 11.709788, 0.000000, 0.000000, -40.100002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 1714.052734, -2184.676513, 12.646866, 0.000000, 0.000000, 179.899993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 1708.771362, -2184.678955, 12.646866, 0.000000, 0.000000, -179.899993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(781, 1786.372192, -2181.251464, 12.542730, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(781, 1793.132568, -2181.072753, 12.542697, 0.000000, 0.000000, -84.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(781, 1799.193969, -2181.144042, 12.542697, 0.000000, 0.000000, -171.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1744.276367, -2177.047363, 12.959400, 0.000000, -1.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1739.635742, -2177.047119, 12.959400, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1744.208129, -2184.337158, 12.959400, -0.299997, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1739.575805, -2184.337158, 12.959400, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1746.158081, -2182.388916, 12.959400, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1746.164306, -2179.038818, 12.959400, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1734.997192, -2177.049560, 12.959400, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 1703.491088, -2184.687988, 12.646866, 0.000000, 0.000000, -179.899993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 1698.221313, -2184.698242, 12.646866, 0.000000, 0.000000, -179.899993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18014, 1732.947265, -2182.406005, 12.959400, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(781, 1742.174072, -2180.775146, 12.542697, 0.000000, 0.000000, 69.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(781, 1737.467773, -2180.738281, 12.542697, 0.000000, 0.000000, 185.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(647, 1739.794311, -2180.890869, 13.755900, 0.000000, 0.000000, 76.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(647, 1735.464233, -2180.705078, 13.755900, 0.000000, 0.000000, 76.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(647, 1743.796020, -2180.826416, 13.755900, 0.000000, 0.000000, 40.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 1692.950683, -2184.706542, 12.646866, 0.000000, 0.000000, -179.899993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19966, 1816.914550, -2156.451171, 12.535497, 0.000000, 0.000000, 169.500000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19460, 1768.388549, -2176.546875, 11.255800, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19460, 1777.838500, -2176.554443, 11.255800, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19460, 1768.391235, -2184.743408, 11.255800, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19460, 1741.790039, -2176.592285, 11.255800, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19460, 1741.784545, -2184.677001, 11.255800, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19368, 1746.519531, -2178.232421, 11.255800, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19368, 1746.520507, -2181.411865, 11.255800, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19368, 1746.521728, -2183.145996, 11.255800, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19460, 1737.359375, -2184.681884, 11.255800, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19460, 1732.608154, -2179.941162, 11.132300, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19368, 1763.663940, -2183.218505, 11.255800, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19368, 1763.662353, -2180.851562, 11.255800, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19368, 1782.848510, -2183.123535, 11.255800, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19368, 1782.852416, -2179.971191, 11.255800, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19368, 1782.861572, -2179.228271, 11.255800, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19441, 1763.662353, -2177.257324, 11.255800, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19368, 1774.785644, -2184.742919, 11.255800, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1368, 1773.811401, -2183.806152, 13.202300, 0.000000, 0.000000, 156.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19441, 1782.102661, -2184.653564, 11.255800, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19441, 1777.168579, -2184.742919, 11.255800, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19460, 1737.338134, -2176.614257, 11.255800, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18765, 1755.088134, -2187.192626, 7.513278, 90.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(18765, 1755.106689, -2174.115478, 7.495500, 90.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 1687.681152, -2184.717285, 12.646866, 0.000000, 0.000000, -179.899993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19949, 1530.321899, -2280.180664, -3.823297, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19971, 1514.145019, -2286.219482, -3.821197, 0.000000, 0.000000, 90.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19949, 1028.821044, -1788.997924, 12.699997, 0.000000, 0.000000, 150.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19966, 1322.985961, -1725.777954, 12.725000, 0.000000, 0.000000, 80.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19949, 1323.000000, -1566.049804, 11.750000, 0.000000, 0.000000, 79.997001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19966, 1323.000000, -1566.049804, 12.546998, 0.000000, 0.000000, 79.997001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19949, 911.218017, -1762.561035, 11.866998, 0.000000, 0.000000, 160.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19966, 911.218017, -1762.561035, 12.663998, 0.000000, 0.000000, 160.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19950, 1322.985961, -1725.777954, 12.024998, 0.000000, 0.000000, 80.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19949, 1322.985351, -1725.777343, 11.449998, 0.000000, 0.000000, 79.997001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19949, 1286.624023, -1579.083007, 11.750000, 0.000000, 0.000000, 260.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19966, 1286.624023, -1579.083007, 12.546998, 0.000000, 0.000000, 260.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19949, 748.499023, -1753.423950, 11.850000, 0.000000, 0.000000, 149.996002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19949, 803.731445, -1758.882812, 12.000000, 0.000000, 0.000000, 149.996002, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19949, 1071.213989, -1846.004028, 12.399998, 0.000000, 0.000000, 80.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19966, 1832.906005, -1745.701049, 12.500000, 0.000000, 0.000000, 79.997001, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19954, 1349.786499, -1419.496948, 10.796998, 0.000000, 0.000000, 176.500000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 1683.998168, -2182.339843, 12.646866, 0.000000, 0.000000, 113.299980, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 1682.943847, -2177.329589, 12.646866, 0.000000, 0.000000, 90.099960, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 1785.531860, -2184.684570, 12.646866, 0.000000, 0.000000, 179.899993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 1790.801879, -2184.694335, 12.646866, 0.000000, 0.000000, 179.899993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 1796.072753, -2184.702148, 12.646866, 0.000000, 0.000000, 179.899993, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1412, 1801.331787, -2184.682373, 12.646866, 0.000000, 0.000000, -179.499984, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19949, 1304.873535, -1728.056274, 10.890003, 0.000000, 0.000000, 0.497000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19954, 1306.449462, -1746.322265, 12.237006, 0.000000, 0.000000, 18.800052, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19954, 1350.185302, -1384.495117, 11.816991, 0.000000, 0.000000, -0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19954, 1350.182617, -1269.698242, 11.596994, 0.000000, 0.000000, -0.000009, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19954, 1350.041259, -1291.197509, 11.597916, -0.099999, 0.000000, -163.699813, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19954, 1349.989135, -1131.203247, 22.067146, 0.399998, 0.000000, 15.999995, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19954, 1350.054565, -1161.300292, 22.605499, -0.099999, 0.000000, -157.999847, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19954, 1360.627319, -1015.228515, 24.642980, 7.599998, 0.000000, -3.300004, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19954, 1369.636230, -960.420471, 32.268512, -2.199996, 0.000000, 168.499908, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19954, 1304.800415, -1842.306396, 11.306990, 0.000000, 0.000000, -0.099951, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1319, 1732.449096, -2184.725830, 12.406878, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1319, 1782.919311, -2184.695800, 13.496874, 0.000000, -0.799998, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(1319, 1782.929321, -2184.695800, 12.406874, 0.000000, 0.000000, 0.000000, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19961, 1419.054565, -1439.774780, 12.182809, 0.000000, 0.000000, 89.799942, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19962, 1331.346191, -1412.407104, 12.126083, 0.000000, 0.000000, -90.899978, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19962, 1369.067138, -1389.086914, 12.196096, 0.000000, 0.000000, 89.099967, -1, -1, -1, 300.00, 300.00);
	tmpobjid = CreateDynamicObject(19961, 1400.482177, -1401.841918, 12.182809, 0.000000, 0.000000, -92.200035, -1, -1, -1, 300.00, 300.00);
}

stock Load_BilalElMahdaoui()
{
	CreateDynamicObject(19365, -145.30, -1136.19, 5.96,   0.00, 0.00, 65.52);
	CreateDynamicObject(19365, -155.45, -1131.47, 5.96,   0.00, 0.00, 65.52);
	CreateDynamicObject(3485, -141.16, -1169.21, 11.27,   0.00, 0.00, 155.28);
	CreateDynamicObject(3749, -149.48, -1132.13, 7.96,   0.00, 0.00, -24.54);
	CreateDynamicObject(19380, -147.04, -1125.92, 3.36,   -10.00, 90.00, -24.00);
	CreateDynamicObject(901, -154.78, -1126.34, 0.44,   0.00, 0.00, -139.02);
	CreateDynamicObject(19380, -144.84, -1121.66, 3.05,   0.00, 94.00, -23.44);
	CreateDynamicObject(896, -139.40, -1130.49, -2.39,   0.00, 0.00, 109.80);
	CreateDynamicObject(19381, -132.56, -1149.02, 4.37,   0.00, 90.00, -24.90);
	CreateDynamicObject(19381, -140.98, -1145.18, 4.39,   0.00, 90.00, -24.90);
	CreateDynamicObject(19381, -130.32, -1144.82, 4.39,   0.00, 90.00, -24.90);
	CreateDynamicObject(19381, -139.01, -1140.91, 4.37,   0.00, 90.00, -24.90);
	CreateDynamicObject(8843, -154.07, -1141.46, 4.32,   0.00, 0.00, 155.04);
	CreateDynamicObject(1703, -142.00, -1141.27, 4.45,   0.00, 0.00, 65.58);
	CreateDynamicObject(1703, -139.59, -1144.78, 4.45,   0.00, 0.00, 144.66);
	CreateDynamicObject(1703, -135.24, -1140.67, 4.45,   0.00, 0.00, -114.72);
	CreateDynamicObject(948, -142.10, -1142.17, 4.47,   0.00, 0.00, -11.46);
	CreateDynamicObject(1704, -137.09, -1144.57, 4.47,   0.00, 0.00, 214.44);
	CreateDynamicObject(3515, -125.68, -1147.48, 3.58,   0.00, 0.00, 0.00);
	CreateDynamicObject(717, -143.63, -1142.18, 4.35,   0.00, 0.00, 0.00);
	CreateDynamicObject(717, -136.14, -1142.96, 4.35,   0.00, 0.00, 0.00);
	CreateDynamicObject(1598, -129.44, -1149.60, 5.66,   0.00, -47.00, 164.00);
	CreateDynamicObject(1640, -120.97, -1157.91, 5.93,   0.00, 0.00, -17.52);
	CreateDynamicObject(1646, -132.65, -1152.82, 6.03,   0.00, 0.00, 183.06);
	CreateDynamicObject(1646, -123.40, -1156.23, 6.03,   0.00, 0.00, 145.74);
	CreateDynamicObject(1642, -126.21, -1154.49, 5.80,   0.00, 0.00, -25.20);
	CreateDynamicObject(1642, -134.20, -1150.38, 5.80,   0.00, 0.00, -72.72);
	CreateDynamicObject(1594, -129.17, -1153.79, 6.26,   0.00, 0.00, -19.98);
	CreateDynamicObject(970, -144.01, -1139.29, 4.96,   0.00, 0.00, 65.34);
	CreateDynamicObject(970, -146.82, -1145.44, 4.96,   0.00, 0.00, 64.98);
	//CreateDynamicObject(1215, -145.82, -1143.48, 5.02,   0.00, 0.00, 0.00);
	//CreateDynamicObject(1215, -144.85, -1141.33, 5.02,   0.00, 0.00, 0.00);
	CreateDynamicObject(19425, -148.36, -1133.88, 4.29,   0.00, 0.00, -24.18);
	CreateDynamicObject(19425, -151.90, -1132.26, 4.29,   0.00, 0.00, -24.18);
	CreateDynamicObject(2206, -177.97, -1175.81, 6.70,   0.00, 0.00, -114.78);
	CreateDynamicObject(642, -122.37, -1156.92, 7.10,   0.00, 0.00, 0.00);
	CreateDynamicObject(642, -131.72, -1153.19, 7.10,   0.00, 0.00, 0.00);
	CreateDynamicObject(2230, -135.17, -1137.15, 4.45,   0.00, 0.00, -27.54);
	CreateDynamicObject(2230, -135.49, -1136.99, 4.45,   0.00, 0.00, -27.54);
	CreateDynamicObject(1827, -138.65, -1141.45, 4.47,   0.00, 0.00, -20.34);
	CreateDynamicObject(1670, -138.80, -1141.67, 4.92,   0.00, 0.00, 0.00);
	CreateDynamicObject(1671, -179.48, -1176.18, 7.20,   0.00, 0.00, 65.52);
	CreateDynamicObject(14455, -179.74, -1173.51, 7.83,   0.00, 0.00, -114.48);
	CreateDynamicObject(1829, -178.24, -1172.57, 7.36,   0.50, 0.00, -25.68);
	CreateDynamicObject(1708, -176.64, -1175.82, 6.70,   0.00, 0.00, -46.08);
	CreateDynamicObject(1708, -177.04, -1178.74, 6.70,   0.50, 0.00, 155.04);
	CreateDynamicObject(1826, -177.48, -1177.07, 6.70,   0.00, 0.00, -23.34);
	CreateDynamicObject(1828, -176.75, -1177.45, 6.90,   0.00, 0.00, 153.30);
	CreateDynamicObject(2011, -173.57, -1184.11, 6.90,   0.00, 0.00, 0.00);
	CreateDynamicObject(948, -181.99, -1179.96, 6.90,   0.00, 0.00, -28.02);
	CreateDynamicObject(2894, -178.41, -1176.45, 7.63,   0.00, 0.00, -127.02);
	CreateDynamicObject(19823, -177.92, -1175.68, 7.63,   0.00, 0.00, -69.90);
	CreateDynamicObject(970, -169.99, -1175.41, 7.31,   0.00, 0.00, -24.42);
	CreateDynamicObject(970, -169.01, -1178.13, 7.31,   0.00, 0.00, 65.04);
	CreateDynamicObject(870, -146.06, -1146.56, 4.70,   0.00, 0.00, 0.00);
	CreateDynamicObject(870, -145.45, -1145.20, 4.70,   0.00, 0.00, 0.00);
	CreateDynamicObject(870, -142.56, -1138.89, 4.70,   0.00, 0.00, 0.00);
	CreateDynamicObject(870, -143.34, -1140.53, 4.70,   0.00, 0.00, 0.00);
	CreateDynamicObject(16151, -137.06, -1137.42, 4.79,   0.00, 0.00, 64.02);
	CreateDynamicObject(717, -154.76, -1179.05, 4.35,   0.00, 0.00, 0.00);
	CreateDynamicObject(717, -154.27, -1169.93, 4.35,   0.00, 0.00, 0.00);
	CreateDynamicObject(717, -133.71, -1187.75, 4.35,   0.00, 0.00, 0.00);
	CreateDynamicObject(2256, -177.19, -1182.58, 8.45,   0.00, 0.00, 155.82);
	CreateDynamicObject(2258, -176.92, -1172.58, 8.19,   0.00, 0.00, -24.48);
	CreateDynamicObject(2286, -171.13, -1177.04, 8.40,   0.00, 0.00, -114.66);
	CreateDynamicObject(3496, -150.08, -1159.14, 4.31,   0.00, 0.00, -64.14);
	CreateDynamicObject(3035, -113.69, -1145.20, 1.54,   0.00, 0.00, -24.42);
	CreateDynamicObject(1362, -115.11, -1144.63, 1.39,   0.00, 0.00, 0.00);
	CreateDynamicObject(1359, -168.91, -1176.64, 7.57,   0.00, 0.00, 0.00);
	CreateDynamicObject(1280, -170.44, -1177.14, 7.20,   0.00, 0.00, -204.48);
	CreateDynamicObject(967, -156.90, -1131.92, 4.28,   0.00, 0.00, -114.54);
	CreateDynamicObject(2356, -157.49, -1132.06, 4.30,   0.00, 0.00, -87.96);
	CreateDynamicObject(19899, -169.14, -1201.24, 6.80,   0.00, 0.00, 65.34);
	CreateDynamicObject(19903, -164.83, -1195.83, 6.91,   0.00, 0.00, -193.26);
	CreateDynamicObject(1479, -163.20, -1141.84, 5.67,   0.00, 0.00, -114.60);
	CreateDynamicObject(1479, -160.40, -1135.66, 5.67,   0.00, 0.00, -114.60);
	CreateDynamicObject(2286, -180.55, -1181.01, 8.36,   0.00, 0.00, -204.54);
	CreateDynamicObject(1594, -153.15, -1173.18, 4.81,   0.00, 0.00, 0.00);
	CreateDynamicObject(1594, -156.83, -1175.05, 4.81,   0.00, 0.00, -38.58);
	CreateDynamicObject(3515, -131.86, -1144.63, 3.58,   0.00, 0.00, 0.00);
	CreateDynamicObject(3515, -118.34, -1150.50, 3.58,   0.00, 0.00, 0.00);
	CreateDynamicObject(1703, -139.72, -1158.38, 4.20,   0.00, 0.00, -114.72);
	CreateDynamicObject(970, -141.63, -1153.33, 4.79,   0.00, 0.00, 64.98);
	CreateDynamicObject(970, -146.69, -1150.11, 4.79,   0.00, 0.00, 64.98);
	CreateDynamicObject(970, -148.46, -1153.88, 4.79,   0.00, 0.00, 64.98);
	CreateDynamicObject(970, -150.15, -1157.61, 4.79,   0.00, 0.00, 64.98);
	CreateDynamicObject(970, -140.64, -1156.06, 4.79,   0.00, 0.00, 155.82);
	CreateDynamicObject(18767, -140.89, -1146.60, 0.89,   0.00, 0.00, 65.46);
	CreateDynamicObject(18767, -140.48, -1145.73, 0.89,   0.00, 0.00, 65.46);
	CreateDynamicObject(18767, -140.07, -1144.85, 0.89,   0.00, 0.00, 65.46);
	CreateDynamicObject(18767, -139.66, -1143.96, 0.89,   0.00, 0.00, 65.46);
	CreateDynamicObject(19380, -148.06, -1127.45, 3.36,   -10.00, 90.00, -24.00);
	CreateDynamicObject(18762, -178.06, -1188.40, 8.71,   0.00, 0.00, -24.60);
	CreateDynamicObject(18762, -170.22, -1191.77, 8.71,   0.00, 0.00, -24.60);
	CreateDynamicObject(18762, -184.69, -1185.25, 8.71,   0.00, 0.00, -24.60);
	CreateDynamicObject(18762, -163.63, -1194.76, 8.71,   0.00, 0.00, -24.60);
	CreateDynamicObject(18762, -182.86, -1185.96, 11.21,   0.00, 90.00, -24.60);
	CreateDynamicObject(18762, -178.77, -1187.82, 11.21,   0.00, 90.00, -24.60);
	CreateDynamicObject(18762, -174.27, -1189.88, 11.21,   0.00, 90.00, -24.60);
	CreateDynamicObject(18762, -169.80, -1191.92, 11.21,   0.00, 90.00, -24.60);
	CreateDynamicObject(18762, -165.44, -1193.94, 11.21,   0.00, 90.00, -24.60);
	CreateDynamicObject(19900, -167.37, -1200.75, 6.81,   0.00, 0.00, 27.42);
	CreateDynamicObject(19899, -186.58, -1193.50, 6.80,   0.00, 0.00, 65.34);
	CreateDynamicObject(19900, -183.03, -1193.69, 6.81,   0.00, 0.00, 27.42);
	CreateDynamicObject(19903, -184.87, -1186.47, 6.91,   0.00, 0.00, 295.00);
	CreateDynamicObject(1714, -169.79, -1190.97, 6.75,   0.00, 0.00, 185.00);
	CreateDynamicObject(2860, -169.68, -1189.75, 6.80,   0.00, 0.00, 0.00);
	CreateDynamicObject(1217, -163.63, -1193.72, 7.18,   0.00, 0.00, 0.00);
	//CreateDynamicObject(1232, -163.73, -1194.46, 10.48,   0.00, 0.00, 0.00);
	//CreateDynamicObject(1232, -184.48, -1185.17, 10.48,   0.00, 0.00, 0.00);
	CreateDynamicObject(19817, -175.69, -1193.81, 6.24,   0.00, 0.00, 156.00);
	CreateDynamicObject(19815, -177.58, -1198.28, 9.40,   0.00, 0.00, 154.00);
	CreateDynamicObject(11729, -174.28, -1199.55, 6.81,   0.00, 0.00, 149.00);
	CreateDynamicObject(11730, -173.60, -1199.89, 6.81,   0.00, 0.00, 154.00);
	CreateDynamicObject(11729, -174.92, -1199.18, 6.81,   0.00, 0.00, 149.00);
	CreateDynamicObject(1893, -175.61, -1189.80, 11.11,   0.00, 0.00, -24.60);
	CreateDynamicObject(1893, -182.00, -1186.70, 11.11,   0.00, 0.00, -24.60);
	CreateDynamicObject(1893, -168.56, -1192.85, 11.11,   0.00, 0.00, -24.60);
	CreateDynamicObject(1536, -171.61, -1178.54, 6.80,   0.00, 0.00, 245.28);
	CreateDynamicObject(1536, -172.82, -1181.25, 6.80,   0.00, 0.00, 65.28);
	CreateDynamicObject(19381, -157.18, -1202.22, 6.73,   0.00, 90.00, -24.90);
	CreateDynamicObject(19381, -154.80, -1197.14, 6.74,   0.00, 90.00, -24.90);
	CreateDynamicObject(19381, -150.77, -1188.46, 6.74,   0.00, 90.00, -24.90);
	CreateDynamicObject(19381, -141.36, -1193.10, 6.74,   0.00, 90.00, -24.90);
	CreateDynamicObject(19381, -145.41, -1201.87, 6.74,   0.00, 90.00, -24.90);
	CreateDynamicObject(19381, -147.68, -1206.67, 6.73,   0.00, 90.00, -24.90);
	CreateDynamicObject(3496, -157.36, -1206.91, 6.80,   0.00, 0.00, 0.00);
	CreateDynamicObject(1946, -158.71, -1204.25, 6.95,   0.00, 55.00, 0.00);
	CreateDynamicObject(700, -153.58, -1183.51, 7.29,   0.00, 0.00, 0.00);
	CreateDynamicObject(4100, -141.07, -1188.02, 8.07,   0.00, 0.00, 115.00);
	CreateDynamicObject(4100, -155.74, -1181.12, 8.07,   0.00, 0.00, 115.00);
	CreateDynamicObject(700, -145.63, -1210.43, 7.29,   0.00, 0.00, 0.00);
	CreateDynamicObject(832, -137.81, -1191.72, 8.35,   0.00, 0.00, 0.00);
	CreateDynamicObject(1481, -147.46, -1197.43, 7.60,   0.00, 0.00, -127.00);
	CreateDynamicObject(837, -154.91, -1207.14, 7.19,   0.00, 0.00, 0.00);
	CreateDynamicObject(837, -150.84, -1208.29, 7.19,   0.00, 0.00, 0.00);
	CreateDynamicObject(672, -146.06, -1199.12, 7.64,   0.00, 0.00, 200.00);
	CreateDynamicObject(1281, -149.84, -1199.34, 7.59,   0.00, 0.00, 0.00);
	CreateDynamicObject(1432, -148.48, -1194.71, 6.86,   0.00, 0.00, 0.00);
	CreateDynamicObject(1640, -141.97, -1192.20, 6.86,   0.00, 0.00, 0.00);
	CreateDynamicObject(1598, -143.20, -1192.98, 7.00,   0.00, -113.00, 0.00);
	CreateDynamicObject(1642, -144.37, -1191.88, 6.86,   0.00, 0.00, 127.00);
	CreateDynamicObject(642, -150.24, -1206.84, 8.17,   0.00, 0.00, 98.00);
	CreateDynamicObject(868, -143.81, -1207.70, 7.29,   0.00, 0.00, 18.00);
	CreateDynamicObject(869, -157.78, -1196.54, 7.29,   0.00, 0.00, 18.00);
	CreateDynamicObject(869, -159.52, -1200.26, 7.29,   0.00, 0.00, 18.00);
	CreateDynamicObject(869, -151.59, -1185.84, 7.29,   0.00, 0.00, 18.00);
	CreateDynamicObject(869, -145.98, -1188.34, 7.29,   0.00, 0.00, 18.00);
	CreateDynamicObject(869, -140.01, -1196.80, 7.29,   0.00, 0.00, 18.00);
	CreateDynamicObject(869, -141.18, -1200.97, 7.29,   0.00, 0.00, 18.00);
	CreateDynamicObject(2258, -173.40, -1174.12, 8.19,   0.00, 0.00, -24.48);
	CreateDynamicObject(1536, -173.01, -1181.35, 6.80,   0.00, 0.00, 65.28);
	CreateDynamicObject(1536, -171.78, -1178.62, 6.80,   0.00, 0.00, 245.28);
	CreateDynamicObject(970, -174.49, -1183.96, 7.31,   0.00, 0.00, -24.42);
	CreateDynamicObject(2011, -171.14, -1178.50, 6.90,   0.00, 0.00, 0.00);
	CreateDynamicObject(1479, -169.64, -1155.76, 5.67,   0.00, 0.00, -114.60);
	CreateDynamicObject(1479, -172.49, -1161.94, 5.67,   0.00, 0.00, -114.60);
	CreateDynamicObject(8572, -145.80, -1184.40, 5.60,   0.00, 0.00, 154.00);
	//CreateDynamicObject(1232, -146.95, -1185.24, 8.98,   0.00, 0.00, 0.00);
	//CreateDynamicObject(1232, -149.27, -1184.16, 8.98,   0.00, 0.00, 0.00);
	CreateDynamicObject(717, -159.84, -1204.97, 5.85,   0.00, 0.00, 0.00);
	CreateDynamicObject(717, -157.61, -1192.84, 5.85,   0.00, 0.00, 0.00);
	CreateDynamicObject(19604, -130.33, -1147.74, 5.50,   0.00, 0.00, 64.74);
	CreateDynamicObject(19604, -128.25, -1143.26, 5.50,   0.00, 0.00, 64.74);
	CreateDynamicObject(19604, -119.27, -1147.49, 5.50,   0.00, 0.00, 64.74);
	CreateDynamicObject(19604, -121.29, -1152.02, 5.50,   0.00, 0.00, 64.74);
	CreateDynamicObject(8843, -162.91, -1160.08, 4.32,   0.00, 0.00, 155.04);
	CreateDynamicObject(4100, -137.40, -1197.03, 8.02,   0.00, 0.00, 25.00);
	//CreateDynamicObject(1215, -144.28, -1132.32, 4.72,   0.00, 0.00, 0.00);
	//CreateDynamicObject(1215, -152.43, -1128.62, 4.72,   0.00, 0.00, 0.00);
	CreateDynamicObject(14410, -162.56, -1198.28, 8.09,   0.00, 0.00, 156.00);
	CreateDynamicObject(3934, -170.14, -1197.10, 11.28,   0.00, 0.00, 65.00);
	CreateDynamicObject(3934, -181.01, -1191.91, 11.29,   0.00, 0.00, 65.00);
	CreateDynamicObject(970, -165.13, -1203.47, 11.72,   0.00, 0.00, -24.90);
	CreateDynamicObject(1492, -135.89, -1092.12, 4.06,   0.00, 0.00, 61.00);
	CreateDynamicObject(922, -138.47, -1093.37, 5.10,   0.00, 0.00, 0.00);
	CreateDynamicObject(1369, -134.35, -1090.67, 4.80,   0.00, 0.00, 0.00);
	CreateDynamicObject(1218, -135.41, -1088.95, 4.79,   0.00, 0.00, 161.00);
	CreateDynamicObject(1338, -143.47, -1087.58, 4.97,   0.00, 0.00, 178.00);
	CreateDynamicObject(1441, -146.72, -1081.61, 4.10,   0.00, 0.00, 0.00);
	CreateDynamicObject(2064, -147.79, -1089.89, 5.34,   0.00, 0.00, 171.00);
	CreateDynamicObject(1810, -141.76, -1085.50, 4.53,   0.00, 0.00, 265.00);
	CreateDynamicObject(1810, -142.77, -1084.52, 4.53,   0.00, 80.00, 265.00);
	CreateDynamicObject(941, -145.82, -1089.15, 5.00,   0.00, 0.00, 30.00);
	CreateDynamicObject(1279, -145.00, -1088.80, 5.47,   0.00, 0.00, 0.00);
	CreateDynamicObject(2036, -145.93, -1089.65, 5.47,   0.00, 0.00, -11.00);
	//CreateDynamicObject(1232, -165.62, -1144.56, 6.88,   0.00, 0.00, 0.00);
	//CreateDynamicObject(1232, -169.09, -1152.19, 6.88,   0.00, 0.00, 0.00);
	//CreateDynamicObject(1232, -160.04, -1173.22, 6.88,   0.00, 0.00, 0.00);
	//CreateDynamicObject(1232, -148.13, -1147.30, 6.88,   0.00, 0.00, 0.00);
	//CreateDynamicObject(1232, -172.80, -1184.74, 8.88,   0.00, 0.00, 0.00);

	//Pool
	SetDynamicObjectMaterial(CreateDynamicObject(19454, -123.94, -1156.37, 5.71,   0.00, 90.00, 65.00), 0, 6056, "venice_law", "stonewalls2", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19454, -132.67, -1152.41, 5.71,   0.00, 90.00, 65.00), 0, 6056, "venice_law", "stonewalls2", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19454, -132.34, -1151.56, 5.70,   0.00, 90.00, 65.00), 0, 6056, "venice_law", "stonewalls2", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19454, -123.56, -1155.68, 5.70,   0.00, 90.00, 65.00), 0, 6056, "venice_law", "stonewalls2", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19454, -135.96, -1147.94, 4.05,   0.00, 0.00, 155.70), 0, 6056, "venice_law", "stonewalls2", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19454, -118.84, -1145.08, 4.05,   0.00, 0.00, 65.04), 0, 6056, "venice_law", "stonewalls2", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19454, -122.83, -1154.03, 4.05,   0.00, 0.00, 65.04), 0, 6056, "venice_law", "stonewalls2", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19454, -131.55, -1149.97, 4.05,   0.00, 0.00, 65.04), 0, 6056, "venice_law", "stonewalls2", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19454, -133.99, -1143.65, 4.05,   0.00, 0.00, 155.58), 0, 6056, "venice_law", "stonewalls2", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19454, -133.79, -1143.34, 4.05,   0.00, 0.00, 155.70), 0, 6056, "venice_law", "stonewalls2", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19454, -116.47, -1151.60, 4.05,   0.00, 0.00, 155.16), 0, 6056, "venice_law", "stonewalls2", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19454, -116.16, -1151.12, 4.47,   0.00, 0.00, 155.16), 0, 6056, "venice_law", "stonewalls2", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19454, -127.47, -1141.07, 4.05,   0.00, 0.00, 65.04), 0, 6056, "venice_law", "stonewalls2", 0xFFFFFFFF);
	//Road
	SetDynamicObjectMaterial(CreateDynamicObject(19376, -163.98, -1171.93, 4.91,   0.00, 110.00, 65.00), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19376, -172.38, -1167.96, 4.91,   0.00, 110.00, 65.00), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	//Office//
	SetDynamicObjectMaterial(CreateDynamicObject(19378, -176.88, -1177.51, 6.74,   0.00, 90.00, -24.60), 0, 13007, "sw_bankint", "woodfloor1", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19459, -172.17, -1179.68, 7.89,   0.00, 0.00, -24.90), 0, 18202, "w_towncs_t", "hatwall256hi", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19459, -180.79, -1175.65, 7.89,   0.00, 0.00, -24.42), 0, 18202, "w_towncs_t", "hatwall256hi", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19459, -178.51, -1182.09, 7.89,   0.00, 0.00, 65.52), 0, 18202, "w_towncs_t", "hatwall256hi", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19459, -174.51, -1173.41, 7.89,   0.00, 0.00, 65.28), 0, 18202, "w_towncs_t", "hatwall256hi", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19379, -176.78, -1177.58, 9.69,   0.00, 90.00, -24.90), 0, 8678, "wddngchplgrnd01", "vgschapelwall01_128", 0xFFFFFFFF);
	//GarageSide//
	SetDynamicObjectMaterial(CreateDynamicObject(19379, -165.23, -1199.28, 6.46,   90.00, 0.00, -24.36), 0, 8678, "wddngchplgrnd01", "vgschapelwall01_128", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19379, -186.97, -1189.49, 6.47,   90.00, 0.00, -24.36), 0, 8678, "wddngchplgrnd01", "vgschapelwall01_128", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19379, -173.38, -1195.12, 11.20,   0.00, 90.00, -24.36), 0, 8678, "wddngchplgrnd01", "vgschapelwall01_128", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19379, -169.79, -1196.81, 11.19,   0.00, 90.00, -24.36), 0, 8678, "wddngchplgrnd01", "vgschapelwall01_128", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19379, -182.03, -1191.20, 11.21,   0.00, 90.00, -24.36), 0, 8678, "wddngchplgrnd01", "vgschapelwall01_128", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19379, -160.96, -1199.66, 7.60,   90.00, 0.00, -24.00), 0, 8678, "wddngchplgrnd01", "vgschapelwall01_128", 0xFFFFFFFF);
	//GarageFloor
	SetDynamicObjectMaterial(CreateDynamicObject(19377, -129.29, -1145.71, 4.45,   0.00, 90.00, -24.00), 0, 16150, "ufo_bar", "dinerfloor01_128", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, -120.73, -1149.66, 4.45,   0.00, 90.00, -24.00), 0, 16150, "ufo_bar", "dinerfloor01_128", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, -169.85, -1196.87, 6.75,   0.00, 90.00, -24.00), 0, 16150, "ufo_bar", "dinerfloor01_128", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, -179.44, -1192.60, 6.75,   0.00, 90.00, -24.00), 0, 16150, "ufo_bar", "dinerfloor01_128", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19377, -182.94, -1191.05, 6.74,   0.00, 90.00, -24.00), 0, 16150, "ufo_bar", "dinerfloor01_128", 0xFFFFFFFF);
	//WallGround..
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -163.15, -1137.32, -5.70,   90.00, 0.00, -24.60), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -173.54, -1160.03, -5.69,   90.00, 0.00, -24.60), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -178.13, -1198.78, -1.20,   90.00, 90.00, -24.60), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -129.16, -1180.35, -5.70,   90.00, 0.00, -24.60), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -118.88, -1157.99, -5.70,   90.00, 0.00, -24.60), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -128.91, -1139.63, -5.70,   90.00, 90.00, -24.60), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -124.57, -1141.60, -5.70,   90.00, 90.00, -24.60), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -172.70, -1186.98, 6.30,   0.00, 90.00, -24.78), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -184.38, -1182.22, -1.20,   90.00, 0.00, -24.60), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -129.70, -1152.66, 3.80,   0.00, 90.00, -24.78), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -152.18, -1142.24, 3.80,   0.00, 90.00, -24.60), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -140.10, -1175.26, 3.80,   0.00, 90.00, -24.78), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -162.72, -1164.85, 3.80,   0.00, 90.00, -24.78), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -150.64, -1197.37, 6.30,   0.00, 90.00, -24.78), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -155.50, -1209.16, -1.20,   90.00, 90.00, -24.60), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(18981, -139.52, -1203.03, -1.20,   90.00, 0.00, -24.60), 0, 8538, "vgsrailroad", "concretenewb256", 0xFFFFFFFF);
	//WeedHouse
	SetDynamicObjectMaterial(CreateDynamicObject(19880, -137.95, -1087.52, 7.72,   0.00, 0.00, 142.00), 0, 8401, "vgshpground", "vegaspawnwall02_128", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19880, -146.03, -1090.13, 7.72,   0.00, 0.00, 33.00), 0, 8401, "vgshpground", "vegaspawnwall02_128", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19880, -151.37, -1088.71, 7.72,   0.00, 0.00, -62.00), 0, 8401, "vgshpground", "vegaspawnwall02_128", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19880, -149.88, -1082.89, 7.72,   0.00, 0.00, 33.00), 0, 8401, "vgshpground", "vegaspawnwall02_128", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19880, -139.52, -1090.38, 7.72,   0.00, 0.00, 142.00), 0, 8401, "vgshpground", "vegaspawnwall02_128", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19880, -143.30, -1083.25, 7.72,   0.00, 0.00, 141.00), 0, 8401, "vgshpground", "vegaspawnwall02_128", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19387, -135.56, -1091.44, 5.73,   0.00, 0.00, -29.00), 0, 8401, "vgshpground", "vegaspawnwall02_128", 0xFFFFFFFF);
	//Weed Roof
	SetDynamicObjectMaterial(CreateDynamicObject(19376, -147.13, -1086.31, 7.69,   0.00, 90.00, 33.00), 0, 9680, "tramstatsfw", "ws_rooftarmac1", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19452, -139.81, -1088.08, 7.67,   0.00, 90.00, 52.00), 0, 9680, "tramstatsfw", "ws_rooftarmac1", 0xFFFFFFFF);
	SetDynamicObjectMaterial(CreateDynamicObject(19433, -135.51, -1091.45, 7.68,   0.00, 90.00, 52.00), 0, 9680, "tramstatsfw", "ws_rooftarmac1", 0xFFFFFFFF);
	return 1;
}

