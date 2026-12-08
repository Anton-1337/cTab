/*
 	Name: cTab_fnc_findUserMarker
 	
 	Author(s):
		Gundy, Riouken

 	Description:
		Find user placed marker at provided position

	Parameters:
		0: OBJECT - Map control we took the position from
		1: ARRAY  - Position to look for marker
 	
 	Returns:
		INTEGER - Index of user marker, if not found -1
 	
 	Example:
		_markerIndex = [_ctrlScreen,[0,0]] call cTab_fnc_findUserMarker;
*/

params ["_ctrl", "_searchPos"];

private _return = -1;

private _playerEncryptionKey = call cTab_fnc_getPlayerEncryptionKey;

// figure out radius around cursor box based on map zoom and scale
private _targetRadius = cTabIconSize * 2 * (ctrlMapScale _ctrl) * cTabMapScaleFactor;
private _maxDistance = _searchPos distanceSqr [(_searchPos select 0) + _targetRadius,(_searchPos select 1) + _targetRadius];

// find closest user marker within _maxDistance
{
	// _x: ["c",0,[[2431.9,1466.1],1,2,2,"12:00",wpl]]
	_x params ["_encryptionKey", "_transactionId", "_markerData"];

	if (_encryptionKey == _playerEncryptionKey) then {
		_distance = _searchPos distanceSqr (_markerData select 0);

		if (_distance <= _maxDistance) then {
			_return = _transactionId;

			break;
		};
	};
} forEach cTab_UserMarkers;

_return
