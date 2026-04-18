# Lenovo Tab M10 FHD Plus — Optimization Report

## Dispositivo
- **Modelo**: Lenovo Tab M10 FHD Plus
- **Pantalla Táctil**: NVTCapacitiveTouchScreen (1200x1920)
- **Fecha**: Febrero 2026

## 🔍 Diagnóstico de Touch Screen

### Problema reportado
Touch intermitente — la pantalla a veces no responde.

### Método de diagnóstico
```bash
# Monitorear eventos de entrada en tiempo real
adb shell getevent -l /dev/input/event3

# Estado del sistema de input
adb shell dumpsys input
```

### Hallazgos
- **Hardware**: El digitalizador registra eventos correctamente (`BTN_TOUCH DOWN/UP`, coordenadas X/Y).
- **Conclusión**: Problema de **software/rendimiento**, no de hardware. El lag del sistema causa que el UI no responda a tiempo, simulando una falla de touch.

## 🗑️ Deep Debloating

### Sistema
- `Digital Wellbeing` — Gran consumidor de CPU
- `Lenovo Tips` — Tips innecesarios
- `Lenovo UE` (User Experience) — Telemetría
- `Lenovo OTA` — Actualizaciones

### Trackers
- `Lenovo LSF`
- `Lenovo DSA`
- `Lenovo Privacy`

### Media/Apps
- `Google TV`, `Google Duo`, `Amazon Music`, `Bing Wallpapers`

### Juegos preinstalados eliminados
- Hungry Shark, Angry Birds, Pokemon Quest, FNAF 2/3, Minecraft, Solar Smash, y más.

## ⚡ Performance Tuning

| Configuración | Antes | Después |
|---|---|---|
| Animaciones | 1.0x | **0.5x** |
| Window Blurs | ✅ | **❌** |
| Transparencia | Normal | **Reducida** |
| DNS Privado | Auto | **dns.adguard.com** |

## 📝 Recomendaciones
- **YouTube Ads**: El DNS no bloquea ads de video en YouTube. Usar **NewPipe** o **YouTube ReVanced**.
- **Reiniciar**: Después de la optimización, reiniciar una vez para limpiar cache de apps eliminadas.
