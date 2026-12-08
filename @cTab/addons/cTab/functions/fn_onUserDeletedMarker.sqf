params ["_encryptionKey", "_transactionId"];

{
	// _x: ["c",0,[[2435.89,1473.67],1,2,2,"12:00",wpl]]
	_x params ["_markerEncryptionKey", "_markerTransactionId"];
	
	if ((_markerEncryptionKey == _encryptionKey) && (_markerTransactionId == _transactionId)) then {
		cTab_UserMarkers deleteAt _forEachIndex;
		
		break;
	};
} forEach cTab_UserMarkers;

true
