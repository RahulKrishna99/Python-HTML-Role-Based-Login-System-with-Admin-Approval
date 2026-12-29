# 🔐 Auth Studio — Python & HTML Authentication System

A complete, lightweight, and feature-rich authentication web application built with **Python (Flask)**, **SQLite**, and **HTML/CSS/JS**. It features a single-screen login experience with strict **4-Digit PIN** or **Complex Password** validation, real-time restriction warnings, **Admin approval workflows**, persistent local backups, **Excel (`.xlsx`) reporting**, a customizable **Appearance & Layout switcher**, and one-click Windows `.bat` scripts.

---

## ✨ Features

* **Single-Screen Login:** Automatically detects whether an account is a **Normal User** or an **Admin**—no separate "Login As" dropdown required.
* **Dual Security Modes (Live Enforced):**
  * **4-Digit PIN Only:** Strictly accepts 4 numeric digits (`0000`–`9999`) with live input blocking and warnings.
  * **Strong Password:** Compulsory minimum of 8 characters including **Uppercase (`A-Z`)**, **Lowercase (`a-z`)**, **Number (`0-9`)**, and **Symbol (`!@#$%^&*`)**.
* **Admin Approval Workflow:**
  * The **very first user** registered automatically becomes the **Master Admin (Auto-Approved)**.
  * All subsequent registrations (Normal or Admin) remain **Pending** until approved by an Admin.
* **Forgot Password / PIN with Admin Approval:** Users can submit reset requests directly from the login page. The new credential stays **restricted** until an Admin approves it, while the old credential remains active.
* **Complete Admin Control Panel:**
  * Top-aligned, full-width responsive view with zero horizontal cutoff.
  * Approve/Reject new accounts and password reset requests.
  * Create new User or Admin logins directly (`+ Create New Login`).
  * Toggle roles (`Normal` ↔ `Admin`) and edit full user details.
  * Export all registered user records and timestamps to **Excel (`.xlsx`)**.
  * Quick **Admin Panel** shortcut in the top-right corner bar.
* **Persistent Local Storage:** Automatically stores all records in `users.db` (SQLite) and syncs a readable local backup to `users_local_backup.json`.
* **🎨 Appearance Switcher (`localStorage` Persisted):**
  * **4 Color Themes:** *Clean Daylight*, *Midnight Studio*, *OLED Pitch Black*, and *Cyber Emerald*.
  * **2 Workspace Layouts:** *Split Side-by-Side* and *Centered Single Column*.
* **Windows Automation Scripts:** Includes `.bat` launchers to **run**, **stop**, and **restart** the server effortlessly.

---

## 📁 Project Structure

```text
Auth App Project 1/
├── app.py                      # Flask backend, validation, SQLite & Excel export
├── run_app.bat                 # One-click Windows launcher script
├── stop_app.bat                # One-click Windows stop script
├── restart_app.bat             # One-click Windows restart script
├── users.db                    # Auto-created SQLite database (persistent)
├── users_local_backup.json     # Auto-synced readable JSON backup
└── templates/
    ├── base.html               # Shared layout, themes, corner bar & Appearance dock
    ├── login.html              # Centered login card with PIN/Password selector
    ├── register.html           # Registration form with live validation checklist
    ├── forgot_password.html    # Password/PIN reset request form
    ├── dashboard.html          # Normal user profile dashboard
    ├── admin_dashboard.html    # Full-view Admin control panel
    ├── admin_create_user.html  # Admin form to create new accounts
    └── edit_user.html          # Admin form to edit user records
```

---

## 🚀 Quick Start

### Prerequisites
* **Python 3.8+** installed on your system.

### Option 1: One-Click Run (Windows)
1. Double-click **`run_app.bat`**.
2. It will automatically install `flask` and `openpyxl`, open `http://127.0.0.1:5000` in your default browser, and start the server.
3. Use **`stop_app.bat`** to terminate the server or **`restart_app.bat`** to restart it cleanly.

### Option 2: Manual Run (Terminal / Cross-Platform)
```bash
# Install dependencies
pip install flask openpyxl

# Start the Flask server
python app.py
```
Navigate to **`http://127.0.0.1:5000`** in your web browser.

---

## 🧭 Usage Guide

1. **Create Master Admin:** Open the app and click **Register here**. The first account created is automatically assigned **Admin** role and **Approved** status.
2. **Register Additional Users:** Any new Normal or Admin registration is marked **Pending** until an Admin clicks **Approve** inside the Admin Control Panel.
3. **Customize Appearance:** Click the **🎨 Appearance** button in the bottom-left corner to switch between color themes and workspace layouts. Preferences are saved automatically in `localStorage`.
4. **Export Reports:** Inside the Admin Panel, click **⬇ Generate Excel (.xlsx)** to download a timestamped report containing all user profiles, credentials, roles, approval statuses, and login times.

---

## ⚠️ Security Notice

This application is built for **local testing, learning, and internal demo purposes**, and stores passwords/PINs in readable format so the Admin Panel can display and export them. For public or production deployments, hash passwords using a one-way cryptographic algorithm (such as `werkzeug.security.generate_password_hash` or `bcrypt`) and replace `app.secret_key` with a secure environment variable.

---

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).
