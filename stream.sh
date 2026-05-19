#!/bin/bash
# ================================================
# 24/7 MULTI-PLATFORM LIVE STREAM
# Video Loop + Scrolling Text Overlay
# Ready to Use - Just Configure & Run
# ================================================

# === STEP 1: SETTINGS - এখানে নিজের value দিন ===
# ================================================

# Stream Keys (আপনার platform key এখানে দিন)
YOUTUBE_KEY="your_youtube_stream_key_here"
TWITCH_KEY="your_twitch_stream_key_here"
FACEBOOK_KEY="your_facebook_stream_key_here"

# Video Folder Path
VIDEO_DIR="/home/limon_hermes_agent/live-stream/videos"

# Font Path (System font)
FONT="/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"

# === STEP 2: SCROLLING TEXT - যা দেখাবে সেটা সেট করুন ===
# ================================================
# যেকোনো text দিন - এটা screen এর উপর scroll করবে
SCROLL_TEXT_1="🔥 আজকের সেরা অফার! শুধু আজ! 🔥 বিশেষ ছাড়! 📱 অর্ডার করতে এখনই ক্লিক করুন! 🔥"

# === STEP 3: VIDEO SETTINGS ===
# ================================================
VIDEO_BITRATE="2500k"
AUDIO_BITRATE="128k"
MAX_RATE="4000k"
RESOLUTION="1280:720"

# ================================================
# === DO NOT EDIT BELOW UNLESS YOU KNOW WHAT YOU'RE DOING ===
# ================================================

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

echo -e "${CYAN}"
echo "╔═══════════════════════════════════════════════════╗"
echo "║   24/7 MULTI-PLATFORM LIVE STREAM SETUP          ║"
echo "║   Video Loop + Scrolling Text Overlay             ║"
echo "╚═══════════════════════════════════════════════════╝"
echo -e "${NC}"

# Check if video directory exists
if [ ! -d "$VIDEO_DIR" ]; then
    echo -e "${YELLOW}Video folder পাওয়া যায়নি! তৈরি করছি...${NC}"
    mkdir -p "$VIDEO_DIR"
fi

# Count videos
VIDEO_COUNT=$(ls "$VIDEO_DIR"/*.mp4 2>/dev/null | wc -l)
echo -e "${GREEN}আপনার video folder এ $VIDEO_COUNT টি video আছে${NC}"

if [ "$VIDEO_COUNT" -eq 0 ]; then
    echo -e "${RED}⚠️ কোন video পাওয়া যায়নি!${NC}"
    echo -e "${YELLOW}অনুগ্রহ করে $VIDEO_DIR তে .mp4 video রাখুন${NC}"
    echo "তারপর again চালান।"
    exit 1
fi

echo -e "${CYAN}Stream শুরু হচ্ছে...${NC}"
echo -e "${YELLOW}থামাতে: Ctrl+C চাপুন${NC}"
echo ""

# Check font exists
if [ ! -f "$FONT" ]; then
    echo -e "${YELLOW}Font পাওয়া যায়নি! System font ব্যবহার করছি...${NC}"
    FONT="/usr/share/fonts/truetype/freefont/FreeSansBold.ttf"
fi

# ================================================
# STREAM FUNCTION - সব platform এ একসাথে stream
# ================================================
stream_video() {
    while true; do
        # Random video pick
        VIDEO=$(ls "$VIDEO_DIR"/*.mp4 2>/dev/null | shuf -n1)
        
        if [ -z "$VIDEO" ]; then
            echo -e "${RED}Video পাওয়া যায়নি!${NC}"
            sleep 30
            continue
        fi

        echo -e "${GREEN}▶ Streaming: $(basename "$VIDEO")${NC}"
        echo -e "${CYAN}   Text: $SCROLL_TEXT_1${NC}"
        
        # Build FFmpeg command dynamically based on available keys
        FFMPEG_CMD="ffmpeg -re -stream_loop -1 -i '$VIDEO'"

        # Add YouTube if key is set
        if [ "$YOUTUBE_KEY" != "your_youtube_stream_key_here" ]; then
            FFMPEG_CMD="$FFMPEG_CMD -c:v libx264 -preset veryfast -b:v $VIDEO_BITRATE -maxrate $MAX_RATE -bufsize 6000k -r 30 -s $RESOLUTION -c:a aac -b:a $AUDIO_BITRATE -ar 44100 -f flv rtmp://a.rtmp.youtube.com/live2/$YOUTUBE_KEY"
        fi

        # Add Twitch if key is set
        if [ "$TWITCH_KEY" != "your_twitch_stream_key_here" ]; then
            FFMPEG_CMD="$FFMPEG_CMD -c:v libx264 -preset veryfast -b:v $VIDEO_BITRATE -maxrate $MAX_RATE -bufsize 6000k -r 30 -s $RESOLUTION -c:a aac -b:a $AUDIO_BITRATE -ar 44100 -f flv rtmp://live.twitch.tv/app/$TWITCH_KEY"
        fi

        # Add Facebook if key is set
        if [ "$FACEBOOK_KEY" != "your_facebook_stream_key_here" ]; then
            FFMPEG_CMD="$FFMPEG_CMD -c:v libx264 -preset veryfast -b:v $VIDEO_BITRATE -maxrate $MAX_RATE -bufsize 6000k -r 30 -s $RESOLUTION -c:a aac -b:a $AUDIO_BITRATE -ar 44100 -f flv rtmp://live.facebook.com/live/$FACEBOOK_KEY"
        fi

        # Run FFmpeg with scrolling text
        ffmpeg -re -stream_loop -1 -i "$VIDEO" \
            -vf "drawtext=text='$SCROLL_TEXT_1':fontsize=52:fontcolor=yellow@0.9:fontfile=$FONT:x=(w-text_w)/2:y=h-120:enable='between(t,0,999999)',drawtext=text='$SCROLL_TEXT_1':fontsize=52:fontcolor=yellow@0.9:fontfile=$FONT:x=mod(t*100\,w+w)-800:y=h-120:enable='between(t,0,999999)'" \
            -c:v libx264 -preset veryfast -b:v $VIDEO_BITRATE -maxrate $MAX_RATE -bufsize 6000k -r 30 -s $RESOLUTION \
            -c:a aac -b:a $AUDIO_BITRATE -ar 44100 \
            -f flv rtmp://a.rtmp.youtube.com/live2/$YOUTUBE_KEY \
            -c:v libx264 -preset veryfast -b:v $VIDEO_BITRATE -maxrate $MAX_RATE -bufsize 6000k -r 30 -s $RESOLUTION \
            -c:a aac -b:a $AUDIO_BITRATE -ar 44100 \
            -f flv rtmp://live.twitch.tv/app/$TWITCH_KEY \
            2>&1 | grep -E "(frame=|fps=|time=)"
        
        echo -e "${YELLOW}Stream断了。5秒 পরে আবার শুরু হবে...${NC}"
        sleep 5
    done
}

# ================================================
# RUN - Stream শুরু করুন
# ================================================
stream_video
