include_guard(GLOBAL)

if(NOT DEFINED OGG_SOURCE_DIR)
    get_filename_component(
        OGG_SOURCE_DIR
        "${CMAKE_CURRENT_LIST_DIR}/../../../dep/ogg/v1.3.6-0"
        ABSOLUTE
    )
    set(OGG_SOURCE_DIR "${OGG_SOURCE_DIR}" CACHE PATH "Path to ogg v1.3.6-0 source tree")
endif()

function(ensure_ogg_source)
    if(EXISTS "${OGG_SOURCE_DIR}/CMakeLists.txt")
        return()
    endif()

    find_package(Git REQUIRED)

    get_filename_component(_ogg_source_parent "${OGG_SOURCE_DIR}" DIRECTORY)
    file(MAKE_DIRECTORY "${_ogg_source_parent}")

    message(STATUS "Cloning ogg v1.3.6-0 into ${OGG_SOURCE_DIR}")
    execute_process(
        COMMAND
            "${GIT_EXECUTABLE}"
            clone
            --branch v1.3.6-0
            --depth 1
            https://github.com/imesense-packages/ogg.git
            "${OGG_SOURCE_DIR}"
        RESULT_VARIABLE _ogg_clone_result
    )
    if(NOT _ogg_clone_result EQUAL 0)
        message(FATAL_ERROR "Failed to clone ogg v1.3.6-0 into ${OGG_SOURCE_DIR}")
    endif()
endfunction()
