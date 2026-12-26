<?php
require 'includes/db.php';
require 'includes/init.php';
require 'includes/header.php';

if(!($player -> LoggedIn()))
{
	header('Location: login.php');
	die();
}

$stmt = $connect->prepare('SELECT * FROM users WHERE uid = :uid');
$stmt->execute(array(
  ':uid' => $_SESSION['ID']
  ));
$user = $stmt->fetch(PDO::FETCH_ASSOC);

function isBetween ($val, $down, $up) {
         if($val <= $up && $val >= $down)
		return true;
	 else
		return false;
}

$stmt = $connect->prepare('SELECT username FROM users WHERE uid = :uid');
$stmt->execute(array(
  ':uid' => $user['referral_uid']
  ));
$referredBy = $stmt->fetch(PDO::FETCH_ASSOC);

function GetNextClass()
{
	$count = rand (0, 6);
	$class = "btn";
	if($count == 0)
	{
		$count++;
		$class = "btn btn-primary";
	}
	else if($count== 1)
	{
		$count++;
		$class = "btn btn-secondary";
	}
	else if($count== 2)
	{
		$count++;
		$class = "btn btn-success";
	}

	else if($count== 3)
	{
		$count++;
		$class = "btn btn-danger";
	}

	else if($count== 4)
	{
		$count++;
		$class = "btn btn-warning";
	}

	else if($count== 5)
	{
		$count++;
		$class = "btn btn-info";
	}
	else
	{
		$count = 0;
		$class = "btn btn-dark";
	}
	return $class;
}

