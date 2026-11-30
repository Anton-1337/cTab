if (isRemoteExecuted) then {
	// Send the server's master list to the calling client
	[(missionNamespace getVariable ["cTab_UserMarkers", []])] remoteExec ["cTab_fnc_syncUserMarkers", remoteExecutedOwner];
};
