# Super-Fast-Search-Scripts

A collection of ultra-fast, GUI-driven search scripts for Windows, macOS, and Linux. These scripts are designed to be "Double-Click Ready" and offer a significantly faster experience than native OS file searching by utilizing low-level system APIs and smart folder resolution.

## 🚀 Key Features
- **Zero Configuration:** No dependencies like Python or Node.js. Uses native system languages (PowerShell, AppleScript, Bash).
- **GUI Interface:** Professional input dialogs and message boxes for a seamless user experience.
- **Folder Intelligence:** Automatically resolves system folders (e.g., typing "Downloads" instead of "C:\Users\Name\Downloads").
- **Optimized Performance:** 
  - **Windows:** Uses .NET `EnumerateFiles` API (up to 10x faster than standard searching).
  - **Unix:** Uses the highly optimized `find` utility with pre-configured exclusions for junk folders like `.git` and `node_modules`.
- **Recursion:** Deep recursive searching across all subdirectories.

## 📂 Included Scripts

### 1. `Search_Windows.bat`
- **Engine:** PowerShell + .NET FileSystem API.
- **UI:** Visual Basic InputBox & Windows Forms MessageBox.
- **How to Use:** Just double-click!

### 2. `Search_macOS.command`
- **Engine:** Zsh + Native `find` utility.
- **UI:** AppleScript Dialogs.
- **Setup:** Run `chmod +x Search_macOS.command` once in the terminal to enable double-clicking.

### 3. `Search_Linux.sh`
- **Engine:** Bash + Native `find` utility.
- **UI:** Zenity (requires `zenity` package, standard on Ubuntu/Fedora).
- **Setup:** Right-click -> Properties -> Permissions -> Check "Allow executing file as program".

## 🛠️ Performance Tips
When prompted for a folder, typing a standard name like `Downloads`, `Desktop`, or `Documents` will trigger an optimized search starting directly in those user directories, bypassing slow root-level scans.

## 🤝 Contributing
Feel free to fork this repository and add support for more specialized folder resolutions or alternative UI toolkits!
