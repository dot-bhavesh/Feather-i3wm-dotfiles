#!/usr/bin/env bash
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -d "$SCRIPT_DIR/Dotfiles" ]; then
  DOTFILES_DIR="$SCRIPT_DIR/Dotfiles"
elif [ -d "$SCRIPT_DIR/i3" ] && [ -d "$SCRIPT_DIR/polybar" ] && [ -d "$SCRIPT_DIR/rofi" ]; then
  DOTFILES_DIR="$SCRIPT_DIR"
else
  echo "Error: Could not find Dotfiles directory in $SCRIPT_DIR"
  exit 1
fi

BACKUP_DIR="$HOME/.config-backups/i3wm-setup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"

APT_UPDATED=0
apt_update_once() {
  if [ "$APT_UPDATED" -eq 0 ]; then
    echo "==> Updating apt package lists..."
    sudo apt-get update
    APT_UPDATED=1
  fi
}

backup_item() {
  local target="$1"
  if [ -e "$target" ] || [ -L "$target" ]; then
    local rel="${target#$HOME/}"
    mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
    cp -a "$target" "$BACKUP_DIR/$rel" 2>/dev/null || true
  fi
}

copy_clean_tree() {
  local src="$1"
  local dst="$2"
  mkdir -p "$dst"
  if command -v rsync >/dev/null 2>&1; then
    rsync -a \
      --exclude='*.bak' \
      --exclude='*.save' \
      --exclude='*.swp' \
      --exclude='*.swo' \
      "$src/" "$dst/"
  else
    cp -rf "$src/." "$dst/"
    find "$dst" -type f \( -name "*.bak" -o -name "*.save" -o -name "*.swp" -o -name "*.swo" \) -delete 2>/dev/null || true
  fi
}

rewrite_home_paths() {
  local file="$1"
  [ -f "$file" ] || return 0
  if ! grep -Iq . "$file" 2>/dev/null; then
    return 0
  fi
  sed -i \
    -e "s|/home/bhavesh/Desktop/Everything/Wallpaper|\$HOME/Wallpaper|g" \
    -e "s|/home/bhavesh/Desktop/Everything/music|\$HOME/Music|g" \
    -e "s|/home/bhavesh/Desktop/yt dl|\$HOME/Desktop/yt dl|g" \
    -e "s|/home/bhavesh/.local/bin|\$HOME/.local/bin|g" \
    -e "s|/home/bhavesh|\$HOME|g" \
    "$file"
}

ensure_i3wm() {
  echo "==> Checking current window manager and i3wm installation..."
  local current_wm="${XDG_CURRENT_DESKTOP:-${DESKTOP_SESSION:-unknown}}"

  if [[ "${current_wm,,}" != *"i3"* ]] && ! pgrep -x "i3" >/dev/null 2>&1; then
    echo "Notice: You are currently on '$current_wm' (not i3wm)."
  else
    echo "Active i3wm session detected."
  fi

  local i3_pkgs=(i3 i3-wm i3lock i3status suckless-tools xinit x11-xserver-utils)
  local missing_i3=()

  if ! command -v i3 >/dev/null 2>&1; then
    echo "i3wm is not installed. Installing i3wm first before continuing..."
    for pkg in "${i3_pkgs[@]}"; do
      if apt-cache show "$pkg" >/dev/null 2>&1; then
        missing_i3+=("$pkg")
      fi
    done
  else
    for pkg in "${i3_pkgs[@]}"; do
      if ! dpkg -s "$pkg" >/dev/null 2>&1 && apt-cache show "$pkg" >/dev/null 2>&1; then
        missing_i3+=("$pkg")
      fi
    done
  fi

  if [ "${#missing_i3[@]}" -gt 0 ]; then
    apt_update_once
    sudo apt-get install -y "${missing_i3[@]}"
    echo "i3wm packages installed. Continuing with the rest of the setup..."
  else
    echo "i3wm is already installed."
  fi
}

