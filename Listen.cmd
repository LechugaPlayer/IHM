@echo off
cd /d "%~dp0"
start "" "build\godot\Godot_v4.8-stable_win64.exe" --path . --script tools/listen.gd
