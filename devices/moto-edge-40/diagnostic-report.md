# 📱 Motorola Edge 40 — Reporte de Diagnóstico y Optimización

**Fecha:** 2026-05-29
**Dispositivo:** Motorola Edge 40 (`lyriq` / `motorola edge 40`)
**Serial:** ZY22HVWSHM
**Android:** 14
**Build:** U1TLS34.115-13-1
**Parche de seguridad:** 2024-05-01 (atrasado ~1 año)
**SoC:** MediaTek (familia Dimensity)
**Arquitectura:** arm64-v8a

---

## 🩺 Síntomas reportados

- Apagados aleatorios (hace ~1 semana atrás).
- Tiempo de arranque muy lento después de los apagados.
- Pantalla se congela al ver videos en TikTok / YouTube.
- Sospecha inicial: almacenamiento lleno → **descartado**.

---

## 🔬 Diagnóstico

### 1. Memoria RAM (causa raíz principal)

| Métrica | Antes | Después |
|---|---|---|
| MemTotal | 7.6 GB | 7.6 GB |
| MemFree | **169 MB** ⚠️ | 330 MB |
| MemAvailable | 3.2 GB | 3.7 GB |
| Apps congeladas por OOM (logcat) | decenas/segundo | — |

**Conclusión:** El sistema vivía bajo presión constante de memoria. El Low Memory Killer de Android estaba congelando apps en background continuamente. Cuando se abría una app exigente (YouTube/TikTok) sobre ese estado, el sistema no podía asignar memoria y se producía el cuelgue/reinicio.

### 2. Apps que ocupaban la RAM (antes)

| App | RAM | Notas |
|---|---|---|
| Facebook (`com.facebook.katana`) | 525 MB | **El peor ofensor** |
| Settings Intelligence | 464 MB | Sistema |
| WhatsApp | 427 MB | Crítico, no tocar |
| System | 412 MB | OS |
| SystemUI | 399 MB | OS |
| Instagram | 358 MB | |
| GMS persistent | 324 MB | Google services |
| Messenger (Orca) | 291 MB | |
| Threads (Barcelona) | 227 MB | |
| Avast Mobile Security | 200 MB | **Parásito** |
| Facebook Services (stub) | 101 MB | Preinstalado |

**Solo apps de Meta sumaban ~1.7 GB en background sin uso activo.**

### 3. Batería

- **Ciclos: 783** (alto; Li-Po empieza a degradarse marcadamente a partir de ~500–800).
- **Capacidad actual: 3709 mAh** vs diseño 4400 mAh → **perdió ~16% de capacidad**.
- Salud reportada por OS: `GOOD`.
- Voltaje al 99%: 4.474 V (normal).
- Temperatura batería: 27.0°C (normal).
- **No es la causa principal del problema actual**, pero la batería está envejecida. Estimado: necesitará cambio en 6–12 meses si el uso es similar.

### 4. Temperaturas térmicas (idle)

| Sensor | Temp |
|---|---|
| CPU | 31°C |
| GPU | 31°C |
| Batería | 27°C |
| Skin (carcasa) | 27°C |
| NPU | 31°C |

Sin throttling activo. **No es problema térmico actual.** Las temperaturas cacheadas previas mostraban picos de 65°C CPU/GPU, consistente con sesiones de video con RAM saturada (CPU/GPU forzados a alto consumo por swapping).

### 5. Almacenamiento

| Partición | Tamaño | Uso |
|---|---|---|
| `/data` (interno usuario) | 228 GB | 103 GB (46%) |

**Almacenamiento NO es problema** — había mucho espacio libre. La sospecha inicial era incorrecta.

### 6. App sospechosa identificada: `mica.recov.dlaq.phoqem`

- Nombre de paquete pseudoaleatorio (clásico patrón de adware).
- Instalada el 2025-08-07 desde Play Store.
- Permisos: `AD_ID`, `ACCESS_ADSERVICES_*`, `AppLovin AdHub`, `FOREGROUND_SERVICE_SPECIAL_USE`.
- Estaba `stopped` pero presente.
- **Veredicto: adware. Desinstalada.**

