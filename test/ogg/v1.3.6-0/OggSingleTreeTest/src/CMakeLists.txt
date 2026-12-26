cmake_minimum_required(VERSION 3.20)
project(OggTestApplication LANGUAGES C)

set(_build_testing ${BUILD_TESTING})
set(BUILD_TESTING OFF)
add_subdirectory("${OGG_SOURCE_DIR}" "${CMAKE_CURRENT_BINARY_DIR}/ogg")
set(BUILD_TESTING ${_build_testing})

add_executable(${PROJECT_NAME} main.c)
target_link_libraries(${PROJECT_NAME} PRIVATE Ogg::ogg)
