@echo off
rem Cosmic Recoil - package a standalone Meta Quest 3 build (Android / ASTC / Shipping).
rem Requires: UE 5.9 with the "Android" target platform installed (Epic Launcher > UE 5.9 > Options),
rem Android SDK platform 36 + build-tools 36.0.0, NDK r27c, JDK (ANDROID_HOME / NDKROOT / JAVA_HOME set).
rem Output: Packaged\Quest3\Android_ASTC\  (APK + Install_*.bat for sideloading over USB)

setlocal
set "UE=C:\Program Files\Epic Games\UE_5.9"
set "PROJECT=%~dp0..\VRSpaceGame.uproject"
set "OUT=%~dp0..\Packaged\Quest3"

call "%UE%\Engine\Build\BatchFiles\RunUAT.bat" BuildCookRun ^
  -project="%PROJECT%" -noP4 -utf8output -unattended ^
  -platform=Android -cookflavor=ASTC -clientconfig=Shipping ^
  -build -cook -stage -pak -iostore -compressed -package ^
  -archive -archivedirectory="%OUT%"

if errorlevel 1 (
  echo.
  echo Packaging FAILED - see the log above.
  exit /b 1
)
echo.
echo Done. To install on a Quest 3 in developer mode (USB connected, allowed in the headset):
echo   run the Install_*.bat inside "%OUT%\Android_ASTC"
endlocal
