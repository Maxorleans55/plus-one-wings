@echo off
rem Double-click to set up the GitHub organization repository, labels, milestones and issues.
rem Runs as the account signed in to git and the GitHub CLI on this computer.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0bootstrap.ps1" %*
echo.
pause
