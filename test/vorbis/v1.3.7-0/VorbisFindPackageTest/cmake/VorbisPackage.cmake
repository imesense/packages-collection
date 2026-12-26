set(_vorbis_build_dir "${CMAKE_CURRENT_BINARY_DIR}/vorbis-build")

# Build and install vorbis into the same temporary prefix as ogg
ExternalProject_Add(VorbisPackage
    SOURCE_DIR "${VORBIS_SOURCE_DIR}"
    BINARY_DIR "${_vorbis_build_dir}"
    DOWNLOAD_COMMAND ""
    UPDATE_COMMAND ""
    ${_subproject_configure_args}
    CMAKE_ARGS
        ${_subproject_cmake_args}
        "-DCMAKE_INSTALL_PREFIX=${_install_prefix}"
        "-DCMAKE_PREFIX_PATH=${_install_prefix}"
    DEPENDS OggPackage
)
