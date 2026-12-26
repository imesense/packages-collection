cmake_minimum_required(VERSION 3.20)
project(VorbisSingleTreeTest LANGUAGES C)

include(CTest)

include("${CMAKE_CURRENT_LIST_DIR}/../FetchSource.cmake")
ensure_ogg_source()
ensure_vorbis_source()

add_subdirectory(src)

if(BUILD_TESTING)
    add_test(NAME ${PROJECT_NAME} COMMAND $<TARGET_FILE:VorbisTestApplication>)
endif()
