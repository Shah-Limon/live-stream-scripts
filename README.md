# 📺 24/7 Live Stream Setup - ব্যবহার নির্দেশিকা

## 🎯 কি করে এই স্ক্রিপ্ট?
- একই সাথে **YouTube + Twitch + Facebook** এ live stream করে
- video folder থেকে **random video** loop করে
- Screenের উপর **scrolling text** দেখায়

---

## 🚀 কিভাবে চালাবেন

### Step 1: Stream Keys সেট করুন
```bash
nano /home/limon_hermes_agent/live-stream/stream.sh
```
এই লাইনগুলো খুঁজুন এবং আপনার key দিন:
```bash
YOUTUBE_KEY="your_youtube_stream_key_here"
TWITCH_KEY="your_twitch_stream_key_here"
FACEBOOK_KEY="your_facebook_stream_key_here"
```

### Step 2: Video রাখুন
```bash
# Video folder এ .mp4 file রাখুন
ls /home/limon_hermes_agent/live-stream/videos/
```

### Step 3: Script চালান
```bash
cd /home/limon_hermes_agent/live-stream
./stream.sh
```

### 24/7 চালাতে (VPS তে)
```bash
# Screen দিয়ে চালান (terminal বন্ধ করলেও চলতে থাকবে)
screen -S live
./stream.sh
# Ctrl+A, D দিয়ে বের হোন

# আবার ফিরে আসতে:
screen -r live
```

### Systemd Service (auto-start)
```bash
sudo cp /home/limon_hermes_agent/live-stream/live-stream.service /etc/systemd/system/
sudo systemctl enable live-stream
sudo systemctl start live-stream
sudo systemctl status live-stream
```

---

## ⚙️ Settings পরিবর্তন

### Scrolling Text পরিবর্তন
```bash
SCROLL_TEXT_1="আপনার custom text এখানে দিন"
```

### Video Quality পরিবর্তন
```bash
VIDEO_BITRATE="2500k"    # বাড়ানো = ভালো মানের (5000k max)
RESOLUTION="1280:720"    # 720p
```

---

## 📁 File Structure
```
/home/limon_hermes_agent/live-stream/
├── stream.sh           # Main script
├── live-stream.service # Systemd service file
├── videos/            # এখানে video রাখুন (.mp4)
└── README.md          # এই file
```

---

## 🔧 Troubleshooting

### "Font not found" error
```bash
sudo apt install fonts-dejavu-core
```

### "Connection refused" error
- Stream key চেক করুন সঠিক আছে কিনা
- YouTube Studio > Live > Stream settings চেক করুন

### Video না দেখালে
```bash
ls -la /home/limon_hermes_agent/live-stream/videos/
# .mp4 file আছে কিনা দেখুন
```

### Sound না পেলে
```bash
# Audio check
ffmpeg -i /home/limon_hermes_agent/live-stream/videos/your_video.mp4
```

---

## 📺 Platform Stream Key কিভাবে পাবেন

### YouTube Live
1. YouTube Studio > Create > Go Live
2. Stream key copy করুন

### Twitch
1. Twitch Dashboard > Creator Dashboard > Settings > Stream Key
2. Stream key copy করুন

### Facebook Live
1. Facebook Page > Live Video > Stream Key
2. Stream key copy করুন

---

## ⚡ Performance Tips (5$ RDP তে)

- `VIDEO_BITRATE="2500k"` রাখুন (higher = lag)
- `preset veryfast` সবচেয়ে fast encoding
- শুধুমাত্র 1-2 platform এ stream করুন সমস্যা হলে
- 720p resolution ব্যবহার করুন 1080p এর বদলে

---

## 🎨 Text Styling (Advanced)

```bash
# Scrolling speed পরিবর্তন
x=mod(t*100\, ...)  # 100 = speed, বাড়ালে slower

# Font size পরিবর্তন
fontsize=52  # বড় করতে চাইলে বাড়ান

# Color পরিবর্তন
fontcolor=yellow@0.9  # yellow, 90% opacity
fontcolor=white@1     # white, 100% opacity
fontcolor=red@1       # red
```

---

## 📞 Support
কোনো সমস্যা হলে comment করুন! 🫡
