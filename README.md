# 🔐 Python & HTML Authentication Web Application

A complete, self-contained **Flask + SQLite + HTML/CSS/JS** authentication system featuring single-screen login with **4-Digit PIN** or **Complex Password** enforcement, real-time restriction warnings, **Admin approval workflows** for new registrations and password resets, **Excel (`.xlsx`) export**, persistent local storage (`users.db` + JSON backup), a **🎨 Appearance** theme/layout switcher (`localStorage`), and **Windows `.bat` scripts** for one-click Python setup and server control.

---

## ✨ Features

* **Single Login Screen:** Automatically detects whether the user is a **Normal User** or **Admin**—no separate login portal required.
* **4-Digit PIN vs. Strong Password Enforcement:**
  * Option 1: Exact **4-digit numeric PIN** (`0000`–`9999`).
  * Option 2: **Complex Password** (8+ characters with at least 1 uppercase letter, 1 lowercase letter, 1 number, and 1 symbol).
  * Live real-time restriction warnings and submission blocking on both frontend (JS) and backend (Python).
* **Admin Approval System:**
  * The **first registered account** automatically becomes the **Master Admin (Auto-Approved)**.
  * All subsequent registrations (Normal or Admin) remain **Pending** until approved by an Admin.
* **Forgot Password / PIN with Admin Approval:** Users can submit a reset request from the login page; the **old** credential stays active until an Admin clicks **Approve Reset** in the Admin Panel.
* **Full-View Admin Control Panel:**
  * Top-aligned, full-width responsive table showing ID, Full Name, Phone, DOB, Username, Password/PIN, Reset Requests, Role, Status, Registered Time, Last Login Time, and Actions.
  * Create new user/admin logins directly (`+ Create New Login`).
  * Change any user's role (`Normal` ↔ `Admin`).
  * Edit all user details (`Edit`).
  * Export all user records to an Excel file (`⬇ Generate Excel (.xlsx)`).
* **Persistent Local Storage:** Automatically stores all accounts, timestamps, and password resets in **SQLite (`users.db`)** and syncs a readable backup to **`users_local_backup.json`**.
* **🎨 Appearance Switcher (`localStorage` persisted):**
  * **4 Color Themes:** *Clean Daylight* (default), *Midnight Studio*, *OLED Pitch Black*, and *Cyber Emerald*.
  * **2 Workspace Layouts:** *Split Side-by-Side* and *Centered Single Column*.
* **Automated Setup & Server Management Scripts (`.bat`):**
  * `setup_python.bat` — Checks Python, installs **Python 3.12** via `winget` if missing, upgrades `pip`, installs dependencies, and initializes the database.
  * `setup.bat` — Verifies existing Python installation, checks `templates/`, installs `flask` & `openpyxl`, and initializes `users.db`.
  * `run_app.bat` — Installs missing packages, launches the server on port `5000`, and opens the browser.
  * `restart_app.bat` — Cleanly stops and restarts the server on port `5000`.
  * `stop_app.bat` — Terminates the running server on port `5000`.

---

## 💻 Hardware & Software Requirements

### Hardware Requirements
| Component | Minimum | Recommended |
| :--- | :--- | :--- |
| **Processor (CPU)** | Dual-Core 1.6 GHz (x86/x64 or ARM) | Quad-Core 2.0 GHz or higher |
| **Memory (RAM)** | 2 GB RAM | 4 GB RAM or higher |
| **Storage** | 100 MB free disk space | 500 MB free disk space (for database & Excel exports) |
| **Display** | 1024 × 768 resolution | 1366 × 768 or 1920 × 1080 (Full HD for full-width Admin Panel) |
| **Network** | Not required (runs locally on `127.0.0.1`) | Standard LAN/Wi-Fi (optional for package installation) |