install_fastfetch_if_missing() {
  if command -v fastfetch >/dev/null 2>&1; then
    echo "fastfetch is already installed."
    return 0
  fi

  echo "==> Installing missing fastfetch..."
  apt_update_once
  if apt-cache show fastfetch >/dev/null 2>&1; then
    sudo apt-get install -y fastfetch && return 0
  fi

  local arch asset
  arch="$(uname -m)"
  asset=""
  case "$arch" in
    x86_64) asset="fastfetch-linux-amd64.deb" ;;
    aarch64) asset="fastfetch-linux-aarch64.deb" ;;
  esac

  if [ -n "$asset" ] && command -v curl >/dev/null 2>&1; then
    local tmp_deb="/tmp/fastfetch.deb"
    local url="https://github.com/fastfetch-cli/fastfetch/releases/latest/download/${asset}"
    if curl -fsSL "$url" -o "$tmp_deb"; then
      sudo apt-get install -y "$tmp_deb" || sudo dpkg -i "$tmp_deb" || true
      rm -f "$tmp_deb"
    fi
  fi
}

install_yazi_if_missing() {
  if command -v yazi >/dev/null 2>&1; then
    echo "yazi is already installed."
    return 0
  fi

  echo "==> Installing missing yazi..."
  apt_update_once
  if apt-cache show yazi >/dev/null 2>&1; then
    sudo apt-get install -y yazi && return 0
  fi

  for helper in ffmpeg 7zip jq poppler-utils fd-find ripgrep zoxide imagemagick; do
    if ! dpkg -s "$helper" >/dev/null 2>&1 && apt-cache show "$helper" >/dev/null 2>&1; then
      sudo apt-get install -y "$helper" || true
    fi
  done

  if command -v cargo >/dev/null 2>&1; then
    cargo install --locked yazi-fm yazi-cli || true
    return 0
  fi

  local arch target
  arch="$(uname -m)"
  target=""
  case "$arch" in
    x86_64) target="x86_64-unknown-linux-gnu" ;;
    aarch64) target="aarch64-unknown-linux-gnu" ;;
  esac

  if [ -n "$target" ] && command -v curl >/dev/null 2>&1 && command -v unzip >/dev/null 2>&1; then
    local tmp_zip="/tmp/yazi.zip"
    local tmp_dir="/tmp/yazi-extract"
    local url="https://github.com/sxyazi/yazi/releases/latest/download/yazi-${target}.zip"
    if curl -fsSL "$url" -o "$tmp_zip"; then
      rm -rf "$tmp_dir" && mkdir -p "$tmp_dir" "$HOME/.local/bin"
      unzip -q "$tmp_zip" -d "$tmp_dir"
      find "$tmp_dir" -type f -name "yazi" -exec cp -f {} "$HOME/.local/bin/yazi" \;
      find "$tmp_dir" -type f -name "ya" -exec cp -f {} "$HOME/.local/bin/ya" \;
      chmod +x "$HOME/.local/bin/yazi" "$HOME/.local/bin/ya" 2>/dev/null || true
      rm -rf "$tmp_zip" "$tmp_dir"
    fi
  fi
}

install_pokemon_colorscripts_if_missing() {
  if command -v pokemon-colorscripts >/dev/null 2>&1; then
    echo "pokemon-colorscripts is already installed."
    return 0
  fi

  echo "==> Installing missing pokemon-colorscripts..."
  if command -v git >/dev/null 2>&1; then
    local tmp_dir="/tmp/pokemon-colorscripts"
    rm -rf "$tmp_dir"
    if git clone --depth 1 https://gitlab.com/phoneybadger/pokemon-colorscripts.git "$tmp_dir" >/dev/null 2>&1; then
      (cd "$tmp_dir" && sudo ./install.sh) || true
      rm -rf "$tmp_dir"
    fi
  fi
}

