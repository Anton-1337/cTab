/*
	Name: cTab_fnc_deleteUserMarker
	
	Author(s):
		Gundy

	Description:
		Delete user placed marker at provided index and broadcast the result. This function is called on the server.

	Parameters:
		0: STRING  - Encryption Key for this marker
		1: INTEGER - Transaction ID of marker to delete
	Optional:
		2: INTEGER - Transaction ID
	
	Returns:
		BOOLEAN - TRUE
	
	Example:
		["bluefor", 5] call cTab_fnc_deleteUserMarker;
*/

params ["_encryptionKey","_transactionId"];

// If received on the server
if (isServer) exitWith {
	{
		// _x: ["c",0,[[2435.89,1473.67],1,2,2,"12:00",wpl]]
		_x params ["_markerEncryptionKey", "_markerTransactionId"];
		
		if ((_markerEncryptionKey == _encryptionKey) && (_markerTransactionId == _transactionId)) exitWith {
			cTab_UserMarkers deleteAt _forEachIndex;

			// Send the new line to all connected clients. Support local play for easy testing.
			private _target = [0, -2] select isDedicated;
			[_encryptionKey, _transactionId] remoteExec ["cTab_fnc_onUserDeletedMarker", _target, false];
			
			break;
		};
	} forEach cTab_UserMarkers;
};

// If received on a client, to be sent to the server
if (hasInterface) then {
	[_encryptionKey, _transactionId] remoteExec ["cTab_fnc_deleteUserMarker", 2];
};

true
