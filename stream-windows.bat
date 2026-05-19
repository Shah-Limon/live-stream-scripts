@echo off
:: ================================================
:: 24/7 MULTI-PLATFORM LIVE STREAM - WINDOWS
:: Video Loop + Scrolling Text Overlay
:: ================================================

:: === CONFIGURATION - এখানে আপনার value দিন ===
:: ================================================

set "YOUTUBE_KEY=your_youtube_stream_key_here"
set "TWITCH_KEY=your_twitch_stream_key_here"
set "FACEBOOK_KEY=your_facebook_stream_key_here"

:: Video Folder Path
set "VIDEO_DIR=C:\live-stream\videos"

:: Scrolling Text
set "SCROLL_TEXT=🔥 আজকের সেরা অফার! শুধু আজ! 🔥 বিশেষ ছাড়! 📱 অর্ডার করতে এখনই ক্লিক করুন! 🔥"

:: Video Quality
set "VIDEO_BITRATE=2500k"
set "AUDIO_BITRATE=128k"
set "RESOLUTION=1280x720"

:: ================================================
:: CHECK FFmpeg
:: ================================================
where ffmpeg >nul 2>nul
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] FFmpeg পাওয়া যায়নি!
    echo.
    echo প্রথমে FFmpeg install করুন:
    echo 1. https://ffmpeg.org/download.html যান
    echo 2. Windows version download করুন (ffmpeg-master-latest-win64-gpl.zip)
    echo 3. Extract করুন এবং C:\ffmpeg\bin\ffmpeg.exe PATH এ add করুন
    echo    বা এই command চালান:
    echo    setx PATH "%%PATH%%;C:\ffmpeg\bin"
    echo.
    echo তারপর আবার চালান।
    pause
    exit /b 1
)

echo.
echo ================================================
echo    24/7 MULTI-PLATFORM LIVE STREAM
echo    Windows Version - Ready to Use
echo ================================================
echo.

:: ================================================
:: CHECK VIDEOS
:: ================================================
if not exist "%VIDEO_DIR%" (
    echo [INFO] Video folder তৈরি করছি...
    mkdir "%VIDEO_DIR%"
)

dir /b "%VIDEO_DIR%\*.mp4" 2>nul | find /c /v "" > temp_count.txt
set /p VIDEO_COUNT=<temp_count.txt
del temp_count.txt

if %VIDEO_COUNT%==0 (
    echo.
    echo [ERROR] কোন video পাওয়া যায়নি!
    echo.
    echo অনুগ্রহ করে %VIDEO_DIR% তে .mp4 video রাখুন
    echo.
    pause
    exit /b 1
)

echo [OK] %VIDEO_COUNT% টি video পাওয়া গেছে
echo.

:: ================================================
:: GET RANDOM VIDEO
:: ================================================
setlocal enabledelayedexpansion
set /a rnd=%random% %% %VIDEO_COUNT% + 1
set "VIDEO_FILE="
set /a i=0
for /f "tokens=*" %%a in ('dir /b "%VIDEO_DIR%\*.mp4"') do (
    set /a i+=1
    if !i!==%rnd% set "VIDEO_FILE=%%a"
)
endlocal

if "%VIDEO_FILE%"=="" (
    for /f "tokens=*" %%a in ('dir /b "%VIDEO_DIR%\*.mp4"') do (
        set "VIDEO_FILE=%%a"
        goto :found
    )
)

:found
set "VIDEO_PATH=%VIDEO_DIR%\%VIDEO_FILE%"
echo [OK] Streaming: %VIDEO_FILE%
echo.
echo শুরু হচ্ছে...
echo থামতে: Ctrl+C
echo.
echo ================================================
echo.

:: ================================================
:: START STREAMING
:: ================================================
:stream
ffmpeg -re -stream_loop -1 -i "%VIDEO_PATH%" ^
    -vf "drawtext=text='%SCROLL_TEXT%':fontsize=52:fontcolor=yellow@0.9:x=(w-text_w)/2:y=h-120:enable='between(t,0,999999)',drawtext=text='%SCROLL_TEXT%':fontsize=52:fontcolor=yellow@0.9:x=mod(t*100\,w+w)-800:y=h-120:enable='between(t,0,999999)'" ^
    -c:v libx264 -preset veryfast -b:v %VIDEO_BITRATE% -maxrate 4000k -bufsize 6000k -r 30 -s %RESOLUTION% ^
    -c:a aac -b:a %AUDIO_BITRATE% -ar 44100 ^
    -f flv "rtmp://a.rtmp.youtube.com/live2/%YOUTUBE_KEY%" ^
    -c:v libx264 -preset veryfast -b:v %VIDEO_BITRATE% -maxrate 4000k -bufsize 6000k -r 30 -s %RESOLUTION% ^
    -c:a aac -b:a %AUDIO_BITRATE% -ar 44100 ^
    -f flv "rtmp://live.twitch.tv/app/%TWITCH_KEY%"

echo.
echo [RECONNECTING] Stream断了। 5 সেকেন্ড পর আবার শুরু হবে...
timeout /t 5 /nobreak >nul
goto :stream