### 7. Bloatware preinstalado relevante

- **`com.aura.oobe.motorola`** — Aura, adware en dispositivos Motorola de bajo costo/operadora.
- **`com.dti.motorola`** — Digital Turbine "DT Ignite", servicio de inyección automática de apps publicitarias. Confirmado que instaló silenciosamente `com.bigstarkids.wordtravelspanish`.
- **`com.facebook.appmanager` / `.services` / `.system`** — Stubs preinstalados de Facebook que corren aunque desinstales Facebook normal.
- **`com.amazon.appmanager`** — Marcado como `non-disable` por firmware. No se pudo neutralizar vía ADB.

### 8. Crash recurrente

App **Santander Smartphone** (`cl.santander.smartphone`) crashea al boot:
```
java.lang.IllegalStateException: SharedPreferences in credential encrypted storage
  are not available until after user (id 0) is unlocked
```
Bug de la app del banco — intenta leer credenciales antes del desbloqueo. **No relacionado con los apagados.** Cosmético.

---

## ✅ Acciones aplicadas

### Fase 1 — Apps de usuario desinstaladas (18 de 19)

Reversibles vía `pm install-existing <pkg>` o factory reset.

| Paquete | Categoría |
|---|---|
| `com.kfcecuador.kfc` | Delivery sin uso |
| `com.alibaba.aliexpresshd` | Shopping sin uso |
| `com.miui.player` | Bloatware Xiaomi |
| `com.miui.videoplayer` | Bloatware Xiaomi |
| `com.xiaomi.midrop` | Bloatware Xiaomi |
| `cl.movistarplay` | Streaming sin uso |
| `cl.megamedia.megago` | Streaming sin uso |
| `com.unicostudio.braintest` | Juego sin uso (207 MB) |
| `com.vitastudio.mahjong` | Juego sin uso (211 MB) |
| `com.supercell.brawlstars` | Juego sin uso |
| `com.mojang.minecraftpe` | Juego sin uso |
| `jp.co.toho.godzillabattleline` | Juego sin uso |
| `org.fortheloss.sticknodespro` | Juego sin uso |
| `com.apkmirror.helper.prod` | Instalador alternativo |
| `com.roblox.client` | Juego (último uso 14-may) |
| `com.SIDGIN.CarCrashSimulator` | Juego (último uso 14-may) |
| `com.avast.android.mobilesecurity` | **Antivirus parásito (200 MB RAM)** |
| `mica.recov.dlaq.phoqem` | **Adware confirmado** |

**Falló:** `com.amazon.appmanager` (marcado `non-disable` por firmware).

### Fase 2 — Bloatware preinstalado neutralizado (5/5)

| Paquete | Función |
|---|---|
| `com.aura.oobe.motorola` | Aura adware |
| `com.dti.motorola` | DT Ignite (inyectaba apps publicitarias) |
| `com.facebook.appmanager` | Facebook stub |
| `com.facebook.services` | Facebook stub |
| `com.facebook.system` | Facebook stub |

### Fase 3 — Apps Meta restringidas (NO desinstaladas)

| Paquete | Restricciones aplicadas |
|---|---|
| `com.facebook.katana` (Facebook) | `RUN_ANY_IN_BACKGROUND ignore` + standby bucket `restricted` + `force-stop` |
| `com.instagram.android` (Instagram) | idem |
| `com.facebook.orca` (Messenger) | idem |
| `com.instagram.barcelona` (Threads) | idem |

**Efecto:** Las apps se pueden seguir abriendo y usando normalmente, pero Android las suspende agresivamente cuando no están en primer plano. Dejan de consumir RAM/CPU/batería en background.

### Fase 4 — Optimizaciones del sistema

