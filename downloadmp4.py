import yt_dlp
import os
from pathlib import Path

def download_video(link):
    # find the downloads folder automatically
    downloads_path = str(Path.home() / "Downloads")
    
    ydl_opts = {
        'format': 'best',
        # join the folder path with the filename
        'outtmpl': os.path.join(downloads_path, '%(title)s.%(ext)s'),
    }
    
    try:
        print(f"Saving to: {downloads_path}")
        with yt_dlp.YoutubeDL(ydl_opts) as ydl:
            ydl.download([link])
        print("Download finished :)")
    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    video_url = input("Paste the video link here: ")
    download_video(video_url)