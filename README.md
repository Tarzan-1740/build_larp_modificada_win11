# Build de LARP modificada (Windows 11, NVIDIA)

Copia privada de mi build de GTA VI para PC, preparada para Windows 11 con una NVIDIA RTX. **No compartir.**

Es la misma build que uso en Linux (`larp-l124-p6`: LARP 1.2.4 + el arreglo de las sombras a cuadros de la PR #3121
de larpcity/larp + nuestros parches), con la carpeta montada como el paquete de Windows de LARP. **Sin probar en
Windows.** El juego NO va incluido.

## La primera vez

1. Descarga el repo (**Code → Download ZIP**, o `git clone`) y descomprímelo en un disco con sitio: la caché de
   shaders ocupa unos 15 GB.
2. **`1-Select-Game-Folder.bat`**: elige la carpeta del juego (la que tiene `game_scarlett_master.exe`).
3. **`2-Fix-NVIDIA-ShaderHeap-RunAsAdmin.bat`**, con clic derecho → *Ejecutar como administrador*, una sola vez:
   ajusta la memoria de shaders del driver de NVIDIA (evita cuelgues de la gráfica).
4. Opcional: **`2b-Optional-Defender-Exclusion-RunAsAdmin.bat`** como administrador, para que Defender no escanee
   la caché.
5. En Windows, activa la **programación de GPU acelerada por hardware** (Configuración → Sistema → Pantalla →
   Gráficos → configuración de gráficos avanzada o predeterminada) y reinicia; y en la BIOS, **Resizable BAR**. La
   generación de fotogramas de DLSS necesita lo primero, y la guía de LARP pide los dos.

## Jugar

- **`0-Jugar-SeriesX.bat`**: lo recomendado. Series X con los ajustes de la consola, salida 1440p, DLSS calidad,
  generación de fotogramas de DLSS 2x, tope del juego a 60 y un tope de 4.000 MB para el streaming de texturas (para
  que no se llene una gráfica de 16 GB). Si tu pantalla no es 1440p, cambia `LARP_RESOLUTION` dentro del `.bat`.
- `3-…`, `4-…` y `5-…`: las plantillas de LARP (teclado y ratón, mando de Xbox o de PlayStation; Series S o X), sin
  esos ajustes.
- La primera vez compila todos los shaders y se queda varios minutos en el menú; las siguientes, no.
- En el juego: F10 ajustes, F9 panel, F7 primera persona, Alt+Enter pantalla completa. Para salir, cierra la ventana.
- Cada partida deja su registro en `logs\`.
- Los ajustes en ultra de F10 (los de la sección *Untested*) NO valen: en Linux sacaron una rejilla de puntos en el
  suelo y llenaron la gráfica.

## Partidas

Para seguir la de Linux: copia `saves` y `storage` de `~/proyectos/gta6-pc/data-larp/7952987A/` a
`data\7952987A\` (créala si no existe).

## Qué hay en `bin\`

- `larp.exe` (y `larp.pdb`): la capa de compatibilidad.
- `shader-replace\`: los shaders de reemplazo de LARP.
- `dlss\`: DLSS y su generación de fotogramas (NVIDIA). `fsr\`: FSR (AMD).
- `D3D12\`: Agility SDK de D3D12 1.620.2 (Microsoft), la versión que pide `larp.exe`.
