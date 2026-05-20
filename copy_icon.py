import shutil
import os

src = r"C:\Users\Siv(ass)\.gemini\antigravity\brain\d809d9b7-73bc-4728-8bbb-9c3f3800d44b\cyber_snake_icon_1779252457914.png"
dst = r"C:\Users\Siv(ass)\.gemini\antigravity\scratch\cyber-snake\icon.png"

try:
    if os.path.exists(src):
        shutil.copy(src, dst)
        print("Success: Copied icon to destination.")
    else:
        print("Error: Source file does not exist.")
except Exception as e:
    print(f"Error: {e}")
