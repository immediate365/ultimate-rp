#include <YSI_Coding\y_hooks>
#define LS_ELEVATOR_SPEED      (5.0)   // Movement speed of the elevator.
#define LS_DOORS_SPEED         (5.0)   // Movement speed of the doors.
#define LS_ELEVATOR_WAIT_TIME  (5000)  // Time in ms that the elevator will wait in each floor before continuing with the queue.
									// Be sure to give enough time for doors to open.

#define LS_DIALOG_ID           (874)

// Private:
#define LS_X_DOOR_CLOSED       (1786.627685)
#define LS_X_DOOR_R_OPENED     (1785.027685)
#define LS_X_DOOR_L_OPENED     (1788.227685)
#define LS_GROUND_Z_COORD      (14.511476)
#define LS_ELEVATOR_OFFSET     (0.059523)

/* ------------------
// Constants:
-------------------*/
static LS_FloorNames[21][] =
{
	"Ground Floor",
	"First Floor",
	"Second Floor",
	"Third Floor",
	"Fourth Floor",
	"Fifth Floor",
	"Sixth Floor",
	"Seventh Floor",
	"Eighth Floor",
	"Ninth Floor",
	"Tenth Floor",
	"Eleventh Floor",
	"Twelfth Floor",
	"Thirteenth Floor",
	"Fourteenth Floor",
	"Fifteenth Floor",
	"Sixteenth Floor",
	"Seventeenth Floor",
	"Eighteenth Floor",
	"Nineteenth Floor",
	"Penthouse"
};

static Float:LS_FloorZOffsets[21] =
{
    0.0,		// 0.0,
    8.5479,		// 8.5479,
    13.99945,   // 8.5479 + (5.45155 * 1.0),
    19.45100,   // 8.5479 + (5.45155 * 2.0),
    24.90255,   // 8.5479 + (5.45155 * 3.0),
    30.35410,   // 8.5479 + (5.45155 * 4.0),
    35.80565,   // 8.5479 + (5.45155 * 5.0),
    41.25720,   // 8.5479 + (5.45155 * 6.0),
    46.70875,   // 8.5479 + (5.45155 * 7.0),
    52.16030,   // 8.5479 + (5.45155 * 8.0),
    57.61185,   // 8.5479 + (5.45155 * 9.0),
    63.06340,   // 8.5479 + (5.45155 * 10.0),
    68.51495,   // 8.5479 + (5.45155 * 11.0),
    73.96650,   // 8.5479 + (5.45155 * 12.0),
    79.41805,   // 8.5479 + (5.45155 * 13.0),
    84.86960,   // 8.5479 + (5.45155 * 14.0),
    90.32115,   // 8.5479 + (5.45155 * 15.0),
    95.77270,   // 8.5479 + (5.45155 * 16.0),
    101.22425,  // 8.5479 + (5.45155 * 17.0),
    106.67580,	// 8.5479 + (5.45155 * 18.0),
    112.12735	// 8.5479 + (5.45155 * 19.0)
};

/* ------------------
// Variables:
-------------------*/
new LS_Obj_Elevator, LS_Obj_ElevatorDoors[2],
	LS_Obj_FloorDoors[21][2];

new Text3D:LS_Label_Elevator, Text3D:LS_Label_Floors[21];

#define LS_ELEVATOR_STATE_IDLE     (0)
#define LS_ELEVATOR_STATE_WAITING  (1)
#define LS_ELEVATOR_STATE_MOVING   (2)

new LS_ElevatorState,
	LS_ElevatorFloor;  // If Idle or Waiting, this is the current floor. If Moving, the floor it's moving to.

#define INVALID_FLOOR           (-1)

new LS_ElevatorQueue[21],  	// Floors in queue.
	LS_FloorRequestedBy[21];   // LS_FloorRequestedBy[floor_id] = playerid; - Points out who requested which floor.

new LS_ElevatorBoostTimer;     // Timer that makes the elevator move faster after players start surfing the object.

/* ------------------
*  Function forwards:
-------------------*/
// Public:
forward LS_CallElevator(playerid, floorid);    // You can use INVALID_PLAYER_ID too.
forward LS_ShowElevatorDialog(playerid);

