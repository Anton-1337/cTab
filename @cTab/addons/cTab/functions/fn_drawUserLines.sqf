/*
	Name: cTab_fnc_drawUserLines
	
	Author(s):
		Gundy, Riouken

	Description:
		Draw userLines held in cTabUserLines to map control
		
		List format:
			Index 0: STRING - encryption key
			Index 1: NUMBER - transaction ID
			Index 2: ARRAY  - line color
			Index 3: NUMBER - line thickness
			Index 4: ARRAY  - array of line points
	
	Parameters:
		0: OBJECT  - Map control to draw user lines on
		1: BOOLEAN - Highlight marker under cursor
	
	Returns:
		BOOLEAN - Always TRUE
	
	Example:
		[_ctrlScreen] call cTab_fnc_drawUserLines;
*/

params ["_control", "_highlight"];

private _playerEncryptionKey = call cTab_fnc_getPlayerEncryptionKey;
private _cursorMarkerTransactionId = if (ctrlIDD ctrlParent _control != 1776134 && _highlight) then {[_control] call cTab_fnc_findUserLine} else {-1};

// Read the latest synced array every frame the map is visible
{
	// _x: ["c",0,[0,0,1,1],32,[[2431.51,1502.33],[2432.3,1500.74],[2434.69,1499.54],[2437.48,1497.95],[2440.66,1495.96],[2444.25,1494.77],[2449.02,1492.38]]]
	_x params ["_encryptionKey", "_transactionId", "_color", "_thickness", "_strokes"];

	if (_encryptionKey == _playerEncryptionKey) then {
		for "_i" from 0 to (count _strokes - 2) do {
			_control drawLine [_strokes select _i, _strokes select (_i + 1), if (_transactionId == _cursorMarkerTransactionId) then {cTabTADhighlightColour} else {_color}, _thickness];
		};
	};
} forEach cTab_UserLines;

// Draw player strokes while drawing
if (player getVariable ["cTab_MapDrawing_isDrawing", false]) then {
    private _strokes = player getVariable ["cTab_MapDrawing_currentStroke", []];
	
	if (count _strokes > 0 && player getVariable ["cTab_MapDrawing_isStraight", false]) then {
		_control drawLine [_strokes select 0, player getVariable ["cTab_MapDrawing_cursorPos", [0,0]], cTabDropdownSelectedMapDrawingColor, cTabDropdownSelectedMapDrawingThickness];
	} else {
		if (count _strokes > 1) then {
			for "_i" from 0 to (count _strokes - 2) do {
				_control drawLine [_strokes select _i, _strokes select (_i + 1), cTabDropdownSelectedMapDrawingColor, cTabDropdownSelectedMapDrawingThickness];
			};
		};
	};
};

true
