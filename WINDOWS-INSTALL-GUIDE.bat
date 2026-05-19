@echo off
:: ================================================
:: INSTALLATION GUIDE - Windows Live Stream Setup
:: ================================================

echo.
echo  ╔═══════════════════════════════════════════════════╗
echo  ║   24/7 LIVE STREAM SETUP - WINDOWS                ║
echo  ║   Video Loop + Scrolling Text                     ║
echo  ╚═══════════════════════════════════════════════════╝
echo.

:: ================================================
:: STEP 1: FFmpeg Install
:: ================================================
echo [STEP 1] FFmpeg Install করুন
echo.
echo FFmpeg ছাড়া stream হবে না!
echo.
echo Option 1 - সবচেয়ে সহজ (Chocolatey):
echo   1. https://chocolatey.org/install এ যান
echo   2. Install করুন
echo   3. এই command চালান: choco install ffmpeg -y
echo.
echo Option 2 - Manual:
echo   1. https://ffmpeg.org/download.html যান
echo   2. Windows version download করুন (ffmpeg-master-latest-win64-gpl.zip)
echo   3. C:\ drive এ extract করুন
echo   4. Folder rename করুন: C:\ffmpeg
echo   5. System Properties > Environment Variables > Path তে add করুন:
echo      C:\ffmpeg\bin
echo.
echo Option 3 - Portable (কোন install ছাড়া):
echo   1. https://github.com/BtbN/FFmpeg-Builds/releases যান
echo   2. ffmpeg-master-latest-win64-gpl.zip download করুন
echo   3. Extract করুন
echo   4. Folder path note করুন (যেমন: C:\ffmpeg\bin)
echo   5. Stream script এ path update করুন
echo.

:: ================================================
:: STEP 2: Create Folder Structure
:: ================================================
echo [STEP 2] Folder Structure তৈরি করুন
echo.
mkdir C:\live-stream\videos 2>nul
echo Created: C:\live-stream\videos
echo.
echo এখন এই folder এ আপনার .mp4 video রাখুন
echo.

:: ================================================
:: STEP 3: Stream Key
:: ================================================
echo [STEP 3] Stream Key সেট করুন
echo.
echo stream-windows.bat file টি notepad এ খুলুন:
echo   notepad C:\live-stream\stream-windows.bat
echo.
echo এই লাইনগুলো find করুন এবং আপনার key দিন:
echo   set "YOUTUBE_KEY=your_youtube_stream_key_here"
echo   set "TWITCH_KEY=your_twitch_stream_key_here"
echo   set "FACEBOOK_KEY=your_facebook_stream_key_here"
echo.

:: ================================================
:: STEP 4: Stream Key কিভাবে পাবেন
:: ================================================
echo [STEP 4] Stream Key কিভাবে পাবেন
echo.
echo --- YOUTUBE LIVE ---
echo 1. youtube.com খুলুন
echo 2. YouTube Studio > Create > Go Live
echo 3. Stream key copy করুন
echo.
echo --- TWITCH ---
echo 1. twitch.tv/dashboard/login
echo 2. Creator Dashboard > Settings > Stream Key
echo 3. Stream key copy করুন
echo.
echo --- FACEBOOK ---
echo 1. Facebook Page খুলুন
echo 2. Live Video > Stream Key
echo 3. Stream key copy করুন
echo.

:: ================================================
:: STEP 5: RUN
:: ================================================
echo [STEP 5] Stream চালান
echo.
echo Double click করুন:
echo   C:\live-stream\stream-windows.bat
echo.
echo 24/7 চালাতে:
echo   - CMD খুলুন
echo   - এই command চালান: C:\live-stream\stream-windows.bat
echo   - CMD window minimize করুন (বন্ধ করবেন না!)
echo.

:: ================================================
:: TROUBLESHOOTING
:: ================================================
echo [TROUBLESHOOTING]
echo.
echo Problem: "FFmpeg not found"
echo Solution: FFmpeg install করুন এবং PATH তে add করুন
echo.
echo Problem: "Connection refused"
echo Solution: Stream key চেক করুন সঠিক আছে কিনা
echo.
echo Problem: Black screen / No video
echo Solution: Video file .mp4 format এ আছে কিনা দেখুন
echo.
echo Problem: No sound
echo Solution: Video file এ audio আছে কিনা verify করুন
echo.
echo ================================================
echo.

pause