// Private:
forward LS_Elevator_Initialize();
forward LS_Elevator_Destroy();

forward LS_Elevator_OpenDoors();
forward LS_Elevator_CloseDoors();
forward LS_Floor_OpenDoors(floorid);
forward LS_Floor_CloseDoors(floorid);

forward LS_Elevator_MoveToFloor(floorid);
forward LS_Elevator_Boost(floorid);        	// Increases the elevator speed until it reaches 'floorid'.
forward LS_Elevator_TurnToIdle();

forward LS_ReadNextFloorInQueue();
forward LS_RemoveFirstQueueFloor();
forward LS_AddFloorToQueue(floorid);
forward LS_IsFloorInQueue(floorid);
forward LS_ResetLS_ElevatorQueue();

forward LS_DidPlayerRequestElevator(playerid);

forward Float:LS_GetElevatorZCoordForFloor(floorid);
forward Float:LS_GetDoorsZCoordForFloor(floorid);

// ------------------------ Callbacks ------------------------

hook OnGameModeInit()
{
	LS_ResetLS_ElevatorQueue();
	LS_Elevator_Initialize();

	return 1;
}

hook OnGameModeExit()
{
	LS_Elevator_Destroy();

	return 1;
}

hook OnObjectMoved(objectid)
{
    new Float:x, Float:y, Float:z;
	for(new i; i < sizeof(LS_Obj_FloorDoors); i ++)
	{
		if(objectid == LS_Obj_FloorDoors[i][0])
		{
		    GetObjectPos(LS_Obj_FloorDoors[i][0], x, y, z);

		    if(x < LS_X_DOOR_L_OPENED - 0.5)   // Some floor doors have shut, move the elevator to next floor in queue:
		    {
				LS_Elevator_MoveToFloor(LS_ElevatorQueue[0]);
				LS_RemoveFirstQueueFloor();
			}
		}
	}

	if(objectid == LS_Obj_Elevator)   // The elevator reached the specified floor.
	{
	    KillTimer(LS_ElevatorBoostTimer);  // Kills the timer, in case the elevator reached the floor before boost.

	    LS_FloorRequestedBy[LS_ElevatorFloor] = INVALID_PLAYER_ID;

	    LS_Elevator_OpenDoors();
	    LS_Floor_OpenDoors(LS_ElevatorFloor);

	    GetObjectPos(LS_Obj_Elevator, x, y, z);
	    LS_Label_Elevator	= Create3DTextLabel("{CCCCCC}Press '{FFFFFF}~k~~CONVERSATION_YES~{CCCCCC}' to use elevator", 0xCCCCCCAA, 1784.9822, -1302.0426, z - 0.9, 4.0, 0, 1);

	    LS_ElevatorState 	= LS_ELEVATOR_STATE_WAITING;
	    SetTimer("LS_Elevator_TurnToIdle", LS_ELEVATOR_WAIT_TIME, 0);
	}

	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if(dialogid == LS_DIALOG_ID)
    {
        if(!response)
            return 0;

        if(LS_FloorRequestedBy[listitem] != INVALID_PLAYER_ID || LS_IsFloorInQueue(listitem))
            GameTextForPlayer(playerid, "~r~The floor is already in the queue", 3500, 4);
		else if(LS_DidPlayerRequestElevator(playerid))
		    GameTextForPlayer(playerid, "~r~You already requested the elevator", 3500, 4);
		else
	        LS_CallElevator(playerid, listitem);

		return 1;
    }

	return 0;
}

hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	if(!IsPlayerInAnyVehicle(playerid) && (newkeys & KEY_YES))
	{
	    new Float:pos[3];
	    GetPlayerPos(playerid, pos[0], pos[1], pos[2]);
	    if(pos[1] < -1301.4 && pos[1] > -1303.2417 && pos[0] < 1786.2131 && pos[0] > 1784.1555)    // He is using the elevator button
	        LS_ShowElevatorDialog(playerid);
		else    // Is he in a floor button?
		{
		    if(pos[1] > -1301.4 && pos[1] < -1299.1447 && pos[0] < 1785.6147 && pos[0] > 1781.9902)
		    {
		        // He is most likely using it, check floor:
				new i=20;
				while(pos[2] < LS_GetDoorsZCoordForFloor(i) + 3.5 && i > 0)
				    i --;

				if(i == 0 && pos[2] < LS_GetDoorsZCoordForFloor(0) + 2.0)
				    i = -1;

				if(i <= 19)
				{
					LS_CallElevator(playerid, i + 1);
					GameTextForPlayer(playerid, "~r~Elevator called", 3500, 4);
				}
		    }
		}
	}

	return 1;
}

// ------------------------ Functions ------------------------
stock LS_Elevator_Initialize()
{
	// Initializes the elevator.

	LS_Obj_Elevator 			= CreateObject(18755, 1786.678100, -1303.459472, LS_GROUND_Z_COORD + LS_ELEVATOR_OFFSET, 0.000000, 0.000000, 270.000000);
	LS_Obj_ElevatorDoors[0] 	= CreateObject(18757, LS_X_DOOR_CLOSED, -1303.459472, LS_GROUND_Z_COORD, 0.000000, 0.000000, 270.000000);
	LS_Obj_ElevatorDoors[1] 	= CreateObject(18756, LS_X_DOOR_CLOSED, -1303.459472, LS_GROUND_Z_COORD, 0.000000, 0.000000, 270.000000);

	LS_Label_Elevator          = Create3DTextLabel("{CCCCCC}Press '{FFFFFF}~k~~CONVERSATION_YES~{CCCCCC}' to use elevator", 0xCCCCCCAA, 1784.9822, -1302.0426, 13.6491, 4.0, 0, 1);

	new string[128],
		Float:z;

	for(new i; i < sizeof(LS_Obj_FloorDoors); i ++)
	{
	    LS_Obj_FloorDoors[i][0] 	= CreateObject(18757, LS_X_DOOR_CLOSED, -1303.171142, LS_GetDoorsZCoordForFloor(i), 0.000000, 0.000000, 270.000000);
		LS_Obj_FloorDoors[i][1] 	= CreateObject(18756, LS_X_DOOR_CLOSED, -1303.171142, LS_GetDoorsZCoordForFloor(i), 0.000000, 0.000000, 270.000000);

		format(string, sizeof(string), "{CCCCCC}[%s]\n{CCCCCC}Press '{FFFFFF}~k~~CONVERSATION_YES~{CCCCCC}' to call", LS_FloorNames[i]);

		if(i == 0)
		    z = 13.4713;
		else
		    z = 13.4713 + 8.7396 + ((i-1) * 5.45155);

		LS_Label_Floors[i]         = Create3DTextLabel(string, 0xCCCCCCAA, 1783.9799, -1300.7660, z, 10.5, 0, 1);
		// LS_Label_Elevator, Text3D:LS_Label_Floors[21];
	}

	// Open ground floor doors:
	LS_Floor_OpenDoors(0);
	LS_Elevator_OpenDoors();

	return 1;
}

stock LS_Elevator_Destroy()
{
	// Destroys the elevator.

	DestroyObject(LS_Obj_Elevator);
	DestroyObject(LS_Obj_ElevatorDoors[0]);
	DestroyObject(LS_Obj_ElevatorDoors[1]);
	Delete3DTextLabel(LS_Label_Elevator);

	for(new i; i < sizeof(LS_Obj_FloorDoors); i ++)
	{
	    DestroyObject(LS_Obj_FloorDoors[i][0]);
		DestroyObject(LS_Obj_FloorDoors[i][1]);
		Delete3DTextLabel(LS_Label_Floors[i]);
	}

	return 1;
}

stock LS_Elevator_OpenDoors()
{
	// Opens the elevator's doors.

	new Float:x, Float:y, Float:z;

	GetObjectPos(LS_Obj_ElevatorDoors[0], x, y, z);
	MoveObject(LS_Obj_ElevatorDoors[0], LS_X_DOOR_L_OPENED, y, z, LS_DOORS_SPEED);
	MoveObject(LS_Obj_ElevatorDoors[1], LS_X_DOOR_R_OPENED, y, z, LS_DOORS_SPEED);

	return 1;
}

