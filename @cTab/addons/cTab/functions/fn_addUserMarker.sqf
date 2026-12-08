/*
	Name: cTab_fnc_addUserMarker
	
	Author(s):
		Gundy
	
	Description:
		Add a new user marker to the list and broadcast it. This function is called on the server.
	
	Parameters:
		0: STRING  - Encryption Key for this marker
		1: ARRAY   - markerData
	Optional:
		2: INTEGER - Transaction ID
	
	Returns:
		BOOLEAN - Always TRUE
	
	Example:
		["bluefor",21,[[1714.35,5716.82],0,0,0,"12:00",player]]call cTab_fnc_addUserMarker;
*/

params ["_encryptionKey", "_transactionId", "_markerData"];

// If received on the server
if (isServer) exitWith {
	// Increase transaction ID
	cTab_userMarkerTransactionId = cTab_userMarkerTransactionId + 1;
	_transactionId = cTab_userMarkerTransactionId;

	// Store on server
	cTab_UserMarkers pushBack [_encryptionKey, _transactionId, _markerData];
	
	// Send the new line to all connected clients. Support local play for easy testing.
	private _target = [0, -2] select isDedicated;
	[_encryptionKey, _transactionId, _markerData] remoteExec ["cTab_fnc_onUserAddedMarker", _target, false];
};

// Client sends request to server
if (hasInterface) then {
	[_encryptionKey, _transactionId, _markerData] remoteExec ["cTab_fnc_addUserMarker", 2, false];
};

true
