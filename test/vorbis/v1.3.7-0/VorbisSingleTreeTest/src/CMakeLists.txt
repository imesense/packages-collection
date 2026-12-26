cmake_minimum_required(VERSION 3.20)
project(VorbisTestApplication LANGUAGES C)

set(_build_testing ${BUILD_TESTING})
set(BUILD_TESTING OFF)
add_subdirectory("${OGG_SOURCE_DIR}" "${CMAKE_CURRENT_BINARY_DIR}/ogg")
set(BUILD_TESTING ${_build_testing})

# Vorbis resolves Ogg through its bundled FindOgg module; point it at the
# in-tree Ogg target and headers so no installed Ogg is required.
set(OGG_INCLUDE_DIR "${OGG_SOURCE_DIR}/include")
set(OGG_LIBRARY Ogg::ogg)

add_subdirectory("${VORBIS_SOURCE_DIR}" "${CMAKE_CURRENT_BINARY_DIR}/vorbis")

add_executable(${PROJECT_NAME} main.c)
target_link_libraries(${PROJECT_NAME} PRIVATE
    vorbis
    vorbisenc
    vorbisfile
)
