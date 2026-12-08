/*
 	Name: cTab_fnc_findUserLine
 	
 	Author(s):
		Gundy, Riouken

 	Description:
		Find user placed line

	Parameters:
		0: OBJECT - Map control we took the position from (mouse cursor position is used)
 	
 	Returns:
		INTEGER - Transaction ID of user line, if not found -1
 	
 	Example:
		_markerIndex = [_ctrlScreen] call cTab_fnc_findUserLine;
*/

params ["_ctrl"];

private _return = -1;

private _playerEncryptionKey = call cTab_fnc_getPlayerEncryptionKey;

private _searchPos = _ctrl ctrlMapScreenToWorld getMousePosition;

// figure out radius around cursor box based on map zoom and scale
private _targetRadius = cTabIconSize * (ctrlMapScale _ctrl) * cTabMapScaleFactor;
private _maxDistance = _searchPos distanceSqr [(_searchPos select 0) + _targetRadius,(_searchPos select 1) + _targetRadius];

{
	_x params ["_encryptionKey", "_transactionId", "_color", "_thickness", "_strokes"];

	if (_encryptionKey == _playerEncryptionKey) then {
		{
			_x params ["_xPos", "_yPos"];

			// figure out radius around cursor box based on map zoom and scale
			private _distance = _searchPos distanceSqr [_xPos, _yPos];
			
			if (_distance <= _maxDistance) then {
				_return = _transactionId;

				break;
			};
		} forEach _strokes;
	};

	if (_return > -1) then { break; };
} forEach cTab_UserLines;

_return
