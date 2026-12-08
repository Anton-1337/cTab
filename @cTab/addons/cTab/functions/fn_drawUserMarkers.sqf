/*
	Name: cTab_fnc_drawUserMarkers
	
	Author(s):
		Gundy, Riouken

	Description:
		Draw userMarkers held in cTabUserMarkerList to map control
		
		List format:
			Index 0: ARRAY  - marker position
			Index 1: STRING - path to marker icon
			Index 2: STRING - path to marker size icon
			Index 3: STRING - direction of reported movement
			Index 4: ARRAY  - marker color
			Index 5: STRING - marker time
			Index 6: STRING - text alignment
	
	Parameters:
		0: OBJECT  - Map control to draw BFT icons on
		1: BOOLEAN - Highlight marker under cursor
	
	Returns:
		BOOLEAN - Always TRUE
	
	Example:
		[_ctrlScreen] call cTab_fnc_drawUserMarkers;
*/

params ["_control", "_highlight"];

_playerEncryptionKey = call cTab_fnc_getPlayerEncryptionKey;
_cursorMarkerTransactionId = if (ctrlIDD ctrlParent _control != 1776134 && _highlight) then {[_control, cTabMapCursorPos] call cTab_fnc_findUserMarker} else {-1};

// Read the latest synced array every frame the map is visible
{
	// ["c",0,[[2455,1459.73],1,2,4,"12:00",wpl]]
	_x params ["_encryptionKey", "_transactionId", "_markerData"];
	
	if (_encryptionKey == _playerEncryptionKey) then {
		// [0,[2466.54,1482.82],2,3,2,"12:00",wpl]
		_translatedUserMarker = [_markerData, (_cursorMarkerTransactionId == _transactionId)] call cTab_fnc_translateUserMarker;

		// [[2451.02,1484.02],"\A3\ui_f\data\map\markers\nato\o_mech_inf.paa","\A3\ui_f\data\map\markers\nato\group_1.paa",45,[0.5,0,0,1],"12:00","left"]
		_translatedUserMarker params ["_pos", "_texture1", "_texture2", "_dir", "_colour", "_text", "_align"];
		
		// Draw the custom icon
		_control drawIcon [_texture1, _colour, _pos, cTabIconSize, cTabIconSize, 0, _text, 0, cTabTxtSize, "TahomaB", _align];
		
		if (_texture2 != "") then {
			_control drawIcon [_texture2, _colour, _pos, cTabGroupOverlayIconSize, cTabGroupOverlayIconSize, 0, "", 0, cTabTxtSize, "TahomaB", "right"];
		};
		
		if (_dir < 360) then {
			_arrowLength = cTabUserMarkerArrowSize * ctrlMapScale _control;
			_secondPos = [_pos, _arrowLength, _dir] call BIS_fnc_relPos;
			_control drawArrow [_pos, _secondPos, _colour];
		};
	};
} forEach cTab_UserMarkers;

// Draw player cursor position while drawing
if (player getVariable ["cTab_MapDrawing_isDrawing", false]) then {
    _control drawIcon ["\A3\ui_f\data\map\markers\military\dot_CA.paa", cTabTADhighlightColour, player getVariable ["cTab_MapDrawing_cursorPos", [0,0]], cTabIconSize, cTabIconSize, 0, "", 0, cTabTxtSize, "TahomaB", "center"];
};

true
