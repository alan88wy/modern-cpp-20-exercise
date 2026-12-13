@REM  This is meant to be in root directory of a C++ projects and assume source file is in src diretory. 
@REM It will compile the source file and any module interface files in the same directory as the source file. 
@REM The output executable will be placed in the same directory as the source file.

@echo off
setlocal enabledelayedexpansion
if "%~1"=="" (
    echo Usage: build-app.bat source-file.cpp
    exit /b 1
)
if /I not "%~x1"==".cpp" (
    echo Error: expected a .cpp file, got "%~x1"
    exit /b 1
)

set "ROOT_DIR=%~dp0"
set "SOURCE=%~1"
set "OUTPUT=%~dpn1.exe"
set "SRC_DIR=%~dp1"

if not defined VCToolsInstallDir (
    set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\Wbem;%SystemRoot%\System32\WindowsPowerShell\v1.0"
    call "C:\Program Files\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvars64.bat" >nul
)
if not defined VCToolsInstallDir (
    echo VCToolsInstallDir was not set.
    exit /b 1
)

pushd "%SRC_DIR%"
set "MOD_OBJS="
set "SEEN= "
call :compile_imports "%SOURCE%"
if errorlevel 1 goto :fail

cl.exe /nologo /std:c++latest /EHsc /W4 /Zi /ifcSearchDir "%ROOT_DIR%." /Fe:"%OUTPUT%" "%SOURCE%" !MOD_OBJS! "%ROOT_DIR%std.obj"
if errorlevel 1 goto :fail

popd
exit /b 0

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
    echo Built %%~nxf
    cl.exe /nologo /std:c++latest /EHsc /W4 /Zi /ifcSearchDir "%ROOT_DIR%." /interface /Tp "%%~f" /c
    if errorlevel 1 exit /b 1
    set "MOD_OBJS=!MOD_OBJS! "%%~nf.obj""
)
exit /b 0

:fail
set "RC=%errorlevel%"
popd
exit /b %RC%