cmake_minimum_required(VERSION 3.16)
project(doom3-bfg-tools LANGUAGES C CXX)

set(CMAKE_C_STANDARD 99)
set(CMAKE_CXX_STANDARD 17)

add_subdirectory(neo/amplitude)
add_subdirectory(neo/framework/zlib)
add_subdirectory(neo/idlib)
add_subdirectory(neo/renderer)
