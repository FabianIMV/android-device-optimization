#!/bin/bash
# ============================================================
# Honor X5b Plus (GFY-LX3) — Optimization Script
# Author: Fabián Muñoz (FabianIMV)
# Target: MagicOS 8 / Android 14
# Usage: ./optimization-script.sh
#
# Reaplica las acciones del reporte 2026-05-29 tras un factory reset
# o cuando vuelva la lentitud por background apps acumuladas.
# ============================================================

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}"
echo "╔══════════════════════════════════════════════╗"
echo "║   📱 Honor X5b Plus — Optimization Script    ║"
echo "╚══════════════════════════════════════════════╝"
echo -e "${NC}"

# --- Pre-checks ---
if ! command -v adb &> /dev/null; then
    echo -e "${RED}❌ ADB no encontrado. Instala con: brew install android-platform-tools${NC}"
    exit 1
fi

DEVICE=$(adb devices | grep -w "device" | head -1 | awk '{print $1}')
if [ -z "$DEVICE" ]; then
    echo -e "${RED}❌ No hay dispositivo conectado. Verifica USB, depuración USB y autorización.${NC}"
    exit 1
fi

MODEL=$(adb shell getprop ro.product.model 2>/dev/null | tr -d '\r')
if [[ "$MODEL" != *"GFY"* ]] && [[ "$MODEL" != *"X5b"* ]]; then
    echo -e "${YELLOW}⚠️  Dispositivo detectado: $MODEL${NC}"
    echo -e "${YELLOW}    Este script fue creado para Honor X5b Plus. Continuar? (y/N)${NC}"
    read -r CONFIRM
    [[ "$CONFIRM" != "y" ]] && exit 0
fi

echo -e "${GREEN}✅ Dispositivo: $MODEL (serial: $DEVICE)${NC}"
echo ""

# ============================================================
# FASE 1 — Apps de usuario sin uso / adware confirmado
# ============================================================
USER_APPS=(
    "com.celltick.lockscreen"
    "com.app.p8414JG"
    "com.storymatrix.drama"
    "com.grability.rappi"
    "com.kfcecuador.kfc"
    "cl.virginmobile.m.virgin"
    "com.rapid.short.tv"
    "com.pedidosya"
    "com.miui.player"
    "com.miui.videoplayer"
    "com.miui.weather2"
    "com.xiaomi.midrop"
    "com.mi.android.globalFileexplorer"
)

# ============================================================
# FASE 2 — Bloatware Honor + Facebook stubs preinstalados
# ============================================================
SYSTEM_BLOAT=(
    # Telemetría Honor
    "com.hihonor.assetsync"
    "com.hihonor.assetsyncservice"
    "com.hihonor.behaviorauth"
    "com.hihonor.tips"
    # Apps duplicadas Honor
    "com.hihonor.hnmusicplayer"
    "com.hihonor.hnvideoplayer"
    "com.hihonor.notepad"
    "com.hihonor.android.fmradio"
    "com.hihonor.android.thememanager"
    # Innecesarios en X5b
    "com.hihonor.featurelayer.sharedfeature.stylus"
    "com.hihonor.HnMultiScreenShot"
    "com.hihonor.browserhomepage"
    "com.hihonor.koBackup"
    # Facebook stubs preinstalados (no afectan FB app del Play Store)
    "com.facebook.appmanager"
    "com.facebook.services"
    "com.facebook.system"
)

# ============================================================
# FASE 3 — Apps a restringir en background (NO desinstalar)
# NOTA: Twitter NO se restringe (uso activo + notificaciones críticas)
# ============================================================
META_APPS=(
    "com.facebook.katana"
    "com.facebook.orca"
)

uninstall_pkg() {
    local pkg="$1"
    if adb shell pm list packages 2>/dev/null | grep -q "package:$pkg"; then
        result=$(adb shell pm uninstall -k --user 0 "$pkg" 2>&1 | tr -d '\r')
        if [[ "$result" == *"Success"* ]]; then
            echo -e "  ${GREEN}✓${NC} $pkg"
        else
            echo -e "  ${YELLOW}!${NC} $pkg → $result"
        fi
    else
        echo -e "  ${CYAN}-${NC} $pkg (ya no instalada)"
    fi
}

echo -e "${YELLOW}━━━ Fase 1: Apps de usuario / adware ━━━${NC}"
for pkg in "${USER_APPS[@]}"; do uninstall_pkg "$pkg"; done
echo ""

echo -e "${YELLOW}━━━ Fase 2: Bloatware Honor + FB stubs ━━━${NC}"
for pkg in "${SYSTEM_BLOAT[@]}"; do uninstall_pkg "$pkg"; done
echo ""

echo -e "${YELLOW}━━━ Fase 3: Restringir background Facebook + Messenger ━━━${NC}"
for pkg in "${META_APPS[@]}"; do
    if adb shell pm list packages 2>/dev/null | grep -q "package:$pkg"; then
        adb shell cmd appops set "$pkg" RUN_ANY_IN_BACKGROUND ignore > /dev/null 2>&1
        adb shell am set-standby-bucket "$pkg" restricted > /dev/null 2>&1
        adb shell am force-stop "$pkg" > /dev/null 2>&1
        echo -e "  ${GREEN}✓${NC} $pkg → restricted + stopped"
    fi
done
echo ""

echo -e "${YELLOW}━━━ Fase 4: Optimizaciones del sistema ━━━${NC}"
echo -e "  ${CYAN}→${NC} Animaciones 0.5x"
adb shell settings put global window_animation_scale 0.5
adb shell settings put global transition_animation_scale 0.5
adb shell settings put global animator_duration_scale 0.5
echo -e "  ${CYAN}→${NC} Touch response 250ms"
adb shell settings put secure long_press_timeout 250
adb shell settings put secure multi_press_timeout 250
echo -e "  ${CYAN}→${NC} Sin blur/transparencias"
adb shell settings put global disable_window_blurs 1
adb shell settings put global accessibility_reduce_transparency 1

echo ""
echo -e "${YELLOW}━━━ Fase 5: Limpieza cache (Play Store) ━━━${NC}"
adb shell pm trim-caches 999999999K > /dev/null 2>&1
adb shell am force-stop com.android.vending > /dev/null 2>&1
adb shell am force-stop com.android.vending:background > /dev/null 2>&1
echo -e "  ${GREEN}✓${NC} Caches del sistema purgadas"
echo -e "  ${GREEN}✓${NC} Play Store reiniciada"

echo ""
echo -e "${YELLOW}━━━ Fase 6: Liberar RAM ━━━${NC}"
adb shell am kill-all > /dev/null 2>&1
echo -e "  ${GREEN}✓${NC} Procesos cached liberados"

echo ""
echo -e "${GREEN}╔══════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║   ✅ Optimización completada                  ║${NC}"
echo -e "${GREEN}║   ⚠️  REINICIAR el celular ahora mismo        ║${NC}"
echo -e "${GREEN}║      (clave en este dispositivo)              ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════════╝${NC}"
