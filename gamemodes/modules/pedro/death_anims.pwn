/*
    Random death animations
*/
new DeathType[MAX_PLAYERS], DeathIndex[MAX_PLAYERS];
enum deathLibs {
	deathLib[32],
	deathAnim[32],
	Float:deathDelta,
	deathLoop,
	deathLockX,
	deathLockY,
	deathFreeze,
	deathTime,
	deathIndex,
	bool:deathForcesync
}
new const arrDeathAnims[][deathLibs] = {
    {"PED", "KO_shot_stom", 4.0, 0, 0, 0, 1, 0, 1207, true},
    {"PED", "KO_shot_front", 4.0, 0, 0, 0, 1, 0, 1206, true},
    {"SWEET", "Sweet_injuredloop", 4.0, 1, 0, 0, 0, 0, 1537, true},
    {"WUZI", "CS_Dead_Guy", 4.1, 0, 1, 1, 1, 0, 1701, true},
    {"CRACK", "crckdeth1", 4.1, 0, 0, 0, 1, 0, 385, true},
    {"CRACK", "crckdeth3", 4.1, 0, 0, 0, 1, 0, 387, true},
    {"CRACK", "crckdeth4", 4.1, 0, 0, 0, 1, 0, 387, true}
};

