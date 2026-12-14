@echo off
REM Starts Claude Code with the VisionClaude channel so your iPhone / Meta glasses can talk to it.
REM Safe mode: Claude may reply to the phone without asking; every other action still asks you first.
cd /d "%~dp0"
title VisionClaude
echo.
echo  VisionClaude: starting Claude Code with the phone channel...
echo  Dashboard (token + PC address): http://localhost:18790
echo  Leave this window open while you use the app. Close it to stop.
echo.
claude --dangerously-load-development-channels "server:visionclaude"
if errorlevel 1 pause
