cmake_minimum_required(VERSION 3.20)
project(VorbisTestApplication LANGUAGES C)

find_package(Vorbis 1.3.7 CONFIG REQUIRED COMPONENTS Enc File)

add_executable(${PROJECT_NAME} main.c)
target_link_libraries(${PROJECT_NAME} PRIVATE
    Vorbis::vorbis
    Vorbis::vorbisenc
    Vorbis::vorbisfile
)
