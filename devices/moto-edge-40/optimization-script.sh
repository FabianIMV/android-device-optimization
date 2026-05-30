#!/bin/bash
# ============================================================
# Motorola Edge 40 (lyriq) — Optimization Script
# Author: Fabián Muñoz (FabianIMV)
# Target: Android 14 / My UX
# Usage: ./optimization-script.sh
#
# Reaplica las acciones del reporte 2026-05-29 tras un factory reset
# o cuando el celular vuelva a estar lento por background apps.
# ============================================================

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}"
echo "╔══════════════════════════════════════════════╗"
echo "║   📱 Moto Edge 40 — Optimization Script      ║"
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
if [[ "$MODEL" != *"edge 40"* ]] && [[ "$MODEL" != *"lyriq"* ]]; then
    echo -e "${YELLOW}⚠️  Dispositivo detectado: $MODEL${NC}"
    echo -e "${YELLOW}    Este script fue creado para Moto Edge 40. Continuar? (y/N)${NC}"
    read -r CONFIRM
    [[ "$CONFIRM" != "y" ]] && exit 0
fi

echo -e "${GREEN}✅ Dispositivo: $MODEL (serial: $DEVICE)${NC}"
echo ""

# ============================================================
# FASE 1 — Apps de usuario sin uso (instaladas por el usuario)
# ============================================================
USER_APPS=(
    "com.kfcecuador.kfc"
    "com.alibaba.aliexpresshd"
    "com.amazon.appmanager"
    "com.miui.player"
    "com.miui.videoplayer"
    "com.xiaomi.midrop"
    "cl.movistarplay"
    "cl.megamedia.megago"
    "com.unicostudio.braintest"
    "com.vitastudio.mahjong"
    "com.supercell.brawlstars"
    "com.mojang.minecraftpe"
    "jp.co.toho.godzillabattleline"
    "org.fortheloss.sticknodespro"
    "com.apkmirror.helper.prod"
    "com.roblox.client"
    "com.SIDGIN.CarCrashSimulator"
    "com.avast.android.mobilesecurity"
    "mica.recov.dlaq.phoqem"
)

# ============================================================
# FASE 2 — Bloatware preinstalado (Motorola/Facebook stubs)
# ============================================================
SYSTEM_BLOAT=(
    "com.aura.oobe.motorola"
    "com.dti.motorola"
    "com.facebook.appmanager"
    "com.facebook.services"
    "com.facebook.system"
)

# ============================================================
# FASE 3 — Apps Meta a restringir (NO desinstalar)
# ============================================================
META_APPS=(
    "com.facebook.katana"
    "com.instagram.android"
    "com.facebook.orca"
    "com.instagram.barcelona"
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

echo -e "${YELLOW}━━━ Fase 1: Apps de usuario sin uso ━━━${NC}"
for pkg in "${USER_APPS[@]}"; do uninstall_pkg "$pkg"; done
echo ""

echo -e "${YELLOW}━━━ Fase 2: Bloatware preinstalado ━━━${NC}"
for pkg in "${SYSTEM_BLOAT[@]}"; do uninstall_pkg "$pkg"; done
echo ""

echo -e "${YELLOW}━━━ Fase 3: Restringir background Meta apps ━━━${NC}"
for pkg in "${META_APPS[@]}"; do
    if adb shell pm list packages 2>/dev/null | grep -q "package:$pkg"; then
        adb shell cmd appops set "$pkg" RUN_ANY_IN_BACKGROUND ignore > /dev/null 2>&1
        adb shell am set-standby-bucket "$pkg" restricted > /dev/null 2>&1
        adb shell am force-stop "$pkg" > /dev/null 2>&1
        echo -e "  ${GREEN}✓${NC} $pkg → background:restricted, bucket:restricted, stopped"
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

echo -e "  ${CYAN}→${NC} Sin blur/transparencias (menos GPU)"
adb shell settings put global disable_window_blurs 1
adb shell settings put global accessibility_reduce_transparency 1

echo ""
echo -e "${GREEN}╔══════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║   ✅ Optimización completada                  ║${NC}"
echo -e "${GREEN}║   Recomendado: reiniciar el dispositivo       ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════════╝${NC}"
