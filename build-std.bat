@REM  This is meant to be in root directory of a C++ projects and assume source file is in src diretory. 
@REM It will compile the source file and any module interface files in the same directory as the source file. 
@REM The output executable will be placed in the same directory as the source file.

@echo off
setlocal
pushd "%~dp0"
if exist "std.ifc" if exist "std.obj" (
    popd
    exit /b 0
)

if not defined VCToolsInstallDir (
    set "PATH=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\Wbem;%SystemRoot%\System32\WindowsPowerShell\v1.0"
    call "C:\Program Files\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvars64.bat" >nul
)
if not defined VCToolsInstallDir (
    echo VCToolsInstallDir was not set.
    popd
    exit /b 1
)
if not exist "%VCToolsInstallDir%\modules\std.ixx" (
    echo Could not find:
    echo %VCToolsInstallDir%\modules\std.ixx
    popd
    exit /b 1
)

cl.exe /nologo /std:c++latest /EHsc /W4 /c "%VCToolsInstallDir%\modules\std.ixx"
set "RC=%errorlevel%"
popd
exit /b %RC%