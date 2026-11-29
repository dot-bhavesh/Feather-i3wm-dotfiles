# Feather-i3wm-dotfiles

![WM](https://img.shields.io/badge/WM-i3wm-89b4fa?style=for-the-badge&logo=i3&logoColor=1e1e2e)
![Bar](https://img.shields.io/badge/Bar-Polybar-cba6f7?style=for-the-badge)
![Launcher](https://img.shields.io/badge/Launcher-Rofi-a6e3a1?style=for-the-badge)
![OS](https://img.shields.io/badge/OS-Linux%20Mint-88c0d0?style=for-the-badge&logo=linux-mint&logoColor=1e1e2e)

Dotfiles for **i3wm**, **Polybar**, **Rofi** (App Launcher, Wallpaper Switcher, Power Menu), **Picom**, **Conky**, **Dunst**, **Neovim**, **Fastfetch**, **Yazi**, **Cava**, **Starship**, and matching **Wallpapers** (`~/Wallpaper`) and **Music** (`~/Music`) for **Linux Mint**.

---

## 🎥 Demo Video

https://github.com/user-attachments/assets/b64947de-7718-490c-88f2-441e6c0e9976

---

## 🎨 Theme Showcase

Click any theme below to expand its 4-screenshot preview:

<details open>
<summary><b>1. Midnight Rain / Cyberpunk (Default)</b></summary>
<br>

<p align="center">
  <img src="https://github.com/user-attachments/assets/a7fc9e71-40fe-4fb3-8d07-145eb8001fb2" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Desktop Overview" />
  <img src="https://github.com/user-attachments/assets/14698fd5-1f1e-4782-9fc5-2f4809481649" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Rofi Wallpaper Switcher" />
</p>

<p align="center">
  <img src="https://github.com/user-attachments/assets/648badf0-ae06-4de7-8adb-b87abc745bf1" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Rofi Launcher & Tiling" />
  <img src="https://github.com/user-attachments/assets/527695dc-6518-4122-8d5e-9227f1f5e8bc" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Rofi Power Menu" />
</p>

</details>

<details>
<summary><b>2. Theme 2 (Click to expand)</b></summary>
<br>

<p align="center">
  <img src="PASTE_IMAGE_1_URL_HERE" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Theme 2 Screenshot 1" />
  <img src="PASTE_IMAGE_2_URL_HERE" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Theme 2 Screenshot 2" />
</p>

<p align="center">
  <img src="PASTE_IMAGE_3_URL_HERE" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Theme 3 Screenshot 1" />
  <img src="PASTE_IMAGE_4_URL_HERE" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Theme 4 Screenshot 1" />
</p>

</details>

<details>
<summary><b>3. Theme 3 (Click to expand)</b></summary>
<br>

<p align="center">
  <img src="PASTE_IMAGE_1_URL_HERE" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Theme 3 Screenshot 1" />
  <img src="PASTE_IMAGE_2_URL_HERE" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Theme 3 Screenshot 2" />
</p>

<p align="center">
  <img src="PASTE_IMAGE_3_URL_HERE" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Theme 3 Screenshot 3" />
  <img src="PASTE_IMAGE_4_URL_HERE" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Theme 3 Screenshot 4" />
</p>

</details>

<details>
<summary><b>4. Theme 4 (Click to expand)</b></summary>
<br>

<p align="center">
  <img src="PASTE_IMAGE_1_URL_HERE" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Theme 4 Screenshot 1" />
  <img src="PASTE_IMAGE_2_URL_HERE" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Theme 4 Screenshot 2" />
</p>

<p align="center">
  <img src="PASTE_IMAGE_3_URL_HERE" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Theme 4 Screenshot 3" />
  <img src="PASTE_IMAGE_4_URL_HERE" width="49%" height="300" style="object-fit: cover; vertical-align: middle;" alt="Theme 4 Screenshot 4" />
</p>

</details>

---

## 🚀 Installation Guide (Linux Mint)

### 1. Clone the Repository

```bash
git clone [https://github.com/dot-bhavesh/Feather-i3wm-dotfiles.git](https://github.com/dot-bhavesh/Feather-i3wm-dotfiles.git) ~/Feather-i3wm-dotfiles
cd ~/Feather-i3wm-dotfiles
```

### 2. Run `install.sh`

Make `install.sh` executable and run it:

```bash
chmod +x install.sh
./install.sh
```

- **Interactive Space-bar selector:** Move with `Up`/`Down` (or `j`/`k`), toggle items with `Space`, toggle all/none with `a`, press `f` for Full Install, press `Enter` to apply selections, or press `q` to quit.
- **Full install without interactive menu:**

```bash
./install.sh --full
```

If you are currently running another desktop session on Linux Mint (such as Cinnamon or XFCE) and `i3wm` is not installed yet, `install.sh` installs `i3wm` first, checks for missing packages (`rofi`, `polybar`, `fastfetch`, `yazi`, `cava`, `starship`, `feh`, `dunst`, `conky`, `flameshot`, `thunar`, `xdotool`, `wmctrl`, `pavucontrol`, `autotiling`, etc.), installs only what is missing, backs up existing targets under `~/.config-backups/`, and copies your files and media.

### 3. Log Into the i3 Session

1. Log out of your current desktop session.
2. On the Linux Mint login screen, open the session menu and choose **i3**.
3. Log back in.


---

## 🎨 Theme Switching & Customization

Press `Alt + Shift + T` (or click the theme switcher icon on Polybar) to open the theme switcher (`~/.config/i3/polybar/scripts/theme-switch.sh`). It updates:

- Active Polybar colors (`~/.config/i3/polybar/colors.ini` and `.current_theme`)
- Rofi colors (`~/.config/rofi/colors.rasi`)
- `xfce4-terminal` colors via `xfconf-query`
- `cava` gradient colors (`~/.config/cava/config`)
- `starship` palette (`~/.config/starship.toml`)
- `i3` window border colors (`~/.config/i3/config`)
- Desktop wallpaper via `feh` and Polybar reload

---

## 📚 Extra Reference & Details

<details>
<summary><b>📁 Repository Structure</b></summary>
<br>

```text
Feather-i3wm-dotfiles/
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
```

</details>

<details>
<summary><b>🧩 Components Overview</b></summary>
<br>

- **Window Manager (`i3`):** Configures tiling splits, floating rules (Plank, Conky), gaps (`inner 5`, `top 31`), `2px` pixel borders, `caps:escape` key remapping, Elantech touchpad settings, and background services (`autotiling`, `feh`, `dunst`, `nm-applet`, `redshift-gtk`, `parcellite`, `picom`, `conky`, `polybar`).
- **Status Bar (`Polybar`):** Uses rounded pill bars (`left-pill`, `center-pill`, `right-pill`) with `workspaces.py`, `taskbar.py`, active window display (`xwindow`), quick launchers (`launcher-term`, `launcher-web`, `launcher-files`), date/time, backlight and PulseAudio controls, compositor animation toggle (`anim-toggle`), theme switcher (`color-switch`), and power menu trigger (`system-menu`).
- **Launcher & Menus (`Rofi`):**
  - **Main Launcher (`config.rasi` + `colors.rasi`):** Supports `drun`, `run`, `filebrowser`, and `window` modes with icons and custom keybindings.
  - **Wallpaper Switcher (`select_wallpaper.sh`):** Reads the active theme from `~/.config/i3/polybar/.current_theme`, lists images from `~/Wallpaper/<theme>` (with fallback to `~/Wallpaper`), shows thumbnail previews in Rofi, and sets the background with `feh`.
  - **Power Menu (`powermenu.sh` + `powermenu.rasi`):** Provides shutdown, reboot, and logout options with last login and uptime info.
- **Compositor & Desktop Polish (`Picom`, `Conky`, `Dunst`, `Fonts`):** Includes `picom-build` and Picom profiles (`picom.conf`, `picom-anim.conf`, `picom-noanim.conf`) using the `xrender` backend, a bottom-left Conky date widget (`conky_i3.conf`), Dunst notifications (`dunstrc`), `~/.Xresources` cursor settings, and fonts (JetBrainsMono Nerd Font, Iosevka Nerd Font, Feather, Font Awesome, and icon fonts).
- **Terminal & CLI/TUI Tools (`Neovim`, `Fastfetch`, `Yazi`, `Cava`, `Starship`, `Kew`, `SpotDL`, `Flameshot`):** Includes configs for Neovim, Fastfetch (with custom ASCII/logo files), Yazi file manager, Cava audio visualizer, Starship prompt, Kew music player, SpotDL, and Flameshot.
- **Media & User Folders:** Installs wallpapers into `~/Wallpaper` and music files into `~/Music`, rewriting `/home/bhavesh` and `Desktop/Everything` paths to `$HOME`.

</details>

<details>
<summary><b>⌨️ Keybindings & Controls</b></summary>
<br>

| Shortcut | Action |
| :--- | :--- |
| `Alt + Space` | Toggle Rofi app launcher (`drun`) |
| `Alt + Tab` | Open Rofi window switcher |
| `Ctrl + Shift + W` | Open Rofi wallpaper picker |
| `Ctrl + Alt + L` | Open Rofi power menu |
| `Alt + Shift + T` | Open theme switcher |
| `Alt + t` | Launch terminal (`x-terminal-emulator`) |
| `Alt + x` | Close focused window |
| `Alt + f` | Toggle fullscreen |
| `Alt + Shift + Space` | Toggle floating mode |
| `Ctrl + Alt + h` / `v` | Split horizontal / vertical |
| `Ctrl + Alt + s` / `e` | Set stacking layout / toggle split layout |
| `Ctrl + Alt + d` | Toggle focus between tiling and floating windows |
| `Ctrl + Alt + a` | Focus parent container |
| ``Alt + ` `` | Enter resize mode (`h`/`j`/`k`/`l` or arrow keys; `Enter`/`Esc`/``Alt + ` `` to exit) |
| `Alt + q` / `w` / `e` / `r` | Switch to workspace 1 / 2 / 3 / 4 |
| `Alt + Shift + q` / `w` / `e` / `r` | Move focused container to workspace 1 / 2 / 3 / 4 |
| `Alt + h` / `j` / `k` / `l` or Arrow Keys | Focus left / down / up / right |
| `Alt + Shift + h` / `j` / `k` / `l` or Shift + Arrows | Swap focused container in direction |
| `Alt + Shift + c` | Reload i3 configuration |
| `Alt + Shift + v` | Restart i3 in place |
| `Alt + Shift + Esc` | Prompt to exit i3 |
| `Print` | Take screenshot with Flameshot GUI |
| `Shift + Print` | Take Flameshot GUI screenshot after 3-second delay |
| `Super + b` | Launch Firefox |
| `Super + e` | Launch Thunar file manager |
| `Ctrl + Shift + Esc` | Open `xfce4-taskmanager` |
| `Super + Left` / `Right` | Decrease / increase volume by 5% |
| `Super + Up` / `Down` | Increase / decrease brightness by 5% |
| `Scroll Lock` | Run `~/scroll_lock_toggle.sh` |

</details>

<details>
<summary><b>🛠️ Commands & Troubleshooting</b></summary>
<br>

Validate `i3` config syntax:

```bash
i3 -C -c ~/.config/i3/config
```

Restart `i3` and relaunch Polybar:

```bash
i3-msg restart
~/.config/i3/polybar/launch.sh
```

Rebuild font cache after adding fonts:

```bash
fc-cache -f ~/.local/share/fonts
```

Test Rofi menus directly from a terminal:

```bash
rofi -show drun -show-icons
~/.config/rofi/select_wallpaper.sh
~/.config/rofi/powermenu.sh
```

Check for any leftover `/home/bhavesh` references in your active configs:

```bash
grep -rn "/home/bhavesh" ~/.config/i3 ~/.config/polybar ~/.config/rofi ~/.fehbg ~/.bashrc 2>/dev/null || echo "No leftover /home/bhavesh paths found"
```

</details>
