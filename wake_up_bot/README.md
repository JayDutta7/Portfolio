# 🌅 Daily 6:00 AM Wake-Up & Morning Assistant Bot (Python + Android)

A Python-powered personal morning assistant tailored for **GMT+5:30 (Asia/Kolkata)**.

---

## ⚡ Features
- ⏰ **Precise Daily Wake-Up**: Automatically triggers at **6:00:00 AM IST (GMT+5:30)** every morning.
- 🔔 **Android Alarm Control**:
  - Direct on-device alarm via **Termux** (`termux-media-player`, `termux-volume`, `termux-vibrate`).
  - Remote alarm via **ADB** intent (`android.intent.action.SET_ALARM`).
  - Cross-platform audio ringer fallback.
- 🗣️ **Conversational Voice Interaction**:
  - Rings alarm until you say: `"Good morning"`.
  - Replies naturally: `"Good morning Boss, how can I help you?"`.
- 📰 **English Morning News Briefing**:
  - Powered by **Google Gemini API** (`gemini-1.5-flash`) with **Google Search Grounding** for live breaking news.
  - Automatically sanitizes markdown and bullet points so Text-to-Speech speaks naturally.
  - Resilient automatic fallback to Google News / BBC RSS if API key or quota is unavailable.
  - Finishes when you say `"that is all"`, wishing you a productive day.

---

## 🔑 Setting Up Your Gemini API Key

You can provide your Gemini API key in any of these 3 easy ways:

1. **Option 1: In `.env` file** (Recommended):
   Create or add to `.env` in the project root:
   ```bash
   GEMINI_API_KEY=AIzaSy...your_gemini_api_key_here
   ```

2. **Option 2: Shell environment variable**:
   ```bash
   export GEMINI_API_KEY="AIzaSy...your_gemini_api_key_here"
   ```

3. **Option 3: Directly in [`config.py`](file:///Users/jayajitdutta/Desktop/Assigment/portfolio/wake_up_bot/config.py)**:
   ```python
   GEMINI_API_KEY = "AIzaSy...your_gemini_api_key_here"
   ```

*(If no key is provided, the bot will automatically fall back to live RSS news feeds without failing).*

---

## 🚀 How to Run Directly on Android (Recommended via Termux)

1. **Install Termux & Termux:API**:
   - Download **Termux** and **Termux:API** from [F-Droid](https://f-droid.org/).
2. **Grant Permissions**:
   - Open Termux and run:
     ```bash
     pkg update && pkg upgrade -y
     pkg install python termux-api git -y
     termux-wake-lock
     ```
   *(Note: `termux-wake-lock` prevents Android Doze from putting Python to sleep at night!)*
3. **Run the Bot**:
     ```bash
     python main.py
     ```

---

## 💻 How to Run on PC/Mac with Android Connected via ADB

If you prefer running Python on your computer while controlling your Android phone:
1. Enable **Developer Options** and **USB / Wireless Debugging** on your Android phone.
2. Connect your device:
   ```bash
   adb devices
   ```
3. Run the bot:
   ```bash
   python3 main.py
   ```
   At 6:00 AM, it triggers the Android default clock alarm intent directly onto your phone screen.

---

## 🛠️ Testing Commands (No need to wait until 6:00 AM!)

- **Check Current Time & Next Alarm Countdown**:
  ```bash
  python3 main.py --status
  ```
- **Simulate 6:00 AM Wake-Up Routine Right Now**:
  ```bash
  python3 main.py --now
  ```
- **Test News Fetching & Speech**:
  ```bash
  python3 main.py --test-news
  ```
- **Test Alarm Sound**:
  ```bash
  python3 main.py --test-alarm
  ```
