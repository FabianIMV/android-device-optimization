# 📱 Poco X7 - Optimization Manifest
**Dispositivo**: Poco X7 (24095PCADG) | **Android**: 16 | **HyperOS**: V816  
**Fecha**: 17 Abril 2026  
**Serial ADB**: EYHUPV5LO7LZQ869

---

## 🛡️ APPS PROTEGIDAS (NO ELIMINAR)

| App | Paquete | Estado |
|-----|---------|--------|
| **TikTok** | `com.zhiliaoapp.musically` | ✅ Protegida |
| **Spaceflight Simulator** | `com.StefMorojna.SpaceflightSimulator` | ✅ Protegida |
| **War Thunder Mobile** | `com.gaijingames.wtm` | ✅ Protegida |
| **Spotify** | `com.spotify.music` | ✅ Protegida |
| **Theme Manager (Temas)** | `com.android.thememanager` | ✅ Restaurada (29 Mayo 2026) |

> ⚠️ **REGLA**: Estas apps NUNCA deben ser eliminadas en futuras optimizaciones.

---

## 🗑️ APPS ELIMINADAS (ya removidas)

### Ads, Trackers & Telemetría
| App | Paquete | Razón |
|-----|---------|-------|
| MSA Global (Ads) | `com.miui.msa.global` | Sistema de publicidad de Xiaomi |
| Joyose | `com.xiaomi.joyose` | Throttling de CPU/GPU |
| MIUI Analytics | `com.miui.analytics` | Telemetría/tracking |
| MIUI Daemon | `com.miui.daemon` | Servicio de tracking |
| MiSight Service | `com.miui.misightservice` | Monitoreo de uso |
| Xiaomi UGD | `com.xiaomi.ugd` | Telemetría |
| Bug Report | `com.miui.bugreport` | Reportes automáticos |
| XMSF | `com.xiaomi.xmsf` | Push/Notificación de Xiaomi |
| XMSF Keeper | `com.xiaomi.xmsfkeeper` | Keeper del servicio push |

### Browser & Cloud
| App | Paquete | Razón |
|-----|---------|-------|
| Mi Browser | `com.mi.globalbrowser` | Navegador con ads |
| Mi Cloud Service | `com.miui.cloudservice` | Sincronización cloud innecesaria |
| Mi Cloud Backup | `com.miui.cloudbackup` | Backup a cloud de Xiaomi |
| Mi Cloud Sync | `com.miui.micloudsync` | Sync cloud |

### Servicios & Utilidades
| App | Paquete | Razón |
|-----|---------|-------|
| Yellow Pages | `com.miui.yellowpage` | Páginas amarillas chinas |
| Mi Cleaner | `com.miui.cleaner` | Limpiador falso con ads |
| Mi Service | `com.miui.miservice` | Servicio marketing |
| Third Party Assistant | `com.miui.thirdappassistant` | Sugerencias de apps |
| Xiaomi Discover | `com.xiaomi.discover` | Feed de noticias/ads |
| App Finder | `com.mi.appfinder` | Buscador con ads |
| Mi AutoTest | `com.mi.AutoTest` | Testing interno |
| Notification MIUI | `com.miui.notification` | Notificaciones extra |
| Camera Mind | `com.xiaomi.cameramind` | IA de cámara innecesaria |
| AICR | `com.xiaomi.aicr` | IA innecesaria |

### Shopping & Pagos
| App | Paquete | Razón |
|-----|---------|-------|
| Mi Store | `com.mi.global.shop` | Tienda Xiaomi |
| Mi Payment | `com.xiaomi.payment` | Pagos Xiaomi |
| Mi Picks | `com.xiaomi.mipicks` | Recomendaciones/ads |

