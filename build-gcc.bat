@REM  This is meant to be in root directory of a C++ projects and assume source file is in src diretory. 
@REM It will compile the source file and any module interface files in the same directory as the source file. 
@REM The output executable will be placed in the same directory as the source file.

@echo off
setlocal enabledelayedexpansion
if "%~1"=="" (
    echo Usage: build-gcc.bat source-file.cpp
    exit /b 1
)
if /I not "%~x1"==".cpp" (
    echo Error: expected a .cpp file, got "%~x1"
    exit /b 1
)

set "GPP=C:\Users\alan\scoop\apps\mingw\current\bin\g++.exe"
set "PATH=C:\Users\alan\scoop\apps\mingw\current\bin;%PATH%"
set "SOURCE=%~1"
set "OUTPUT=%~dpn1.exe"
set "SRC_DIR=%~dp1"

pushd "%SRC_DIR%"

if not exist "std.gcc.o" (
    echo Building GCC std module...
    "%GPP%" -std=c++23 -fmodules -fsearch-include-path -c bits/std.cc -o std.gcc.o
    if errorlevel 1 (
        for /f "delims=" %%s in ('powershell -NoProfile -Command "(Get-ChildItem 'C:\Users\alan\scoop\apps\mingw\current' -Recurse -Filter 'std.cc' | Select-Object -First 1).FullName"') do set "STDCC=%%s"
        if not defined STDCC goto :fail
        "%GPP%" -std=c++23 -fmodules -c "!STDCC!" -o std.gcc.o || goto :fail
    )
)

set "MOD_OBJS="
set "SEEN= "
call :compile_imports "%SOURCE%"
if errorlevel 1 goto :fail

"%GPP%" -std=c++23 -fmodules -g "%SOURCE%" !MOD_OBJS! std.gcc.o -lstdc++exp -o "%OUTPUT%"
if errorlevel 1 goto :fail

"%OUTPUT%"
set "RC=%errorlevel%"
popd
exit /b %RC%

:compile_imports
for /f "usebackq tokens=2" %%m in (`findstr /r /c:"^[ ]*import " "%~1"`) do (
    set "MOD=%%m"
    set "MOD=!MOD:;=!"
    if /I not "!MOD!"=="std" if /I not "!MOD!"=="std.compat" (
        if not "!MOD:~0,1!"=="<" if not "!MOD:~0,1!"=="""" (
            call :build_one "!MOD!"
            if errorlevel 1 exit /b 1
        )
    )
)
exit /b 0

:build_one
set "MNAME=%~1"
set "MFILE="
if exist "%MNAME%.ixx" set "MFILE=%MNAME%.ixx"
if not defined MFILE if exist "%MNAME%.cppm" set "MFILE=%MNAME%.cppm"
if not defined MFILE (
    for %%f in (*.ixx *.cppm) do (
        findstr /r /c:"export module %MNAME%" "%%f" >nul 2>&1
        if not errorlevel 1 set "MFILE=%%f"
    )
)
if not defined MFILE exit /b 0
echo !SEEN! | findstr /i /c:" %MNAME% " >nul && exit /b 0
set "SEEN=!SEEN!%MNAME% "

call :compile_imports "!MFILE!"
if errorlevel 1 exit /b 1

for %%f in ("!MFILE!") do (
    echo Built %%~nxf - GCC
    "%GPP%" -std=c++23 -fmodules -g -x c++ -c "%%~f" -o "%%~nf.gcc.o"
    if errorlevel 1 exit /b 1
    set "MOD_OBJS=!MOD_OBJS! "%%~nf.gcc.o""
)
exit /b 0

:fail
set "RC=%errorlevel%"
popd
exit /b %RC%