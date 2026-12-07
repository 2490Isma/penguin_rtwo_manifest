# PenguinOS 17 (Celerity) — Local Manifest para Motorola Edge 40 Pro (`rtwo`)

Manifest privado para sincronizar y compilar **PenguinOS 17.03 Beta (Celerity)** para `rtwo` (`sm8550`) con todas las modificaciones personalizadas ya integradas.

## Mods y cambios incluidos
* **Kernel:** Blume Kernel `5.15.226` integrado en `device/motorola/rtwo-kernel`.
* **Audio:** Motor **Dolby Atmos (DAX)** + app **LunarisDolby** (`hardware/dolby`, `device/motorola/rtwo` y `audio_effects.xml` parcheado con `dap`/`gamedap`).
* **Interfaz (AGSL):** 8 estilos de bordes AGSL para tiles de Ajustes rápidos, notificaciones (radios de esquina exactos) y botones del footer (Power, Settings y Clear All) en `frameworks/base`, `PenguinSystemUI`, `PenguinLaboratory` y `Settings`.
* **Compatibilidad VINTF / Build:** Parche de `CONFIG_SYSVIPC` en `kernel/configs` para pasar `checkvintf` con Blume Kernel y ajustes en `build/soong` y `vendor/motorola/rtwo`.

---

## Requisitos previos
1. Tener acceso de **Colaborador** a este manifest y a los **11 repositorios privados** referenciados en `calcite.xml`.
2. Tener una **clave SSH** configurada en tu cuenta de GitHub (el manifest usa `ssh://git@github.com/2490Isma/`).
3. Tener instalado `repo` y `git-lfs` (`git lfs install`).

---

## Cómo sincronizar y compilar desde cero

### 1. Inicializar el árbol de PenguinOS
~~bash
mkdir -p ~/penguin && cd ~/penguin
repo init -u https://github.com/Project-PenguinOS/manifest.git -b celerity --git-lfs
~~

### 2. Agregar el local manifest (`calcite.xml`)
~~bash
mkdir -p .repo/local_manifests
git clone git@github.com:2490Isma/penguin_rtwo_manifest.git /tmp/penguin_rtwo_manifest
cp /tmp/penguin_rtwo_manifest/calcite.xml .repo/local_manifests/calcite.xml
rm -rf /tmp/penguin_rtwo_manifest
~~

### 3. Sincronizar los repositorios
~~bash
repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags
~~

### 4. Compilar la ROM
~~bash
source build/envsetup.sh
lunch aospa_rtwo-userdebug
m otapackage
~~

El paquete final se generará en:
`out/target/product/rtwo/aospa_rtwo-ota.zip`
