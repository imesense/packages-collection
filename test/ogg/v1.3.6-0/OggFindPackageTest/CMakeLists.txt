cmake_minimum_required(VERSION 3.20)
project(OggFindPackageTest LANGUAGES C)

include(CTest)
include(ExternalProject)

include("${CMAKE_CURRENT_LIST_DIR}/../FetchSource.cmake")
ensure_ogg_source()

include("${CMAKE_CURRENT_LIST_DIR}/cmake/SubprojectArguments.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/cmake/OggPackage.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/cmake/TestProject.cmake")

if(BUILD_TESTING)
    if(_is_multi_config)
        set(_test_executable "${_test_build_dir}/$<CONFIG>/OggTestApplication${CMAKE_EXECUTABLE_SUFFIX}")
    else()
        set(_test_executable "${_test_build_dir}/OggTestApplication${CMAKE_EXECUTABLE_SUFFIX}")
    endif()
    add_test(NAME ${PROJECT_NAME} COMMAND "${_test_executable}")
endif()
