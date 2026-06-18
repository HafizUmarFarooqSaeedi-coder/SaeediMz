# SaeediMzila Desktop Video Editor

A standalone, 100% offline desktop video editing application focused on AI-powered Roman Urdu transliteration and dynamic icon injection.

## Tech Stack
- **Frontend:** React + Vite + Electron (Vanilla CSS for premium dark mode theme).
- **Backend:** Python + FastAPI + `faster-whisper`.
- **Video Engine:** Local FFmpeg execution.

## Setup Instructions for Development

### Prerequisites
- **Node.js** (v18+)
- **Python** (v3.10+)

### 1. Install Frontend Dependencies
```bash
cd app
npm install
```

### 2. Install Backend Dependencies
```bash
cd engine
python -m venv venv
# Activate venv:
# Windows: .\venv\Scripts\activate
# Mac/Linux: source venv/bin/activate
pip install -r requirements.txt
```

### 3. Running Locally
You need to run both the frontend and backend simultaneously.

**Terminal 1 (Backend):**
```bash
cd engine
.\venv\Scripts\activate
python main.py
```

**Terminal 2 (Frontend):**
```bash
cd app
npm run dev
```

## Building the Standalone Offline Installer (.exe)

We have provided a `build.ps1` script that handles packaging the Python backend into a standalone `.exe` using PyInstaller, and packaging the Electron app using `electron-builder`.

To build the installer:
1. Open PowerShell as Administrator.
2. Run `.\build.ps1`
3. The final `.exe` installer will be located in the `app/dist/` folder.

*(Note: The first build might take some time to download the necessary Electron and PyInstaller binaries).*
