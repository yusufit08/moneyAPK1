@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist "android\gradlew.bat" (
  echo شغّل جهز-المشروع.bat أولا حتى يتم إنشاء مشروع Android.
  pause
  exit /b 1
)
cd android
call gradlew.bat assembleDebug
if errorlevel 1 (
  echo فشل بناء APK. افتح المشروع في Android Studio واقرأ رسالة الخطأ.
  pause
  exit /b 1
)
echo.
echo تم إنشاء APK غالبا في:
echo android\app\build\outputs\apk\debug\app-debug.apk
pause
