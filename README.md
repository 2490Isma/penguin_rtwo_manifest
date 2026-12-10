# PenguinOS 17 (Celerity) - Motorola Edge 40 Pro (rtwo)

Manifiesto y configuraciones para sincronizar y compilar **PenguinOS 17.03 Beta (Celerity)** para **Motorola Edge 40 Pro** (`rtwo`, Snapdragon 8 Gen 2 / `sm8550`), mantenidos por **Isma.R / Ism@.R** (`2490Isma`) en la rama `penguin-17-rtwo`.

## Mods y cambios incluidos

- **Kernel (`device/motorola/rtwo-kernel` / `AK3-Blume-kernel-5.15-2026-12.zip`):** Blume Kernel `5.15.226` integrado y actualizado (`Image` y soporte AnyKernel3 / `rtwo`).
- **Audio Dolby (`hardware/dolby`, `device/motorola/rtwo`):** Motor Dolby Atmos (DAX), servicio `vendor.dolby.hardware.dms@2.0-service`, app `LunarisDolby` y `audio_effects.xml` parcheado con efectos `dap` / `gamedap`.
- **24 estilos AGSL y controles en UI (`frameworks/base`, `packages/apps/PenguinSystemUI`, `packages/apps/PenguinLaboratory`):**
  - **24 estilos AGSL (`QsAgslEffects.kt`):** conservados los estilos `1`-`9`, `12` y `15` (numeracion visual) y renovados los restantes con paletas y shaders de alto contraste (*Vortice Neon*, *Pulso Esmeralda*, *Fusion Magma-Cian*, *Onda Vaporwave*, *Destello Diamante*, *Laser Carmesi*, *Plasma de Neon*, *Fuego Solar*, *Aurora Ciber*, *Marea Electrica*, etc.), con `Modifier.qsAgslGlowBorder` y `ContentObserver` en `Settings.Secure`.
  - **Grosor y velocidad AGSL (`StylesActivity.kt`):** controles deslizantes para grosor (`1.5 dp` a `5.0 dp`, clave `qs_agsl_border_width`) y velocidad de animacion (`0.5x` a `2.5x`, clave `qs_agsl_anim_speed`), guardados mediante `StylesStore.put`.
  - **Selector tipo Volume Panel (`StylesActivity.kt`):** selector de estilos AGSL migrado a `ConnectedChoice` (`StyleChoice`).
  - **Animacion de iconos QS (`CommonTile.kt`):** 3 modos en Jetpack Compose (`qs_tile_icon_anim` y `qs_tile_icon_anim_mode`: Rebote, Giro suave, Pulso doble) sobre `SmallTileContent` (`Animatable` + `Modifier.graphicsLayer`).
  - **Borde AGSL en barra de brillo (`BrightnessSlider.kt`):** `Modifier.qsAgslGlowBorder` aplicado al slider de brillo controlado por `qs_agsl_brightness_border`.
  - **Estilos de tiles y cristal liquido (`StyledQsTileStyle.kt`, `LiquidGlass.kt`):** ajustes de estilos QS, radios de esquina y cristal liquido.
- **Compatibilidad VINTF / Build:** Parche de `CONFIG_SYSVIPC` en `kernel/configs` para superar `checkvintf` con Blume Kernel, junto con ajustes en `build/soong` y `vendor/motorola/rtwo`.

## Requisitos previos

- Acceso a `https://github.com/2490Isma/penguin_rtwo_manifest.git` y a los 11 repositorios referenciados en `calcite.xml` (`penguin-17-rtwo`).
- Credenciales configuradas en Git (`git config --global credential.helper store` con usuario `2490Isma` y Personal Access Token con permiso `repo`, o clave SSH si el manifiesto/remotos usan SSH).
- Tener instalados `repo` y `git-lfs` (`git lfs install`).

## Como sincronizar y compilar desde cero

1. **Inicializar el arbol de PenguinOS**
```bash
mkdir -p ~/penguin && cd ~/penguin
repo init -u [https://github.com/Project-PenguinOS/manifest.git](https://github.com/Project-PenguinOS/manifest.git) -b celerity --git-lfs
```

2. **Agregar el manifiesto local (`calcite.xml`)**
```bash
mkdir -p .repo/local_manifests
git clone -b penguin-17-rtwo [https://github.com/2490Isma/penguin_rtwo_manifest.git](https://github.com/2490Isma/penguin_rtwo_manifest.git) /tmp/penguin_rtwo_manifest
cp /tmp/penguin_rtwo_manifest/calcite.xml .repo/local_manifests/calcite.xml
rm -rf /tmp/penguin_rtwo_manifest
```

3. **Sincronizar los repositorios**
```bash
repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags
```

4. **Compilar la ROM (sin `bacon`; usando `otapackage`)**
```bash
source build/envsetup.sh
lunch aospa_rtwo-userdebug
m otapackage -j$(nproc)
```

El paquete OTA final se generara en: `out/target/product/rtwo/aospa_rtwo-ota.zip`
