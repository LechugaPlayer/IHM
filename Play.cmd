@echo off
cd /d "%~dp0"
if exist "build\godot\Godot_v4.8-stable_win64.exe" (
    start "" "build\godot\Godot_v4.8-stable_win64.exe" --path .
) else (
    echo Extract Godot 4.8 standard Windows x64 into build\godot first.
    pause
)