function GetZoneName($x, $y, $z)
{
	$zoneArray = array(
	array("The Big Ear", 	         -410.00, 1403.30, -3.00, -137.90, 1681.20, 200.00),
	array("Aldea Malvada",                -1372.10, 2498.50, 0.00, -1277.50, 2615.30, 200.00),
	array("Angel Pine",                   -2324.90, -2584.20, -6.10, -1964.20, -2212.10, 200.00),
	array("Arco del Oeste",               -901.10, 2221.80, 0.00, -592.00, 2571.90, 200.00),
	array("Avispa Country Club",          -2646.40, -355.40, 0.00, -2270.00, -222.50, 200.00),
	array("Avispa Country Club",          -2831.80, -430.20, -6.10, -2646.40, -222.50, 200.00),
	array("Avispa Country Club",          -2361.50, -417.10, 0.00, -2270.00, -355.40, 200.00),
	array("Avispa Country Club",          -2667.80, -302.10, -28.80, -2646.40, -262.30, 71.10),
	array("Avispa Country Club",          -2470.00, -355.40, 0.00, -2270.00, -318.40, 46.10),
	array("Avispa Country Club",          -2550.00, -355.40, 0.00, -2470.00, -318.40, 39.70),
	array("Back o Beyond",                -1166.90, -2641.10, 0.00, -321.70, -1856.00, 200.00),
	array("Battery Point",                -2741.00, 1268.40, -4.50, -2533.00, 1490.40, 200.00),
	array("Bayside",                      -2741.00, 2175.10, 0.00, -2353.10, 2722.70, 200.00),
	array("Bayside Marina",               -2353.10, 2275.70, 0.00, -2153.10, 2475.70, 200.00),
	array("Beacon Hill",                  -399.60, -1075.50, -1.40, -319.00, -977.50, 198.50),
	array("Blackfield",                   964.30, 1203.20, -89.00, 1197.30, 1403.20, 110.90),
	array("Blackfield",                   964.30, 1403.20, -89.00, 1197.30, 1726.20, 110.90),
	array("Blackfield Chapel",            1375.60, 596.30, -89.00, 1558.00, 823.20, 110.90),
	array("Blackfield Chapel",            1325.60, 596.30, -89.00, 1375.60, 795.00, 110.90),
	array("Blackfield Intersection",      1197.30, 1044.60, -89.00, 1277.00, 1163.30, 110.90),
	array("Blackfield Intersection",      1166.50, 795.00, -89.00, 1375.60, 1044.60, 110.90),
	array("Blackfield Intersection",      1277.00, 1044.60, -89.00, 1315.30, 1087.60, 110.90),
	array("Blackfield Intersection",      1375.60, 823.20, -89.00, 1457.30, 919.40, 110.90),
	array("Blueberry",                    104.50, -220.10, 2.30, 349.60, 152.20, 200.00),
	array("Blueberry",                    19.60, -404.10, 3.80, 349.60, -220.10, 200.00),
	array("Blueberry Acres",              -319.60, -220.10, 0.00, 104.50, 293.30, 200.00),
	array("Caligula's Palace",            2087.30, 1543.20, -89.00, 2437.30, 1703.20, 110.90),
	array("Caligula's Palace",            2137.40, 1703.20, -89.00, 2437.30, 1783.20, 110.90),
	array("Calton Heights",               -2274.10, 744.10, -6.10, -1982.30, 1358.90, 200.00),
	array("Chinatown",                    -2274.10, 578.30, -7.60, -2078.60, 744.10, 200.00),
	array("City Hall",                    -2867.80, 277.40, -9.10, -2593.40, 458.40, 200.00),
	array("Come-A-Lot",                   2087.30, 943.20, -89.00, 2623.10, 1203.20, 110.90),
	array("Commerce",                     1323.90, -1842.20, -89.00, 1701.90, -1722.20, 110.90),
	array("Commerce",                     1323.90, -1722.20, -89.00, 1440.90, -1577.50, 110.90),
	array("Commerce",                     1370.80, -1577.50, -89.00, 1463.90, -1384.90, 110.90),
	array("Commerce",                     1463.90, -1577.50, -89.00, 1667.90, -1430.80, 110.90),
	array("Commerce",                     1583.50, -1722.20, -89.00, 1758.90, -1577.50, 110.90),
	array("Commerce",                     1667.90, -1577.50, -89.00, 1812.60, -1430.80, 110.90),
	array("Conference Center",            1046.10, -1804.20, -89.00, 1323.90, -1722.20, 110.90),
	array("Conference Center",            1073.20, -1842.20, -89.00, 1323.90, -1804.20, 110.90),
	array("Cranberry Station",            -2007.80, 56.30, 0.00, -1922.00, 224.70, 100.00),
	array("Creek",                        2749.90, 1937.20, -89.00, 2921.60, 2669.70, 110.90),
	array("Dillimore",                    580.70, -674.80, -9.50, 861.00, -404.70, 200.00),
	array("Doherty",                      -2270.00, -324.10, -0.00, -1794.90, -222.50, 200.00),
	array("Doherty",                      -2173.00, -222.50, -0.00, -1794.90, 265.20, 200.00),
	array("Downtown",                     -1982.30, 744.10, -6.10, -1871.70, 1274.20, 200.00),
	array("Downtown",                     -1871.70, 1176.40, -4.50, -1620.30, 1274.20, 200.00),
	array("Downtown",                     -1700.00, 744.20, -6.10, -1580.00, 1176.50, 200.00),
	array("Downtown",                     -1580.00, 744.20, -6.10, -1499.80, 1025.90, 200.00),
	array("Downtown",                     -2078.60, 578.30, -7.60, -1499.80, 744.20, 200.00),
	array("Downtown",                     -1993.20, 265.20, -9.10, -1794.90, 578.30, 200.00),
	array("Downtown Los Santos",          1463.90, -1430.80, -89.00, 1724.70, -1290.80, 110.90),
	array("Downtown Los Santos",          1724.70, -1430.80, -89.00, 1812.60, -1250.90, 110.90),
	array("Downtown Los Santos",          1463.90, -1290.80, -89.00, 1724.70, -1150.80, 110.90),
	array("Downtown Los Santos",          1370.80, -1384.90, -89.00, 1463.90, -1170.80, 110.90),
	array("Downtown Los Santos",          1724.70, -1250.90, -89.00, 1812.60, -1150.80, 110.90),
	array("Downtown Los Santos",          1370.80, -1170.80, -89.00, 1463.90, -1130.80, 110.90),
	array("Downtown Los Santos",          1378.30, -1130.80, -89.00, 1463.90, -1026.30, 110.90),
	array("Downtown Los Santos",          1391.00, -1026.30, -89.00, 1463.90, -926.90, 110.90),
	array("Downtown Los Santos",          1507.50, -1385.20, 110.90, 1582.50, -1325.30, 335.90),
	array("East Beach",                   2632.80, -1852.80, -89.00, 2959.30, -1668.10, 110.90),
	array("East Beach",                   2632.80, -1668.10, -89.00, 2747.70, -1393.40, 110.90),
	array("East Beach",                   2747.70, -1668.10, -89.00, 2959.30, -1498.60, 110.90),
	array("East Beach",                   2747.70, -1498.60, -89.00, 2959.30, -1120.00, 110.90),
	array("East Los Santos",              2421.00, -1628.50, -89.00, 2632.80, -1454.30, 110.90),
	array("East Los Santos",              2222.50, -1628.50, -89.00, 2421.00, -1494.00, 110.90),
	array("East Los Santos",              2266.20, -1494.00, -89.00, 2381.60, -1372.00, 110.90),
	array("East Los Santos",              2381.60, -1494.00, -89.00, 2421.00, -1454.30, 110.90),
	array("East Los Santos",              2281.40, -1372.00, -89.00, 2381.60, -1135.00, 110.90),
	array("East Los Santos",              2381.60, -1454.30, -89.00, 2462.10, -1135.00, 110.90),
	array("East Los Santos",              2462.10, -1454.30, -89.00, 2581.70, -1135.00, 110.90),
	array("Easter Basin",                 -1794.90, 249.90, -9.10, -1242.90, 578.30, 200.00),
	array("Easter Basin",                 -1794.90, -50.00, -0.00, -1499.80, 249.90, 200.00),
	array("Easter Bay Airport",           -1499.80, -50.00, -0.00, -1242.90, 249.90, 200.00),
	array("Easter Bay Airport",           -1794.90, -730.10, -3.00, -1213.90, -50.00, 200.00),
	array("Easter Bay Airport",           -1213.90, -730.10, 0.00, -1132.80, -50.00, 200.00),
	array("Easter Bay Airport",           -1242.90, -50.00, 0.00, -1213.90, 578.30, 200.00),
	array("Easter Bay Airport",           -1213.90, -50.00, -4.50, -947.90, 578.30, 200.00),
	array("Easter Bay Airport",           -1315.40, -405.30, 15.40, -1264.40, -209.50, 25.40),
	array("Easter Bay Airport",           -1354.30, -287.30, 15.40, -1315.40, -209.50, 25.40),
	array("Easter Bay Airport",           -1490.30, -209.50, 15.40, -1264.40, -148.30, 25.40),
	array("Easter Bay Chemicals",         -1132.80, -768.00, 0.00, -956.40, -578.10, 200.00),
	array("Easter Bay Chemicals",         -1132.80, -787.30, 0.00, -956.40, -768.00, 200.00),
	array("El Castillo del Diablo",       -464.50, 2217.60, 0.00, -208.50, 2580.30, 200.00),
	array("El Castillo del Diablo",       -208.50, 2123.00, -7.60, 114.00, 2337.10, 200.00),
	array("El Castillo del Diablo",       -208.50, 2337.10, 0.00, 8.40, 2487.10, 200.00),
	array("El Corona",                    1812.60, -2179.20, -89.00, 1970.60, -1852.80, 110.90),
	array("El Corona",                    1692.60, -2179.20, -89.00, 1812.60, -1842.20, 110.90),
	array("El Quebrados",                 -1645.20, 2498.50, 0.00, -1372.10, 2777.80, 200.00),
	array("Esplanade East",               -1620.30, 1176.50, -4.50, -1580.00, 1274.20, 200.00),
	array("Esplanade East",               -1580.00, 1025.90, -6.10, -1499.80, 1274.20, 200.00),
	array("Esplanade East",               -1499.80, 578.30, -79.60, -1339.80, 1274.20, 20.30),
	array("Esplanade North",              -2533.00, 1358.90, -4.50, -1996.60, 1501.20, 200.00),
	array("Esplanade North",              -1996.60, 1358.90, -4.50, -1524.20, 1592.50, 200.00),
	array("Esplanade North",              -1982.30, 1274.20, -4.50, -1524.20, 1358.90, 200.00),
	array("Fallen Tree",                  -792.20, -698.50, -5.30, -452.40, -380.00, 200.00),
	array("Fallow Bridge",                434.30, 366.50, 0.00, 603.00, 555.60, 200.00),
	array("Fern Ridge",                   508.10, -139.20, 0.00, 1306.60, 119.50, 200.00),
	array("Financial",                    -1871.70, 744.10, -6.10, -1701.30, 1176.40, 300.00),
	array("Fisher's Lagoon",              1916.90, -233.30, -100.00, 2131.70, 13.80, 200.00),
	array("Flint Intersection",           -187.70, -1596.70, -89.00, 17.00, -1276.60, 110.90),
	array("Flint Range",                  -594.10, -1648.50, 0.00, -187.70, -1276.60, 200.00),
	array("Fort Carson",                  -376.20, 826.30, -3.00, 123.70, 1220.40, 200.00),
	array("Foster Valley",                -2270.00, -430.20, -0.00, -2178.60, -324.10, 200.00),
	array("Foster Valley",                -2178.60, -599.80, -0.00, -1794.90, -324.10, 200.00),
	array("Foster Valley",                -2178.60, -1115.50, 0.00, -1794.90, -599.80, 200.00),
	array("Foster Valley",                -2178.60, -1250.90, 0.00, -1794.90, -1115.50, 200.00),
	array("Frederick Bridge",             2759.20, 296.50, 0.00, 2774.20, 594.70, 200.00),
	array("Gant Bridge",                  -2741.40, 1659.60, -6.10, -2616.40, 2175.10, 200.00),
	array("Gant Bridge",                  -2741.00, 1490.40, -6.10, -2616.40, 1659.60, 200.00),
	array("Ganton",                       2222.50, -1852.80, -89.00, 2632.80, -1722.30, 110.90),
	array("Ganton",                       2222.50, -1722.30, -89.00, 2632.80, -1628.50, 110.90),
	array("Garcia",                       -2411.20, -222.50, -0.00, -2173.00, 265.20, 200.00),
	array("Garcia",                       -2395.10, -222.50, -5.30, -2354.00, -204.70, 200.00),
	array("Garver Bridge",                -1339.80, 828.10, -89.00, -1213.90, 1057.00, 110.90),
	array("Garver Bridge",                -1213.90, 950.00, -89.00, -1087.90, 1178.90, 110.90),
	array("Garver Bridge",                -1499.80, 696.40, -179.60, -1339.80, 925.30, 20.30),
	array("Glen Park",                    1812.60, -1449.60, -89.00, 1996.90, -1350.70, 110.90),
	array("Glen Park",                    1812.60, -1100.80, -89.00, 1994.30, -973.30, 110.90),
	array("Glen Park",                    1812.60, -1350.70, -89.00, 2056.80, -1100.80, 110.90),
	array("Green Palms",                  176.50, 1305.40, -3.00, 338.60, 1520.70, 200.00),
	array("Greenglass College",           964.30, 1044.60, -89.00, 1197.30, 1203.20, 110.90),
	array("Greenglass College",           964.30, 930.80, -89.00, 1166.50, 1044.60, 110.90),
	array("Hampton Barns",                603.00, 264.30, 0.00, 761.90, 366.50, 200.00),
	array("Hankypanky Point",             2576.90, 62.10, 0.00, 2759.20, 385.50, 200.00),
	array("Harry Gold Parkway",           1777.30, 863.20, -89.00, 1817.30, 2342.80, 110.90),
	array("Hashbury",                     -2593.40, -222.50, -0.00, -2411.20, 54.70, 200.00),
	array("Hilltop Farm",                 967.30, -450.30, -3.00, 1176.70, -217.90, 200.00),
	array("Hunter Quarry",                337.20, 710.80, -115.20, 860.50, 1031.70, 203.70),
	array("Idlewood",                     1812.60, -1852.80, -89.00, 1971.60, -1742.30, 110.90),
	array("Idlewood",                     1812.60, -1742.30, -89.00, 1951.60, -1602.30, 110.90),
	array("Idlewood",                     1951.60, -1742.30, -89.00, 2124.60, -1602.30, 110.90),
	array("Idlewood",                     1812.60, -1602.30, -89.00, 2124.60, -1449.60, 110.90),
	array("Idlewood",                     2124.60, -1742.30, -89.00, 2222.50, -1494.00, 110.90),
	array("Idlewood",                     1971.60, -1852.80, -89.00, 2222.50, -1742.30, 110.90),
	array("Jefferson",                    1996.90, -1449.60, -89.00, 2056.80, -1350.70, 110.90),
	array("Jefferson",                    2124.60, -1494.00, -89.00, 2266.20, -1449.60, 110.90),
	array("Jefferson",                    2056.80, -1372.00, -89.00, 2281.40, -1210.70, 110.90),
	array("Jefferson",                    2056.80, -1210.70, -89.00, 2185.30, -1126.30, 110.90),
	array("Jefferson",                    2185.30, -1210.70, -89.00, 2281.40, -1154.50, 110.90),
	array("Jefferson",                    2056.80, -1449.60, -89.00, 2266.20, -1372.00, 110.90),
	array("Julius Thruway East",          2623.10, 943.20, -89.00, 2749.90, 1055.90, 110.90),
	array("Julius Thruway East",          2685.10, 1055.90, -89.00, 2749.90, 2626.50, 110.90),
	array("Julius Thruway East",          2536.40, 2442.50, -89.00, 2685.10, 2542.50, 110.90),
	array("Julius Thruway East",          2625.10, 2202.70, -89.00, 2685.10, 2442.50, 110.90),
	array("Julius Thruway North",         2498.20, 2542.50, -89.00, 2685.10, 2626.50, 110.90),
	array("Julius Thruway North",         2237.40, 2542.50, -89.00, 2498.20, 2663.10, 110.90),
	array("Julius Thruway North",         2121.40, 2508.20, -89.00, 2237.40, 2663.10, 110.90),
	array("Julius Thruway North",         1938.80, 2508.20, -89.00, 2121.40, 2624.20, 110.90),
	array("Julius Thruway North",         1534.50, 2433.20, -89.00, 1848.40, 2583.20, 110.90),
	array("Julius Thruway North",         1848.40, 2478.40, -89.00, 1938.80, 2553.40, 110.90),
	array("Julius Thruway North",         1704.50, 2342.80, -89.00, 1848.40, 2433.20, 110.90),
	array("Julius Thruway North",         1377.30, 2433.20, -89.00, 1534.50, 2507.20, 110.90),
	array("Julius Thruway South",         1457.30, 823.20, -89.00, 2377.30, 863.20, 110.90),
	array("Julius Thruway South",         2377.30, 788.80, -89.00, 2537.30, 897.90, 110.90),
	array("Julius Thruway West",          1197.30, 1163.30, -89.00, 1236.60, 2243.20, 110.90),
	array("Julius Thruway West",          1236.60, 2142.80, -89.00, 1297.40, 2243.20, 110.90),
	array("Juniper Hill",                 -2533.00, 578.30, -7.60, -2274.10, 968.30, 200.00),
	array("Juniper Hollow",               -2533.00, 968.30, -6.10, -2274.10, 1358.90, 200.00),
	array("K.A.C.C. Military Fuels",      2498.20, 2626.50, -89.00, 2749.90, 2861.50, 110.90),
	array("Kincaid Bridge",               -1339.80, 599.20, -89.00, -1213.90, 828.10, 110.90),
	array("Kincaid Bridge",               -1213.90, 721.10, -89.00, -1087.90, 950.00, 110.90),
	array("Kincaid Bridge",               -1087.90, 855.30, -89.00, -961.90, 986.20, 110.90),
	array("King's",                       -2329.30, 458.40, -7.60, -1993.20, 578.30, 200.00),
	array("King's",                       -2411.20, 265.20, -9.10, -1993.20, 373.50, 200.00),
	array("King's",                       -2253.50, 373.50, -9.10, -1993.20, 458.40, 200.00),
	array("LVA Freight Depot",            1457.30, 863.20, -89.00, 1777.40, 1143.20, 110.90),
	array("LVA Freight Depot",            1375.60, 919.40, -89.00, 1457.30, 1203.20, 110.90),
	array("LVA Freight Depot",            1277.00, 1087.60, -89.00, 1375.60, 1203.20, 110.90),
	array("LVA Freight Depot",            1315.30, 1044.60, -89.00, 1375.60, 1087.60, 110.90),
	array("LVA Freight Depot",            1236.60, 1163.40, -89.00, 1277.00, 1203.20, 110.90),
	array("Las Barrancas",                -926.10, 1398.70, -3.00, -719.20, 1634.60, 200.00),
	array("Las Brujas",                   -365.10, 2123.00, -3.00, -208.50, 2217.60, 200.00),
	array("Las Colinas",                  1994.30, -1100.80, -89.00, 2056.80, -920.80, 110.90),
	array("Las Colinas",                  2056.80, -1126.30, -89.00, 2126.80, -920.80, 110.90),
	array("Las Colinas",                  2185.30, -1154.50, -89.00, 2281.40, -934.40, 110.90),
	array("Las Colinas",                  2126.80, -1126.30, -89.00, 2185.30, -934.40, 110.90),
	array("Las Colinas",                  2747.70, -1120.00, -89.00, 2959.30, -945.00, 110.90),
	array("Las Colinas",                  2632.70, -1135.00, -89.00, 2747.70, -945.00, 110.90),
	array("Las Colinas",                  2281.40, -1135.00, -89.00, 2632.70, -945.00, 110.90),
	array("Las Payasadas",                -354.30, 2580.30, 2.00, -133.60, 2816.80, 200.00),
	array("Las Venturas Airport",         1236.60, 1203.20, -89.00, 1457.30, 1883.10, 110.90),
	array("Las Venturas Airport",         1457.30, 1203.20, -89.00, 1777.30, 1883.10, 110.90),
	array("Las Venturas Airport",         1457.30, 1143.20, -89.00, 1777.40, 1203.20, 110.90),
	array("Las Venturas Airport",         1515.80, 1586.40, -12.50, 1729.90, 1714.50, 87.50),
	array("Last Dime Motel",              1823.00, 596.30, -89.00, 1997.20, 823.20, 110.90),
	array("Leafy Hollow",                 -1166.90, -1856.00, 0.00, -815.60, -1602.00, 200.00),
	array("Liberty City",                 -1000.00, 400.00, 1300.00, -700.00, 600.00, 1400.00),
	array("Lil' Probe Inn",               -90.20, 1286.80, -3.00, 153.80, 1554.10, 200.00),
	array("Linden Side",                  2749.90, 943.20, -89.00, 2923.30, 1198.90, 110.90),
	array("Linden Station",               2749.90, 1198.90, -89.00, 2923.30, 1548.90, 110.90),
	array("Linden Station",               2811.20, 1229.50, -39.50, 2861.20, 1407.50, 60.40),
	array("Little Mexico",                1701.90, -1842.20, -89.00, 1812.60, -1722.20, 110.90),
	array("Little Mexico",                1758.90, -1722.20, -89.00, 1812.60, -1577.50, 110.90),
	array("Los Flores",                   2581.70, -1454.30, -89.00, 2632.80, -1393.40, 110.90),
	array("Los Flores",                   2581.70, -1393.40, -89.00, 2747.70, -1135.00, 110.90),
	array("Los Santos International",     1249.60, -2394.30, -89.00, 1852.00, -2179.20, 110.90),
	array("Los Santos International",     1852.00, -2394.30, -89.00, 2089.00, -2179.20, 110.90),
	array("Los Santos International",     1382.70, -2730.80, -89.00, 2201.80, -2394.30, 110.90),
	array("Los Santos International",     1974.60, -2394.30, -39.00, 2089.00, -2256.50, 60.90),
	array("Los Santos International",     1400.90, -2669.20, -39.00, 2189.80, -2597.20, 60.90),
	array("Los Santos International",     2051.60, -2597.20, -39.00, 2152.40, -2394.30, 60.90),
	array("Marina",                       647.70, -1804.20, -89.00, 851.40, -1577.50, 110.90),
	array("Marina",                       647.70, -1577.50, -89.00, 807.90, -1416.20, 110.90),
	array("Marina",                       807.90, -1577.50, -89.00, 926.90, -1416.20, 110.90),
	array("Market",                       787.40, -1416.20, -89.00, 1072.60, -1310.20, 110.90),
	array("Market",                       952.60, -1310.20, -89.00, 1072.60, -1130.80, 110.90),
	array("Market",                       1072.60, -1416.20, -89.00, 1370.80, -1130.80, 110.90),
	array("Market",                       926.90, -1577.50, -89.00, 1370.80, -1416.20, 110.90),
	array("Market Station",               787.40, -1410.90, -34.10, 866.00, -1310.20, 65.80),
	array("Martin Bridge",                -222.10, 293.30, 0.00, -122.10, 476.40, 200.00),
	array("Missionary Hill",              -2994.40, -811.20, 0.00, -2178.60, -430.20, 200.00),
	array("Montgomery",                   1119.50, 119.50, -3.00, 1451.40, 493.30, 200.00),
	array("Montgomery",                   1451.40, 347.40, -6.10, 1582.40, 420.80, 200.00),
	array("Montgomery Intersection",      1546.60, 208.10, 0.00, 1745.80, 347.40, 200.00),
	array("Montgomery Intersection",      1582.40, 347.40, 0.00, 1664.60, 401.70, 200.00),
	array("Mulholland",                   1414.00, -768.00, -89.00, 1667.60, -452.40, 110.90),
	array("Mulholland",                   1281.10, -452.40, -89.00, 1641.10, -290.90, 110.90),
	array("Mulholland",                   1269.10, -768.00, -89.00, 1414.00, -452.40, 110.90),
	array("Mulholland",                   1357.00, -926.90, -89.00, 1463.90, -768.00, 110.90),
	array("Mulholland",                   1318.10, -910.10, -89.00, 1357.00, -768.00, 110.90),
	array("Mulholland",                   1169.10, -910.10, -89.00, 1318.10, -768.00, 110.90),
	array("Mulholland",                   768.60, -954.60, -89.00, 952.60, -860.60, 110.90),
	array("Mulholland",                   687.80, -860.60, -89.00, 911.80, -768.00, 110.90),
	array("Mulholland",                   737.50, -768.00, -89.00, 1142.20, -674.80, 110.90),
	array("Mulholland",                   1096.40, -910.10, -89.00, 1169.10, -768.00, 110.90),
	array("Mulholland",                   952.60, -937.10, -89.00, 1096.40, -860.60, 110.90),
	array("Mulholland",                   911.80, -860.60, -89.00, 1096.40, -768.00, 110.90),
	array("Mulholland",                   861.00, -674.80, -89.00, 1156.50, -600.80, 110.90),
	array("Mulholland Intersection",      1463.90, -1150.80, -89.00, 1812.60, -768.00, 110.90),
	array("North Rock",                   2285.30, -768.00, 0.00, 2770.50, -269.70, 200.00),
	array("Ocean Docks",                  2373.70, -2697.00, -89.00, 2809.20, -2330.40, 110.90),
	array("Ocean Docks",                  2201.80, -2418.30, -89.00, 2324.00, -2095.00, 110.90),
	array("Ocean Docks",                  2324.00, -2302.30, -89.00, 2703.50, -2145.10, 110.90),
	array("Ocean Docks",                  2089.00, -2394.30, -89.00, 2201.80, -2235.80, 110.90),
	array("Ocean Docks",                  2201.80, -2730.80, -89.00, 2324.00, -2418.30, 110.90),
	array("Ocean Docks",                  2703.50, -2302.30, -89.00, 2959.30, -2126.90, 110.90),
	array("Ocean Docks",                  2324.00, -2145.10, -89.00, 2703.50, -2059.20, 110.90),
	array("Ocean Flats",                  -2994.40, 277.40, -9.10, -2867.80, 458.40, 200.00),
	array("Ocean Flats",                  -2994.40, -222.50, -0.00, -2593.40, 277.40, 200.00),
	array("Ocean Flats",                  -2994.40, -430.20, -0.00, -2831.80, -222.50, 200.00),
	array("Octane Springs",               338.60, 1228.50, 0.00, 664.30, 1655.00, 200.00),
	array("Old Venturas Strip",           2162.30, 2012.10, -89.00, 2685.10, 2202.70, 110.90),
	array("Palisades",                    -2994.40, 458.40, -6.10, -2741.00, 1339.60, 200.00),
	array("Palomino Creek",               2160.20, -149.00, 0.00, 2576.90, 228.30, 200.00),
	array("Paradiso",                     -2741.00, 793.40, -6.10, -2533.00, 1268.40, 200.00),
	array("Pershing Square",              1440.90, -1722.20, -89.00, 1583.50, -1577.50, 110.90),
	array("Pilgrim",                      2437.30, 1383.20, -89.00, 2624.40, 1783.20, 110.90),
	array("Pilgrim",                      2624.40, 1383.20, -89.00, 2685.10, 1783.20, 110.90),
	array("Pilson Intersection",          1098.30, 2243.20, -89.00, 1377.30, 2507.20, 110.90),
	array("Pirates in Men's Pants",       1817.30, 1469.20, -89.00, 2027.40, 1703.20, 110.90),
	array("Playa del Seville",            2703.50, -2126.90, -89.00, 2959.30, -1852.80, 110.90),
	array("Prickle Pine",                 1534.50, 2583.20, -89.00, 1848.40, 2863.20, 110.90),
	array("Prickle Pine",                 1117.40, 2507.20, -89.00, 1534.50, 2723.20, 110.90),
	array("Prickle Pine",                 1848.40, 2553.40, -89.00, 1938.80, 2863.20, 110.90),
	array("Prickle Pine",                 1938.80, 2624.20, -89.00, 2121.40, 2861.50, 110.90),
	array("Queens",                       -2533.00, 458.40, 0.00, -2329.30, 578.30, 200.00),
	array("Queens",                       -2593.40, 54.70, 0.00, -2411.20, 458.40, 200.00),
	array("Queens",                       -2411.20, 373.50, 0.00, -2253.50, 458.40, 200.00),
	array("Randolph Industrial Estate",   1558.00, 596.30, -89.00, 1823.00, 823.20, 110.90),
	array("Redsands East",                1817.30, 2011.80, -89.00, 2106.70, 2202.70, 110.90),
	array("Redsands East",                1817.30, 2202.70, -89.00, 2011.90, 2342.80, 110.90),
	array("Redsands East",                1848.40, 2342.80, -89.00, 2011.90, 2478.40, 110.90),
	array("Redsands West",                1236.60, 1883.10, -89.00, 1777.30, 2142.80, 110.90),
	array("Redsands West",                1297.40, 2142.80, -89.00, 1777.30, 2243.20, 110.90),
	array("Redsands West",                1377.30, 2243.20, -89.00, 1704.50, 2433.20, 110.90),
	array("Redsands West",                1704.50, 2243.20, -89.00, 1777.30, 2342.80, 110.90),
	array("Regular Tom",                  -405.70, 1712.80, -3.00, -276.70, 1892.70, 200.00),
	array("Richman",                      647.50, -1118.20, -89.00, 787.40, -954.60, 110.90),
	array("Richman",                      647.50, -954.60, -89.00, 768.60, -860.60, 110.90),
	array("Richman",                      225.10, -1369.60, -89.00, 334.50, -1292.00, 110.90),
	array("Richman",                      225.10, -1292.00, -89.00, 466.20, -1235.00, 110.90),
	array("Richman",                      72.60, -1404.90, -89.00, 225.10, -1235.00, 110.90),
	array("Richman",                      72.60, -1235.00, -89.00, 321.30, -1008.10, 110.90),
	array("Richman",                      321.30, -1235.00, -89.00, 647.50, -1044.00, 110.90),
	array("Richman",                      321.30, -1044.00, -89.00, 647.50, -860.60, 110.90),
	array("Richman",                      321.30, -860.60, -89.00, 687.80, -768.00, 110.90),
	array("Richman",                      321.30, -768.00, -89.00, 700.70, -674.80, 110.90),
	array("Robada Intersection",          -1119.00, 1178.90, -89.00, -862.00, 1351.40, 110.90),
	array("Roca Escalante",               2237.40, 2202.70, -89.00, 2536.40, 2542.50, 110.90),
	array("Roca Escalante",               2536.40, 2202.70, -89.00, 2625.10, 2442.50, 110.90),
	array("Rockshore East",               2537.30, 676.50, -89.00, 2902.30, 943.20, 110.90),
	array("Rockshore West",               1997.20, 596.30, -89.00, 2377.30, 823.20, 110.90),
	array("Rockshore West",               2377.30, 596.30, -89.00, 2537.30, 788.80, 110.90),
	array("Rodeo",                        72.60, -1684.60, -89.00, 225.10, -1544.10, 110.90),
	array("Rodeo",                        72.60, -1544.10, -89.00, 225.10, -1404.90, 110.90),
	array("Rodeo",                        225.10, -1684.60, -89.00, 312.80, -1501.90, 110.90),
	array("Rodeo",                        225.10, -1501.90, -89.00, 334.50, -1369.60, 110.90),
	array("Rodeo",                        334.50, -1501.90, -89.00, 422.60, -1406.00, 110.90),
	array("Rodeo",                        312.80, -1684.60, -89.00, 422.60, -1501.90, 110.90),
	array("Rodeo",                        422.60, -1684.60, -89.00, 558.00, -1570.20, 110.90),
	array("Rodeo",                        558.00, -1684.60, -89.00, 647.50, -1384.90, 110.90),
	array("Rodeo",                        466.20, -1570.20, -89.00, 558.00, -1385.00, 110.90),
	array("Rodeo",                        422.60, -1570.20, -89.00, 466.20, -1406.00, 110.90),
	array("Rodeo",                        466.20, -1385.00, -89.00, 647.50, -1235.00, 110.90),
	array("Rodeo",                        334.50, -1406.00, -89.00, 466.20, -1292.00, 110.90),
	array("Royal Casino",                 2087.30, 1383.20, -89.00, 2437.30, 1543.20, 110.90),
	array("San Andreas Sound",            2450.30, 385.50, -100.00, 2759.20, 562.30, 200.00),
	array("Santa Flora",                  -2741.00, 458.40, -7.60, -2533.00, 793.40, 200.00),
	array("Santa Maria Beach",            342.60, -2173.20, -89.00, 647.70, -1684.60, 110.90),
	array("Santa Maria Beach",            72.60, -2173.20, -89.00, 342.60, -1684.60, 110.90),
	array("Shady Cabin",                  -1632.80, -2263.40, -3.00, -1601.30, -2231.70, 200.00),
	array("Shady Creeks",                 -1820.60, -2643.60, -8.00, -1226.70, -1771.60, 200.00),
	array("Shady Creeks",                 -2030.10, -2174.80, -6.10, -1820.60, -1771.60, 200.00),
	array("Sobell Rail Yards",            2749.90, 1548.90, -89.00, 2923.30, 1937.20, 110.90),
	array("Spinybed",                     2121.40, 2663.10, -89.00, 2498.20, 2861.50, 110.90),
	array("Starfish Casino",              2437.30, 1783.20, -89.00, 2685.10, 2012.10, 110.90),
	array("Starfish Casino",              2437.30, 1858.10, -39.00, 2495.00, 1970.80, 60.90),
	array("Starfish Casino",              2162.30, 1883.20, -89.00, 2437.30, 2012.10, 110.90),
	array("Temple",                       1252.30, -1130.80, -89.00, 1378.30, -1026.30, 110.90),
	array("Temple",                       1252.30, -1026.30, -89.00, 1391.00, -926.90, 110.90),
	array("Temple",                       1252.30, -926.90, -89.00, 1357.00, -910.10, 110.90),
	array("Temple",                       952.60, -1130.80, -89.00, 1096.40, -937.10, 110.90),
	array("Temple",                       1096.40, -1130.80, -89.00, 1252.30, -1026.30, 110.90),
	array("Temple",                       1096.40, -1026.30, -89.00, 1252.30, -910.10, 110.90),
	array("The Camel's Toe",              2087.30, 1203.20, -89.00, 2640.40, 1383.20, 110.90),
	array("The Clown's Pocket",           2162.30, 1783.20, -89.00, 2437.30, 1883.20, 110.90),
	array("The Emerald Isle",             2011.90, 2202.70, -89.00, 2237.40, 2508.20, 110.90),
	array("The Farm",                     -1209.60, -1317.10, 114.90, -908.10, -787.30, 251.90),
	array("The Four Dragons Casino",      1817.30, 863.20, -89.00, 2027.30, 1083.20, 110.90),
	array("The High Roller",              1817.30, 1283.20, -89.00, 2027.30, 1469.20, 110.90),
	array("The Mako Span",                1664.60, 401.70, 0.00, 1785.10, 567.20, 200.00),
	array("The Panopticon",               -947.90, -304.30, -1.10, -319.60, 327.00, 200.00),
	array("The Pink Swan",                1817.30, 1083.20, -89.00, 2027.30, 1283.20, 110.90),
	array("The Sherman Dam",              -968.70, 1929.40, -3.00, -481.10, 2155.20, 200.00),
	array("The Strip",                    2027.40, 863.20, -89.00, 2087.30, 1703.20, 110.90),
	array("The Strip",                    2106.70, 1863.20, -89.00, 2162.30, 2202.70, 110.90),
	array("The Strip",                    2027.40, 1783.20, -89.00, 2162.30, 1863.20, 110.90),
	array("The Strip",                    2027.40, 1703.20, -89.00, 2137.40, 1783.20, 110.90),
	array("The Visage",                   1817.30, 1863.20, -89.00, 2106.70, 2011.80, 110.90),
	array("The Visage",                   1817.30, 1703.20, -89.00, 2027.40, 1863.20, 110.90),
	array("Unity Station",                1692.60, -1971.80, -20.40, 1812.60, -1932.80, 79.50),
	array("Valle Ocultado",               -936.60, 2611.40, 2.00, -715.90, 2847.90, 200.00),
	array("Verdant Bluffs",               930.20, -2488.40, -89.00, 1249.60, -2006.70, 110.90),
	array("Verdant Bluffs",               1073.20, -2006.70, -89.00, 1249.60, -1842.20, 110.90),
	array("Verdant Bluffs",               1249.60, -2179.20, -89.00, 1692.60, -1842.20, 110.90),
	array("Verdant Meadows",              37.00, 2337.10, -3.00, 435.90, 2677.90, 200.00),
	array("Verona Beach",                 647.70, -2173.20, -89.00, 930.20, -1804.20, 110.90),
	array("Verona Beach",                 930.20, -2006.70, -89.00, 1073.20, -1804.20, 110.90),
	array("Verona Beach",                 851.40, -1804.20, -89.00, 1046.10, -1577.50, 110.90),
	array("Verona Beach",                 1161.50, -1722.20, -89.00, 1323.90, -1577.50, 110.90),
	array("Verona Beach",                 1046.10, -1722.20, -89.00, 1161.50, -1577.50, 110.90),
	array("Vinewood",                     787.40, -1310.20, -89.00, 952.60, -1130.80, 110.90),
	array("Vinewood",                     787.40, -1130.80, -89.00, 952.60, -954.60, 110.90),
	array("Vinewood",                     647.50, -1227.20, -89.00, 787.40, -1118.20, 110.90),
	array("Vinewood",                     647.70, -1416.20, -89.00, 787.40, -1227.20, 110.90),
	array("Whitewood Estates",            883.30, 1726.20, -89.00, 1098.30, 2507.20, 110.90),
	array("Whitewood Estates",            1098.30, 1726.20, -89.00, 1197.30, 2243.20, 110.90),
	array("Willowfield",                  1970.60, -2179.20, -89.00, 2089.00, -1852.80, 110.90),
	array("Willowfield",                  2089.00, -2235.80, -89.00, 2201.80, -1989.90, 110.90),
	array("Willowfield",                  2089.00, -1989.90, -89.00, 2324.00, -1852.80, 110.90),
	array("Willowfield",                  2201.80, -2095.00, -89.00, 2324.00, -1989.90, 110.90),
	array("Willowfield",                  2541.70, -1941.40, -89.00, 2703.50, -1852.80, 110.90),
	array("Willowfield",                  2324.00, -2059.20, -89.00, 2541.70, -1852.80, 110.90),
	array("Willowfield",                  2541.70, -2059.20, -89.00, 2703.50, -1941.40, 110.90),
	array("Yellow Bell Station",          1377.40, 2600.40, -21.90, 1492.40, 2687.30, 78.00),
	array("Los Santos",                   44.60, -2892.90, -242.90, 2997.00, -768.00, 900.00),
	array("Las Venturas",                 869.40, 596.30, -242.90, 2997.00, 2993.80, 900.00),
	array("Bone County",                  -480.50, 596.30, -242.90, 869.40, 2993.80, 900.00),
	array("Tierra Robada",                -2997.40, 1659.60, -242.90, -480.50, 2993.80, 900.00),
	array("Tierra Robada",                -1213.90, 596.30, -242.90, -480.50, 1659.60, 900.00),
	array("San Fierro",                   -2997.40, -1115.50, -242.90, -1213.90, 1659.60, 900.00),
	array("Red County",                   -1213.90, -768.00, -242.90, 2997.00, 596.30, 900.00),
	array("Flint County",                 -1213.90, -2892.90, -242.90, 44.60, -768.00, 900.00),
	array("Whetstone",                    -2997.40, -2892.90, -242.90, -1213.90, -1115.50, 900.00)
	);

	foreach($zoneArray as $i)
	{
	    //if(($zoneArray[$i][1] <= $x <= $zoneArray[$i][4]) && ($zoneArray[$i][2] <= $y <= $zoneArray[$i][5]) && ($zoneArray[$i][3] <= $z <= $zoneArray[$i][6]))
	    if(isBetween($x, $i[1], $i[4]) && isBetween($y, $i[2], $i[5]) && isBetween($z, $i[3], $i[6]))
	    {
	        return $i[0];
	    }
	}
	return "Unknown";
}
if(isset($_POST['roleSyncNow']))
{
	$url = 'https://ucp.theultimateroleplay.com/ucp2/rolesync.php';

	$ch = curl_init( $url );
	curl_setopt( $ch, CURLOPT_POST, 1);
	curl_setopt( $ch, CURLOPT_POSTFIELDS, array('apikey' => 'REDACTED', 'user_id' => $user['uid']));
	curl_setopt( $ch, CURLOPT_FOLLOWLOCATION, 1);
	curl_setopt( $ch, CURLOPT_HEADER, 0);
	curl_setopt( $ch, CURLOPT_RETURNTRANSFER, 1);
	curl_exec($ch);
}
?>

