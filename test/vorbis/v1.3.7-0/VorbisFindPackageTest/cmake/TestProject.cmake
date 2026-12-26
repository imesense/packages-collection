set(_test_build_dir "${CMAKE_CURRENT_BINARY_DIR}/VorbisTestApplication-build")

# Configure and build the test project with find_package, like the end user would do
set(_test_options
    SOURCE_DIR "${CMAKE_CURRENT_LIST_DIR}/../src"
    BINARY_DIR "${_test_build_dir}"
    DOWNLOAD_COMMAND ""
    UPDATE_COMMAND ""
    ${_subproject_configure_args}
    CMAKE_ARGS
        ${_subproject_cmake_args}
        "-DCMAKE_PREFIX_PATH=${_install_prefix}"
        -UVorbis_DIR
        -UOgg_DIR
    DEPENDS VorbisPackage
)
if(_is_multi_config)
    list(APPEND _test_options
        BUILD_COMMAND
            "${CMAKE_COMMAND}" --build "${_test_build_dir}" --config "$<CONFIG>"
    )
endif()
ExternalProject_Add(VorbisTestApplication
    ${_test_options}
    INSTALL_COMMAND ""
)