install_missing_packages() {
  echo "==> Checking and installing all missing dependencies..."

  declare -A CMD_PKG_MAP=(
    ["polybar"]="polybar"
    ["rofi"]="rofi"
    ["feh"]="feh"
    ["dunst"]="dunst"
    ["conky"]="conky-all"
    ["redshift"]="redshift"
    ["redshift-gtk"]="redshift-gtk"
    ["flameshot"]="flameshot"
    ["thunar"]="thunar"
    ["parcellite"]="parcellite"
    ["xfce4-taskmanager"]="xfce4-taskmanager"
    ["brightnessctl"]="brightnessctl"
    ["pactl"]="pulseaudio-utils"
    ["pavucontrol"]="pavucontrol"
    ["xfconf-query"]="xfconf"
    ["notify-send"]="libnotify-bin"
    ["xdotool"]="xdotool"
    ["wmctrl"]="wmctrl"
    ["xprop"]="x11-utils"
    ["xinput"]="xinput"
    ["setxkbmap"]="x11-xserver-utils"
    ["xrdb"]="x11-xserver-utils"
    ["xsetroot"]="x11-xserver-utils"
    ["nvim"]="neovim"
    ["git"]="git"
    ["curl"]="curl"
    ["unzip"]="unzip"
    ["rsync"]="rsync"
    ["python3"]="python3"
    ["pip3"]="python3-pip"
    ["pipx"]="pipx"
  )

  local required_libs=(
    libx11-6
    libx11-xcb1
    libxcb1
    libxcb-damage0
    libxcb-xfixes0
    libxcb-shape0
    libxcb-render-util0
    libxcb-render0
    libxcb-randr0
    libxcb-composite0
    libxcb-image0
    libxcb-present0
    libxcb-glx0
    libxcb-util1
    libpixman-1-0
    libdbus-1-3
    libconfig9
    libgl1
    libegl1
    libpcre2-8-0
    libevdev2
    libev4
  )

  local to_install=()

  for cmd in "${!CMD_PKG_MAP[@]}"; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
      local pkg="${CMD_PKG_MAP[$cmd]}"
      if apt-cache show "$pkg" >/dev/null 2>&1; then
        to_install+=("$pkg")
      fi
    fi
  done

  for pkg in "${required_libs[@]}"; do
    if ! dpkg -s "$pkg" >/dev/null 2>&1 && apt-cache show "$pkg" >/dev/null 2>&1; then
      to_install+=("$pkg")
    fi
  done

  if ! command -v cava >/dev/null 2>&1 && apt-cache show cava >/dev/null 2>&1; then
    to_install+=("cava")
  fi

  if [ "${#to_install[@]}" -gt 0 ]; then
    mapfile -t unique_pkgs < <(printf "%s\n" "${to_install[@]}" | sort -u)
    apt_update_once
    echo "Installing missing packages: ${unique_pkgs[*]}"
    sudo apt-get install -y "${unique_pkgs[@]}"
  else
    echo "All core apt packages are already installed."
  fi

  install_fastfetch_if_missing
  install_yazi_if_missing
  install_pokemon_colorscripts_if_missing

  if ! command -v autotiling >/dev/null 2>&1; then
    echo "Installing missing autotiling..."
    if apt-cache show autotiling >/dev/null 2>&1; then
      apt_update_once
      sudo apt-get install -y autotiling || true
    elif command -v pipx >/dev/null 2>&1; then
      pipx install autotiling || true
    elif command -v pip3 >/dev/null 2>&1; then
      pip3 install --user --break-system-packages autotiling 2>/dev/null || true
    fi
  fi

  if ! command -v starship >/dev/null 2>&1; then
    echo "Installing missing starship..."
    if apt-cache show starship >/dev/null 2>&1; then
      apt_update_once
      sudo apt-get install -y starship || true
    else
      mkdir -p "$HOME/.local/bin"
      curl -sS https://starship.rs/install.sh | sh -s -- -y -b "$HOME/.local/bin" || true
    fi
  fi
}

install_fonts() {
  echo "==> Installing fonts..."
  if [ -d "$DOTFILES_DIR/fonts" ]; then
    mkdir -p "$HOME/.local/share/fonts/i3wm-setup"
    copy_clean_tree "$DOTFILES_DIR/fonts" "$HOME/.local/share/fonts/i3wm-setup"
    fc-cache -f "$HOME/.local/share/fonts"
  fi
}

install_fastfetch() {
  echo "==> Installing fastfetch and config..."
  if ! command -v fastfetch >/dev/null 2>&1; then
    sudo apt update && sudo apt install -y fastfetch 2>/dev/null || {
      sudo apt install -y software-properties-common && sudo add-apt-repository -y ppa:zhangsongcui3371/fastfetch && sudo apt update && sudo apt install -y fastfetch || true
    }
  fi
  mkdir -p "$HOME/.config/fastfetch"
  if [ -f "Dotfiles/fastfetch/config.jsonc" ]; then
    cp -f "Dotfiles/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"
  fi
}