<style>
button {
    margin-bottom: 1%;
}
</style>

<!-- Content Wrapper. Contains page content -->
<div class="content-wrapper"> 
    <!-- Content Header (Page header) -->
    <div class="content-header sty-one">
      <h1>Profile page</h1>
      <ol class="breadcrumb">
        <li><a href="#">Home</a></li>
        <li><i class="fa fa-angle-right"></i> Profile page</li>
      </ol>
    </div>

    <!-- Main content -->
    <div class="content">
	<?php if(isset($_POST['roleSyncNow'])) { echo '<div class="alert alert-warning" role="alert">Attempted to Update Forum & Discord Roles for User '.str_replace("_", " ", $user['username']).' ('. $user['uid'] .')</div>'; } ?>
      <div class="row">
        <div class="col-lg-4">
          <div class="user-profile-box m-b-3">
            <div class="box-profile text-white"> <img class="profile-user-img img-responsive img-circle m-b-2" src="../images/100skin/<?php echo $hData['skin'];?>.png"" alt="User profile picture">
              <h3 class="profile-username text-center"><?php echo str_replace("_", " ", $user['username']); ?></h3>
              <p class="text-center">Level <?php echo $user['level'] ?></p>
              <!-- <p class="text-center">Idk here</p> -->
            </div>
          </div>
          <div class="card m-b-3">
            <div class="card-body">
              <div class="box-body"> <strong><i class="fa fa-book margin-r-5"></i> Date of Registration</strong>
                <p class="text-muted"> <?php echo $user['regdate']; ?> </p>
                <hr>
                <strong><i class="fa fa-map-marker margin-r-5"></i> Last Login</strong>
                <p class="text-muted"><?php echo $user['lastlogin'] ?></p>
                <hr>
                <strong><i class="fa fa-envelope margin-r-5"></i> Referred By</strong>
                <p class="text-muted"><?php echo ($user['referral_uid'] > 0) ? $referredBy['username'] : "None"; ?></p>
                <hr>
                <strong><i class="fa fa-star margin-r-5"></i> Wanted Level</strong>
                <p class="text-muted"><?php if($user['wantedlevel'] > 0) { for($ind = 0; $ind < $user['wantedlevel']; $ind ++) {echo '<i class="fa fa-star" style="color: #806408;"></i>'; }} else { echo "Not wanted";}?></p>
                <hr>
                <strong><i class="fa fa-map-marker margin-r-5"></i> Spawn Location</strong>
                <p class="text-muted"><?php echo GetZoneName($user['pos_x'], $user['pos_y'], $user['pos_z']); ?></p>
                <hr>
              </div>
              <!-- /.box-body --> 
            </div>
          </div>
        </div>
        <div class="col-lg-8">
          <div class="info-box">
            <div class="card tab-style1"> 
              <!-- Nav tabs -->
              <ul class="nav nav-tabs profile-tab" role="tablist">
                <li class="nav-item"> <a class="nav-link active" data-toggle="tab" href="#profile" role="tab" aria-expanded="false">Character</a> </li>
                <li class="nav-item"> <a class="nav-link" data-toggle="tab" href="#settings" role="tab">Settings & Accounts</a> </li>
              </ul>
              <!-- Tab panes -->
              <div class="tab-content">
                <!--second tab-->
                <div class="tab-pane active" id="profile" role="tabpanel" aria-expanded="false">
                  <div class="card-body">
                    <div class="row">
                      <div class="col-lg-3 col-xs-6 b-r"> <strong>Full Name</strong> <br>
                        <p class="text-muted"><?php echo str_replace("_", " ", $user['username']); ?></p>
                      </div>
                      <div class="col-lg-3 col-xs-6 b-r"> <strong>Phone Number</strong> <br>
                        <p class="text-muted"><?php echo $user['phone'] ?></p>
                      </div>
                      <div class="col-lg-3 col-xs-6 b-r"> <strong>Hours Played</strong> <br>
                        <p class="text-muted"><?php echo $user['hours'] ?></p>
                      </div>
                    </div>
				<h5 class="m-t-3">Health<span class="pull-right"><?php echo round($user['health'], 2);?> HP</span></h6>
          			<div class="progress m-t-3">
           			 <div class="progress-bar progress-bar-striped bg-danger progress-bar-animated" role="progressbar" style="width: <?php echo $user['health']; ?>%" aria-valuenow="<?php echo $user['health']; ?>" aria-valuemin="0" aria-valuemax="100"></div>
          			</div>			
				<h5 class="m-t-3">Armor<span class="pull-right"><?php echo round($user['armor'], 2);?> AP</span></h6>
          			<div class="progress m-t-3">
           			 <div class="progress-bar progress-bar-striped progress-bar-animated" role="progressbar" style="width: <?php echo $user['armor']; ?>%" aria-valuenow="<?php echo $user['armor']; ?>" aria-valuemin="0" aria-valuemax="100"></div>
          			</div>
                    <hr>
                    <div class="card">
                      <div class="card-body">
                        <h6 class="card-subtitle mb-2 text-muted">Statistics</h6>
                        <button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-venus-mars"></i> Gender: <?php echo $user['gender'];?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-birthday-cake"></i> Age: <?php echo $user['age'];?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-tshirt"></i> Skin: <?php echo $user['skin'];?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-dropbox"></i> Interior: <?php echo $user['interior'];?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-globe-americas"></i> World: <?php echo $user['world'];?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-money-bill-wave"></i> Cash: $<?php echo number_format($user['cash']); ?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-money-check"></i> Bank: $<?php echo number_format($user['bank']);?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-money-check-alt"></i> Paycheck: <?php echo $user['paycheck'];?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-level-up-alt"></i> Level: <?php echo $user['level'];?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-stack-overflow"></i> Exp: <?php echo $user['exp'];?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-hourglass"></i> Mins this hour: <?php echo $user['minutes'];?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-user-shield"></i> Admin Level: <?php echo $user['adminlevel'];?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-hands-helping"></i> Helper Level: <?php echo $user['helperlevel'];?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-user-injured"></i> Injured: <?php echo $user['injured'] ? "Yes" : "No";?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-ambulance"></i> Hospitalized: <?php echo $user['hospital'] ? "Yes" : "No";?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-heartbeat"></i> Spawn Health: <?php echo $user['spawnhealth'];?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-shield-virus"></i> Spawn Armor: <?php echo $user['spawnarmor'];?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-user-ninja"></i> Accent: <?php echo $user['accent']?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-cookie"></i> Cookies: <?php echo $user['cookies']?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-user-md"></i> Job: <?php echo $user['job']?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-briefcase"></i> Second Job: <?php echo $user['secondjob']?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-balance-scale-right"></i> Crimes: <?php echo $user['crimes']?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-balance-scale-left"></i> Times Arrested: <?php echo $user['arrested']?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-question-circle"></i> Newbie Count: <?php echo $user['newbies']?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-ring"></i> Married To: <?php echo $user['marriedto']?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-user-secret"></i> Ralph Rep: <?php echo $user['ralphrep']?> </button>
						<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-hand-rock"></i> Fighting Style: <?php echo $user['fightstyle']?> </button>


                    </div>
					</div>
					<hr>
                    <div class="card">
                      	<div class="card-body">
							<h6 class="card-subtitle mb-2 text-muted">Toggles</h6>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Textdraws: <?php echo !$user['toggletextdraws'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> OOC Chat: <?php echo !$user['toggleooc'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Phone: <?php echo !$user['togglephone'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Admin: <?php echo !$user['toggleadmin'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Helper: <?php echo !$user['togglehelper'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Newbie: <?php echo !$user['togglenewbie'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Walkie Talkie: <?php echo !$user['togglewt'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> VIP Chat: <?php echo !$user['togglevip'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Radio: <?php echo !$user['toggleradio'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Music: <?php echo !$user['togglemusic'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Faction: <?php echo !$user['togglefaction'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> News: <?php echo !$user['togglenews'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Global: <?php echo !$user['toggleglobal'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Spawn Cam: <?php echo !$user['togglecam'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> HUD: <?php echo !$user['togglehud'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Reports: <?php echo !$user['togglereports'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Whisper: <?php echo !$user['togglewhisper'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Bugged: <?php echo !$user['togglebug'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Title: <?php echo !$user['togtitle'] ? "On" : "Off";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Former Admin: <?php echo !$user['togfa'] ? "On" : "Off";?> </button>
                    	</div>
					</div>
                    <hr>	
                    <div class="card">
                      	<div class="card-body">
							<h6 class="card-subtitle mb-2 text-muted">Punishment Info</h6>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Jailed: <?php echo $user['jailtype'] > 0 ? "For ". $user['jailtime'] . " secs" : "No";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Newbie warnings: <?php echo $user['nwarns']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Global warnings: <?php echo $user['gwarns']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Server warnings: <?php echo $user['warnings']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> DM Warnings: <?php echo $user['dmwarnings']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Jail Count: <?php echo $user['jailcount']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Newbie Muted: <?php echo $user['newbiemuted'] ? "Yes" : "No";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Help Muted: <?php echo $user['helpmuted'] ? "Yes" : "No";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Advert Muted: <?php echo $user['admuted'] ? "Yes" : "No";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> News Muted: <?php echo $user['livemuted'] ? "Yes" : "No";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Global Muted: <?php echo $user['globalmuted'] ? "Yes" : "No";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Report Muted: <?php echo $user['reportmuted'] ? "Yes" : "No";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Report Warnings: <?php echo $user['reportwarns'] ? "Yes" : "No";?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Account Locked: <?php echo $user['locked'] ? "Yes" : "No";?> </button>

                    	</div>
					</div>
                    <hr>
                    <div class="card">
                    	<div class="card-body">
							<h6 class="card-subtitle mb-2 text-muted">Inventory</h6>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Materials: <?php echo number_format($user['materials'])?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Weed: <?php echo $user['weed']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Cocaine: <?php echo $user['cocaine']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Meth: <?php echo $user['meth']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Painkillers: <?php echo $user['painkillers']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Seeds: <?php echo $user['seeds']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Ephedrine: <?php echo $user['ephedrine']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Muriatic Acid: <?php echo $user['muriaticacid']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Baking Soda: <?php echo $user['bakingsoda']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Cigars: <?php echo $user['cigars']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Walkietalkie: <?php echo $user['walkietalkie'] ? "Yes" : "No"; ?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Channel: <?php echo $user['channel']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Rent Keys: <?php echo $user['rentinghouse']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Spraycans: <?php echo $user['spraycans']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Boombox: <?php echo $user['boombox'] ? "Yes" : "No"; ?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> MP3 Player: <?php echo $user['mp3player'] ? "Yes" : "No"; ?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Phonebook: <?php echo $user['phonebook'] ? "Yes" : "No"; ?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Fishing Rod: <?php echo $user['fishingrod']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Fishing Bait: <?php echo $user['fishingbait']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Fish Weight: <?php echo $user['fishweight']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Components: <?php echo $user['components']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Diamonds: <?php echo $user['diamonds']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Weapon License: <?php echo $user['weaponlicense'] ? "Yes" : "No"; ?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Mask: <?php echo $user['ownsmask'] ? "Yes" : "No"; ?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Ecstasy: <?php echo $user['ecstasy']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Lockpicks: <?php echo $user['lockpicks']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Pickaxe: <?php echo $user['pickaxe']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Pickaxe uses: <?php echo $user['pickuses']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Bitcoin: <?php echo $user['bitcoin']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Decrypters: <?php echo $user['decrypters']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> BTC Machine Placed: <?php echo $user['mm_placed'] ? "Yes" : "No"; ?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Cocaine: <?php echo $user['meth']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Supersonic: <?php echo $user['supersonic']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Goldbars: <?php echo $user['goldbars']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Barrels: <?php echo $user['barrels']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Chambers: <?php echo $user['chambers']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Magazines: <?php echo $user['magazines']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Sights: <?php echo $user['sights']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Drills: <?php echo $user['drills']?> </button>
							<button type="button" class="<?php echo GetNextClass(); ?>"><i class="fa fa-check"></i> Crack: <?php echo $user['crack']?> </button>
						</div>
                    </div>
                    
                    <hr>
                    <h4 class="font-medium m-t-3">Job Levels</h4>
                    <hr>
                    <div>
                      <h5 class="m-t-3">Courier (Level $user.job.%i.Level)<span class="pull-right">80%</span></h6>
                      <div class="progress">
                        <div class="progress-bar bg-primary" role="progressbar" aria-valuenow="80" aria-valuemin="0" aria-valuemax="100" style="width:80%; height:6px;"> <span class="sr-only">50% Complete</span> </div>
                      </div>

                      <h5 class="m-t-3">Fisherman (Level $user.job.%i.Level)<span class="pull-right">90%</span></h5>
                      <div class="progress">
                        <div class="progress-bar bg-secondary" role="progressbar" aria-valuenow="90" aria-valuemin="0" aria-valuemax="100" style="width:90%; height:6px;"> <span class="sr-only">50% Complete</span> </div>
                      </div>

                      <h5 class="m-t-3">Bodyguard(Level $user.job.%i.Level)<span class="pull-right">50%</span></h5>
                      <div class="progress">
                        <div class="progress-bar bg-success" role="progressbar" aria-valuenow="50" aria-valuemin="0" aria-valuemax="100" style="width:50%; height:6px;"> <span class="sr-only">50% Complete</span> </div>
                      </div>

                      <h5 class="m-t-3">Weapon Dealer (Level $user.job.%i.Level)<span class="pull-right">70%</span></h5>
                      <div class="progress">
                        <div class="progress-bar bg-danger" role="progressbar" aria-valuenow="70" aria-valuemin="0" aria-valuemax="100" style="width:70%; height:6px;"> <span class="sr-only">50% Complete</span> </div>
                      </div>

                      <h5 class="m-t-3">Mechanic (Level $user.job.%i.Level)<span class="pull-right">70%</span></h5>
                      <div class="progress">
                        <div class="progress-bar bg-warning" role="progressbar" aria-valuenow="70" aria-valuemin="0" aria-valuemax="100" style="width:70%; height:6px;"> <span class="sr-only">50% Complete</span> </div>
                      </div>

                      <h5 class="m-t-3">Drug Dealer (Level $user.job.%i.Level)<span class="pull-right">70%</span></h5>
                      <div class="progress">
                        <div class="progress-bar bg-info" role="progressbar" aria-valuenow="70" aria-valuemin="0" aria-valuemax="100" style="width:70%; height:6px;"> <span class="sr-only">50% Complete</span> </div>
                      </div>

                      <h5 class="m-t-3">Lawyer (Level $user.job.%i.Level)<span class="pull-right">70%</span></h5>
                      <div class="progress">
                        <div class="progress-bar bg-dark" role="progressbar" aria-valuenow="70" aria-valuemin="0" aria-valuemax="100" style="width:70%; height:6px;"> <span class="sr-only">50% Complete</span> </div>
                      </div>

                      <h5 class="m-t-3">Detective (Level $user.job.%i.Level)<span class="pull-right">70%</span></h5>
                      <div class="progress">
                        <div class="progress-bar bg-primary" role="progressbar" aria-valuenow="70" aria-valuemin="0" aria-valuemax="100" style="width:70%; height:6px;"> <span class="sr-only">50% Complete</span> </div>
                      </div>

                      <h5 class="m-t-3">Thief(Level $user.job.%i.Level)<span class="pull-right">70%</span></h5>
                      <div class="progress">
                        <div class="progress-bar bg-secondary" role="progressbar" aria-valuenow="70" aria-valuemin="0" aria-valuemax="100" style="width:70%; height:6px;"> <span class="sr-only">50% Complete</span> </div>
                      </div>

                      <h5 class="m-t-3">Trucker(Level $user.job.%i.Level)<span class="pull-right">70%</span></h5>
                      <div class="progress">
                        <div class="progress-bar bg-success" role="progressbar" aria-valuenow="70" aria-valuemin="0" aria-valuemax="100" style="width:70%; height:6px;"> <span class="sr-only">50% Complete</span> </div>
                      </div>

                      <h5 class="m-t-3">Pilot(Level $user.job.%i.Level)<span class="pull-right">70%</span></h5>
                      <div class="progress">
                        <div class="progress-bar bg-danger" role="progressbar" aria-valuenow="70" aria-valuemin="0" aria-valuemax="100" style="width:70%; height:6px;"> <span class="sr-only">50% Complete</span> </div>
                      </div>




                    </div>
                  </div>
                </div>
                <div class="tab-pane" id="settings" role="tabpanel">
				<hr>
                    <div class="card">
                      <div class="card-body">
                        <h4 class="card-title text-black">Settings & Connected Accounts</h4>
                        <h6 class="card-subtitle m-b-2">You may connect your <code>Discord &amp; Forum</code> accounts below.</h6>
                        <!-- Nav tabs -->
						Discord Connected: <?php echo $user['discord'] > 0 ? "ID ".$user['discord']  : "No", "<a href='verify/attemptVerification.php'><button type='button' class='btn btn-rounded btn-outline-info' style='float: right'>Link now</button></a>"; ?>
						<hr>
						Forum Connected: <?php echo $user['forumid'] > 0 ? "ID ".$user['forumid']  : "No", "<a href='forum.php'><button type='button' class='btn btn-rounded btn-outline-info' style='float: right'>Link now</button></a>"; ?>
						<hr>
						Top 10 Opted Out: <?php echo $user['top10'] == 0 ? "Yes" : "No", "<button type='button' class='btn btn-rounded btn-outline-info' style='float: right'>Opt in/out</button>"; ?>
				<hr>
				
                      </div>
				<form name="roleSync" action="profile.php" method="POST">
				<input type="hidden" name="roleSyncNow" value="yes" />
				<button type='submit' class='btn btn-rounded btn-outline-info bg-warning' style='float: right'>Force Update Roles</button>
				</form>

			</div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <!-- Main row --> 
    </div>
    <!-- /.content --> 


<?php
include 'includes/footer.php';
?>