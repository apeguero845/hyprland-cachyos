#!/bin/bash
# Hyprland CachyOS Desktop Installer
# ====================================
# Installs and configures Hyprland with Waybar, Kitty, and Ranger
# on CachyOS / Arch Linux based systems.
#
# Usage:
#   bash install.sh         # Instalación completa — pregunta lo necesario
#   bash install.sh --sddm  # Saltea pregunta, usa SDDM directo
#   bash install.sh --tty   # Saltea pregunta, usa auto-start desde TTY1
#   bash install.sh --dry-run
#   bash install.sh --symlink

set -euo pipefail

# ── Config ──────────────────────────────────────────────────────────────────
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_SRC="$REPO_DIR/configs"
BACKUP_BASE="$HOME/.config"
DRY_RUN=false
USE_SDDM=false
START_MODE_SET=false  # true si el usuario ya pasó --sddm o --tty

# Parse flags
SYMLINK=false
for arg in "$@"; do
    case "$arg" in
        --dry-run) DRY_RUN=true ;;
        --symlink) SYMLINK=true ;;
        --sddm)    USE_SDDM=true;    START_MODE_SET=true ;;
        --tty)     USE_SDDM=false;   START_MODE_SET=true ;;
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

# ── System Update ─────────────────────────────────────────────────────────────
update_system() {
    echo -e "\n${CYAN}── System update ──${NC}"
    echo -e "${YELLOW}¿Querés actualizar el sistema completo antes de instalar?${NC}"
    echo -e "  (recomendado en Arch/CachyOS para evitar conflictos)"
    echo ""
    read -r -p "Actualizar? (s/N): " confirm </dev/tty

    if [[ "$confirm" != "s" && "$confirm" != "S" ]]; then
        info "Actualización omitida"
        return
    fi

    if [[ "$DRY_RUN" == true ]]; then
        warn "[DRY-RUN] Would run: sudo pacman -Syu --noconfirm"
        return
    fi

    info "Running pacman -Syu…"
    if sudo pacman -Syu --noconfirm &>/dev/null; then
        ok "Sistema actualizado"
    else
        error "Falló la actualización. Revisá los errores de pacman."
        echo -e "${YELLOW}¿Querés continuar igual? (s/N)${NC}"
        read -r -p "" confirm </dev/tty
        if [[ "$confirm" != "s" && "$confirm" != "S" ]]; then
            info "Instalación cancelada."
            exit 1
        fi
    fi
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

    local components=("hypr" "waybar" "kitty" "ranger" "rofi")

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
            # Symlink files and directories
            for entry in "$src"/*; do
                [[ -e "$entry" ]] || continue
                local name
                name="$(basename "$entry")"
                # Remove existing target so ln -sf doesn't nest inside a dir
                rm -rf "$dst/$name" 2>/dev/null || true
                ln -sf "$entry" "$dst/"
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

# ── Validate Configs ─────────────────────────────────────────────────────────
validate_configs() {
    local errors=0

    echo -e "\n${CYAN}── Validating configs ──${NC}"

    # Self-check: bash syntax
    if command -v bash &>/dev/null; then
        if bash -n "$REPO_DIR/install.sh" 2>/dev/null; then
            ok "install.sh — syntax OK"
        else
            error "install.sh — SYNTAX ERROR"
            errors=$((errors + 1))
        fi
    else
        warn "bash not found — skipping self-check"
    fi

    # Lua syntax check
    if command -v luac &>/dev/null; then
        for lua_file in "$CONFIG_SRC/hypr/"*.lua; do
            [[ -f "$lua_file" ]] || continue
            if luac -p "$lua_file" 2>/dev/null; then
                ok "$(basename "$lua_file") — syntax OK"
            else
                error "$(basename "$lua_file") — SYNTAX ERROR"
                errors=$((errors + 1))
            fi
        done
    else
        warn "luac not found — skipping Lua validation (instalá lua)"
    fi

    # JSON validation (waybar config)
    if command -v jq &>/dev/null; then
        local waybar_json="$CONFIG_SRC/waybar/config.jsonc"
        if [[ -f "$waybar_json" ]]; then
            # jq doesn't handle .jsonc natively, strip comments first
            if sed 's|//.*||' "$waybar_json" 2>/dev/null | jq . &>/dev/null; then
                ok "waybar/config.jsonc — syntax OK"
            else
                error "waybar/config.jsonc — SYNTAX ERROR"
                errors=$((errors + 1))
            fi
        fi
    else
        warn "jq not found — skipping JSON validation (instalá jq)"
    fi

    if [[ $errors -gt 0 ]]; then
        echo ""
        error "$errors config(s) tienen errores de sintaxis. Revisá antes de continuar."
        echo -e "${YELLOW}¿Querés continuar igual? (s/N)${NC}"
        read -r -p "" confirm </dev/tty
        if [[ "$confirm" != "s" && "$confirm" != "S" ]]; then
            info "Instalación cancelada."
            exit 1
        fi
    else
        ok "Todas las validaciones pasaron"
    fi
}

# ── Choose Startup Method ───────────────────────────────────────────────────
choose_start_method() {
    if [[ "$START_MODE_SET" == true ]]; then
        return  # ya lo definió con un flag
    fi

    echo ""
    echo -e "${CYAN}¿Cómo querés que inicie Hyprland?${NC}"
    echo "  1) Auto desde TTY1  — hacés login en la terminal y arranca solo (recomendado)"
    echo "  2) SDDM             — display manager con pantalla de login gráfica"
    echo ""
    read -r -p "Elegí (1/2) [1]: " choice </dev/tty
    choice="${choice:-1}"

    case "$choice" in
        1) USE_SDDM=false ;;
        2) USE_SDDM=true ;;
        *) echo -e "${YELLOW}Opción inválida, usando TTY1 por defecto${NC}"; USE_SDDM=false ;;
    esac

    echo ""
}

# ── SDDM Setup ──────────────────────────────────────────────────────────────
setup_sddm() {
    echo -e "\n${CYAN}── Setting up SDDM display manager ──${NC}"

    # Install SDDM
    if ! pacman -Qi sddm &>/dev/null; then
        if [[ "$DRY_RUN" == true ]]; then
            warn "[DRY-RUN] Would install sddm"
        else
            if sudo pacman -S --needed --noconfirm sddm &>/dev/null; then
                ok "SDDM installed"
            else
                error "SDDM failed to install"
                return
            fi
        fi
    else
        info "SDDM already installed"
    fi

    # Create Wayland session file
    local session_file="/usr/share/wayland-sessions/hyprland.desktop"
    if [[ "$DRY_RUN" == true ]]; then
        warn "[DRY-RUN] Would create $session_file"
    else
        if [[ ! -f "$session_file" ]]; then
            sudo tee "$session_file" > /dev/null <<'EOF'
[Desktop Entry]
Name=Hyprland
Comment=Hyprland Wayland compositor
Exec=Hyprland
Type=Application
EOF
            ok "Session file created: $session_file"
        else
            info "Session file already exists: $session_file"
        fi
    fi

    # Enable SDDM service
    if [[ "$DRY_RUN" == true ]]; then
        warn "[DRY-RUN] Would enable sddm.service"
    else
        if sudo systemctl enable sddm.service &>/dev/null; then
            ok "SDDM service enabled (start on boot)"
        else
            warn "Could not enable sddm.service — may need manual setup"
        fi
    fi
}

# ── Auto-Start from Shell Profile ──────────────────────────────────────────
setup_auto_start() {
    echo -e "\n${CYAN}── Configuring auto-start from TTY1 ──${NC}"

    # Detect shell profile
    local profile=""
    case "${SHELL##*/}" in
        zsh) profile="$HOME/.zprofile" ;;
        bash) profile="$HOME/.bash_profile" ;;
        *) profile="$HOME/.profile" ;;
    esac

    local block='# Auto-start Hyprland on TTY1
