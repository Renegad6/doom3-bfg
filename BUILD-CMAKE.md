Instrucciones: compilar con CMake (nativas y cross‑compile)
=========================================================

Resumen rápido
- El repo incluye un CMake mínimo para herramientas pequeñas (`amplitude`, `minigzip`).
- Salidas de build (por defecto): `build/neo/amplitude/amplitude` y `build/neo/framework/zlib/minigzip`.

Requisitos (Ubuntu/devcontainer)
- Compilación nativa (herramientas Linux):
  - `sudo apt update && sudo apt install build-essential cmake`
- Cross‑compile a Windows (.exe):
  - `sudo apt install mingw-w64`
- Para ejecutar binarios Windows aquí (opcional):
  - `sudo apt install wine64 libwine` (y para compatibilidad 32‑bit: activar multiarch y `wine32:i386` si lo necesitas)

Compilar nativo (Linux, herramientas de ejemplo)
1. Configurar y generar:
```bash
cmake -S . -B build -G "Unix Makefiles"
```
2. Compilar:
```bash
cmake --build build -- -j$(nproc)
```
3. Ejecutables resultantes:
  - `build/neo/amplitude/amplitude`  (ejecuta: `./build/neo/amplitude/amplitude <wav>`)
  - `build/neo/framework/zlib/minigzip` (ejecuta: `./build/neo/framework/zlib/minigzip [opciones] files...`)

Cross‑compile a Windows con `mingw-w64` (desde Linux)
Opción simple (establece compiladores en la invocación de CMake):
```bash
mkdir -p build-win
cmake -S . -B build-win \
  -DCMAKE_C_COMPILER=x86_64-w64-mingw32-gcc \
  -DCMAKE_CXX_COMPILER=x86_64-w64-mingw32-g++
cmake --build build-win -- -j$(nproc)
```

Ejemplo (uso del toolchain incluido en este repo):
```bash
mkdir -p build-win
cmake -S . -B build-win -DCMAKE_TOOLCHAIN_FILE=toolchain-mingw.cmake
cmake --build build-win -- -j$(nproc)
```
Nota: si tu distribución instala mingw en otra ruta, ajusta `MINGW_ROOT` inside `toolchain-mingw.cmake`.
Ejecutar binarios Windows con Wine (opcional)
```bash
wine ./build-win/neo/amplitude/amplitude.exe test.wav
wine ./build-win/neo/framework/zlib/minigzip.exe test.wav
```
Notas: Wine puede requerir paquetes i386 y un servidor X; en contenedores sin X mostrarán errores gráficos pero las utilidades de consola suelen funcionar.

Resolución de problemas rápida
- Errores de include: añade `target_include_directories()` en el `CMakeLists.txt` del objetivo.
- Errores de link: usa `target_link_libraries()` para añadir librerías del sistema.
- Si necesitas cambiar defines o toolset, actualiza el `CMakeLists.txt` o pasa `-D` al comando `cmake`.

Expandir CMake para el motor completo
- El motor tiene muchos proyectos Visual Studio y código específico de Win32/DirectX. Portar todo exigirá:
  - Añadir targets y agrupar fuentes por módulos (`idlib`, `renderer`, `game`, etc.).
  - Manejar defines por plataforma (`WIN32`, `LINUX`) y dependencias (OpenGL, SDL/OpenAL, libjpeg, zlib).
  - Resolver recursos y rutas a assets (los PK4/PAK no vienen en el repo).

Si quieres, preparo:
- un `toolchain` CMake para cross‑compile permanente, o
- un `CMakeLists` más grande que empiece a integrar `idlib` y `renderer`.

Archivos añadidos por esta sesión
- [CMakeLists.txt](CMakeLists.txt)
- [neo/amplitude/CMakeLists.txt](neo/amplitude/CMakeLists.txt)
- [neo/framework/zlib/CMakeLists.txt](neo/framework/zlib/CMakeLists.txt)
