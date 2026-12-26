set(_ogg_build_dir "${CMAKE_CURRENT_BINARY_DIR}/ogg-build")
set(_ogg_install_dir "${CMAKE_CURRENT_BINARY_DIR}/ogg-install")

if(_is_multi_config)
    set(_ogg_install_prefix "${_ogg_install_dir}/$<CONFIG>")
else()
    set(_ogg_install_prefix "${_ogg_install_dir}")
endif()

# Build and install ogg into a temporary prefix, like the end user would do
ExternalProject_Add(OggPackage
    SOURCE_DIR "${OGG_SOURCE_DIR}"
    BINARY_DIR "${_ogg_build_dir}"
    DOWNLOAD_COMMAND ""
    UPDATE_COMMAND ""
    ${_subproject_configure_args}
    CMAKE_ARGS
        ${_subproject_cmake_args}
        "-DCMAKE_INSTALL_PREFIX=${_ogg_install_prefix}"
        -DINSTALL_DOCS=OFF
        -DBUILD_TESTING=OFF
)
