# Build an internal zlib static lib from repository sources and minigzip
file(GLOB ZLIB_SRCS
    "${CMAKE_CURRENT_SOURCE_DIR}/*.c"
)

list(REMOVE_ITEM ZLIB_SRCS "${CMAKE_CURRENT_SOURCE_DIR}/minigzip.c")

add_library(zlib_internal STATIC ${ZLIB_SRCS})
target_include_directories(zlib_internal PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})

add_executable(minigzip minigzip.c)
target_include_directories(minigzip PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(minigzip PRIVATE zlib_internal)
