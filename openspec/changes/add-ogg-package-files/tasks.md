# Tasks

## 1. Ogg package manifests

- [ ] 1.1 Confirm `src/ogg/v1.3.6-0/package-manifest.json` validates against
  `schema/package-manifest.schema.json` and lists source, tests and artifacts
- [ ] 1.2 Confirm `src/ogg/v1.3.6-0/package-manifest-cmake.json` validates
  against `schema/package-manifest-cmake.schema.json` and describes the `Ogg`
  package, `Ogg::ogg` target, build restrictions/options and install layout
- [ ] 1.3 Confirm `src/ogg/v1.3.6-0/package-manifest-vcpkg.json` validates
  against `schema/package-manifest-vcpkg.schema.json` and describes port
  `libogg` in the filesystem registry

## 2. Ogg package README

- [ ] 2.1 Confirm `src/ogg/v1.3.6-0/README.md` follows the
  `src/example/v0.1.0-0/README.md` template and matches the Ogg manifests
- [ ] 2.2 Verify the README contains `#cmake` and `#vcpkg` anchors used by the
  root package listing

## 3. Ogg catalog registration

- [ ] 3.1 Confirm `package-catalog.json` contains the Ogg entry
  `{ "id": "ogg", "package": "src/ogg/v1.3.6-0" }`
- [ ] 3.2 Confirm the root `README.md` lists Ogg under `CMake` and `Vcpkg` with
  links to `./src/ogg/v1.3.6-0/README.md#cmake` and `#vcpkg`

## 4. Ogg consumer tests

- [ ] 4.1 Confirm `test/ogg/v1.3.6-0/FetchSource.cmake` clones the Ogg source
  at `v1.3.6-0` into `OGG_SOURCE_DIR` only when missing
- [ ] 4.2 Confirm `OggSingleTreeTest` includes the Ogg source with
  `add_subdirectory`, builds `OggTestApplication` against `Ogg::ogg` and
  registers a CTest test
- [ ] 4.3 Confirm `OggFindPackageTest` builds and installs Ogg with
  `ExternalProject` into a per-config temporary prefix and consumes it with
  `find_package(Ogg 1.3.6 CONFIG REQUIRED)`
- [ ] 4.4 Confirm both tests are listed in the Ogg main manifest `tests` array
  and referenced in the Ogg README
- [ ] 4.5 Confirm both tests follow the `common-package-tests` layout and naming
  conventions and that `OggTestApplication` initializes and clears
  `ogg_sync_state`

## 5. Verification

- [ ] 5.1 Verify all Ogg manifests reference the matching schemas through
  relative `$schema` paths and validate against them
- [ ] 5.2 Verify README package data (id, version, revision, license, source,
  artifact details, tests) is consistent with the manifests
