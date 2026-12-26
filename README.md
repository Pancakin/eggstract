# Eggstract

A small desktop app that turns a YouTube link into a direct media URL. Paste a link, click a button, and copy the resulting stream URL. Under the hood it calls [yt-dlp](https://github.com/yt-dlp/yt-dlp) and shows you the result.

Built with C++ and Qt 6 (QML for the UI, a C++ backend for the logic).

![image](screenshots/screenshot.png)

## Features

- Paste a video link and get a direct media URL (`yt-dlp -g`)
- One-click copy to clipboard
- Optional: use cookies from your browser (Brave, Chrome, Chromium, Edge, Firefox, Opera, Safari, Vivaldi, Whale) for age-restricted or login-gated videos
- Non-blocking UI: yt-dlp runs as a separate process while the interface stays responsive
- Readable error messages straight from yt-dlp
- Themed dark UI

## Requirements

- Qt 6 (Quick, Quick Controls 2, Quick Layouts)
- CMake
- A C++17 compiler
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) available in your `PATH`

## Build

```sh
git clone https://github.com/Pancakin/eggstract.git
cd eggstract
cmake -B build -G Ninja
cmake --build build
./build/eggstract
```

## Usage

1. Run the app.
2. Paste a YouTube link into the text field.
3. (Optional) Tick **Use Cookies** and pick your browser.
4. Press **Get link** or hit Enter.
5. Click **Copy** to put the resulting URL on your clipboard.
