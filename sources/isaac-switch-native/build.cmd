@echo off
rem One-click build of the Isaac aarch64 Linux port (dArkOS / ArkOS / PortMaster).
rem
rem   build.cmd
rem   build.cmd --game "D:\SteamLibrary\steamapps\common\The Binding of Isaac Rebirth"
rem   build.cmd --game "..." --dist D:\out --check-only
rem
rem The game folder must contain isaac-ng.exe.unpacked.exe (see BUILDING.md
rem section 2). Everything else -- Python, the Python packages, Zig, Git and
rem GNU patch, the upstream sources, Lua and the arm64 libraries -- is fetched
rem into .tools on the first run and reused after that.
setlocal
set "ROOT=%~dp0"
if not "%ISAAC_TOOLS%"=="" (set "TOOLS=%ISAAC_TOOLS%") else (set "TOOLS=%ROOT%.tools")

if not exist "%TOOLS%\python\python.exe" (
  echo Fetching the pinned Python runtime...
  powershell -NoProfile -ExecutionPolicy Bypass -File "%ROOT%tools\bootstrap_python.ps1" -Tools "%TOOLS%"
  if errorlevel 1 (set "RC=1" & goto failed)
)

"%TOOLS%\python\python.exe" "%ROOT%tools\build_port.py" --tools "%TOOLS%" %*
set "RC=%ERRORLEVEL%"
if not "%RC%"=="0" goto failed
exit /b 0

:failed
if not defined RC set "RC=1"
echo.
echo The build stopped. The message above says why.
if not defined ISAAC_NO_PAUSE pause
exit /b %RC%