install_kew() {
  echo "==> Installing kew..."
  sudo apt install -y kew 2>/dev/null || {
    sudo apt install -y git gcc make pkg-config libfftw3-dev libopus-dev libopusfile-dev libvorbis-dev libogg-dev libchafa-dev libglib2.0-dev libtag-dev || true
    git clone --depth 1 https://github.com/ravachol/kew.git /tmp/kew && make -C /tmp/kew && sudo make -C /tmp/kew install && rm -rf /tmp/kew
  }
}

install_cava_and_tty_clock() {
  echo "==> Installing cava and tty-clock..."
  sudo apt update && sudo apt install -y cava tty-clock 2>/dev/null || sudo apt install -y cava build-essential libncurses5-dev libncursesw5-dev || true
  if ! command -v tty-clock >/dev/null 2>&1; then
    git clone --depth 1 https://github.com/xorg62/tty-clock.git /tmp/tty-clock && make -C /tmp/tty-clock && sudo make -C /tmp/tty-clock install && rm -rf /tmp/tty-clock
  fi
}

install_gtk_and_fonts() {
  echo "==> Installing Dracula GTK theme, Tela icons, and Nerd Fonts..."
  mkdir -p "$HOME/.themes" "$HOME/.local/share/icons" "$HOME/.local/share/fonts" "$HOME/.config/gtk-3.0"
  if [ ! -d "$HOME/.themes/Dracula" ]; then
    curl -fsSL https://github.com/dracula/gtk/archive/master.tar.gz | tar -xz -C "$HOME/.themes"
    [ -d "$HOME/.themes/gtk-master" ] && mv "$HOME/.themes/gtk-master" "$HOME/.themes/Dracula"
  fi
  if [ ! -d "$HOME/.local/share/icons/Tela" ]; then
    git clone --depth 1 https://github.com/vinceliuice/Tela-icon-theme.git /tmp/tela-icons
    /tmp/tela-icons/install.sh -d "$HOME/.local/share/icons"
    rm -rf /tmp/tela-icons
  fi
  for font in JetBrainsMono Iosevka; do
    if ! fc-list | grep -qi "$font"; then
      curl -fsSL "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/${font}.tar.xz" -o "/tmp/${font}.tar.xz"
      tar -xJf "/tmp/${font}.tar.xz" -C "$HOME/.local/share/fonts"
      rm -f "/tmp/${font}.tar.xz"
    fi
  done
  fc-cache -fv >/dev/null 2>&1 || true
  cat <<'EOF' > "$HOME/.config/gtk-3.0/settings.ini"
[Settings]
gtk-theme-name=Dracula
gtk-icon-theme-name=Tela
gtk-font-name=Sans 10
gtk-application-prefer-dark-theme=1
EOF
  cat <<'EOF' > "$HOME/.gtkrc-2.0"
gtk-theme-name="Dracula"
gtk-icon-theme-name="Tela"
gtk-font-name="Sans 10"
EOF
  gsettings set org.gnome.desktop.interface gtk-theme "Dracula" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface icon-theme "Tela" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface font-name "Sans 10" 2>/dev/null || true
}