stock LS_Elevator_CloseDoors()
{
    // Closes the elevator's doors.

    if(LS_ElevatorState == LS_ELEVATOR_STATE_MOVING)
	    return 0;

    new Float:x, Float:y, Float:z;

	GetObjectPos(LS_Obj_ElevatorDoors[0], x, y, z);
	MoveObject(LS_Obj_ElevatorDoors[0], LS_X_DOOR_CLOSED, y, z, LS_DOORS_SPEED);
	MoveObject(LS_Obj_ElevatorDoors[1], LS_X_DOOR_CLOSED, y, z, LS_DOORS_SPEED);

	return 1;
}

stock LS_Floor_OpenDoors(floorid)
{
    // Opens the doors at the specified floor.

    MoveObject(LS_Obj_FloorDoors[floorid][0], LS_X_DOOR_L_OPENED, -1303.171142, LS_GetDoorsZCoordForFloor(floorid), LS_DOORS_SPEED);
	MoveObject(LS_Obj_FloorDoors[floorid][1], LS_X_DOOR_R_OPENED, -1303.171142, LS_GetDoorsZCoordForFloor(floorid), LS_DOORS_SPEED);
	
	PlaySoundForPlayersInRange(6401, 50.0, LS_X_DOOR_CLOSED, -1303.171142, LS_GetDoorsZCoordForFloor(floorid) + 5.0);

	return 1;
}

stock LS_Floor_CloseDoors(floorid)
{
    // Closes the doors at the specified floor.

    MoveObject(LS_Obj_FloorDoors[floorid][0], LS_X_DOOR_CLOSED, -1303.171142, LS_GetDoorsZCoordForFloor(floorid), LS_DOORS_SPEED);
	MoveObject(LS_Obj_FloorDoors[floorid][1], LS_X_DOOR_CLOSED, -1303.171142, LS_GetDoorsZCoordForFloor(floorid), LS_DOORS_SPEED);
	
	PlaySoundForPlayersInRange(6401, 50.0, LS_X_DOOR_CLOSED, -1303.171142, LS_GetDoorsZCoordForFloor(floorid) + 5.0);

	return 1;
}

stock LS_Elevator_MoveToFloor(floorid)
{
	// Moves the elevator to specified floor (doors are meant to be already closed).

	LS_ElevatorState = LS_ELEVATOR_STATE_MOVING;
	LS_ElevatorFloor = floorid;

	// Move the elevator slowly, to give time to clients to sync the object surfing. Then, boost it up:
	MoveObject(LS_Obj_Elevator, 1786.678100, -1303.459472, LS_GetElevatorZCoordForFloor(floorid), 0.25);
    MoveObject(LS_Obj_ElevatorDoors[0], LS_X_DOOR_CLOSED, -1303.459472, LS_GetDoorsZCoordForFloor(floorid), 0.25);
    MoveObject(LS_Obj_ElevatorDoors[1], LS_X_DOOR_CLOSED, -1303.459472, LS_GetDoorsZCoordForFloor(floorid), 0.25);
    Delete3DTextLabel(LS_Label_Elevator);

	LS_ElevatorBoostTimer = SetTimerEx("LS_Elevator_Boost", 2000, 0, "i", floorid);

	return 1;
}

public LS_Elevator_Boost(floorid)
{
	// Increases the elevator's speed until it reaches 'floorid'
	StopObject(LS_Obj_Elevator);
	StopObject(LS_Obj_ElevatorDoors[0]);
	StopObject(LS_Obj_ElevatorDoors[1]);
	
	MoveObject(LS_Obj_Elevator, 1786.678100, -1303.459472, LS_GetElevatorZCoordForFloor(floorid), LS_ELEVATOR_SPEED);
    MoveObject(LS_Obj_ElevatorDoors[0], LS_X_DOOR_CLOSED, -1303.459472, LS_GetDoorsZCoordForFloor(floorid), LS_ELEVATOR_SPEED);
    MoveObject(LS_Obj_ElevatorDoors[1], LS_X_DOOR_CLOSED, -1303.459472, LS_GetDoorsZCoordForFloor(floorid), LS_ELEVATOR_SPEED);

	return 1;
}

