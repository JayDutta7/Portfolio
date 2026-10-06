"""Main Orchestrator: Daily 6:00 AM GMT+5:30 Wake Up Bot & Morning Assistant."""
import argparse
import sys
import time
from datetime import datetime, timedelta
from zoneinfo import ZoneInfo

from alarm_controller import AlarmController
from config import (
    ALARM_HOUR,
    ALARM_MINUTE,
    GREETING_RESPONSE,
    GREETING_TRIGGER,
    TIMEZONE,
    USER_TITLE,
)
from news_service import get_morning_news_speech
from voice_engine import VoiceEngine


class WakeUpBot:
    """Manages scheduling, alarm ringer, voice interaction, and morning news briefings."""

    def __init__(self):
        self.tz = ZoneInfo(TIMEZONE)
        self.alarm = AlarmController()
        self.voice = VoiceEngine()

    def get_current_time(self) -> datetime:
        """Returns current localized datetime in GMT +5:30."""
        return datetime.now(self.tz)

    def get_seconds_until_next_alarm(self) -> float:
        """Calculates precise seconds until next 6:00 AM in GMT+5:30."""
        now = self.get_current_time()
        target = now.replace(
            hour=ALARM_HOUR,
            minute=ALARM_MINUTE,
            second=0,
            microsecond=0
        )
        if target <= now:
            # Alarm time for today already passed, schedule for tomorrow
            target += timedelta(days=1)

        delta = (target - now).total_seconds()
        return delta, target

    def trigger_morning_routine(self):
        """Executes the alarm and conversational assistant workflow."""
        print("\n==========================================")
        print(f"⏰ [WAKE UP BOT ACTIVATED] Time: {self.get_current_time().strftime('%Y-%m-%d %I:%M:%S %p %Z')}")
        print("==========================================")

        # 1. Start ringing the device alarm
        self.alarm.start_ringing()

        # 2. Wait for user to greet "Good morning"
        print(f"[Bot] Waiting for greeting ('{GREETING_TRIGGER}') to silence alarm...")
        greeted = False
        start_time = time.time()

        while not greeted:
            user_input = self.voice.listen("Say 'Good morning' to turn off the alarm: ")
            if GREETING_TRIGGER in user_input or "morning" in user_input:
                greeted = True
                self.alarm.stop_ringing()
            elif "stop" in user_input or "off" in user_input or "dismiss" in user_input:
                greeted = True
                self.alarm.stop_ringing()

            # Prevent endless loop if unattended (timeout after 2 minutes)
            if time.time() - start_time > 120:
                print("[Bot] Alarm timeout reached.")
                self.alarm.stop_ringing()
                break

        # 3. Respond with configured greeting
        self.voice.speak(GREETING_RESPONSE)

        # 4. Morning Assistant Interaction Loop
        while True:
            command = self.voice.listen("What would you like me to do? (e.g., 'latest news' or 'that is all')")

            if any(keyword in command for keyword in ["news", "headline", "headlines", "latest"]):
                self.voice.speak("Fetching the latest English news for you, Boss...")
                speech_text = get_morning_news_speech()
                self.voice.speak(speech_text)
                self.voice.speak(f"Is there anything else I can help you with, {USER_TITLE}?")
            elif any(keyword in command for keyword in ["no", "that's all", "that is all", "stop", "exit", "thank you", "thanks", "bye"]):
                self.voice.speak(f"Have an awesome and productive day ahead, {USER_TITLE}!")
                break
            elif command == "":
                continue
            else:
                self.voice.speak(
                    f"I heard: '{command}'. You can ask me to 'read the latest news', or say 'that is all' to finish."
                )

        print("[Bot] Morning routine completed. Resuming daily watch.")

    def run_scheduler(self):
        """Continuously monitors time and triggers routine every day at 6:00 AM IST."""
        print(f"🤖 [WakeUpBot Running] Timezone: {TIMEZONE} (GMT+5:30)")
        print(f"⏰ Daily alarm set for {ALARM_HOUR:02d}:{ALARM_MINUTE:02d} AM IST.")

        while True:
            seconds_remaining, next_target = self.get_seconds_until_next_alarm()
            hours = int(seconds_remaining // 3600)
            minutes = int((seconds_remaining % 3600) // 60)
            seconds = int(seconds_remaining % 60)

            print(f"[Schedule] Next alarm in {hours}h {minutes}m {seconds}s (at {next_target.strftime('%Y-%m-%d %I:%M:%S %p')})")

            # Sleep in intervals or until target
            if seconds_remaining > 5:
                time.sleep(min(seconds_remaining - 1, 60))
            else:
                time.sleep(max(seconds_remaining, 0))
                self.trigger_morning_routine()
                time.sleep(60)  # Avoid immediate re-trigger within the same minute


def main():
    parser = argparse.ArgumentParser(description="Python Android 6:00 AM Wake Up & News Bot")
    parser.add_argument("--now", action="store_true", help="Trigger the alarm and morning routine right now for testing")
    parser.add_argument("--test-news", action="store_true", help="Fetch and speak the latest English news right now")
    parser.add_argument("--test-alarm", action="store_true", help="Test the device alarm sound for 5 seconds")
    parser.add_argument("--status", action="store_true", help="Show current time in GMT+5:30 and countdown to next alarm")
    args = parser.parse_args()

    bot = WakeUpBot()

    if args.test_alarm:
        print("[Test] Ringing alarm for 5 seconds...")
        bot.alarm.start_ringing()
        time.sleep(5)
        bot.alarm.stop_ringing()
        print("[Test] Done.")
        return

    if args.test_news:
        print("[Test] Fetching latest English news via Gemini / RSS...")
        speech = get_morning_news_speech()
        print(f"[News Briefing]:\n{speech}\n")
        bot.voice.speak(speech)
        return

    if args.status:
        now = bot.get_current_time()
        secs, target = bot.get_seconds_until_next_alarm()
        print(f"Current Time (GMT+5:30): {now.strftime('%Y-%m-%d %I:%M:%S %p')}")
        print(f"Next 6:00 AM Alarm:     {target.strftime('%Y-%m-%d %I:%M:%S %p')}")
        print(f"Time Remaining:         {int(secs//3600)}h {int((secs%3600)//60)}m {int(secs%60)}s")
        return

    if args.now:
        print("[Test] Triggering morning routine immediately...")
        bot.trigger_morning_routine()
        return

    # Normal scheduled mode
    try:
        bot.run_scheduler()
    except KeyboardInterrupt:
        print("\n[Bot] Shutting down gracefully. Goodbye!")
        sys.exit(0)


if __name__ == "__main__":
    main()