install_picom_and_helpers() {
    if [ ! -x /usr/local/bin/picom ]; then sudo apt update && sudo apt install -y meson ninja-build cmake libconfig-dev libdbus-1-dev libegl-dev libev-dev libgl-dev libepoxy-dev libpcre2-dev libpixman-1-dev libx11-xcb-dev libxcb1-dev libxcb-composite0-dev libxcb-damage0-dev libxcb-dpms0-dev libxcb-glx0-dev libxcb-image0-dev libxcb-present-dev libxcb-randr0-dev libxcb-render0-dev libxcb-render-util0-dev libxcb-shape0-dev libxcb-util-dev libxcb-xfixes0-dev libxext-dev uthash-dev && git clone --depth 1 --branch v13 https://github.com/yshui/picom.git /tmp/picom-v13 && meson setup --buildtype=release /tmp/picom-v13 /tmp/picom-v13/build && ninja -C /tmp/picom-v13/build && sudo ninja -C /tmp/picom-v13/build install && rm -rf /tmp/picom-v13; fi

  echo "==> Installing picom-build and helper scripts..."
  mkdir -p "$HOME/.local/bin"

  if [ -d "$DOTFILES_DIR/picom-build" ]; then
    backup_item "$HOME/picom-build"
    rm -rf "$HOME/picom-build"
    cp -rf "$DOTFILES_DIR/picom-build" "$HOME/picom-build"
    chmod +x "$HOME/picom-build/build/src/picom" 2>/dev/null || true
  elif [ -f "$DOTFILES_DIR/picom" ]; then
    mkdir -p "$HOME/picom-build/build/src"
    cp -f "$DOTFILES_DIR/picom" "$HOME/picom-build/build/src/picom"
    chmod +x "$HOME/picom-build/build/src/picom"
  fi

  if [ -d "$DOTFILES_DIR/bin" ]; then
    copy_clean_tree "$DOTFILES_DIR/bin" "$HOME/.local/bin"
    chmod +x "$HOME/.local/bin/"* 2>/dev/null || true
  fi

  if [ ! -f "$HOME/.local/bin/picom-anim-toggle.sh" ]; then
    cat <<'EOF' > "$HOME/.local/bin/picom-anim-toggle.sh"
#!/usr/bin/env bash
PICOM_BIN="$HOME/picom-build/build/src/picom"
[ ! -x "$PICOM_BIN" ] && PICOM_BIN="$(command -v picom)"
STATE_FILE="$HOME/.config/picom/.anim_state"
ANIM_CONF="$HOME/.config/picom/picom-anim.conf"
NOANIM_CONF="$HOME/.config/picom/picom-noanim.conf"
MAIN_CONF="$HOME/.config/picom/picom.conf"

mkdir -p "$HOME/.config/picom"
STATE="$(cat "$STATE_FILE" 2>/dev/null || echo "on")"

if [ "${1:-}" = "toggle" ]; then
  if [ "$STATE" = "on" ]; then
    STATE="off"
    cp -f "$NOANIM_CONF" "$MAIN_CONF"
    polybar-msg action "#anim-toggle.hook.1" >/dev/null 2>&1 || true
  else
    STATE="on"
    cp -f "$ANIM_CONF" "$MAIN_CONF"
    polybar-msg action "#anim-toggle.hook.0" >/dev/null 2>&1 || true
  fi
  echo "$STATE" > "$STATE_FILE"
  killall -q picom || true
  sleep 0.2
  "$PICOM_BIN" -b --config "$MAIN_CONF"
fi
EOF
    chmod +x "$HOME/.local/bin/picom-anim-toggle.sh"
  fi

  if [ -f "$DOTFILES_DIR/scroll_lock_toggle.sh" ]; then
    cp -f "$DOTFILES_DIR/scroll_lock_toggle.sh" "$HOME/scroll_lock_toggle.sh"
    chmod +x "$HOME/scroll_lock_toggle.sh"
  elif [ ! -f "$HOME/scroll_lock_toggle.sh" ]; then
    cat <<'EOF' > "$HOME/scroll_lock_toggle.sh"
#!/usr/bin/env bash
xset led named "Scroll Lock" 2>/dev/null || true
EOF
    chmod +x "$HOME/scroll_lock_toggle.sh"
  fi
}