public LS_Elevator_TurnToIdle()
{
	LS_ElevatorState = LS_ELEVATOR_STATE_IDLE;
	LS_ReadNextFloorInQueue();

	return 1;
}

stock LS_RemoveFirstQueueFloor()
{
	// Removes the data in LS_ElevatorQueue[0], and reorders the queue accordingly.

	for(new i; i < sizeof(LS_ElevatorQueue) - 1; i ++)
	    LS_ElevatorQueue[i] = LS_ElevatorQueue[i + 1];

	LS_ElevatorQueue[sizeof(LS_ElevatorQueue) - 1] = INVALID_FLOOR;

	return 1;
}

stock LS_AddFloorToQueue(floorid)
{
 	// Adds 'floorid' at the end of the queue.

	// Scan for the first empty space:
	new slot = -1;
	for(new i; i < sizeof(LS_ElevatorQueue); i ++)
	{
	    if(LS_ElevatorQueue[i] == INVALID_FLOOR)
	    {
	        slot = i;
	        break;
	    }
	}

	if(slot != -1)
	{
	    LS_ElevatorQueue[slot] = floorid;

     	// If needed, move the elevator.
	    if(LS_ElevatorState == LS_ELEVATOR_STATE_IDLE)
	        LS_ReadNextFloorInQueue();

	    return 1;
	}

	return 0;
}

stock LS_ResetLS_ElevatorQueue()
{
	// Resets the queue.

	for(new i; i < sizeof(LS_ElevatorQueue); i ++)
	{
	    LS_ElevatorQueue[i] 	= INVALID_FLOOR;
	    LS_FloorRequestedBy[i] = INVALID_PLAYER_ID;
	}

	return 1;
}

stock LS_IsFloorInQueue(floorid)
{
	// Checks if the specified floor is currently part of the queue.

	for(new i; i < sizeof(LS_ElevatorQueue); i ++)
	    if(LS_ElevatorQueue[i] == floorid)
	        return 1;

	return 0;
}

stock LS_ReadNextFloorInQueue()
{
	// Reads the next floor in the queue, closes doors, and goes to it.

	if(LS_ElevatorState != LS_ELEVATOR_STATE_IDLE || LS_ElevatorQueue[0] == INVALID_FLOOR)
	    return 0;

	LS_Elevator_CloseDoors();
	LS_Floor_CloseDoors(LS_ElevatorFloor);

	return 1;
}

stock LS_DidPlayerRequestElevator(playerid)
{
	for(new i; i < sizeof(LS_FloorRequestedBy); i ++)
	    if(LS_FloorRequestedBy[i] == playerid)
	        return 1;

	return 0;
}

stock LS_ShowElevatorDialog(playerid)
{
	new string[512];
	for(new i; i < sizeof(LS_ElevatorQueue); i ++)
	{
	    if(LS_FloorRequestedBy[i] != INVALID_PLAYER_ID)
	        strcat(string, "{FF0000}");

	    strcat(string, LS_FloorNames[i]);
	    strcat(string, "\n");
	}

	ShowPlayerDialog(playerid, LS_DIALOG_ID, DIALOG_STYLE_LIST, "Elevator", string, "Accept", "Cancel");

	return 1;
}

stock LS_CallElevator(playerid, floorid)
{
	// Calls the elevator (also used with the elevator dialog).

	if(LS_FloorRequestedBy[floorid] != INVALID_PLAYER_ID || LS_IsFloorInQueue(floorid))
	    return 0;

	LS_FloorRequestedBy[floorid] = playerid;
	LS_AddFloorToQueue(floorid);

	return 1;
}

stock Float:LS_GetElevatorZCoordForFloor(floorid)
    return (LS_GROUND_Z_COORD + LS_FloorZOffsets[floorid] + LS_ELEVATOR_OFFSET); // A small offset for the elevator object itself.

stock Float:LS_GetDoorsZCoordForFloor(floorid)
	return (LS_GROUND_Z_COORD + LS_FloorZOffsets[floorid]);
