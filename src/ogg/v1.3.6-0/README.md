# Ogg 1.3.6-0

Reference implementation of the Ogg media container.

## Package

- Identifier: `ogg`
- Version: 1.3.6 (revision 0)
- License: BSD-3-Clause
- Source:
  - Repository: [imesense-packages/ogg](https://github.com/imesense-packages/ogg)
  - Reference: `v1.3.6-0`

## Artifacts

### CMake

- Package: `Ogg`
- Namespace: `Ogg`
- Targets:
  - `Ogg::ogg`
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
  - `INSTALL_DOCS=OFF`
  - `BUILD_TESTING=OFF`
- Install layout:
  - `include`
  - `bin`
  - `lib`
  - `lib/cmake/Ogg`
  - `lib/pkgconfig`
- Usage:

  ```cmake
  find_package(Ogg 1.3.6 CONFIG REQUIRED)
  target_link_libraries(app PRIVATE Ogg::ogg)
  ```

### Vcpkg

- Port: `libogg`
- Version: 1.3.6
- Registry: filesystem
- Repository: [imesense/vcpkg-ports-registry](https://github.com/imesense/vcpkg-ports-registry)
- Reference: `default`
- Path: `ports/libogg/1.3.6`

## Tests

- `test/ogg/v1.3.6-0/OggSingleTreeTest`
- `test/ogg/v1.3.6-0/OggFindPackageTest`
