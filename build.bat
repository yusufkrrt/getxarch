@echo off
setlocal

echo Derleniyor...
dart compile exe bin/getxarch.dart -o bin/getxarch.exe
if errorlevel 1 (
    echo [HATA] Derleme basarisiz!
    exit /b 1
)
copy /y "%~dp0bin\getxarch.exe" "%LOCALAPPDATA%\Pub\Cache\bin\getxarch.exe"
echo [OK] getxarch guncellendi.

echo.
echo Mason brick dosyalari olusturuluyor...
dart run tool/build_bricks.dart
echo [OK] Brick dosyalari guncellendi.

echo.
echo GitLab push basliyor...

:: Git repo yoksa baslat
if not exist ".git" (
    git init
    echo [GIT] Repository baslatildi.
)

:: Remote yoksa sor ve ekle
git remote get-url origin >nul 2>&1
if errorlevel 1 (
    set /p REMOTE_URL="GitLab remote URL girin (ornek: https://gitlab.com/kullanici/repo.git): "
    git remote add origin %REMOTE_URL%
    echo [GIT] Remote eklendi: %REMOTE_URL%
)

:: .gitignore yoksa olustur
if not exist ".gitignore" (
    echo bin/getxarch.exe> .gitignore
    echo .dart_tool/>> .gitignore
    echo .packages>> .gitignore
    echo pubspec.lock>> .gitignore
    echo [GIT] .gitignore olusturuldu.
)

:: Commit mesaji al (bos birakinca otomatik mesaj kullanir)
set /p COMMIT_MSG="Commit mesaji (bos birak = 'chore: update [tarih]'): "
if "%COMMIT_MSG%"=="" (
    for /f "tokens=1-3 delims=/ " %%a in ("%date%") do set TARIH=%%c-%%b-%%a
    set COMMIT_MSG=chore: update %TARIH%
)

git add -A
git commit -m "%COMMIT_MSG%"
git push -u origin HEAD
if errorlevel 1 (
    echo [HATA] Push basarisiz. Kimlik bilgilerini kontrol edin.
    exit /b 1
)
echo [OK] GitLab'a push edildi.

endlocal
