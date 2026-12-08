params ["_encryptionKey", "_transactionId"];

{
	// _x: ["c",0,[[2435.89,1473.67],1,2,2,"12:00",wpl]]
	_x params ["_lineEncryptionKey", "_lineTransactionId"];
	
	if ((_lineEncryptionKey == _encryptionKey) && (_lineTransactionId == _transactionId)) then {
		cTab_UserLines deleteAt _forEachIndex;
		
		break;
	};
} forEach cTab_UserLines;

true
