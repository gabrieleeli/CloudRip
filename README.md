# CloudRip: A Universal Media Downloader 🎬🎵

A lightweight, customized desktop application built with Python (Tkinter) and built alongside `yt-dlp` and `FFmpeg` with the help of `Google Gemini` to comfortably pull crisp, multi-platform media files.

This is mostly a <ins>**vibecoded program**</ins> (I did make my own fixes to things I do understand) using **Google Gemini** for the goal of bringing people a simple and lightweight program, while having not a lot of knowledge but smart enough to understand code, so people don't have to go onto multiple websites realizing that downloading in HD costs money or that some sites are somewhat sketchy.

This program lets you download videos in **any Resolution, FPS, **and** Audio Bitrate** as **MP4, MKV, MOV,** or **WebM** from sites like *YouTube* and *Medal*! The program also lets you strip the audio from any video in **any bitrate** as **MP3, M4A,** or **WAV** from sites like *YouTube Music* (or just regular *YouTube*) and *Soundcloud*!

Unfortunately, as of now, *Spotify*, *Threads*, *BiliBili*, and *Streaming Platforms* are <ins>**not supported**</ins> due to certain restrictions. 

***Please make sure that you are logged in to websites like YouTube or you'll run into authentication issues!***

As of now, the tested and working websites to use this program on are: 
- *YouTube*
- *YouTube Music*
- *Instagram*
- *Twitch*
- *Medal* (basically *Medal Bypass*)
- *Facebook*
- *SoundCloud*
- *X/Twitter*
- *Twitter*

~~Oh by the way, the Bitrate goes from Lossless (Video/Audio's exisiting default) all the way down to 8kbps~~

---

## ✨ Features

*   **Video Downloader Tab:** Supports pulling multiple resolution ceilings (up to 4K/2K/1080p), tracking target frame rates, and container format mappings (**MP4, MKV, MOV, WEBM**).
*   **Audio Extractor Tab:** Dedicated standalone core strips video layers completely inside the buffer cache to output pure sound files (**MP3, M4A, WAV**).
*   **The Deep-Fried Grid Preset:** Includes **8 kbps** and **16 kbps** mono distortion presets to give you a crisp, crunchy, perfectly fried lofi audio natively.
*   **Lossless Rendering:** Supports raw, untouched direct byte-for-byte stream extraction without re-encoding quality degradation (valid for MKV video wrappers, and M4A/WAV audio tracks).

---

## 📝 Planned Features
* **Support for More Websites/Services:** Self-explanatory.
* **Abort Button:** Be able to abort/stop conversions.
* **Auto--Updates:** Make the program able to auto-update.

---

## 🐧 Linux: Step by Step

Download the ready-made files from the [Releases page](https://github.com/gabrieleeli/CloudRip/releases/latest). Pick **one** of the two options below. Both are for x86_64.

### Option A: AppImage (most distributions)

Python, yt-dlp, FFmpeg and Deno are already included.

1. Download [CloudRip-x86_64.AppImage](https://github.com/gabrieleeli/CloudRip/releases/latest/download/CloudRip-x86_64.AppImage).
2. Open a terminal in the download folder:
   ```bash
   cd ~/Downloads
   ```
3. Make the file executable (only needed once):
   ```bash
   chmod +x CloudRip-x86_64.AppImage
   ```
4. Run it:
   ```bash
   ./CloudRip-x86_64.AppImage
   ```

If you get a FUSE error, run `./CloudRip-x86_64.AppImage --appimage-extract-and-run` instead.

### Option B: Arch Linux package

1. Download [cloudrip-0.0.1-1-any.pkg.tar.zst](https://github.com/gabrieleeli/CloudRip/releases/latest/download/cloudrip-0.0.1-1-any.pkg.tar.zst).
2. Open a terminal in the download folder:
   ```bash
   cd ~/Downloads
   ```
3. Install it (dependencies are installed automatically):
   ```bash
   sudo pacman -U cloudrip-0.0.1-1-any.pkg.tar.zst
   ```
4. Start **CloudRip** from your application menu, or type `cloudrip` in a terminal.

To uninstall: `sudo pacman -R cloudrip`

### How to download a video or audio

1. Paste the link into **URL Link**.
2. Choose the destination folder with **Browse...**.
3. Select the **Video Downloader** or **Audio Extractor** tab and set format and quality.
4. Click **Start Download Process**.

### Building from source (optional)

* **AppImage** (requires `git`, `curl`, `unzip` and `uv`):
  ```bash
  git clone https://github.com/gabrieleeli/CloudRip
  cd CloudRip
  packaging/appimage/build.sh
  ```
  The result is in `dist/`.
* **Arch package** (requires `git` and `base-devel`):
  ```bash
  git clone https://github.com/gabrieleeli/CloudRip
  cd CloudRip/packaging/arch
  makepkg -si
  ```

---

## 🛠️ Local Development & Script Execution

### Prerequisites

Ensure you have **Python 3.10+** installed on your system environment.

### 1. Clone & Set Up Directory Workspace
```bash
git clone https://github.com
cd CloudRip
```

### 2. Install Python Core Dependencies
```bash
pip install yt-dlp
```

### 3. Add External Executable Binary Dependencies
To run the raw code script locally or compile the source engine via command-line arguments, you must place your static binaries and graphics files directly in the root project directory side-by-side:
*   **`ffmpeg.exe`** (Static binary extracted from the Gyan.dev release `/bin` folder directory).
*   **`ffprobe.exe`** (Static binary extracted from the Gyan.dev release `/bin` folder directory).
*   **`iconfinal.ico`** (Your custom app logo graphic layer file asset).

### 4. Run the Interface Application Script
```bash
python main.py
```
```json
{
  "version": "0.0.1",
  "url": "https://github.com"
}
```

## License
Open-source, free to use, modify, or redistribute for educational and non-commercial purposes, with credit required. Reselling (original or modified) is forbidden. See our full terms in [LICENSE.md](LICENSE.md)
