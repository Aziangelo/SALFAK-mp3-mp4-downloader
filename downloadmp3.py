import yt_dlp
import os
from pathlib import Path

def download_audio(link):
    downloads_path = str(Path.home() / "Downloads")
    
    ydl_opts = {
        'format': 'bestaudio/best',
        'outtmpl': os.path.join(downloads_path, '%(title)s.%(ext)s'),
        'postprocessors': [{
            'key': 'FFmpegExtractAudio',
            'preferredcodec': 'mp3',
            'preferredquality': '192',
        }],
    }
    
    try:
        print(f"Saving audio to: {downloads_path}")
        with yt_dlp.YoutubeDL(ydl_opts) as ydl:
            ydl.download([link])
        print("Download finished :)")
    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    video_url = input("Paste the link for audio: ")
    download_audio(video_url)