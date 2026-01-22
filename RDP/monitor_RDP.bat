@echo off
setlocal enabledelayedexpansion

cls
echo #########################################
echo #   MONITOR SESSI RDP AKTIF            #
echo #########################################
echo.

:: Cek administrator privileges
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
if '%errorlevel%' neq '0' (
    echo ERROR: Script harus dijalankan sebagai Administrator!
    echo.
    echo Cara menjalankan sebagai Administrator:
    echo 1. Klik kanan file BAT ini
    echo 2. Pilih "Run as administrator"
    echo.
    pause
    exit /b
)

echo Memeriksa sesi yang aktif...
echo ================================
echo.

set "found=0"
for /f "tokens=1,2,3" %%a in ('query session ^| findstr "rdp-tcp" ^| findstr /v "LISTEN DISC"') do (
    set "session_name=%%a"
    set "username=%%b"
    set "session_id=%%c"
    
    if not "!session_id!"=="" (
        if not "!username!"=="" (
            echo [%time%] Sesi RDP ditemukan:
            echo   User: !username!
            echo   Sesi Name: !session_name!
            echo   Sesi ID: !session_id!
            echo.
            echo Membuka jendela monitoring...
            
            :: Buka Remote Desktop Connection untuk shadowing
            mstsc /v:%COMPUTERNAME% /shadow:!session_id! /noConsentPrompt
            
            set "found=1"
            timeout /t 3 /nobreak >nul
        )
    )
)

echo.
echo ================================
if !found!==0 (
    echo Tidak ada sesi RDP aktif yang ditemukan.
) else (
    echo Jendela monitoring telah dibuka.
)
echo.
pause