### Software Requirements & Recommended Python Versions
| Software / Dependency | Version / Details |
| :--- | :--- |
| **Operating System** | Windows 10 / 11 *(for `.bat` scripts)*; macOS or Linux *(run manually via `python3 app.py`)* |
| **Python (Recommended)** | **Python 3.14** *(best new setup)* or **Python 3.12** *(stable & auto-installed by `setup_python.bat`)* |
| **Python (Minimum)** | Python **3.11+** *(avoid Python 3.10 and older, which reached end of life)* |
| **Flask** | `flask` (Web framework & templating engine) |
| **OpenPyXL** | `openpyxl` (Excel `.xlsx` report generation) |
| **Database** | SQLite 3 (built into Python standard library — no separate server needed) |
| **Web Browser** | Modern browser (Google Chrome, Microsoft Edge, Mozilla Firefox, or Safari) with JavaScript enabled |

---

## 📂 Project Structure

```text
Auth App Project 1/
├── app.py                      # Flask backend, validation & SQLite/JSON storage logic
├── setup_python.bat            # Auto-installs Python 3.12 (via winget) + packages + DB init
├── setup.bat                   # First-time project setup (checks Python, installs packages, DB init)
├── run_app.bat                 # Windows script to start server & open browser
├── restart_app.bat             # Windows script to restart the server cleanly
├── stop_app.bat                # Windows script to stop the server on port 5000
├── users.db                    # Auto-created SQLite database (persistent)
├── users_local_backup.json     # Auto-synced readable JSON backup
└── templates/
    ├── base.html               # Shared layout, themes, top corner bar & Appearance switcher
    ├── login.html              # Single login page with 4-Digit PIN / Password option
    ├── register.html           # Registration page with Normal/Admin role & live rules
    ├── forgot_password.html    # Password/PIN reset request page (requires Admin approval)
    ├── dashboard.html          # Normal user profile dashboard
    ├── admin_dashboard.html    # Full-view Admin control panel + Excel export + Create Login
    ├── admin_create_user.html  # Admin form to create new user/admin accounts directly
    └── edit_user.html          # Admin form to edit any user's details, role, or status
```

---

## 🚀 Installation & Usage

### Option 1: One-Click Automated Setup & Run (Windows)
1. Clone or download this repository to your computer.
2. **If Python is NOT installed yet:** Double-click **`setup_python.bat`**.
   * Automatically installs **Python 3.12** via `winget` (or opens the official download page if `winget` is unavailable).
   * Once installed, close the window and double-click **`setup_python.bat`** again to install `flask` and `openpyxl` and initialize the database.
3. **If Python is already installed:** Double-click **`setup.bat`** to verify dependencies and initialize `users.db` and `users_local_backup.json`.
4. Double-click **`run_app.bat`** to launch the server at `http://127.0.0.1:5000` and open it in your browser.
5. Use **`restart_app.bat`** to restart or **`stop_app.bat`** to stop the server anytime.

### Option 2: Manual Setup (Windows / macOS / Linux)
1. Open a terminal inside the project folder.
2. Install dependencies:
   ```bash
   pip install flask openpyxl
   ```
3. Start the server:
   ```bash
   python app.py
   ```
4. Open your browser and navigate to **`http://127.0.0.1:5000`**.

---

## 🔑 First-Time Setup Guide

1. Go to **`http://127.0.0.1:5000/register`**.
2. Register the **first account** — it will automatically be assigned as the **Master Admin (Auto-Approved)**.
3. Log in with that account to access the **Admin Control Panel**, where you can:
   * Approve pending user registrations.
   * Approve or reject Forgot Password / PIN reset requests.
   * Create new accounts directly or edit existing user details.
   * Toggle user roles between `NORMAL` and `ADMIN`.
   * Generate and download an Excel report (`.xlsx`) of all registered users.

---

## ⚠️ Security Note

This project stores passwords/PINs in readable format inside `users.db` and `users_local_backup.json` so the Admin Panel can display them for **local demo, testing, or educational use**. For public production deployments, replace plain-text storage with one-way password hashing (e.g., `werkzeug.security.generate_password_hash`) and set a strong environment-based `SECRET_KEY`.

---

## 📄 License

This project is open-source and available under the **MIT License**.
