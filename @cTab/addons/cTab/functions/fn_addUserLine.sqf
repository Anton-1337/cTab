/*
	Name: cTab_fnc_addUserLine
	
	Author(s):
		Gundy
	
	Description:
		Add a new user line to the list and broadcast it. This function is called on the server.
	
	Parameters:
		0: STRING  - Encryption Key for this line
		1: INTEGER - Transaction ID
		2: INTEGER - Color
		3: INTEGER - Thickness
		4: ARRAY   - Strokes
	
	Returns:
		BOOLEAN - Always TRUE
	
	Example:
		["bluefor",21,[0,1,1,1],16,[[1714.35,5716.82],[1713.12,5720.65]]] call cTab_fnc_addUserLine;
*/

params ["_encryptionKey", "_transactionId", "_color", "_thickness", "_strokes"];

// If received on the server
if (isServer) exitWith {
	// Increase transaction ID
	cTab_userLinesTransactionId = cTab_userLinesTransactionId + 1;
	_transactionId = cTab_userLinesTransactionId;

	// Store on server
	cTab_UserLines pushBack [_encryptionKey, _transactionId, _color, _thickness, _strokes];
	
	// Send the new line to all connected clients. Support local play for easy testing.
	private _target = [0, -2] select isDedicated;
	[_encryptionKey, _transactionId, _color, _thickness, _strokes] remoteExec ["cTab_fnc_onUserAddedLine", _target, false];
};

// Client sends request to server
if (hasInterface) then {
	[_encryptionKey, _transactionId, _color, _thickness, _strokes] remoteExec ["cTab_fnc_addUserLine", 2, false];
};

true
