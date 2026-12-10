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
		if (count _strokes == 2) then {
			// If player cursor is near the line (anywhere along it), we should return this line's transaction ID
			private _startPos = _strokes select 0;
			private _endPos = _strokes select 1;

			private _sx = _startPos select 0;
			private _sy = _startPos select 1;
			private _ex = _endPos select 0;
			private _ey = _endPos select 1;

			private _dx = _ex - _sx;
			private _dy = _ey - _sy;
			private _lineLenSq = (_dx * _dx) + (_dy * _dy);

			private _closestDistSq = 0;

			if (_lineLenSq > 0) then {
				private _t = (((_searchPos select 0) - _sx) * _dx + ((_searchPos select 1) - _sy) * _dy) / _lineLenSq;

				_t = (_t max 0) min 1;

				private _closestX = _sx + (_dx * _t);
				private _closestY = _sy + (_dy * _t);

				_closestDistSq = _searchPos distanceSqr [_closestX, _closestY];
			} else {
				_closestDistSq = _searchPos distanceSqr [_sx, _sy];
			};

			if (_closestDistSq <= _maxDistance) then {
				_return = _transactionId;

				break;
			};
		} else {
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
	};

	if (_return > -1) then { break; };
} forEach cTab_UserLines;

_return
