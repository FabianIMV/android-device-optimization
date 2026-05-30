# 📱 Android Device Optimization via ADB

Procedimientos documentados para optimizar dispositivos Android desde terminal (Mac/Linux) usando ADB, sin necesidad de root.

## 🎯 Objetivo

Eliminar bloatware, trackers, publicidad y servicios innecesarios de dispositivos Android para mejorar rendimiento, privacidad y duración de batería.

## 📋 Dispositivos Optimizados

| Dispositivo | SoC | Android | UI | Estado |
|---|---|---|---|---|
| [Redmi (MIUI)](devices/redmi/) | — | — | MIUI | ✅ Completado |
| [Lenovo Tab M10 FHD Plus](devices/lenovo-tab-m10/) | MediaTek | — | Stock Android | ✅ Completado |
| [Poco X7](devices/poco-x7/) | MediaTek Dimensity | 16 | HyperOS V816 | ✅ Completado |
| [Motorola Edge 40](devices/moto-edge-40/) | MediaTek Dimensity | 14 | My UX | ✅ Completado |
| [Honor X5b Plus](devices/honor-x5b-plus/) | MediaTek G36 | 14 | MagicOS 8 | ✅ Completado |

## 🚀 Optimizaciones Comunes

Todas las optimizaciones siguen el mismo patrón:

### 1. Debloating (Eliminación de Bloatware)
```bash
# Listar paquetes instalados
adb shell pm list packages

# Eliminar app para el usuario (reversible)
adb shell pm uninstall -k --user 0 <package_name>

# Restaurar app eliminada
adb shell cmd package install-existing <package_name>
```

### 2. Animaciones (UI más rápida)
```bash
adb shell settings put global window_animation_scale 0.5
adb shell settings put global transition_animation_scale 0.5
adb shell settings put global animator_duration_scale 0.5
```

### 3. AdBlock (DNS privado)
```bash
adb shell settings put global private_dns_mode hostname
adb shell settings put global private_dns_specifier dns.adguard.com
```

### 4. Optimización Visual
```bash
adb shell settings put global disable_window_blurs 1
adb shell settings put global accessibility_reduce_transparency 1
```

### 5. Touch Response (Respuesta más rápida)
```bash
adb shell settings put secure long_press_timeout 250
adb shell settings put secure multi_press_timeout 250
```

## ⚠️ Prerequisitos

1. **ADB instalado** en tu computador:
   ```bash
   # macOS
   brew install android-platform-tools
   
   # Linux
   sudo apt install adb
   ```

2. **Depuración USB activada** en el dispositivo:
   - `Ajustes > Sobre el teléfono > Tocar 7 veces "Número de compilación"`
   - `Ajustes > Opciones de desarrollador > Depuración USB`

3. **Dispositivo conectado y autorizado**:
   ```bash
   adb devices  # Debe mostrar tu dispositivo como "device"
   ```

## 🛡️ Seguridad

- Los comandos `pm uninstall -k --user 0` **NO borran el APK del sistema**. Solo desinstalan la app para el usuario actual.
- Se puede revertir con `adb shell cmd package install-existing <package>` o un factory reset.
- **Siempre revisa la lista de apps antes de eliminar**. Cada dispositivo tiene sus propias apps críticas.

## 📁 Estructura

```
├── README.md                          # Este archivo
├── devices/
│   ├── redmi/
│   │   └── optimization-report.md     # Reporte del Redmi
│   ├── lenovo-tab-m10/
│   │   └── optimization-report.md     # Reporte de la Lenovo Tab
│   └── poco-x7/
│       └── optimization-manifest.md   # Manifiesto del Poco X7
└── scripts/
    └── common-debloat.sh              # Script reutilizable
```

## 👤 Autor

**Fabián Muñoz** — [GitHub](https://github.com/FabianIMV)

---
*Documentación generada y mantenida con asistencia de IA.*