install_single_dotfile() {
  local name="$1"
  mkdir -p "$HOME/.config"

  case "$name" in
    i3)
      if [ -f "$DOTFILES_DIR/i3/config" ]; then
        echo "==> Installing Dotfiles: i3..."
        backup_item "$HOME/.config/i3/config"
        mkdir -p "$HOME/.config/i3"
        cp -f "$DOTFILES_DIR/i3/config" "$HOME/.config/i3/config"
        rewrite_home_paths "$HOME/.config/i3/config"
      fi
      ;;
    polybar)
      if [ -d "$DOTFILES_DIR/polybar" ]; then
        echo "==> Installing Dotfiles: polybar..."
        backup_item "$HOME/.config/i3/polybar"
        backup_item "$HOME/.config/polybar"
        copy_clean_tree "$DOTFILES_DIR/polybar" "$HOME/.config/i3/polybar"
        copy_clean_tree "$DOTFILES_DIR/polybar" "$HOME/.config/polybar"
        chmod +x "$HOME/.config/i3/polybar/launch.sh" "$HOME/.config/polybar/launch.sh" 2>/dev/null || true
        chmod +x "$HOME/.config/i3/polybar/scripts/"*.sh "$HOME/.config/polybar/scripts/"*.sh 2>/dev/null || true
        chmod +x "$HOME/.config/i3/polybar/"*.py "$HOME/.config/i3/polybar/"*.py 2>/dev/null || true
        while IFS= read -r -d '' f; do
          rewrite_home_paths "$f"
        done < <(find "$HOME/.config/i3/polybar" "$HOME/.config/polybar" -type f -print0 2>/dev/null)
      fi
      ;;
    rofi)
      if [ -d "$DOTFILES_DIR/rofi" ]; then
        echo "==> Installing Dotfiles: rofi..."
        backup_item "$HOME/.config/rofi"
        copy_clean_tree "$DOTFILES_DIR/rofi" "$HOME/.config/rofi"
        chmod +x "$HOME/.config/rofi/"*.sh 2>/dev/null || true
        while IFS= read -r -d '' f; do
          rewrite_home_paths "$f"
        done < <(find "$HOME/.config/rofi" -type f -print0 2>/dev/null)
      fi
      ;;
    picom|conky|dunst|nvim|cava|fastfetch|flameshot|kew|spotdl|yazi)
      if [ -d "$DOTFILES_DIR/$name" ]; then
        echo "==> Installing Dotfiles: $name..."
        backup_item "$HOME/.config/$name"
        copy_clean_tree "$DOTFILES_DIR/$name" "$HOME/.config/$name"
        while IFS= read -r -d '' f; do
          rewrite_home_paths "$f"
        done < <(find "$HOME/.config/$name" -type f -print0 2>/dev/null)
      fi
      ;;
    starship-redshift)
      echo "==> Installing Dotfiles: starship.toml & redshift.conf..."
      for file in starship.toml redshift.conf; do
        if [ -f "$DOTFILES_DIR/$file" ]; then
          backup_item "$HOME/.config/$file"
          cp -f "$DOTFILES_DIR/$file" "$HOME/.config/$file"
          rewrite_home_paths "$HOME/.config/$file"
        fi
      done
      ;;
    scrcpy-xres-fehbg)
      echo "==> Installing Dotfiles: scrcpy, .Xresources & .fehbg..."
      if [ -d "$DOTFILES_DIR/scrcpy" ]; then
        mkdir -p "$HOME/.local/share/applications" "$HOME/.local/share/scrcpy" "$HOME/.local/bin"
        copy_clean_tree "$DOTFILES_DIR/scrcpy" "$HOME/.local/share/scrcpy"
        find "$HOME/.local/share/scrcpy" -maxdepth 2 -type f -executable -exec ln -sf {} "$HOME/.local/bin/" \; 2>/dev/null || true
        cp -f "$DOTFILES_DIR/scrcpy/"*.desktop "$HOME/.local/share/applications/" 2>/dev/null || true
        while IFS= read -r -d '' f; do
          rewrite_home_paths "$f"
        done < <(find "$HOME/.local/share/applications" -type f -print0 2>/dev/null)
      fi

      if [ -f "$DOTFILES_DIR/.Xresources" ]; then
        backup_item "$HOME/.Xresources"
        cp -f "$DOTFILES_DIR/.Xresources" "$HOME/.Xresources"
      elif [ ! -f "$HOME/.Xresources" ]; then
        cat <<'EOF' > "$HOME/.Xresources"
Xcursor.theme: Qogir
Xcursor.size: 28
EOF
      fi

      if [ -f "$DOTFILES_DIR/.fehbg" ]; then
        backup_item "$HOME/.fehbg"
        cp -f "$DOTFILES_DIR/.fehbg" "$HOME/.fehbg"
      elif [ ! -f "$HOME/.fehbg" ]; then
        cat <<'EOF' > "$HOME/.fehbg"
#!/bin/sh
feh --no-fehbg --bg-fill "$HOME/Wallpaper/groovebox/gruvbox-dark-japanese-robot.png"
EOF
      fi
      chmod +x "$HOME/.fehbg"
      rewrite_home_paths "$HOME/.fehbg"
      ;;
  esac
}

