@echo off
rem Forwards to `zig c++` mirroring the POSIX shim: drops TDLib's
rem -Wl,--exclude-libs,ALL (other -Wl options preserved) and adds
rem TD_SYSROOT SDK search paths when set. Note: the POSIX shim
rem also adds a per-arch -isystem dir; this launcher adds the
rem base sysroot paths only.
setlocal EnableDelayedExpansion
set "args="
:loop
if "%~1"=="" goto run
set "a=%~1"
if not "%a:~0,4%"=="-Wl," goto checkbare
set "rest=!a:~4!"
set "rest=!rest:--exclude-libs,ALL,=!"
set "rest=!rest:--exclude-libs,ALL=!"
if not defined rest goto next
if "!rest:~-1!"=="," set "rest=!rest:~0,-1!"
if defined rest set "args=!args! "-Wl,!rest!""
goto next
:checkbare
if "%a%"=="--exclude-libs" goto skipnext
if "%a:~0,15%"=="--exclude-libs=" goto next
set "args=!args! "!a!""
goto next
:skipnext
shift
:next
shift
goto loop
:run
if defined TD_SYSROOT set "args=-isysroot "%TD_SYSROOT%" -isystem "%TD_SYSROOT%/usr/include" !args!
zig c++ !args!
endlocal
