# Tasks

## 1. Vorbis package manifests

- [x] 1.1 Confirm `src/vorbis/v1.3.7-0/package-manifest.json` validates against
  `schema/package-manifest.schema.json` and lists source, dependency, tests and
  artifacts
- [x] 1.2 Confirm `src/vorbis/v1.3.7-0/package-manifest-cmake.json` validates
  against `schema/package-manifest-cmake.schema.json` and describes the
  `Vorbis` package, components, targets, build restrictions/options and install
  layout
- [x] 1.3 Confirm Vorbis declares only the `cmake` artifact (no Vcpkg manifest)

## 2. Vorbis package README

- [x] 2.1 Confirm `src/vorbis/v1.3.7-0/README.md` follows the
  `src/example/v0.1.0-0/README.md` template and matches the Vorbis manifests
- [x] 2.2 Verify the README contains the `#cmake` anchor used by the root
  package listing and no Vcpkg section

## 3. Vorbis catalog registration

- [x] 3.1 Confirm `package-catalog.json` contains the Vorbis entry
  `{ "id": "vorbis", "package": "src/vorbis/v1.3.7-0" }`
- [x] 3.2 Confirm the root `README.md` lists Vorbis under `CMake` with a link to
  `./src/vorbis/v1.3.7-0/README.md#cmake`

## 4. Vorbis consumer tests

- [x] 4.1 Confirm `test/vorbis/v1.3.7-0/FetchSource.cmake` clones the Ogg and
  Vorbis sources at `v1.3.6-0` and `v1.3.7-0` into `OGG_SOURCE_DIR` and
  `VORBIS_SOURCE_DIR` only when missing, with Ogg handled before Vorbis
- [x] 4.2 Confirm `VorbisSingleTreeTest` includes the Ogg and Vorbis sources
  with `add_subdirectory`, builds `VorbisTestApplication` linked against all
  Vorbis targets and registers a CTest test
- [x] 4.3 Confirm `VorbisFindPackageTest` builds and installs Ogg and Vorbis
  with `ExternalProject` into a per-config temporary prefix and consumes Vorbis
  with `find_package(Vorbis 1.3.7 CONFIG REQUIRED COMPONENTS Enc File)`
- [x] 4.4 Confirm both tests are listed in the Vorbis main manifest `tests`
  array and referenced in the Vorbis README
- [x] 4.5 Confirm both tests follow the `common-package-tests` layout and naming
  conventions and that `VorbisTestApplication` exercises all installed
  components (`vorbis`, `vorbisenc`, `vorbisfile`)

## 5. Verification

- [x] 5.1 Verify all Vorbis manifests reference the matching schemas through
  relative `$schema` paths and validate against them
- [x] 5.2 Verify README package data (id, version, revision, license, source,
  artifact details, tests) is consistent with the manifests
