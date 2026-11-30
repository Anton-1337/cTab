if (isRemoteExecuted) then {
	// Send the server's master list to the calling client
	[(missionNamespace getVariable ["cTab_UserLines", []])] remoteExec ["cTab_fnc_syncUserLines", remoteExecutedOwner];
};