if [[ -z "$WAYLAND_DISPLAY" ]] && [[ "$(tty)" = "/dev/tty1" ]]; then
    Hyprland
fi'

    if [[ "$DRY_RUN" == true ]]; then
        warn "[DRY-RUN] Would append auto-start block to $profile"
        return
    fi

    # Check if block already exists
    if [[ -f "$profile" ]] && grep -q "Auto-start Hyprland on TTY1" "$profile" 2>/dev/null; then
        info "Auto-start already configured in $profile"
        return
    fi

    echo "" >> "$profile"
    echo "$block" >> "$profile"
    ok "Auto-start added to $profile — Hyprland arranca solo al hacer login en TTY1"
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
    if [[ "$USE_SDDM" == true ]]; then
        info "🖥  SDDM configurado — Hyprland arranca automáticamente al prender la PC"
        echo -e "  ${YELLOW}Reiniciá y SDDM te va a mostrar Hyprland como opción de sesión.${NC}"
    else
        info "Auto-start desde TTY1 configurado"
        echo -e "  ${YELLOW}Hacé login en TTY1 y Hyprland arranca solo.${NC}"
        echo ""
        info "Si querés cambiar a SDDM después:"
        echo -e "  ${CYAN}bash install.sh --sddm${NC}"
    fi
    echo ""
    info "Configs instalados en:"
    echo -e "  ${CYAN}~/.config/hypr/${NC}"
    echo -e "  ${CYAN}~/.config/waybar/${NC}"
    echo -e "  ${CYAN}~/.config/kitty/${NC}"
    echo -e "  ${CYAN}~/.config/ranger/${NC}"
    echo -e "  ${CYAN}~/.config/rofi/${NC}"
    echo ""
    info "Backup de configs anteriores (si existían):"
    ls -d "$BACKUP_BASE"/hyprland-backup-* 2>/dev/null | head -1 || echo "  (none)"
    echo ""
    echo -e "${YELLOW}Primeros pasos post-instalación:${NC}"
    echo "  1. Reiniciá o hace login en TTY1"
    echo "  2. SUPER+Q → abre Kitty"
    echo "  3. SUPER+R → abre lanzador de apps (rofi)"
    echo "  4. SUPER+E → abre Ranger"
    echo "  5. SUPER+F → toggle floating"
    echo ""
}

# ── Main ────────────────────────────────────────────────────────────────────
main() {
    preflight_checks
    update_system
    validate_configs
    choose_start_method
    detect_gpu
    install_packages
    backup_configs
    deploy_configs
    apply_nvidia_workarounds
    enable_services
    setup_wallpaper
    if [[ "$USE_SDDM" == true ]]; then
        setup_sddm
    else
        setup_auto_start
    fi
    print_summary
}

main
