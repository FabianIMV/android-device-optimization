#!/bin/bash
# ============================================================
# Android Device Optimizer via ADB
# Author: Fabián Muñoz (FabianIMV)
# Usage: ./common-debloat.sh
# ============================================================

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}"
echo "╔══════════════════════════════════════════╗"
echo "║   📱 Android Device Optimizer via ADB    ║"
echo "╚══════════════════════════════════════════╝"
echo -e "${NC}"

# Check ADB
if ! command -v adb &> /dev/null; then
    echo -e "${RED}❌ ADB no encontrado. Instálalo con: brew install android-platform-tools${NC}"
    exit 1
fi

# Check device
DEVICE=$(adb devices | grep -w "device" | head -1 | awk '{print $1}')
if [ -z "$DEVICE" ]; then
    echo -e "${RED}❌ No se detectó ningún dispositivo. Verifica la conexión USB y depuración USB.${NC}"
    exit 1
fi

MODEL=$(adb shell getprop ro.product.model 2>/dev/null | tr -d '\r')
ANDROID=$(adb shell getprop ro.build.version.release 2>/dev/null | tr -d '\r')
BRAND=$(adb shell getprop ro.product.brand 2>/dev/null | tr -d '\r')

echo -e "${GREEN}✅ Dispositivo detectado:${NC} $BRAND $MODEL (Android $ANDROID)"
echo -e "${GREEN}   Serial:${NC} $DEVICE"
echo ""

# ============================================================
# PROTECTED APPS — NEVER REMOVE THESE
# ============================================================
PROTECTED_APPS=(
    "com.zhiliaoapp.musically"          # TikTok
    "com.StefMorojna.SpaceflightSimulator" # Spaceflight Simulator
    "com.gaijingames.wtm"               # War Thunder Mobile
    "com.spotify.music"                 # Spotify
)

is_protected() {
    for protected in "${PROTECTED_APPS[@]}"; do
        if [ "$1" == "$protected" ]; then
            return 0
        fi
    done
    return 1
}

# ============================================================
# COMMON BLOATWARE (Xiaomi/MIUI/HyperOS)
# ============================================================
XIAOMI_BLOAT=(
    "com.miui.msa.global"              # MSA - Ads de Xiaomi
    "com.xiaomi.joyose"                 # Joyose - CPU throttling
    "com.miui.analytics"                # Analytics/Telemetría
    "com.miui.daemon"                   # Daemon tracking
    "com.miui.yellowpage"               # Páginas amarillas
    "com.mi.globalbrowser"              # Mi Browser (ads)
    "com.miui.cleaner"                  # Cleaner falso (ads)
    "com.miui.cloudservice"             # Mi Cloud
    "com.miui.cloudbackup"              # Mi Cloud Backup
    "com.miui.micloudsync"              # Mi Cloud Sync
    "com.xiaomi.discover"               # Feed noticias/ads
    "com.xiaomi.midrop"                 # Mi Drop
    "com.xiaomi.mipicks"                # Mi Picks (ads)
    "com.xiaomi.payment"                # Mi Payment
    "com.xiaomi.smarthome"              # Smart Home
    "com.xiaomi.ugd"                    # Telemetría
    "com.miui.miservice"                # Mi Service marketing
    "com.miui.misightservice"           # MiSight monitoring
    "com.miui.bugreport"                # Bug reports
    "com.miui.thirdappassistant"        # App suggestions
    "com.mi.global.shop"                # Mi Store
    "com.mi.globalminusscreen"          # Minus screen (ads)
    "com.mi.healthglobal"               # Mi Health
    "com.miui.player"                   # Mi Player (ads)
    "com.miui.videoplayer"              # Mi Video (ads)
    "com.miui.backup"                   # Mi Backup
    "com.milink.service"                # Mi Link
    "com.miui.android.fashiongallery"   # Fashion Gallery
    "com.miui.huanji"                   # Migración
    "com.miui.securityadd"              # Security extra
    "com.miui.guardprovider"            # Guard (ads)
    "com.lbe.security.miui"             # LBE Security
    "com.xiaomi.glgm"                   # Gaming service
    "com.xiaomi.barrage"                # Subtítulos flotantes
    "com.miui.phrase"                   # Frases
    "com.miui.touchassistant"           # Touch assistant
    "com.miui.powerkeeper"              # PowerKeeper (throttling)
    "com.miui.vsimcore"                 # vSIM
    "com.miui.extraphoto"               # Extra photo filters
    "com.miui.mediaeditor"              # Media editor
    "com.mi.appfinder"                  # App Finder (ads)
    "com.mi.AutoTest"                   # AutoTest
    "com.xiaomi.xmsf"                   # Push service
    "com.xiaomi.xmsfkeeper"             # Push keeper
    "com.miui.notification"             # Extra notifications
    "com.xiaomi.cameramind"             # Camera AI
    "com.xiaomi.aicr"                   # AI CR
    "com.android.thememanager"          # Themes (ads)
)

