params ["_player", "_didJIP"];

if (_didJIP) then {
	if ((count cTab_UserLines) > 0) then {
		// Send the current user line list to the player who just joined in progress
		[cTab_UserLines] remoteExec ["cTab_fnc_syncUserLines", _player];
	};
	
	if ((count cTab_UserMarkers) > 0) then {
		// Send the current user marker list to the player who just joined in progress
		[cTab_UserMarkers] remoteExec ["cTab_fnc_syncUserMarkers", _player];
	};
};
