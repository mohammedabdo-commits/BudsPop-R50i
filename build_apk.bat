@echo off
setlocal enabledelayedexpansion
echo ======================================================
echo  BudsPop APK Builder for Windows 11
echo ======================================================

where java >nul 2>&1
if %errorlevel% neq 0 (
    echo [1/4] Installing Eclipse Temurin JDK 17 via winget...
    winget install -e --id EclipseAdoptium.Temurin.17.JDK --accept-package-agreements --accept-source-agreements
) else (
    echo [1/4] Java found.
)

where gradle >nul 2>&1
if %errorlevel% neq 0 (
    echo [2/4] Installing Gradle via winget...
    winget install -e --id Gradle.Gradle --accept-package-agreements --accept-source-agreements
) else (
    echo [2/4] Gradle found.
)

if "%ANDROID_HOME%"=="" (
    if exist "%LOCALAPPDATA%\Android\Sdk" (
        set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
    ) else (
        echo [3/4] Downloading Android Command-Line Tools...
        set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
        mkdir "!ANDROID_HOME!\cmdline-tools" 2>nul
        powershell -Command "Invoke-WebRequest -Uri 'https://dl.google.com/android/repository/commandlinetools-win-11076708_latest.zip' -OutFile 'cmdtools.zip'"
        powershell -Command "Expand-Archive -Path 'cmdtools.zip' -DestinationPath '!ANDROID_HOME!\cmdline-tools' -Force"
        move "!ANDROID_HOME!\cmdline-tools\cmdline-tools" "!ANDROID_HOME!\cmdline-tools\latest" >nul
        del cmdtools.zip
    )
)

echo [3/4] Accepting Android SDK licenses and installing platform-35 + build-tools...
echo y | "%ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat" --sdk_root="%ANDROID_HOME%" "platform-tools" "platforms;android-35" "build-tools;35.0.0"

echo [4/4] Building debug APK...
call gradle assembleDebug

if exist "app\build\outputs\apk\debug\app-debug.apk" (
    echo.
    echo SUCCESS! Your APK is ready at:
    echo %CD%\app\build\outputs\apk\debug\app-debug.apk
) else (
    echo.
    echo Build failed. Check the error output above.
)
pause
