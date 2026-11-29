/*
	Name: cTab_fnc_deleteUserLine
	
	Author(s):
		Gundy

	Description:
		Delete user placed line at provided index and broadcast the result. This function is called on the server.

	Parameters:
		0: STRING  - Encryption Key for this line
		1: INTEGER - Transaction ID
	
	Returns:
		BOOLEAN - TRUE
	
	Example:
		["bluefor", 5] call cTab_fnc_deleteUserLine;
*/

params ["_encryptionKey", "_transactionId"];

// If received on the server
if (isServer) exitWith {
	{
		_x params ["_lineEncryptionKey", "_lineTransactionId"];

		if ((_lineEncryptionKey == _encryptionKey) && (_lineTransactionId == _transactionId)) exitWith {
			cTab_UserLines deleteAt _forEachIndex;

			// Send the new line to all connected clients. Support local play for easy testing.
			private _target = [0, -2] select isDedicated;
			[_encryptionKey, _transactionId] remoteExec ["cTab_fnc_onUserDeletedLine", _target, false];

			break;
		};
	} forEach cTab_UserLines;
};

// If received on a client, to be sent to the server
if (hasInterface) then {
	[_encryptionKey, _transactionId] remoteExec ["cTab_fnc_deleteUserLine", 2];
};

true