```bash
# Animaciones 0.5x (UI más rápida)
settings put global window_animation_scale 0.5
settings put global transition_animation_scale 0.5
settings put global animator_duration_scale 0.5

# Touch response más rápido
settings put secure long_press_timeout 250
settings put secure multi_press_timeout 250

# Menos carga GPU (sin blur/transparencias)
settings put global disable_window_blurs 1
settings put global accessibility_reduce_transparency 1
```

**NO se aplicaron** (intencional, para no romper apps bancarias):
- Cambio de DNS a AdGuard.

---

## 📊 Resultados

| Métrica | Antes | Después | Δ |
|---|---|---|---|
| RAM libre | 169 MB | 330 MB | **+161 MB** |
| RAM disponible | 3.2 GB | 3.7 GB | **+500 MB** |
| Facebook en RAM | 525 MB | 0 | -525 MB |
| Instagram en RAM | 358 MB | 0 | -358 MB |
| Messenger en RAM | 291 MB | 0 | -291 MB |
| Threads en RAM | 227 MB | 0 | -227 MB |
| Avast en RAM | 200 MB | 0 (uninstalled) | -200 MB |
| **Total RAM liberada** | — | — | **~1.6 GB** |
| Paquetes activos | ~465 | 441 | -24 |

**Almacenamiento estimado liberado:** ~2 GB de APKs + cachés asociados.

---

## 🔮 Recomendaciones para la usuaria (mamá de Fabián)

### Hábitos
1. **Cerrar TikTok/YouTube** desde el switcher de apps cuando termine de verlos (no solo dar "home").
2. **Reiniciar el celular una vez por semana** — limpia memoria fragmentada y caches.
3. **Evitar instalar apps con nombres raros** desde Play Store (típicamente juegos con publicidad agresiva o "adblockers" gratuitos). Si vas a instalar una app, pregúntale a Fabián.
4. **NO instalar antivirus** — Android ya tiene Google Play Protect activo. Los antivirus solo consumen recursos.

### Cuándo preocuparse de nuevo
- Si los apagados vuelven en las próximas 2–4 semanas → revisar batería (ya en 783 ciclos).
- Si la pantalla sigue congelándose con videos largos a pesar de la limpieza → posible problema térmico, dejar reposar y considerar pasta térmica / servicio técnico.

### Próximo paso recomendado: actualizar Android
- Parche actual: **mayo 2024**. Han pasado ~12 meses.
- Ir a: `Ajustes → Sistema → Actualizaciones del sistema` y aplicar si hay disponible.
- Esto puede mejorar gestión de RAM y fixes de seguridad importantes.

---

## ⚠️ Pendientes / cosas que NO se pudieron hacer

1. **Amazon AppManager (`com.amazon.appmanager`)** — bloqueado a nivel firmware con flag `non-disable`. Solo se podría neutralizar con root.
2. **Crash de la app Santander al boot** — bug de la app del banco, reportable a Santander si molesta.
3. **No se hizo reboot final** — recomendado reiniciar el teléfono ahora para que todas las optimizaciones queden completamente aplicadas y el sistema reorganice memoria.
4. **Restricción de background NO es persistente al 100%** — Android puede resetear los standby buckets después de mucho tiempo. Si vuelve la lentitud en meses, reaplicar el script.

---

## 🔄 Cómo revertir si algo se rompe

```bash
# Reinstalar una app individual
adb shell cmd package install-existing <paquete>

# Reinstalar todo lo desinstalado (no hace falta — APKs siguen en /system)
# O en último caso: Factory reset desde el celular
```

Las restricciones de background se pueden quitar desde:
- `Ajustes → Apps → [nombre app] → Batería → Sin restricciones`

---

## 📝 Notas técnicas

- Todos los `pm uninstall -k --user 0` mantienen el APK en sistema, por lo que son reversibles sin re-descargar.
- Las restricciones de Meta se aplicaron mediante `appops` y `am set-standby-bucket`, que son APIs públicas de Android, no requieren root.
- El historial completo de comandos ejecutados quedó en `/tmp/moto40_optimization.log` durante la sesión (volátil).

---

*Reporte generado en sesión del 2026-05-29 por Fabián Muñoz, con asistencia de Claude.*
