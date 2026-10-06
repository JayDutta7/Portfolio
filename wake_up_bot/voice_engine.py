"""Voice Engine: Handles Speech-to-Text (STT) and Text-to-Speech (TTS) for Android and Desktop."""
import os
import shutil
import subprocess
import sys


class VoiceEngine:
    """Voice assistant engine supporting Termux API, desktop TTS, and microphone STT."""

    def __init__(self):
        self.is_termux = shutil.which("termux-tts-speak") is not None
        self.has_say = shutil.which("say") is not None  # macOS built-in TTS
        self.has_espeak = shutil.which("espeak") is not None

        # Check for pyttsx3 fallback
        self.pyttsx3_engine = None
        if not (self.is_termux or self.has_say):
            try:
                import pyttsx3
                self.pyttsx3_engine = pyttsx3.init()
            except Exception:
                pass

        # Check for speech_recognition module
        self.recognizer = None
        self.microphone = None
        try:
            import speech_recognition as sr
            self.recognizer = sr.Recognizer()
            self.microphone = sr.Microphone()
        except Exception:
            pass

    def speak(self, text: str):
        """Speaks out the given text using the available TTS engine."""
        print(f"\n[Bot Says]: {text}\n")

        # Android Termux TTS
        if self.is_termux:
            try:
                subprocess.run(["termux-tts-speak", text], check=True)
                return
            except Exception as e:
                print(f"[TTS Error in Termux]: {e}")

        # macOS native 'say'
        if self.has_say:
            try:
                subprocess.run(["say", text], check=True)
                return
            except Exception as e:
                print(f"[TTS Error in macOS]: {e}")

        # pyttsx3 offline cross-platform engine
        if self.pyttsx3_engine:
            try:
                self.pyttsx3_engine.say(text)
                self.pyttsx3_engine.runAndWait()
                return
            except Exception as e:
                print(f"[TTS Error in pyttsx3]: {e}")

        # Linux espeak fallback
        if self.has_espeak:
            try:
                subprocess.run(["espeak", text], check=True)
                return
            except Exception as e:
                print(f"[TTS Error in espeak]: {e}")

    def listen(self, prompt: str = "Listening...") -> str:
        """
        Listens to user voice input.
        Returns recognized lowercased text string.
        Falls back to terminal text input if no audio device is ready.
        """
        print(f"[Voice] {prompt}")

        # 1. Android Termux Speech-to-Text
        if shutil.which("termux-speech-to-text"):
            try:
                result = subprocess.run(
                    ["termux-speech-to-text"],
                    capture_output=True,
                    text=True,
                    timeout=15
                )
                text = result.stdout.strip().lower()
                if text:
                    print(f"[User Said (Android)]: {text}")
                    return text
            except Exception as e:
                print(f"[Termux STT Notice]: {e}")

        # 2. Python SpeechRecognition (Microphone)
        if self.recognizer and self.microphone:
            try:
                with self.microphone as source:
                    self.recognizer.adjust_for_ambient_noise(source, duration=0.8)
                    audio = self.recognizer.listen(source, timeout=8, phrase_time_limit=10)
                text = self.recognizer.recognize_google(audio).strip().lower()
                print(f"[User Said (Mic)]: {text}")
                return text
            except Exception as e:
                print(f"[Mic Notice]: {e}. Falling back to text input.")

        # 3. Interactive fallback (for testing or when microphone is unavailable)
        try:
            text = input("[You]: ").strip().lower()
            return text
        except (EOFError, KeyboardInterrupt):
            return "exit"


if __name__ == "__main__":
    voice = VoiceEngine()
    voice.speak("Testing voice engine. Hello Boss!")
    heard = voice.listen("Say something:")
    voice.speak(f"You said: {heard}")
