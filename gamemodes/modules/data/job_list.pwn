new const jobLocations[][jobEnum] =
{
	{"Pizzaman", 		2104.6877, -1805.1364, 13.5547},
	{"Courier",     	2112.5847, -2166.5122, 13.5469},
	{"Fisherman",   	2280.2087, -2411.0313, 13.5469},
	{"Bodyguard",   	2227.4705, -1715.9694, 13.5302},
	{"Weapons Dealer",  1366.1694, -1274.5873, 13.5469},
	{"Mechanic",        2328.2659, -2314.9421, 13.5469},
	{"Miner",           1262.5063, -1265.6266, 13.3809},
	{"Street Sweeper",  2194.4561, -1973.1625, 13.5592},
	{"Taxi Driver",     1747.1550, -1862.8141, 13.5758},
	{"Drug Dealer",     2165.3611, -1673.0824, 15.0778},
	{"Lawyer",          1381.0668, -1086.6857, 27.3906},
	{"Detective",       1550.1497,-1669.8627,13.5630},
	{"Thief",           1577.1469, -1475.1631, 14.2195},
	{"Garbage Man",     1596.9424, -1802.7905, 13.3619},
	{"Harvestor",       -366.3515, -1412.8286, 25.7266},
	{"Trucker",         -525.2142, -504.4968, 25.5234},
	{"Pilot",           2048.4509, -2406.9768, 13.5469}
};

new const jobDescriptions[][] =
{
	{"The primary purpose of this job is to deliver pizzas. \nYou must grab pizzas at the Idlewood Pizza Stack by using /getpizza and then" \
	"deliver them to the designated marker.\n Additional tip will be rewarded for a speedy delivery. \n /jobhelp for more information" }, // Pizza
	{"In the Courier job, you must first grab a desired delivery good by using /load.\nOnce you have chosen the good," \
	 "you must visit a business that accepts the good type you picked.\n When you have reached your destination you can /deliver.\nPay depends on base pay + distance factor + randomfactor" \
	 "\n /jobhelp for more information"}, // Courier
	{"In the new fisher man job, you must first purchase a net.\n After purchasing the net, you must get in a boat and" \
	"sail to the deep blue sea marked in your map.\n Upon entering the area type /fish and follow the directions specified there. \n /jobhelp for more information"}, // Fisherman
	{"In the Bodyguard job, you can defend your fellow friends by using /guard. You must specify a price that your friend must pay. \nCrafting a vest costs 150 materials."\
	"\n /jobhelp for more information"},
	{"In the Weapons Dealer job, you can run materials (/getmats) and craft weapons (/(p)sellgun). /jobhelp for further information.\n /jobhelp for more information"},
	{"In the Mechanic job, you can repair and modify (Attach a canister of NOS, hydraulics, etc.) vehicles. /jobhelp for further information\n /jobhelp for more information"},
	{"In the Miner job, you must /mine rocks and deliver them to the checkpoint. There is a chance to get ultra rare rocks. \n /jobhelp for more information"},
	{"In the Street Sweper job, you must drive around in a (/sweep)er vehicle. You will earn money in short intervals.\n /jobhelp for more information"},
	{"In the Taxi Driver job, you can drive around passengers for a fee that you may set. /jobhelp for more information.\n /jobhelp for more information"},
	{"In the Drug Dealer job, you can run drugs and have them delivered to the drug storages. You may then purchase these drugs.\n /jobhelp for more information"},
	{"In the Lawyer job, you can defend a individual to reduce their wanted level. \n /jobhelp for more information."},
	{"In the Detective job, you can find and track people.\n /jobhelp for more information."},
	{"In the Thief, you can sell people's vehicles at the crane.\n /jobhelp for more information"},
	{"In the garbage man job, you must drive around the city and grab trash at all designated checkpoints. \n /jobhelp for more information"},
	{"In the harvestor job, you must drive through every designated checkpoint. \n /jobhelp for more information"},
	{"In the trucker job, you must grab a trailer and have it delivered to the checkpoint. \n /jobhelp for more information"},
	{"In the pilot job, you must load your airplane with cargo and drop it at the checkpoints in the SKY."}
};