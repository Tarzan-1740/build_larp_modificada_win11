<div align="center">

<img src=".github/assets/banner.svg" alt="Build de LARP modificada para Windows 11 y NVIDIA RTX" width="100%">

<br>

[![LARP 1.2.4](https://img.shields.io/badge/LARP-1.2.4-ff4f8b?style=for-the-badge)](#-qué-cambia-respecto-a-larp-oficial)
[![Arreglo de sombras](https://img.shields.io/badge/sombras-PR%20%233121-ffb347?style=for-the-badge)](#-el-arreglo-de-las-sombras)
![Windows 11](https://img.shields.io/badge/Windows-11-0078D4?style=for-the-badge)
![NVIDIA RTX](https://img.shields.io/badge/NVIDIA-RTX-76B900?style=for-the-badge&logo=nvidia&logoColor=white)
![Estado: sin probar en Windows](https://img.shields.io/badge/estado-sin%20probar%20en%20Windows-6f6496?style=for-the-badge)

**LARP 1.2.4 con el arreglo de las sombras a cuadros en NVIDIA, montada para Windows 11 con un lanzador ajustado para RTX.**

[English](README.md) · **Español** · [Versión de Linux →](https://github.com/Tarzan-1740/build_larp_modificada_arch)

[Novedades](#-qué-trae) · [Empezar](#-empezar) · [Lanzadores](#-lanzadores) · [Cambios](#-qué-cambia-respecto-a-larp-oficial) · [Comprobar](#-compruébalo-tú) · [Dudas](#-dudas-frecuentes) · [Créditos](#-créditos)

</div>

> [!WARNING]
> **Sin probar en Windows.** El mismo `larp.exe` (mismo SHA-256) está probado en Arch Linux con una RTX 4080 bajo
> Wine: mira el [repo de Linux](https://github.com/Tarzan-1740/build_larp_modificada_arch). El juego **no** va
> incluido: necesitas tu propia copia.

## ✨ Qué trae

- 🧩 **Sombras a cuadros arregladas.** La PR #3121 y una línea de la #432 cambian cómo se traducen los shaders de
  sombras por teselas para las gráficas NVIDIA, y las zonas donde da el sol dejan de salir como un tablero de
  cuadros claros y oscuros.
- 🎮 **Lanzador ajustado para RTX.** `0-Jugar-SeriesX.bat` arranca con los ajustes de Series X, salida 1440p,
  DLSS calidad, generación de fotogramas de DLSS 2x y tope de 60 fps.
- 🧠 **Streaming que no llena la VRAM.** Un tope de 4.000 MB para el streaming de texturas (el juego trae 6.236)
  evita que una sesión larga llene una gráfica de 16 GB.
- 🛠️ **Arreglo de cuelgues de NVIDIA.** Un script de administrador ajusta la memoria de shaders del driver para
  `larp.exe` y evita el `0x887A0005`.
- 🔍 **Se puede revisar.** Cada cambio sale con su commit, el código está en la rama `codigo` y cada binario
  tiene su SHA-256.

## 🌗 El arreglo de las sombras

<img src=".github/assets/shadow-fix.es.svg" alt="Antes: el suelo al sol sale a cuadros claros y oscuros. Después: sombras limpias." width="100%">

<sub>Ilustración. En NVIDIA, LARP 1.2.4 pintaba las zonas al sol como un tablero de teselas mal sombreadas. Con la
PR #3121 salen limpias.</sub>

## 📋 Requisitos

| | |
|---|---|
| **Sistema** | Windows 11 de 64 bits |
| **Gráfica** | NVIDIA RTX. La generación de fotogramas de DLSS necesita una RTX 40 o más nueva |
| **VRAM** | 8 GB o más (el script de la memoria de shaders trae opciones para 8–10 GB y para 12 GB o más) |
| **Disco** | Unos 15 GB libres para la caché de shaders |
| **Juego** | Tu propia copia: la carpeta que tiene `game_scarlett_master.exe` |

## 🚀 Empezar

1. **Descarga.** Usa **Code → Download ZIP** (o `git clone`) y descomprímelo en un disco con unos 15 GB libres.
2. **Elige el juego.** Abre `1-Select-Game-Folder.bat` y elige la carpeta con `game_scarlett_master.exe`.
3. **Ajusta la memoria de shaders.** Clic derecho en `2-Fix-NVIDIA-ShaderHeap-RunAsAdmin.bat` → *Ejecutar como
   administrador*. Solo hace falta una vez.
4. **Opcional:** abre `2b-Optional-Defender-Exclusion-RunAsAdmin.bat` como administrador para que Defender no
   escanee la caché de shaders.
5. **Activa HAGS y Resizable BAR.** En Windows, activa la *programación de GPU acelerada por hardware*
   (Configuración → Sistema → Pantalla → Gráficos) y reinicia. En la BIOS, activa *Resizable BAR*. La generación
   de fotogramas de DLSS necesita lo primero, y la guía de LARP pide los dos.
6. **Juega.** Abre `0-Jugar-SeriesX.bat`.

> [!TIP]
> La primera vez compila todos los shaders y se queda varios minutos en el menú. Solo pasa una vez (y otra después
> de actualizar el driver).

## 🎮 Lanzadores

| Lanzador | Consola | Controles | Ajustes |
|---|---|---|---|
| ⭐ `0-Jugar-SeriesX.bat` | Series X | Los de LARP | 1440p · DLSS calidad · FG de DLSS 2x · tope 60 · 4.000 MB de streaming |
| `3-Play-SeriesX-KBM.bat`<br>`3-Play-SeriesS-KBM.bat` | X · S | Teclado y ratón | Los de LARP |
| `4-Play-SeriesX-Gamepad-Xbox.bat`<br>`4-Play-SeriesS-Gamepad-Xbox.bat` | X · S | Mando de Xbox | Los de LARP |
| `5-Play-SeriesX-Gamepad-PS.bat`<br>`5-Play-SeriesS-Gamepad-PS.bat` | X · S | Mando de PlayStation | Los de LARP |

Si tu pantalla no es 1440p, cambia `LARP_RESOLUTION` dentro de `0-Jugar-SeriesX.bat`. LARP acepta `3840x2160`,
`5120x1440`, `3440x1440`, `2560x1440`, `1920x1080`, `1664x936` y `1280x720`.

**Teclas en el juego**

| Tecla | Qué hace |
|---|---|
| <kbd>F10</kbd> | Ajustes de LARP: gráficos, controles, idioma (también suelta el ratón) |
| <kbd>F9</kbd> | Panel de rendimiento |
| <kbd>F7</kbd> | Primera persona |
| <kbd>Alt</kbd> + <kbd>Enter</kbd> | Pantalla completa |

Para salir, cierra la ventana. Los shaders compilados se escriben en segundo plano y se pierden si se mata el
proceso.

## 🔍 Qué cambia respecto a LARP oficial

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
| `f06f1be` | tarzan (línea de BenjaminEmag) | La línea `WaveWide` de la #432 para `CS_RTConstantCostShadowsTileClassificationNormalCones` |

Los cuatro parches de pipelines solo se activan con su variable de entorno: por defecto no cambian nada.
`bin\shader-replace\` está regenerado con este código. Historial de builds: [`CHANGELOG.md`](CHANGELOG.md).

## 🔐 Compruébalo tú

Todos los `.exe`, `.dll` y `.pdb` están en [`SHA256SUMS.txt`](SHA256SUMS.txt). Para comprobar uno en PowerShell:

```powershell
Get-FileHash bin\larp.exe -Algorithm SHA256
```

Para compilar tú `larp.exe` desde la rama `codigo`:

```sh
XWIN_ACCEPT_LICENSE=1 cargo xwin build --release -p larp --target x86_64-pc-windows-msvc
```

<details>
<summary><b>Qué cambian los dos scripts de administrador</b></summary>

<br>

- **`2-Fix-NVIDIA-ShaderHeap-RunAsAdmin.bat`** ejecuta `larp.exe nv-profile --mb 2048` (o `--mb 1024` en gráficas
  de 8–10 GB). Eso fija la memoria de shaders del perfil del driver de NVIDIA para `larp.exe`, y nada más.
  `bin\larp.exe nv-profile` sin argumentos enseña el valor actual.
- **`2b-Optional-Defender-Exclusion-RunAsAdmin.bat`** añade (o quita) **una** exclusión de Defender: la carpeta
  `cache\pipelines`, que solo guarda shaders compilados. La primera vez se escriben ahí unos 75.000 ficheros
  pequeños.

Ninguno de los lanzadores para jugar necesita administrador.

</details>

## ❓ Dudas frecuentes

<details>
<summary><b>Se queda en el menú y no me deja pulsar nada</b></summary>

<br>

Está compilando shaders. Pasa la primera vez, con una build nueva y después de actualizar el driver. Espera a que
acabe; las siguientes veces arranca rápido.

</details>

<details>
<summary><b>Se cuelga con <code>0x887A0005</code></b></summary>

<br>

Abre `2-Fix-NVIDIA-ShaderHeap-RunAsAdmin.bat` como administrador. Si ya elegiste 2048 MiB con una gráfica de
8–10 GB, vuelve a abrirlo y elige 1024.

</details>

<details>
<summary><b>La generación de fotogramas no se activa</b></summary>

<br>

La generación de fotogramas de DLSS necesita una RTX 40 o más nueva y la *programación de GPU acelerada por
hardware* activada (reinicia después de cambiarla). En gráficas más antiguas, usa los lanzadores `3-…`, `4-…` o
`5-…`, que no la usan.

</details>

<details>
<summary><b>¿Pongo los ajustes ultra de F10?</b></summary>

<br>

No. Los de la sección *Untested* sacaron una rejilla de puntos en el suelo y llenaron la gráfica en Linux, y las
sombras RT en ultra colgaban el juego al cargar. Déjalos como vienen.

</details>

<details>
<summary><b>¿Dónde están los registros y las partidas?</b></summary>

<br>

Cada partida deja su registro en `logs\`. Las partidas van en `data\7952987A\`. Para seguir una partida de la
build de Linux, copia sus carpetas `saves` y `storage` de `data-larp/7952987A/` a `data\7952987A\` (créala si no
existe).

</details>

## 📦 Qué hay dentro

```
build_larp_modificada_win11/
├── 0-Jugar-SeriesX.bat            ⭐ el lanzador recomendado
├── 1-Select-Game-Folder.bat       paso 1
├── 2-Fix-NVIDIA-ShaderHeap-….bat  paso 2 (administrador, una vez)
├── 2b-Optional-Defender-….bat     opcional (administrador)
├── 3-/4-/5-Play-….bat             las plantillas de LARP
├── SHA256SUMS.txt                 hashes de todos los binarios
└── bin/
    ├── larp.exe, larp.pdb         la capa de compatibilidad y sus símbolos (compilados de codigo)
    ├── shader-replace/            los shaders de reemplazo (generados desde codigo)
    ├── dlss/                      DLSS, su generación de fotogramas y Streamline (NVIDIA)
    ├── fsr/                       el escalador FidelityFX (AMD)
    └── D3D12/                     Agility SDK de D3D12 1.620.2 (Microsoft), la versión que pide larp.exe
```

Los lanzadores crean `cache\`, `data\`, `logs\`, `mods\` y `game-dir.txt` a su lado. Git los ignora todos.

## 🙏 Créditos

- **LarpCity y quienes contribuyen a LARP**, por la capa de compatibilidad.
- **shapeaep** y **Bruno Magalhães**, por la PR #3121, el arreglo de las sombras por teselas.
- **BenjaminEmag**, por la línea `WaveWide` de la #432.
- **Tarzan-1740**, por los parches de pipelines, los ajustes y este paquete.
- **NVIDIA** (DLSS, Streamline), **AMD** (FidelityFX) y **Microsoft** (Agility SDK de D3D12), por los componentes
  redistribuibles, que mantienen sus propias licencias (mira `bin\dlss\license.txt`).

## ⚖️ Aviso

Sin relación con Rockstar Games, Take-Two Interactive, Microsoft, NVIDIA ni AMD, ni respaldado por ellos. No
incluye ningún fichero del juego.