install_media_and_shell() {
  echo "==> Installing ~/Wallpaper, ~/Music, and ~/.bashrc..."
  if [ -d "$DOTFILES_DIR/Wallpaper" ]; then
    copy_clean_tree "$DOTFILES_DIR/Wallpaper" "$HOME/Wallpaper"
  fi

  if [ -d "$DOTFILES_DIR/Music" ]; then
    copy_clean_tree "$DOTFILES_DIR/Music" "$HOME/Music"
  fi

  for candidate in "$DOTFILES_DIR/.bashrc" "$SCRIPT_DIR/.bashrc"; do
    if [ -f "$candidate" ]; then
      backup_item "$HOME/.bashrc"
      cp -f "$candidate" "$HOME/.bashrc"
      rewrite_home_paths "$HOME/.bashrc"
      if [ -d "$HOME/spotify-cli/venv" ]; then
        sed -i 's|source "\$HOME/spotify-cli/venv/bin/activate"|[ -f "$HOME/spotify-cli/venv/bin/activate" ] \&\& source "$HOME/spotify-cli/venv/bin/activate"|g' "$HOME/.bashrc"
        sed -i 's|^  deactivate$|[ -n "${VIRTUAL_ENV:-}" ] \&\& deactivate 2>/dev/null \|\| true|g' "$HOME/.bashrc"
      fi
      break
    fi
  done
}

ITEMS=(
  "System: i3wm window manager (installs first if not on i3wm)"
  "System: All missing packages (rofi, polybar, fastfetch, yazi, cava, starship, etc.)"
  "System: Fonts (~/.local/share/fonts + fc-cache)"
  "System: picom-build + helper scripts (~/.local/bin)"
  "Dotfiles: i3 (~/.config/i3/config)"
  "Dotfiles: polybar (~/.config/i3/polybar)"
  "Dotfiles: rofi (~/.config/rofi)"
  "Dotfiles: picom (~/.config/picom)"
  "Dotfiles: conky & dunst (~/.config/conky, ~/.config/dunst)"
  "Dotfiles: nvim (~/.config/nvim)"
  "Dotfiles: fastfetch & cava (~/.config/fastfetch, ~/.config/cava)"
  "Dotfiles: yazi, kew, flameshot & spotdl"
  "Dotfiles: starship.toml & redshift.conf"
  "Dotfiles: scrcpy, ~/.Xresources & ~/.fehbg"
  "Media & Shell: ~/Wallpaper, ~/Music & ~/.bashrc"
)
SELECTED=(1 1 1 1 1 1 1 1 1 1 1 1 1 1 1)

run_selected_steps() {
  [ "${SELECTED[0]}" -eq 1 ] && ensure_i3wm
  [ "${SELECTED[1]}" -eq 1 ] && install_missing_packages
  [ "${SELECTED[2]}" -eq 1 ] && install_fonts
  [ "${SELECTED[3]}" -eq 1 ] && install_picom_and_helpers
  install_gtk_and_fonts
  install_cava_and_tty_clock
  install_kew
  install_fastfetch
  [ "${SELECTED[4]}" -eq 1 ] && install_single_dotfile "i3"
  [ "${SELECTED[5]}" -eq 1 ] && install_single_dotfile "polybar"
  [ "${SELECTED[6]}" -eq 1 ] && install_single_dotfile "rofi"
  [ "${SELECTED[7]}" -eq 1 ] && install_single_dotfile "picom"
  if [ "${SELECTED[8]}" -eq 1 ]; then
    install_single_dotfile "conky"
    install_single_dotfile "dunst"
  fi
  [ "${SELECTED[9]}" -eq 1 ] && install_single_dotfile "nvim"
  if [ "${SELECTED[10]}" -eq 1 ]; then
    install_single_dotfile "fastfetch"
    install_single_dotfile "cava"
  fi
  if [ "${SELECTED[11]}" -eq 1 ]; then
    install_single_dotfile "yazi"
    install_single_dotfile "kew"
    install_single_dotfile "flameshot"
    install_single_dotfile "spotdl"
  fi
  [ "${SELECTED[12]}" -eq 1 ] && install_single_dotfile "starship-redshift"
  [ "${SELECTED[13]}" -eq 1 ] && install_single_dotfile "scrcpy-xres-fehbg"
  [ "${SELECTED[14]}" -eq 1 ] && install_media_and_shell
}