GOOGLE_BLOAT=(
    "com.google.android.videos"                # Google TV
    "com.google.android.play.games"            # Play Games
    "com.google.android.apps.youtube.music"    # YouTube Music
    "com.google.android.apps.healthdata"       # Health Data
    "com.google.android.apps.wellbeing"        # Digital Wellbeing
    "com.google.android.apps.tachyon"          # Google Duo
)

THIRD_PARTY_BLOAT=(
    "com.amazon.mp3"                    # Amazon Music
    "com.microsoft.bing.wallpapers"     # Bing Wallpapers
    "cn.wps.xiaomi.abroad.lite"         # WPS Office
    "com.netease.newspike"              # NetEase News
)

# ============================================================
# INTERACTIVE REMOVAL
# ============================================================

echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}  Fase 1: Eliminación de Bloatware${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

remove_apps() {
    local category=$1
    shift
    local apps=("$@")
    local removed=0
    local skipped=0

    echo -e "${CYAN}📦 Categoría: $category${NC}"
    
    for pkg in "${apps[@]}"; do
        # Check if protected
        if is_protected "$pkg"; then
            echo -e "  ${YELLOW}🛡️  PROTEGIDA: $pkg — Saltando${NC}"
            ((skipped++))
            continue
        fi

        # Check if installed
        if adb shell pm list packages 2>/dev/null | grep -q "package:$pkg"; then
            echo -e "  ${RED}🗑️  Eliminando: $pkg${NC}"
            adb shell pm uninstall -k --user 0 "$pkg" 2>/dev/null | tr -d '\r'
            ((removed++))
        fi
    done

    echo -e "  ${GREEN}✅ $removed eliminadas, $skipped protegidas${NC}"
    echo ""
}

remove_apps "Xiaomi/MIUI/HyperOS" "${XIAOMI_BLOAT[@]}"
remove_apps "Google" "${GOOGLE_BLOAT[@]}"
remove_apps "Terceros" "${THIRD_PARTY_BLOAT[@]}"

# ============================================================
# SYSTEM OPTIMIZATIONS
# ============================================================

echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}  Fase 2: Optimización del Sistema${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

echo -e "${CYAN}⚡ Animaciones → 0.5x${NC}"
adb shell settings put global window_animation_scale 0.5
adb shell settings put global transition_animation_scale 0.5
adb shell settings put global animator_duration_scale 0.5

echo -e "${CYAN}🎨 Desactivando blurs y transparencia${NC}"
adb shell settings put global disable_window_blurs 1
adb shell settings put global accessibility_reduce_transparency 1

echo -e "${CYAN}🛡️  Configurando AdGuard DNS${NC}"
adb shell settings put global private_dns_mode hostname
adb shell settings put global private_dns_specifier dns.adguard.com

echo -e "${CYAN}👆 Mejorando respuesta táctil${NC}"
adb shell settings put secure long_press_timeout 250
adb shell settings put secure multi_press_timeout 250

echo ""
echo -e "${GREEN}╔══════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║   ✅ Optimización completada!            ║${NC}"
echo -e "${GREEN}║   Reinicia el dispositivo para aplicar.  ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════╝${NC}"

# Count remaining packages
REMAINING=$(adb shell pm list packages 2>/dev/null | wc -l | tr -d ' ')
echo -e "${CYAN}📊 Paquetes restantes: $REMAINING${NC}"
