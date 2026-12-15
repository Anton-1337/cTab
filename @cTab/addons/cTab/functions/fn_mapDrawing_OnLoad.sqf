#include "\a3\ui_f\hpp\defineDIKCodes.inc"

params ["_control"];

player setVariable ["cTab_MapDrawing_isDrawing", false];
player setVariable ["cTab_MapDrawing_isStraight", false];
player setVariable ["cTab_MapDrawing_cursorPos", [0,0]];
player setVariable ["cTab_MapDrawing_currentStroke", []];

_control ctrlAddEventHandler ["MouseButtonDown", {
    params ["_control", "_button", "_xPos", "_yPos", "_shift", "_ctrl", "_alt"];

    if (_button != 0 || !_ctrl) exitWith {}; // Ctrl + left click only

    private _worldPos = _control ctrlMapScreenToWorld [_xPos, _yPos];

    player setVariable ["cTab_MapDrawing_isDrawing", true];

    if (_ctrl && _shift) then {
      player setVariable ["cTab_MapDrawing_isStraight", true];
    };

    player setVariable ["cTab_MapDrawing_cursorPos", _worldPos];
    player setVariable ["cTab_MapDrawing_currentStroke", [_worldPos]];
}];

_control ctrlAddEventHandler ["MouseMoving", {
    params ["_control", "_xPos", "_yPos"];

    if !(player getVariable ["cTab_MapDrawing_isDrawing", false]) exitWith {};
    
    private _worldPos = _control ctrlMapScreenToWorld [_xPos, _yPos];

    player setVariable ["cTab_MapDrawing_cursorPos", _worldPos];

    if (player getVariable ["cTab_MapDrawing_isStraight", false]) exitWith {};

    private _stroke = player getVariable ["cTab_MapDrawing_currentStroke", []];
    
    // Distance threshold to prevent creating many redundant points
    private _targetRadius = ((ctrlMapScale _control) * cTabMapScaleFactor * 2);
    private _minDistance = _worldPos distanceSqr [((_worldPos select 0) + _targetRadius), ((_worldPos select 1) + _targetRadius)];

    if ((_stroke select (count _stroke - 1)) distance2D _worldPos >= _minDistance) then {
        _stroke pushBack _worldPos;
    };
}];

_control ctrlAddEventHandler ["MouseButtonUp", {
    params ["_control", "_button", "_xPos", "_yPos"];

    if (_button != 0) exitWith {};

    if !(player getVariable ["cTab_MapDrawing_isDrawing", false]) exitWith {};

    private _stroke = player getVariable ["cTab_MapDrawing_currentStroke", []];

    if (player getVariable ["cTab_MapDrawing_isStraight", false]) then {
      private _worldPos = _control ctrlMapScreenToWorld [_xPos, _yPos];
      _stroke pushBack _worldPos;
    };

    player setVariable ["cTab_MapDrawing_isDrawing", false];
    player setVariable ["cTab_MapDrawing_isStraight", false];

    if (count _stroke > 1) then {
        [call cTab_fnc_getPlayerEncryptionKey, -1, cTabDropdownSelectedMapDrawingColor, cTabDropdownSelectedMapDrawingThickness, _stroke] call cTab_fnc_addUserLine;
    };

    player setVariable ["cTab_MapDrawing_cursorPos", [0,0]];
    player setVariable ["cTab_MapDrawing_currentStroke", []];
}];