select_with_space_ui() {
  local cursor=0
  local count="${#ITEMS[@]}"
  local full_install=0

  set +e
  cleanup_ui() {
    tput cnorm 2>/dev/null || true
  }
  trap cleanup_ui EXIT
  tput civis 2>/dev/null || true

  while true; do
    clear
    echo "======================================================================"
    echo "          Linux Mint Feather-i3wm-dotfiles — Interactive Selector"
    echo "======================================================================"
    echo "Source:   $DOTFILES_DIR"
    echo "Backups:  $BACKUP_DIR"
    echo "Controls: [Up/Down or j/k] Move  |  [Space] Toggle  |  [a] All/None"
    echo "          [f] Full Install (select all & run)  |  [Enter] Install  |  [q] Quit"
    echo "----------------------------------------------------------------------"

    local i
    for ((i = 0; i < count; i++)); do
      local mark="[ ]"
      [ "${SELECTED[$i]}" -eq 1 ] && mark="[x]"
      if [ "$i" -eq "$cursor" ]; then
        printf " > %s %s\n" "$mark" "${ITEMS[$i]}"
      else
        printf "   %s %s\n" "$mark" "${ITEMS[$i]}"
      fi
    done

    echo "----------------------------------------------------------------------"
    echo "Tip: Press 'f' for Full Install, or toggle individual Dotfiles with Space."

    local key=""
    IFS= read -rsn1 key
    local read_status=$?
    [ "$read_status" -ne 0 ] && continue

    if [[ "$key" == $'\x1b' ]]; then
      local seq=""
      IFS= read -rsn2 -t 0.1 seq
      case "$seq" in
        "[A"|"OA")
          if [ "$cursor" -gt 0 ]; then
            cursor=$((cursor - 1))
          fi
          ;;
        "[B"|"OB")
          if [ "$cursor" -lt $((count - 1)) ]; then
            cursor=$((cursor + 1))
          fi
          ;;
      esac
    else
      case "$key" in
        "k"|"K")
          if [ "$cursor" -gt 0 ]; then
            cursor=$((cursor - 1))
          fi
          ;;
        "j"|"J")
          if [ "$cursor" -lt $((count - 1)) ]; then
            cursor=$((cursor + 1))
          fi
          ;;
        " ")
          if [ "${SELECTED[$cursor]}" -eq 1 ]; then
            SELECTED[$cursor]=0
          else
            SELECTED[$cursor]=1
          fi
          ;;
        "a"|"A")
          local all_on=1
          for ((i = 0; i < count; i++)); do
            [ "${SELECTED[$i]}" -eq 0 ] && all_on=0 && break
          done
          local new_val=1
          [ "$all_on" -eq 1 ] && new_val=0
          for ((i = 0; i < count; i++)); do
            SELECTED[$i]=$new_val
          done
          ;;
        "f"|"F")
          for ((i = 0; i < count; i++)); do
            SELECTED[$i]=1
          done
          full_install=1
          break
          ;;
        "q"|"Q")
          tput cnorm 2>/dev/null || true
          trap - EXIT
          echo ""
          echo "Installation cancelled."
          exit 0
          ;;
        ""|$'\n'|$'\r')
          break
          ;;
      esac
    fi
  done

  tput cnorm 2>/dev/null || true
  trap - EXIT
  set -e
  echo ""

  if [ "$full_install" -eq 1 ]; then
    echo "==> Full Install selected!"
  fi
  run_selected_steps
}

if [ "${1:-}" = "--full" ] || [ "${1:-}" = "-f" ]; then
  run_selected_steps
elif [ -t 0 ] && [ -t 1 ] && command -v tput >/dev/null 2>&1; then
  select_with_space_ui
else
  echo "1) Full Install (Everything)"
  echo "2) Custom comma-separated selection (e.g. 5,6,7 for i3, polybar, rofi)"
  read -rp "Enter choice: " mode
  if [ "$mode" = "1" ]; then
    run_selected_steps
  else
    SELECTED=(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)
    read -rp "Enter item numbers (1-${#ITEMS[@]}) separated by spaces/commas: " picks
    picks="${picks//,/ }"
    for num in $picks; do
      if [[ "$num" =~ ^([1-9]|1[0-5])$ ]]; then
        SELECTED[$((num - 1))]=1
      fi
    done
    run_selected_steps
  fi
fi

echo ""
echo "Done! Backups saved to: $BACKUP_DIR"
if pgrep -x "i3" >/dev/null 2>&1; then
  echo "Reloading active i3 session..."
  i3-msg restart >/dev/null 2>&1 || true
else
  echo "If you aren't in i3 yet, log out and select 'i3' on the login screen."
fi
