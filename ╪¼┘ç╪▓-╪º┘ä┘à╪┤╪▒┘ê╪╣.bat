@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

echo ==========================================
echo   تجهيز مشروع مصروفاتي لتحويله إلى APK
echo ==========================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo [خطأ] Node.js غير مثبت.
  echo ثبّت Node.js LTS من https://nodejs.org ثم افتح هذا الملف مرة أخرى.
  pause
  exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
  echo [خطأ] npm غير موجود. أعد تثبيت Node.js.
  pause
  exit /b 1
)

where java >nul 2>nul
if errorlevel 1 (
  echo [تنبيه] لم يتم العثور على Java في PATH.
  echo Android Studio عادةً يوفر JDK المناسب، ويمكنك المتابعة ثم فتح المشروع من Android Studio.
)

echo [1/4] تثبيت مكتبات المشروع...
call npm install
if errorlevel 1 goto failed

if not exist "android\build.gradle" if not exist "android\build.gradle.kts" (
  echo [2/4] إنشاء مشروع Android...
  call npx cap add android
  if errorlevel 1 goto failed
) else (
  echo [2/4] مجلد Android موجود بالفعل، تخطي الإنشاء.
)

echo [3/4] مزامنة ملفات التطبيق...
call npx cap sync android
if errorlevel 1 goto failed

echo [4/4] فتح المشروع في Android Studio...
call npx cap open android
if errorlevel 1 (
  echo لم يتم فتح Android Studio تلقائيا.
  echo افتح Android Studio واختر Open ثم اختر مجلد android داخل هذا المشروع.
)

echo.
echo تم تجهيز المشروع. داخل Android Studio انتظر Gradle Sync ثم:
echo Build ^> Build Bundle(s) / APK(s) ^> Build APK(s)
echo.
pause
exit /b 0

:failed
echo.
echo حدث خطأ أثناء التجهيز. راجع الرسالة أعلاه وتأكد من الإنترنت وتثبيت Node.js.
pause
exit /b 1
