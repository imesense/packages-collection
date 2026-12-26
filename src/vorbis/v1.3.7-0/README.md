# Vorbis 1.3.7-0

Reference implementation of the Ogg Vorbis audio coding format.

## Package

- Identifier: `vorbis`
- Version: 1.3.7 (revision 0)
- License: BSD-3-Clause
- Source:
  - Repository: [imesense-packages/vorbis](https://github.com/imesense-packages/vorbis)
  - Reference: `v1.3.7-0`

## Artifacts

### CMake

- Package: `Vorbis`
- Components:
  - `Enc`
  - `File`
- Namespace: `Vorbis`
- Targets:
  - `Vorbis::vorbis`
  - `Vorbis::vorbisenc`
  - `Vorbis::vorbisfile`
- Minimum CMake version: 3.10
- Generators:
  - Visual Studio 17 2022
  - Xcode
  - Ninja
  - Ninja Multi-Config
  - Unix Makefiles
- Host systems:
  - Windows
  - Linux
  - macOS
- Target systems:
  - Windows
  - Linux
  - macOS
- Architectures:
  - x86-64
  - ARM64
- Options:
  - `BUILD_SHARED_LIBS=ON`
  - `INSTALL_CMAKE_PACKAGE_MODULE=ON`
- Install layout:
  - `include`
  - `bin`
  - `lib`
  - `lib/cmake/Vorbis`
  - `lib/pkgconfig`
- Usage:

  ```cmake
  find_package(Vorbis 1.3.7 CONFIG REQUIRED)
  target_link_libraries(app PRIVATE Vorbis::vorbis)
  ```

## Tests

- `test/vorbis/v1.3.7-0/VorbisSingleTreeTest`
- `test/vorbis/v1.3.7-0/VorbisFindPackageTest`
