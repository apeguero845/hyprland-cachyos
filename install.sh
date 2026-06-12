#!/bin/bash
# Hyprland CachyOS Desktop Installer
# ====================================
# Installs and configures Hyprland with Waybar, Kitty, and Ranger
# on CachyOS / Arch Linux based systems.
#
# Usage:
#   bash install.sh            # Full install
#   bash install.sh --dry-run  # Preview only

set -euo pipefail

# ── Config ──────────────────────────────────────────────────────────────────
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_SRC="$REPO_DIR/configs"
BACKUP_BASE="$HOME/.config"
DRY_RUN=false

# Parse flags
SYMLINK=false
for arg in "$@"; do
    case "$arg" in
        --dry-run) DRY_RUN=true ;;
        --symlink) SYMLINK=true ;;
        *) echo "Unknown option: $arg" >&2; exit 1 ;;
    esac
done

# ── Colors ──────────────────────────────────────────────────────────────────
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'
CYAN='\033[0;36m'; NC='\033[0m' # No Color

info()  { echo -e "${CYAN}[INFO]${NC}  $1"; }
ok()    { echo -e "${GREEN}[OK]${NC}    $1"; }
warn()  { echo -e "${YELLOW}[WARN]${NC}  $1"; }
error() { echo -e "${RED}[ERROR]${NC} $1"; }

# ── Pre-flight Checks ──────────────────────────────────────────────────────
preflight_checks() {
    echo -e "\n${CYAN}══════════════════════════════════════════════${NC}"
    echo -e "${CYAN}  Hyprland CachyOS Desktop Installer${NC}"
    echo -e "${CYAN}══════════════════════════════════════════════${NC}\n"

    # Root check
    if [[ "$EUID" -eq 0 ]]; then
        error "Do NOT run as root. Run as a normal user with sudo access."
        exit 1
    fi

    # Package manager check
    if ! command -v pacman &>/dev/null; then
        error "pacman not found. This installer is for Arch-based distributions (CachyOS, Arch, EndeavourOS, etc.)."
        exit 1
    fi

    # Sudo check
    if ! sudo -v &>/dev/null; then
        error "sudo access required. Please ensure you have sudo privileges."
        exit 1
    fi

    ok "Pre-flight checks passed"
}

# ── Package List ────────────────────────────────────────────────────────────
PACKAGES_CORE=(
    hyprland
    waybar
    kitty
    ranger
    rofi-wayland
    swww
    hyprlock
    hypridle
    bluez
    bluez-utils
)

PACKAGES_UTIL=(
    dunst
    polkit-kde-agent
    xdg-desktop-portal-hyprland
    network-manager-applet
    thunar
    btop
    fastfetch
)

PACKAGES_AUDIO=(
    pipewire
    pipewire-pulse
    wireplumber
)

PACKAGES_FONTS=(
    ttf-jetbrains-mono-nerd
    ttf-font-awesome
    noto-fonts-emoji
)

PACKAGES_EXTRA=(
    papirus-icon-theme
)

# ── Detect GPU ──────────────────────────────────────────────────────────────
HAS_NVIDIA=false

detect_gpu() {
    info "Detecting GPU…"
    if command -v lspci &>/dev/null; then
        if lspci | grep -qi nvidia; then
            HAS_NVIDIA=true
            warn "NVIDIA GPU detected — applying compatibility workarounds"
        else
            ok "No NVIDIA GPU detected"
        fi
    else
        warn "lspci not available — skipping GPU detection"
    fi
}

