@echo off
:: ================================================
:: ONE-CLICK LIVE STREAM SETUP - WINDOWS
:: FFmpeg Auto-Download + Configuration
:: ================================================

setlocal enabledelayedexpansion

:: Colors
set "GREEN=[92m"
set "YELLOW=[93m"
set "RED=[91m"
set "NC=[0m"

echo.
echo  ╔═══════════════════════════════════════════════════╗
echo  ║   24/7 LIVE STREAM - ONE CLICK SETUP              ║
echo  ║   Windows Version - Auto Install                  ║
echo  ╚═══════════════════════════════════════════════════╝
echo.

:: ================================================
:: CHECK ADMIN
:: ================================================
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [INFO] Admin permission লাগবে না এই setup এ
)

:: ================================================
:: CREATE FOLDERS
:: ================================================
echo [1/4] Folder setup...
mkdir C:\live-stream\videos 2>nul
echo       Done: C:\live-stream\videos created
timeout /t 1 /nobreak >nul

:: ================================================
:: CHECK FFmpeg
:: ================================================
echo [2/4] Checking FFmpeg...
where ffmpeg >nul 2>&1
if %errorlevel%==0 (
    echo       FFmpeg already installed!
    goto :skip_ffmpeg
)

echo       FFmpeg not found. Installing...
echo.

:: Download FFmpeg Portable
echo       Downloading FFmpeg (47MB)...
powershell -Command "Invoke-WebRequest -Uri 'https://github.com/BtbN/FFmpeg-Builds/releases/download/latest/ffmpeg-master-latest-win64-gpl.zip' -OutFile 'C:\live-stream\ffmpeg.zip'"

if not exist "C:\live-stream\ffmpeg.zip" (
    echo       Download failed! Please download manually:
    echo       https://ffmpeg.org/download.html
    pause
    exit /b 1
)

echo       Extracting...
powershell -Command "Expand-Archive -Path 'C:\live-stream\ffmpeg.zip' -DestinationPath 'C:\live-stream' -Force"
del C:\live-stream\ffmpeg.zip

:: Find FFmpeg path
for /d /r "C:\live-stream" %%i in (ffmpeg*) do (
    if exist "%%i\bin\ffmpeg.exe" (
        set "FFMPEG_PATH=%%i\bin"
        goto :ffmpeg_found
    )
)

:ffmpeg_found
if not defined FFMPEG_PATH (
    echo       FFmpeg extraction failed!
    pause
    exit /b 1
)

echo       FFmpeg installed to: %FFMPEG_PATH%

:: Add to PATH (temporary for this session)
set "PATH=%PATH%;%FFMPEG_PATH%"
setx PATH "%PATH%;%FFMPEG_PATH%" >nul 2>&1

:skip_ffmpeg
echo.

:: ================================================
:: GET STREAM KEYS
:: ================================================
echo [3/4] Configure Stream Keys
echo.

set /p YOUTUBE_KEY="YouTube Stream Key (press Enter to skip): "
set /p TWITCH_KEY="Twitch Stream Key (press Enter to skip): "
set /p FACEBOOK_KEY="Facebook Stream Key (press Enter to skip): "

echo.

:: ================================================
:: CONFIGURE SCRIPT
:: ================================================
echo [4/4] Creating stream script...

set "SCROLL_TEXT=🔥 আজকের সেরা অফার! শুধু আজ! 🔥 বিশেষ ছাড়! 📱 অর্ডার করতে এখনই ক্লিক করুন! 🔥"

if "%YOUTUBE_KEY%"=="" set "YOUTUBE_KEY=your_youtube_key"
if "%TWITCH_KEY%"=="" set "TWITCH_KEY=your_twitch_key"
if "%FACEBOOK_KEY%"=="" set "FACEBOOK_KEY=your_facebook_key"

(
    echo @echo off
    echo :: 24/7 Live Stream - Auto Generated
    echo.
    echo set "YOUTUBE_KEY=%YOUTUBE_KEY%"
    echo set "TWITCH_KEY=%TWITCH_KEY%"
    echo set "FACEBOOK_KEY=%FACEBOOK_KEY%"
    echo set "VIDEO_DIR=C:\live-stream\videos"
    echo set "SCROLL_TEXT=%SCROLL_TEXT%"
    echo.
    echo :stream
    echo for /f "tokens=*" %%%%a in ('dir /b /s "%VIDEO_DIR%\*.mp4"') do (
    echo     set "VIDEO_PATH=%%%%a"
    echo     goto :play
    echo )
    echo echo No videos found!
    echo pause
    echo exit /b 1
    echo.
    echo :play
    echo echo Streaming: %%%%~nxa
    echo ffmpeg -re -stream_loop -1 -i "%%%%a" -vf "drawtext=text='%SCROLL_TEXT%':fontsize=52:fontcolor=yellow@0.9:x=(w-text_w)/2:y=h-120:enable='between(t,0,999999)',drawtext=text='%SCROLL_TEXT%':fontsize=52:fontcolor=yellow@0.9:x=mod(t*100^,w+w)-800:y=h-120:enable='between(t,0,999999)'" -c:v libx264 -preset veryfast -b:v 2500k -maxrate 4000k -bufsize 6000k -r 30 -s 1280x720 -c:a aac -b:a 128k -ar 44100 -f flv "rtmp://a.rtmp.youtube.com/live2/%%YOUTUBE_KEY%%"
    echo timeout /t 5 /nobreak ^>nul
    echo goto :stream
) > C:\live-stream\start-stream.bat

echo.
echo ================================================
echo.
echo  ✅ Setup Complete!
echo.
echo  এখন করণীয়:
echo  1. C:\live-stream\videos তে আপনার .mp4 video রাখুন
echo  2. C:\live-stream\start-stream.bat চালান
echo  3. 24/7 চালাতে CMD window minimize রাখুন (বন্ধ করবেন না!)
echo.
echo  Folder: C:\live-stream
echo  Videos: C:\live-stream\videos
echo  Script: C:\live-stream\start-stream.bat
echo.
echo ================================================
echo.
pause