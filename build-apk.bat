@echo off
setlocal

if "%~1"=="" (
    echo Usage: %~nx0 "C:\chemin\vers\projet-android"
    exit /b 1
)

set "PROJECT_DIR=%~1"

if not exist "%PROJECT_DIR%\." (
    echo Dossier du projet introuvable : %PROJECT_DIR%
    exit /b 1
)

if not exist "%PROJECT_DIR%\gradlew.bat" (
    echo gradlew.bat introuvable dans : %PROJECT_DIR%
    exit /b 1
)

if defined JAVA_HOME (
    if not exist "%JAVA_HOME%\bin\java.exe" (
        echo JAVA_HOME ne pointe pas vers un JDK valide : %JAVA_HOME%
        exit /b 1
    )
) else (
    where java >nul 2>&1
    if errorlevel 1 (
        echo Java introuvable. Installez Java ou definissez JAVA_HOME.
        exit /b 1
    )
)

if not defined ANDROID_HOME (
    if not defined ANDROID_SDK_ROOT (
        if not exist "%PROJECT_DIR%\local.properties" (
            echo Definez ANDROID_HOME ou ANDROID_SDK_ROOT, ou creez local.properties.
            exit /b 1
        )
    )
)

pushd "%PROJECT_DIR%" || exit /b 1
call "%PROJECT_DIR%\gradlew.bat" assembleDebug
set "BUILD_EXIT=%ERRORLEVEL%"
popd

if not "%BUILD_EXIT%"=="0" (
    echo Echec de la compilation Android.
    exit /b %BUILD_EXIT%
)

if exist "%PROJECT_DIR%\app\build\outputs\apk\debug\app-debug.apk" (
    set "APK_PATH=%PROJECT_DIR%\app\build\outputs\apk\debug\app-debug.apk"
) else (
    set "APK_PATH="
    for /r "%PROJECT_DIR%" %%A in (*-debug.apk) do set "APK_PATH=%%A"
)

if not defined APK_PATH (
    echo Compilation terminee, mais aucun APK debug n'a ete trouve.
    exit /b 1
)

echo APK debug signe : %APK_PATH%
endlocal
exit /b 0
