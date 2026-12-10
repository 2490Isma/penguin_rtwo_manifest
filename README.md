# PenguinOS 17 (Celerity) - Motorola Edge 40 Pro (rtwo)

Build configuration, manifests, and device adaptations for Motorola Edge 40 Pro (rtwo, Snapdragon 8 Gen 2 / sm8550) maintained by Isma.R / Ism@.R (2490Isma).

## Cambios recientes en UI y Quick Settings (PenguinSystemUI & PenguinLaboratory)
- 24 estilos AGSL (QsAgslEffects.kt): se conservan los estilos 1-9, 12 y 15 (numeracion visual) y se renuevan los restantes (Vortice Neon, Pulso Esmeralda, Fusion Magma-Cian, Onda Vaporwave, Destello Diamante, Laser Carmesi, Plasma de Neon, Fuego Solar, Aurora Ciber, Marea Electrica, etc.).
- Grosor y velocidad AGSL: controles deslizantes para grosor (1.5 dp a 5.0 dp, qs_agsl_border_width) y velocidad de animacion (0.5x a 2.5x, qs_agsl_anim_speed).
- Selector tipo Volume Panel (StylesActivity.kt): selector de estilos AGSL migrado a ConnectedChoice (StyleChoice).
- Animacion de iconos de tiles QS (CommonTile.kt): 3 modos en Jetpack Compose (qs_tile_icon_anim y qs_tile_icon_anim_mode: Rebote, Giro suave, Pulso doble).
- Borde AGSL en barra de brillo (BrightnessSlider.kt): Modifier.qsAgslGlowBorder aplicado al slider de brillo (qs_agsl_brightness_border).
- Estilos y kernel: actualizaciones en StyledQsTileStyle.kt, LiquidGlass.kt y device/motorola/rtwo-kernel/Image.

## Como adaptar los QS Tiles (AGSL + Animaciones + Brillo)
1. Shader y Modifier AGSL (QsAgslEffects.kt): define QS_MULTI_BORDER_AGSL y Modifier.qsAgslGlowBorder(shape, strokeWidth) leyendo qs_agsl_border_style, qs_agsl_border_width y qs_agsl_anim_speed desde Settings.Secure con ContentObserver para cambios en caliente.
2. Animacion de iconos en Compose (CommonTile.kt): en SmallTileContent, anima escala y rotacion (Animatable y Modifier.graphicsLayer) segun qs_tile_icon_anim y qs_tile_icon_anim_mode.
3. Barra de brillo (BrightnessSlider.kt): aplica Modifier.qsAgslGlowBorder(RoundedCornerShape(SliderTrackRoundedCorner)) cuando qs_agsl_brightness_border == 1.
4. Controles en PenguinLaboratory (StylesActivity.kt): guarda cada ajuste mediante StylesStore.put(context, ...) en Settings.Secure.

## Como se adaptó Dolby
- Integracion de org.lunaris.dolby, servicio vendor.dolby.hardware.dms@2.0-service y efectos DAP en el arbol del sistema/dispositivo.
- Configuracion de politicas de audio (audio_policy_configuration.xml / audio_effects.xml), rutas de HAL, sepolicy y paquetes en PRODUCT_PACKAGES.
- Verificacion: adb shell "ps -A | grep -i dolby; dumpsys media.audio_flinger | grep -i -E 'dolby|dap'"

## Como se adaptó el Kernel (AK3-Blume-kernel-5.15-2026-12.zip / Blume Kernel)
- Kernel 5.15 (Blume-Kernel) para sm8550 / rtwo empaquetado/desplegado mediante AnyKernel3 (AK3-Blume-kernel-5.15-2026-12.zip) junto con la integracion del arbol AOSP (aospa_rtwo).
- Ajustes de defconfig/DTS/parches de compatibilidad y empaquetado AnyKernel3 (anykernel.sh con is_slot_device=1) o referencia en el arbol de dispositivo.
- Verificacion: adb shell "uname -r; cat /proc/version"

## Compilacion y manifiesto (2490Isma)
repo init -u https://github.com/2490Isma/penguin_rtwo_manifest.git -b penguin-17-rtwo
repo sync -c -j$(nproc) --force-sync
source build/envsetup.sh
lunch aospa_rtwo-userdebug
m otapackage -j$(nproc)
