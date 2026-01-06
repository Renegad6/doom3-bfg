# toolchain-mingw.cmake - CMake toolchain for x86_64-w64-mingw32 cross-compilation

set(CMAKE_SYSTEM_NAME Windows)
set(CMAKE_SYSTEM_PROCESSOR x86_64)

# Compilers (assumes mingw-w64 is installed)
set(CMAKE_C_COMPILER   x86_64-w64-mingw32-gcc)
set(CMAKE_CXX_COMPILER x86_64-w64-mingw32-g++)
set(CMAKE_RC_COMPILER  x86_64-w64-mingw32-windres)

# Where to find the target environment (headers, libs)
set(MINGW_ROOT /usr/x86_64-w64-mingw32 CACHE PATH "Root path for mingw-w64")
set(CMAKE_FIND_ROOT_PATH ${MINGW_ROOT})

# Search behavior: do not search for programs in the target root, only libs/includes
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)

# Optional: set default flags for Windows targets
if(NOT CMAKE_C_FLAGS)
  set(CMAKE_C_FLAGS "-O2")
endif()
if(NOT CMAKE_CXX_FLAGS)
  set(CMAKE_CXX_FLAGS "-O2")
endif()