# ── Install Packages ────────────────────────────────────────────────────────
install_packages() {
    echo -e "\n${CYAN}── Installing packages ──${NC}"

    # Combine all packages
    local all_pkgs=("${PACKAGES_CORE[@]}" "${PACKAGES_UTIL[@]}" "${PACKAGES_AUDIO[@]}" "${PACKAGES_FONTS[@]}" "${PACKAGES_EXTRA[@]}")
    local to_install=()

    for pkg in "${all_pkgs[@]}"; do
        if pacman -Qi "$pkg" &>/dev/null; then
            info "$pkg — already installed, skipping"
        else
            to_install+=("$pkg")
        fi
    done

    if [[ ${#to_install[@]} -eq 0 ]]; then
        ok "All packages already installed"
        return
    fi

    local total=${#to_install[@]}
    local failed=0
    info "Installing $total packages (one-by-one)…"
    if [[ "$DRY_RUN" == true ]]; then
        warn "[DRY-RUN] Would install: ${to_install[*]}"
        return
    fi

    for pkg in "${to_install[@]}"; do
        if sudo pacman -S --needed --noconfirm "$pkg" &>/dev/null; then
            ok "$pkg installed"
        else
            error "$pkg FAILED to install"
            failed=$((failed + 1))
        fi
    done

    if [[ $failed -gt 0 ]]; then
        warn "$failed package(s) failed to install. Check the names and try manually: sudo pacman -S <package>"
    else
        ok "All packages installed successfully"
    fi
}

# ── Backup ──────────────────────────────────────────────────────────────────
backup_configs() {
    echo -e "\n${CYAN}── Backing up existing configs ──${NC}"

    local dirs_to_backup=("hypr" "waybar" "kitty" "ranger" "rofi")
    local has_backup=false
    local timestamp
    timestamp="$(date +%Y%m%d-%H%M%S)"
    local backup_dir="$BACKUP_BASE/hyprland-backup-$timestamp"

    for dir in "${dirs_to_backup[@]}"; do
        if [[ -d "$BACKUP_BASE/$dir" ]]; then
            has_backup=true
            break
        fi
    done

    if [[ "$has_backup" == false ]]; then
        info "No existing configs to backup"
        return
    fi

    info "Backing up to $backup_dir"

    if [[ "$DRY_RUN" == true ]]; then
        warn "[DRY-RUN] Would backup ${dirs_to_backup[*]} to $backup_dir"
        return
    fi

    mkdir -p "$backup_dir"
    for dir in "${dirs_to_backup[@]}"; do
        if [[ -d "$BACKUP_BASE/$dir" ]]; then
            cp -r "$BACKUP_BASE/$dir" "$backup_dir/"
            info "  Backed up ~/.config/$dir"
        fi
    done
    ok "Backup created at $backup_dir"
}

# ── Deploy Configs ──────────────────────────────────────────────────────────
deploy_configs() {
    echo -e "\n${CYAN}── Deploying configs ──${NC}"

    if [[ ! -d "$CONFIG_SRC" ]]; then
        warn "Config source directory not found at $CONFIG_SRC — skipping deploy"
        return
    fi

    local components=("hypr" "waybar" "kitty" "ranger")

    for component in "${components[@]}"; do
        local src="$CONFIG_SRC/$component"
        local dst="$BACKUP_BASE/$component"

        if [[ ! -d "$src" ]]; then
            info "No configs for $component, skipping"
            continue
        fi

        if [[ "$DRY_RUN" == true ]]; then
            warn "[DRY-RUN] Would deploy: $src → $dst"
            continue
        fi

        mkdir -p "$dst"

        if [[ "$SYMLINK" == true ]]; then
            # Symlink each file individually
            for f in "$src"/*; do
                [[ -f "$f" ]] || continue
                ln -sf "$f" "$dst/"
            done
            ok "Symlinked ~/.config/$component"
        else
            # Copy all files from source to destination
            cp -r "$src/"* "$dst/" 2>/dev/null || true
            ok "Deployed ~/.config/$component"
        fi
    done
}

# ── NVIDIA Workarounds ──────────────────────────────────────────────────────
apply_nvidia_workarounds() {
    if [[ "$HAS_NVIDIA" == false ]]; then
        return
    fi

    echo -e "\n${CYAN}── Applying NVIDIA workarounds ──${NC}"

    local env_file="$BACKUP_BASE/hypr/env.conf"

    if [[ ! -f "$env_file" ]]; then
        warn "env.conf not found — NVIDIA envs will need manual setup"
        return
    fi

    if [[ "$DRY_RUN" == true ]]; then
        warn "[DRY-RUN] Would add NVIDIA env vars to $env_file"
        return
    fi

    # Add NVIDIA env vars if not already present
    local nvidia_envs=(
        "env = WLR_NO_HARDWARE_CURSORS,1"
        "env = LIBVA_DRIVER_NAME,nvidia"
        "env = __GLX_VENDOR_LIBRARY_NAME,nvidia"
    )

    for env_line in "${nvidia_envs[@]}"; do
        if grep -qF "$env_line" "$env_file" 2>/dev/null; then
            continue
        fi
        echo "$env_line" >> "$env_file"
    done

    ok "NVIDIA environment variables applied"
}

# ── Enable Services ─────────────────────────────────────────────────────────
enable_services() {
    echo -e "\n${CYAN}── Enabling services ──${NC}"

    if [[ "$DRY_RUN" == true ]]; then
        warn "[DRY-RUN] Would enable: bluetooth.service"
        return
    fi

    # Bluetooth — enable if bluez is installed
    if command -v bluetoothctl &>/dev/null; then
        if sudo systemctl enable --now bluetooth.service &>/dev/null; then
            ok "Bluetooth service enabled"
        else
            warn "Could not enable bluetooth.service — may need manual setup"
        fi
    fi
}

# ── Wallpaper ───────────────────────────────────────────────────────────────
setup_wallpaper() {
    echo -e "\n${CYAN}── Setting up wallpaper ──${NC}"

    local wall_src="$REPO_DIR/wallpapers/default.jpg"
    local wall_dst="$BACKUP_BASE/hypr/wallpapers"

    if [[ ! -f "$wall_src" ]]; then
        warn "No default wallpaper found at $wall_src — skipping"
        return
    fi

    if [[ "$DRY_RUN" == true ]]; then
        warn "[DRY-RUN] Would copy wallpaper to $wall_dst"
        return
    fi

    mkdir -p "$wall_dst"
    cp "$wall_src" "$wall_dst/default.jpg"
    ok "Wallpaper deployed"
}

# ── Summary ─────────────────────────────────────────────────────────────────
print_summary() {
    echo -e "\n${CYAN}══════════════════════════════════════════════${NC}"
    echo -e "${GREEN}  Instalación completada 🎉${NC}"
    echo -e "${CYAN}══════════════════════════════════════════════${NC}"

    if [[ "$DRY_RUN" == true ]]; then
        echo ""
        warn "DRY RUN — no changes were made"
        echo ""
        exit 0
    fi

    echo ""
    info "Para iniciar Hyprland, ejecutá desde un TTY:"
    echo -e "  ${CYAN}Hyprland${NC}"
    echo ""
    info "O agregalo a tu display manager (SDDM/LightDM) si lo tenés instalado."
    echo ""
    info "Configs instalados en:"
    echo -e "  ${CYAN}~/.config/hypr/${NC}"
    echo -e "  ${CYAN}~/.config/waybar/${NC}"
    echo -e "  ${CYAN}~/.config/kitty/${NC}"
    echo -e "  ${CYAN}~/.config/ranger/${NC}"
    echo ""
    info "Backup de configs anteriores (si existían):"
    ls -d "$BACKUP_BASE"/hyprland-backup-* 2>/dev/null | head -1 || echo "  (none)"
    echo ""
    echo -e "${YELLOW}Primeros pasos post-instalación:${NC}"
    echo "  1. Iniciá Hyprland con el comando 'Hyprland'"
    echo "  2. SUPER+Q → abre Kitty"
    echo "  3. SUPER+R → abre lanzador de apps"
    echo "  4. SUPER+E → abre Ranger"
    echo "  5. SUPER+F → toggle floating"
    echo ""
}

# ── Main ────────────────────────────────────────────────────────────────────
main() {
    preflight_checks
    detect_gpu
    install_packages
    backup_configs
    deploy_configs
    apply_nvidia_workarounds
    enable_services
    setup_wallpaper
    print_summary
}

main
