@echo off
:: Mengarahkan ke lokasi instalasi Brave Nightly
set BRAVE_NIGHTLY="C:\Program Files\BraveSoftware\Brave-Browser-Nightly\Application\brave.exe"

:: Membuka Profil 1 sampai 6
start "" %BRAVE_NIGHTLY% --profile-directory="Profile 1"
start "" %BRAVE_NIGHTLY% --profile-directory="Profile 2"
start "" %BRAVE_NIGHTLY% --profile-directory="Profile 3"
start "" %BRAVE_NIGHTLY% --profile-directory="Profile 4"
start "" %BRAVE_NIGHTLY% --profile-directory="Profile 5"
start "" %BRAVE_NIGHTLY% --profile-directory="Profile 6"

exit