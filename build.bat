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
    set /p "REMOTE_URL=GitHub URL girin (ornek: https://github.com/kullanici/repo-adi): "

    :: URL sonundaki slash ve .git varsa temizle, repo adını çıkar
    for %%F in ("!REMOTE_URL!") do set REPO_NAME=%%~nF

    echo [GIT] GitHub reposu olusturuluyor: !REPO_NAME!
    gh repo create !REPO_NAME! --public --source=. --remote=origin --push
    if errorlevel 1 (
        echo [HATA] Repo olusturulamadi. 'gh auth login' ile giris yaptiginizdan emin olun.
        exit /b 1
    )
    echo [OK] Repo olusturuldu ve push edildi.
    goto :end
)

:: Remote zaten varsa normal commit + push yap
set /p "COMMIT_MSG=Commit mesaji (bos birak = otomatik tarih): "
if "!COMMIT_MSG!"=="" (
    set COMMIT_MSG=chore: update %DATE%
)

git add -A
git commit -m "!COMMIT_MSG!"
git push --set-upstream origin HEAD
if errorlevel 1 (
    echo.
    echo Remote repo bulunamadi, GitHub'da olusturuluyor...
    for %%F in ("!CD!") do set REPO_NAME=%%~nxF
    gh repo create !REPO_NAME! --public --source=. --remote=origin --push
    if errorlevel 1 (
        echo [HATA] Repo olusturulamadi.
        exit /b 1
    )
)
echo [OK] GitHub'a push edildi.

:end
endlocal
