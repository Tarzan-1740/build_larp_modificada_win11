# Build de LARP modificada — Windows 11 (NVIDIA)

[English](README.md) · **Español** · Versión de Linux: [build_larp_modificada_arch](https://github.com/Tarzan-1740/build_larp_modificada_arch)

LARP 1.2.4 con el arreglo de las sombras a cuadros de la PR #3121 y unos parches de pipelines, montada como el
paquete de Windows de LARP. Trae un lanzador ajustado para NVIDIA RTX: ajustes de Series X, DLSS calidad,
generación de fotogramas de DLSS 2x, tope de 60 fps y un tope al streaming de texturas para que no se llene una
gráfica de 16 GB.

> **Estado: sin probar en Windows.** El mismo `larp.exe` está probado en Arch Linux + NVIDIA con Wine (mira el repo
> de Linux). El juego **no** va incluido.

## Qué cambia respecto a LARP oficial

Base: LARP `release/linux-v1.2.4` (`467490690`). Encima van estos commits, del más antiguo al más nuevo. El código
está en la [rama `codigo`](https://github.com/Tarzan-1740/build_larp_modificada_arch/tree/codigo) del repo de Linux.

| Commit | Autor | Cambio |
|---|---|---|
| `f51ff5c` | tarzan | `LARP_INPUT_SCRIPT_FROM_INPUT=1`: los tiempos del guion de entrada cuentan desde que acaba la espera de pipelines |
| `27ec7b2` | tarzan | `LARP_LAZY_PIPELINES=1`: crea cada pipeline la primera vez que se dibuja o despacha |
| `478befc` | tarzan | Con pipelines perezosas, las de cómputo se siguen creando todas en la espera del menú |
| `95ced01` | tarzan | `LARP_PRELOAD_LOAD_BLOBS=1`: crea directamente desde su blob las pipelines que solo tienen blob |
| `847c0e7` | shapeaep | **PR #3121**: marca la palabra empaquetada de teselas de cascada con un OR atómico |
| `586377f` | Bruno Magalhães | **PR #3121**: IR de sombras por teselas con guarda y seis rutas de la #432 |
| `cfb24d5` | shapeaep | **PR #3121**: empareja los diez escritores de teselas wave32 que faltaban, sin quitarles el respaldo |
| `244127d` | shapeaep | **PR #3121**: marca atómicamente los dos votos de cascada y la palabra de teselas |
| `f06f1be` | tarzan | La línea `WaveWide` de la #432 para `CS_RTConstantCostShadowsTileClassificationNormalCones` |

Los cuatro parches de pipelines solo se activan con su variable de entorno: por defecto no cambian nada. Los de la
PR #3121 arreglan las sombras y luces a cuadros en gráficas NVIDIA. `shader-replace\` está regenerado con este código.

Para compilarla tú (desde la rama `codigo`):

```
XWIN_ACCEPT_LICENSE=1 cargo xwin build --release -p larp --target x86_64-pc-windows-msvc
```

Los hashes de todos los binarios están en [`SHA256SUMS.txt`](SHA256SUMS.txt). `larp.exe` tiene el mismo hash que el del
repo de Linux.

## Qué hacen los scripts de administrador

- `2-Fix-NVIDIA-ShaderHeap-RunAsAdmin.bat` ejecuta `larp.exe nv-profile --mb 2048` (o 1024 en gráficas de 8–10 GB).
  Eso fija la memoria de shaders del perfil del driver de NVIDIA para `larp.exe` y evita los cuelgues `0x887A0005`.
  No toca nada más; `larp.exe nv-profile` sin argumentos enseña el valor actual.
- `2b-Optional-Defender-Exclusion-RunAsAdmin.bat` añade (o quita) **una** exclusión de Defender: la carpeta
  `cache\pipelines`, donde van los shaders compilados. No excluye nada más.

Los de jugar no necesitan administrador.

## La primera vez

1. Descarga el repo (**Code → Download ZIP**, o `git clone`) en un disco con sitio: la caché de shaders ocupa unos
   15 GB.
2. **`1-Select-Game-Folder.bat`**: elige la carpeta del juego (la que tiene `game_scarlett_master.exe`).
3. **`2-Fix-NVIDIA-ShaderHeap-RunAsAdmin.bat`** con clic derecho → *Ejecutar como administrador*, una sola vez.
4. Opcional: **`2b-Optional-Defender-Exclusion-RunAsAdmin.bat`** como administrador.
5. En Windows, activa la **programación de GPU acelerada por hardware** (Configuración → Sistema → Pantalla →
   Gráficos) y reinicia; y en la BIOS, **Resizable BAR**. La generación de fotogramas de DLSS necesita lo primero, y
   la guía de LARP pide los dos.

## Jugar

- **`0-Jugar-SeriesX.bat`** (lo recomendado): ajustes de Series X, salida 1440p, DLSS calidad, generación de
  fotogramas 2x, tope de 60 y 4.000 MB de streaming de texturas. Si tu pantalla no es 1440p, cambia
  `LARP_RESOLUTION` dentro del `.bat`.
- `3-…`, `4-…` y `5-…`: las plantillas de LARP (teclado y ratón, mando de Xbox o de PlayStation; Series S o X), sin
  esos ajustes.
- La primera vez compila todos los shaders y se queda varios minutos en el menú; las siguientes, no.
- En el juego: F10 ajustes, F9 panel, F7 primera persona, Alt+Enter pantalla completa. Para salir, cierra la ventana.
- Cada partida deja su registro en `logs\`.
- Los ajustes ultra de F10 (la sección *Untested*) NO valen: en Linux sacaron una rejilla de puntos en el suelo y
  llenaron la gráfica.

## Partidas

Para seguir la de Linux: copia `saves` y `storage` de `~/proyectos/gta6-pc/data-larp/7952987A/` a
`data\7952987A\` (créala si no existe).

## Qué hay en `bin\`

| Ruta | Qué es | De dónde sale |
|---|---|---|
| `larp.exe`, `larp.pdb` | La capa de compatibilidad y sus símbolos | Compilado de `codigo` |
| `shader-replace\` | Los shaders de reemplazo de LARP | Generados desde `codigo` |
| `dlss\` | DLSS, su generación de fotogramas y Streamline (mira `dlss\license.txt`) | NVIDIA |
| `fsr\` | El escalador FidelityFX | AMD |
| `D3D12\` | Agility SDK de D3D12 1.620.2, la versión que pide `larp.exe` | Microsoft |
