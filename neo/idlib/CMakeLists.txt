cmake_minimum_required(VERSION 3.16)

# idlib: minimal library target for CMake integration
file(GLOB_RECURSE IDLIB_SOURCES CONFIGURE_DEPENDS
    "${CMAKE_CURRENT_SOURCE_DIR}/*.cpp"
)

add_library(idlib STATIC ${IDLIB_SOURCES})
target_include_directories(idlib PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
target_compile_definitions(idlib PUBLIC IDLIB_CMAKE_BUILD=1)

if(MSVC)
  target_compile_options(idlib PRIVATE /W3)
else()
  target_compile_options(idlib PRIVATE -Wall -Wextra -Wno-unused-parameter)
endif()

message(STATUS "idlib: ${IDLIB_SOURCES}")
