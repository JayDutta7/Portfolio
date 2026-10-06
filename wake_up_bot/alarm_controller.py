"""Alarm Controller: Rings alarm on Android (via Termux or ADB) and desktop environments."""
import math
import os
import shutil
import struct
import subprocess
import threading
import time
import wave
from config import ALARM_FILE


def generate_default_alarm_sound(file_path: str, duration_sec: float = 2.0):
    """
    Generates a high-pitch pulsing alarm tone WAV file using pure standard library
    so no external audio assets or downloads are required.
    """
    if os.path.exists(file_path):
        return

    sample_rate = 44100
    total_frames = int(sample_rate * duration_sec)
    freq1 = 880  # A5 note
    freq2 = 1760 # A6 note

    with wave.open(file_path, "w") as wav_file:
        wav_file.setnchannels(1)  # Mono
        wav_file.setsampwidth(2)  # 16-bit
        wav_file.setframerate(sample_rate)

        frames = bytearray()
        for i in range(total_frames):
            t = float(i) / sample_rate
            # 4 beeps per second pattern
            beep_phase = math.floor(t * 4) % 2
            if beep_phase == 0:
                amplitude = 0.5 * 32767
                val = int(amplitude * math.sin(2.0 * math.pi * freq1 * t))
            else:
                amplitude = 0.3 * 32767
                val = int(amplitude * math.sin(2.0 * math.pi * freq2 * t))

            frames.extend(struct.pack("<h", val))

        wav_file.writeframes(frames)


class AlarmController:
    """Controls ringing and stopping alarms across Android (Termux / ADB) and Desktop."""

    def __init__(self):
        self.is_ringing = False
        self._thread = None
        self.is_termux = shutil.which("termux-api") is not None or shutil.which("termux-media-player") is not None
        self.has_adb = shutil.which("adb") is not None

        # Ensure default alarm sound exists
        generate_default_alarm_sound(ALARM_FILE)

    def trigger_android_intent_alarm(self, hour: int = 6, minute: int = 0):
        """
        Attempts to launch the native Android Clock Alarm via Android Intent.
        Works in Termux (`am start`) or from PC via `adb`.
        """
        intent_cmd = [
            "am", "start",
            "-a", "android.intent.action.SET_ALARM",
            "--ei", "android.intent.extra.HOUR", str(hour),
            "--ei", "android.intent.extra.MINUTES", str(minute),
            "--ez", "android.intent.extra.SKIP_UI", "true"
        ]

        if self.is_termux:
            try:
                subprocess.run(intent_cmd, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
                print("[Alarm] Triggered native Android alarm via intent.")
            except Exception as e:
                print(f"[Alarm] Termux intent notice: {e}")
        elif self.has_adb:
            try:
                subprocess.run(["adb", "shell"] + intent_cmd, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
                print("[Alarm] Triggered native Android alarm via ADB.")
            except Exception as e:
                print(f"[Alarm] ADB notice: {e}")

    def _ring_loop(self):
        """Background loop that continuously plays alarm sound until stopped."""
        print("[Alarm] *** ALARM IS RINGING! WAKE UP! ***")

        # In Termux: Maximize alarm volume and vibrate device
        if self.is_termux:
            subprocess.run(["termux-volume", "alarm", "15"], stderr=subprocess.DEVNULL, stdout=subprocess.DEVNULL)

        while self.is_ringing:
            # Termux native media player
            if self.is_termux and shutil.which("termux-media-player"):
                subprocess.run(["termux-vibrate", "-t", "500", "-f"], stderr=subprocess.DEVNULL, stdout=subprocess.DEVNULL)
                subprocess.run(["termux-media-player", "play", ALARM_FILE], stderr=subprocess.DEVNULL, stdout=subprocess.DEVNULL)
                time.sleep(2.0)
            elif shutil.which("afplay"):  # macOS
                subprocess.run(["afplay", ALARM_FILE], stderr=subprocess.DEVNULL, stdout=subprocess.DEVNULL)
            elif shutil.which("aplay"):   # Linux ALSA
                subprocess.run(["aplay", ALARM_FILE], stderr=subprocess.DEVNULL, stdout=subprocess.DEVNULL)
            elif shutil.which("paplay"):  # Linux PulseAudio
                subprocess.run(["paplay", ALARM_FILE], stderr=subprocess.DEVNULL, stdout=subprocess.DEVNULL)
            else:
                # Terminal bell / beep fallback
                print("\a", end="", flush=True)
                time.sleep(0.5)

    def start_ringing(self):
        """Starts the continuous ringing process."""
        if not self.is_ringing:
            self.is_ringing = True
            # Also attempt to trigger Android system clock alarm intent
            self.trigger_android_intent_alarm()
            self._thread = threading.Thread(target=self._ring_loop, daemon=True)
            self._thread.start()

    def stop_ringing(self):
        """Stops the alarm immediately."""
        self.is_ringing = False
        if self.is_termux and shutil.which("termux-media-player"):
            subprocess.run(["termux-media-player", "stop"], stderr=subprocess.DEVNULL, stdout=subprocess.DEVNULL)
        print("[Alarm] Alarm has been turned off.")


if __name__ == "__main__":
    alarm = AlarmController()
    print("Testing alarm for 3 seconds...")
    alarm.start_ringing()
    time.sleep(3)
    alarm.stop_ringing()
    print("Test finished.")
