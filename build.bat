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
setlocal enabledelayedexpansion

:: Git repo yoksa baslat
if not exist ".git" (
    git init
    echo [GIT] Repository baslatildi.
)

:: Remote yoksa sor ve ekle
git remote get-url origin >nul 2>&1
if errorlevel 1 (
    set /p "REMOTE_URL=GitLab/GitHub URL girin (ornek: https://github.com/kullanici/repo.git): "
    git remote add origin "!REMOTE_URL!"
    if errorlevel 1 (
        echo [HATA] Remote eklenemedi. URL'yi kontrol edin: !REMOTE_URL!
        exit /b 1
    )
    echo [GIT] Remote eklendi: !REMOTE_URL!
)

:: Commit mesaji al
set /p "COMMIT_MSG=Commit mesaji (bos birak = otomatik tarih): "
if "!COMMIT_MSG!"=="" (
    for /f "tokens=2 delims==" %%I in ('wmic os get localdatetime /value') do set DT=%%I
    set COMMIT_MSG=chore: update !DT:~0,8!
)

git add -A
git commit -m "!COMMIT_MSG!"
git push -u origin HEAD
if errorlevel 1 (
    echo [HATA] Push basarisiz. Kimlik bilgilerini kontrol edin.
    exit /b 1
)
echo [OK] GitHub/GitLab'a push edildi.

endlocal
