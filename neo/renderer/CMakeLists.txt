cmake_minimum_required(VERSION 3.16)

# renderer: minimal library target for CMake integration
file(GLOB_RECURSE RENDERER_SOURCES CONFIGURE_DEPENDS
    "${CMAKE_CURRENT_SOURCE_DIR}/*.cpp"
)

add_library(renderer STATIC ${RENDERER_SOURCES})
target_include_directories(renderer PUBLIC ${CMAKE_CURRENT_SOURCE_DIR} ../idlib)
target_link_libraries(renderer PUBLIC idlib)
target_compile_definitions(renderer PUBLIC RENDERER_CMAKE_BUILD=1)

if(MSVC)
  target_compile_options(renderer PRIVATE /W3)
else()
  target_compile_options(renderer PRIVATE -Wall -Wextra -Wno-unused-parameter)
endif()

message(STATUS "renderer: ${RENDERER_SOURCES}")
