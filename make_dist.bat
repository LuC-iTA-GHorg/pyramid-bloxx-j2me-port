@echo off
rem Collects in dist\ everything needed to play (run build.bat first): pyramidbloxx.exe, SDL2.dll and your JAR.
setlocal
set "GAME_ROOT=%~dp0."
set "GAME_NAME=pyramidbloxx"
set "GAME_TITLE=Pyramid Bloxx"
call "%~dp0engine\tools\make_dist.bat"
exit /b %ERRORLEVEL%