### Media & Entretenimiento (duplicados/innecesarios)
| App | Paquete | Razón |
|-----|---------|-------|
| Mi Video | `com.miui.videoplayer` | Video player con ads |
| Mi Player | `com.miui.player` | Reproductor de música con ads |
| Google TV | `com.google.android.videos` | No se usa |
| YouTube Music | `com.google.android.apps.youtube.music` | Duplicado con Spotify |
| Google Play Games | `com.google.android.play.games` | Servicio de juegos |
| Google Health | `com.google.android.apps.healthdata` | No se usa |

### Otros
| App | Paquete | Razón |
|-----|---------|-------|
| Mi Drop | `com.xiaomi.midrop` | Transferencia archivos innecesaria |
| Mi Smart Home | `com.xiaomi.smarthome` | Control domótica |
| Mi Health | `com.mi.healthglobal` | Salud/fitness |
| Mi Backup | `com.miui.backup` | Backup local |
| Mi Link | `com.milink.service` | Conexión entre dispositivos |
| Mi Barrage | `com.xiaomi.barrage` | Subtítulos flotantes |
| Mi GLGM | `com.xiaomi.glgm` | Gaming service |
| Fashion Gallery | `com.miui.android.fashiongallery` | Wallpapers animados |
| Huanji (Migración) | `com.miui.huanji` | Transferencia de datos |
| Security Add | `com.miui.securityadd` | Módulo extra seguridad |
| Guard Provider | `com.miui.guardprovider` | Antivirus con ads |
| LBE Security | `com.lbe.security.miui` | Seguridad con ads |
| Minus Screen | `com.mi.globalminusscreen` | Pantalla izquierda con ads |
| ~~Theme Manager~~ | ~~`com.android.thememanager`~~ | ~~Temas con ads~~ → **RESTAURADA** el 29 Mayo 2026 (solicitado por usuario) |
| Extra Photo | `com.miui.extraphoto` | Filtros extra |
| Media Editor | `com.miui.mediaeditor` | Editor multimedia |
| PowerKeeper | `com.miui.powerkeeper` | Gestión batería agresiva |
| vSIM Core | `com.miui.vsimcore` | SIM virtual |
| WPS Office | `cn.wps.xiaomi.abroad.lite` | Office con ads |
| Weather App | `com.interactiveweather.weatherwise` | Clima con ads |
| Barcode Scanner | `com.teacapps.barcodescanner` | Escáner QR tercero |
| Lirmi | `com.lirmi.app` | App educativa preinstalada |
| NetEase News | `com.netease.newspike` | Noticias chinas |

---

## ⚡ OPTIMIZACIONES APLICADAS

| Configuración | Valor Anterior | Valor Actual |
|---|---|---|
| Window Animation Scale | 1.0x | **0.5x** |
| Transition Animation Scale | 1.0x | **0.5x** |
| Animator Duration Scale | 1.0x | **0.5x** |
| Window Blurs | Activado | **Desactivado** |
| Reduce Transparency | Desactivado | **Activado** |
| Private DNS | Auto | **dns.adguard.com** |
| Long Press Timeout | 400ms | **250ms** |
| Multi Press Timeout | 300ms | **250ms** |

---

## 📊 RESUMEN

| Métrica | Antes | Después |
|---|---|---|
| Total Paquetes | 435 | 374 |
| Apps Eliminadas | — | **~61** |
| Publicidad | ❌ Activa | ✅ Bloqueada (AdGuard DNS) |
| Animaciones | 1.0x | 0.5x |

---

> **NOTA**: Para futuras optimizaciones, SIEMPRE consultar esta lista antes de eliminar cualquier app. Las apps marcadas como "Protegidas" no deben tocarse.

---

## 📋 CHANGELOG

| Fecha | Acción | App | Paquete |
|-------|--------|-----|---------|
| 17 Abril 2026 | ✅ Optimización inicial | ~61 apps eliminadas | Ver lista arriba |
| 17 Abril 2026 | ⚡ Tuning del sistema | Animaciones 0.5x, AdGuard DNS | — |
| 29 Mayo 2026 | 🔄 **Restaurada** | Theme Manager (Temas Xiaomi) | `com.android.thememanager` |
