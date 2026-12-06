# Project PenguinOS — Local Manifest para Motorola Edge 40 Pro (rtwo)

Manifiesto y scripts automatizados para compilar **Project PenguinOS (celerity)** para el **Motorola Edge 40 Pro (rtwo, sm8550)** utilizando los arboles de vanadium-oss (calcite).

* **Dispositivo:** Motorola Edge 40 Pro (`rtwo`)
* **Mantenedor:** `Ism@.R "God bless you"`

## Contenido del repositorio

* `calcite.xml`: Local manifest de vanadium-oss adaptado para PenguinOS (`Project-PenguinOS/bootable_recovery`).
* `build_rtwo.sh`: Inicializa/actualiza PenguinOS, sincroniza los ultimos commits, aplica los parches (`c2_store_abi_check` y firma de mantenedor en Settings) y lanza `./rom-build.sh rtwo`.
* `update_manifest.sh`: Descarga la ultima version de `calcite.xml` desde vanadium-oss, reaplica el ajuste de `bootable/recovery` y sube los cambios a este repositorio.

## Compilacion desde cero (o actualizar y recompilar)

    mkdir -p ~/penguin && cd ~/penguin
    curl -fsSL https://raw.githubusercontent.com/2490Isma/penguin_rtwo_manifest/main/build_rtwo.sh | bash

El paquete generado quedara en `~/penguin/out/target/product/rtwo/PenguinOS-celerity-*-rtwo.zip`.

## Actualizar el manifest cuando vanadium-oss publique cambios

    cd ~/penguin_rtwo_manifest
    ./update_manifest.sh

Luego vuelve a ejecutar `build_rtwo.sh` dentro de `~/penguin` para sincronizar y compilar.
