Feather-i3wm-dotfiles

"WM" (https://img.shields.io/badge/WM-i3wm-89b4fa?style=for-the-badge&logo=i3&logoColor=1e1e2e)
"Bar" (https://img.shields.io/badge/Bar-Polybar-cba6f7?style=for-the-badge)
"Launcher" (https://img.shields.io/badge/Launcher-Rofi-a6e3a1?style=for-the-badge)
"OS" (https://img.shields.io/badge/OS-Linux%20Mint-88c0d0?style=for-the-badge&logo=linux-mint&logoColor=1e1e2e)

A customized Linux desktop environment built around i3wm, featuring a carefully integrated setup of Polybar, Rofi, Picom, Conky, Dunst, Neovim, Fastfetch, Yazi, Cava, Starship, and more.

This repository contains my personal dotfiles, scripts, themes, wallpapers, fonts, and music configuration for Linux Mint.

---

🎥 Demo Video

Watch the desktop setup in action:

https://github.com/user-attachments/assets/b64947de-7718-490c-88f2-441e6c0e9976

---

🎨 Theme Showcase

The setup includes multiple customizable desktop themes. Click a theme to expand its screenshot gallery.

<details open>
<summary><b>1. Midnight Rain / Cyberpunk (Default)</b></summary><br><p align="center">
  <img src="https://github.com/user-attachments/assets/a7fc9e71-40fe-4fb3-8d07-145eb8001fb2" width="49%" alt="Midnight Rain - Desktop Overview" />
  <img src="https://github.com/user-attachments/assets/14698fd5-1f1e-4782-9fc5-2f4809481649" width="49%" alt="Midnight Rain - Rofi Wallpaper Switcher" />
</p><p align="center">
  <img src="https://github.com/user-attachments/assets/648badf0-ae06-4de7-8adb-b87abc745bf1" width="49%" alt="Midnight Rain - Rofi Launcher and Tiling" />
  <img src="https://github.com/user-attachments/assets/527695dc-6518-4122-8d5e-9227f1f5e8bc" width="49%" alt="Midnight Rain - Rofi Power Menu" />
</p></details><details>
<summary><b>2. Theme 2</b></summary><br><p align="center">
  <img src="PASTE_IMAGE_1_URL_HERE" width="49%" alt="Theme 2 - Desktop Overview" />
  <img src="PASTE_IMAGE_2_URL_HERE" width="49%" alt="Theme 2 - Launcher" />
</p><p align="center">
  <img src="PASTE_IMAGE_3_URL_HERE" width="49%" alt="Theme 2 - Wallpaper Switcher" />
  <img src="PASTE_IMAGE_4_URL_HERE" width="49%" alt="Theme 2 - Power Menu" />
</p></details><details>
<summary><b>3. Theme 3</b></summary><br><p align="center">
  <img src="PASTE_IMAGE_1_URL_HERE" width="49%" alt="Theme 3 - Desktop Overview" />
  <img src="PASTE_IMAGE_2_URL_HERE" width="49%" alt="Theme 3 - Launcher" />
</p><p align="center">
  <img src="PASTE_IMAGE_3_URL_HERE" width="49%" alt="Theme 3 - Wallpaper Switcher" />
  <img src="PASTE_IMAGE_4_URL_HERE" width="49%" alt="Theme 3 - Power Menu" />
</p></details><details>
<summary><b>4. Theme 4</b></summary><br><p align="center">
  <img src="PASTE_IMAGE_1_URL_HERE" width="49%" alt="Theme 4 - Desktop Overview" />
  <img src="PASTE_IMAGE_2_URL_HERE" width="49%" alt="Theme 4 - Launcher" />
</p><p align="center">
  <img src="PASTE_IMAGE_3_URL_HERE" width="49%" alt="Theme 4 - Wallpaper Switcher" />
  <img src="PASTE_IMAGE_4_URL_HERE" width="49%" alt="Theme 4 - Power Menu" />
</p></details>---

🚀 Installation Guide

Tested on: Linux Mint

1. Clone the Repository

git clone https://github.com/dot-bhavesh/Feather-i3wm-dotfiles.git ~/Feather-i3wm-dotfiles
cd ~/Feather-i3wm-dotfiles

2. Run the Installer

Make the installation script executable:

chmod +x install.sh

Start the interactive installer:

./install.sh

Interactive Installer Controls:

Key| Action
"↑" / "↓" or "j" / "k"| Navigate through components
"Space"| Select / deselect an item
"a"| Select / deselect all items
"f"| Select Full Install
"Enter"| Apply selected components
"q"| Quit the installer

Full Installation (without the interactive menu):

./install.sh --full

What the Installer Does

The installer automates the setup process:

- Installs i3wm if it is not already installed.
- Checks for missing dependencies and installs only those that are required.
- Installs components such as Rofi, Polybar, Fastfetch, Yazi, Cava, Starship, Feh, Dunst, Conky, Flameshot, Thunar, Xdotool, Wmctrl, Pavucontrol, Autotiling, and others.
- Backs up existing configuration files to "~/.config-backups/".
- Copies the selected dotfiles and configurations.
- Installs fonts and supporting resources.
- Sets up wallpapers in "~/Wallpaper" and music files in "~/Music".

3. Log Into i3wm

After installation:

1. Log out of your current desktop session.
2. On the Linux Mint login screen, open the session selector.
3. Select i3.
4. Log back in.

Your i3wm desktop environment should now be ready.

---

🎨 Theme Switching & Customization

Switch between desktop themes using:

"Alt + Shift + T"

You can also use the theme switcher icon in Polybar.

The theme switcher script is located at:

~/.config/i3/polybar/scripts/theme-switch.sh

It automatically updates the following components:

Component| Configuration
Polybar| "colors.ini" and ".current_theme"
Rofi| "colors.rasi"
XFCE Terminal| Terminal color scheme via "xfconf-query"
Cava| Gradient colors in "config"
Starship| Color palette in "starship.toml"
i3wm| Window border colors
Wallpaper| Desktop background using Feh

After switching themes, Polybar is automatically reloaded to apply the changes.

---

📚 Extra Reference & Details

<details>
<summary><b>📁 Repository Structure</b></summary><br>Feather-i3wm-dotfiles/
├── install.sh
├── README.md
└── Dotfiles/
    ├── i3/
    ├── polybar/
    ├── rofi/
    ├── picom/
    ├── picom-build/
    ├── conky/
    ├── dunst/
    ├── nvim/
    ├── fastfetch/
    ├── yazi/
    ├── cava/
    ├── flameshot/
    ├── kew/
    ├── spotdl/
    ├── scrcpy/
    ├── fonts/
    ├── Wallpaper/
    ├── Music/
    ├── starship.toml
    └── redshift.conf

</details><details>
<summary><b>🧩 Components Overview</b></summary><br>Window Manager — i3wm

- Configures tiling layouts and floating window rules.
- Custom window gaps ("inner 5", "top 31").
- Minimal "2px" pixel borders.
- Custom keyboard shortcuts and workspace navigation.
- Caps Lock remapped to Escape.
- Elantech touchpad configuration.
- Automatically launches background services, including Autotiling, Feh, Dunst, Network Manager Applet, Redshift GTK, Parcellite, Picom, Conky, and Polybar.

Status Bar — Polybar

Features a customized multi-section bar design using rounded pill modules:

- Left, center, and right pill sections.
- Custom workspace and taskbar scripts.
- Active window title display.
- Quick application launchers.
- Date and time display.
- Brightness and PulseAudio controls.
- Picom animation toggle.
- Theme switcher.
- System power menu.

Application Launcher & Menus — Rofi

Includes three main interfaces:

1. Application Launcher

- Application search using "drun".
- Command execution using "run".
- File browser.
- Window switcher.
- Application icons and custom styling.

2. Wallpaper Switcher

- Located at "~/.config/rofi/select_wallpaper.sh".
- Automatically detects the active theme.
- Loads wallpapers from "~/Wallpaper/<theme>".
- Provides thumbnail previews.
- Applies the selected wallpaper using Feh.

3. Power Menu

- Shutdown.
- Reboot.
- Logout.
- Displays last login and system uptime information.

Compositor & Desktop Customization

Picom

- Custom compositor configuration.
- Animation and no-animation profiles.
- Xrender backend.

Conky

- Custom bottom-left desktop date widget.

Dunst

- Customized notification styling.

Fonts

- JetBrainsMono Nerd Font.
- Iosevka Nerd Font.
- Feather icons.
- Font Awesome.
- Additional icon fonts.

Terminal & CLI/TUI Tools

Tool| Purpose
Neovim| Terminal-based text editor
Fastfetch| System information display
Yazi| Terminal file manager
Cava| Audio visualizer
Starship| Custom shell prompt
Kew| Terminal music player
SpotDL| Music downloading tool
Flameshot| Screenshot utility

Media & User Directories

The repository also includes:

- Wallpapers installed in "~/Wallpaper".
- Music files installed in "~/Music".
- Supporting media and configuration resources.

The installer replaces hardcoded "/home/bhavesh" paths and "Desktop/Everything" references with the appropriate "$HOME" paths.

</details><details>
<summary><b>⌨️ Keybindings & Controls</b></summary><br>Application Shortcuts

Shortcut| Action
"Alt + Space"| Open Rofi application launcher
"Alt + Tab"| Open Rofi window switcher
"Ctrl + Shift + W"| Open wallpaper switcher
"Ctrl + Alt + L"| Open power menu
"Alt + Shift + T"| Open theme switcher
"Alt + t"| Launch terminal
"Super + b"| Launch Firefox
"Super + e"| Open Thunar file manager
"Ctrl + Shift + Esc"| Open XFCE Task Manager

Window Management

Shortcut| Action
"Alt + x"| Close focused window
"Alt + f"| Toggle fullscreen
"Alt + Shift + Space"| Toggle floating mode
"Ctrl + Alt + h" / "v"| Split horizontally / vertically
"Ctrl + Alt + s" / "e"| Set stacking layout / toggle split layout
"Ctrl + Alt + d"| Toggle focus between tiling and floating windows
"Ctrl + Alt + a"| Focus parent container
"Alt + h" / "j" / "k" / "l"| Focus left / down / up / right
"Alt + Arrow Keys"| Navigate between windows

Workspace Management

Shortcut| Action
"Alt + q" / "w" / "e" / "r"| Switch to workspace 1 / 2 / 3 / 4
"Alt + Shift + q" / "w" / "e" / "r"| Move window to workspace 1 / 2 / 3 / 4
"Alt + Shift + h" / "j" / "k" / "l"| Move focused window in the specified direction
"Alt + Shift + Arrow Keys"| Move focused window in the specified direction

i3wm Controls

Shortcut| Action
"Alt + Shift + c"| Reload i3 configuration
"Alt + Shift + v"| Restart i3 in place
"Alt + Shift + Esc"| Exit i3
`Alt + ``| Enter resize mode
"h" / "j" / "k" / "l"| Resize focused window in resize mode
Arrow Keys| Resize focused window in resize mode
"Enter" / "Esc" / `Alt + ``| Exit resize mode

System Controls

Shortcut| Action
"Print"| Take screenshot using Flameshot GUI
"Shift + Print"| Take screenshot after a 3-second delay
"Super + Left" / "Right"| Decrease / increase volume by 5%
"Super + Up" / "Down"| Increase / decrease brightness by 5%
"Scroll Lock"| Run "~/scroll_lock_toggle.sh"

</details><details>
<summary><b>🛠️ Commands & Troubleshooting</b></summary><br>Validate i3 Configuration

Check the i3 configuration for syntax errors:

i3 -C -c ~/.config/i3/config

Restart i3 and Polybar

i3-msg restart
~/.config/i3/polybar/launch.sh

Rebuild Font Cache

After installing additional fonts:

fc-cache -f ~/.local/share/fonts

Test Rofi Menus

Launch the Rofi application menu:

rofi -show drun -show-icons

Test the wallpaper switcher:

~/.config/rofi/select_wallpaper.sh

Test the power menu:

~/.config/rofi/powermenu.sh

Check for Hardcoded Paths

Search active configurations for leftover "/home/bhavesh" references:

grep -rn "/home/bhavesh" \
~/.config/i3 \
~/.config/polybar \
~/.config/rofi \
~/.fehbg \
~/.bashrc 2>/dev/null || echo "No leftover /home/bhavesh paths found"

</details>---

⭐ Support

If you like this setup, consider giving the repository a ⭐ on GitHub!

Feel free to fork it, customize it, and make it your own.

Enjoy your Feather i3wm setup!
