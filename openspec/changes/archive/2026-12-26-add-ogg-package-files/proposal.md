# Proposal

## Why

Ogg 1.3.6-0 is the first real package in the collection. Its manifests, README
and consumer tests establish the reference implementation of the package
contract defined by the JSON schemas and the example package
(`src/example/v0.1.0-0/`).

## What Changes

- Add `src/ogg/v1.3.6-0/package-manifest.json` describing the Ogg package:
  id `ogg`, version `1.3.6`, revision `0`, BSD-3-Clause license, git source
  reference `v1.3.6-0`, tests and artifacts `cmake`, `vcpkg`.
- Add `src/ogg/v1.3.6-0/package-manifest-cmake.json` for the CMake artifact:
  package `Ogg`, config `OggConfig.cmake`, namespace `Ogg`, target `Ogg::ogg`,
  build restrictions/options, platform options and install layout.
- Add `src/ogg/v1.3.6-0/package-manifest-vcpkg.json` for the Vcpkg port
  `libogg` in the ImeSense filesystem ports registry.
- Add `src/ogg/v1.3.6-0/README.md` following the template from
  `src/example/v0.1.0-0/README.md`.
- Add consumer tests under `test/ogg/v1.3.6-0/`: `FetchSource.cmake`,
  `OggSingleTreeTest` (direct `add_subdirectory`) and `OggFindPackageTest`
  (build, install and consume via `find_package`).
- Register the Ogg package in `package-catalog.json` with
  `{ "id": "ogg", "package": "src/ogg/v1.3.6-0" }` and list it in the root
  `README.md` under `CMake` and `Vcpkg` linking to the Ogg README anchors.

Out of scope: a NuGet artifact for Ogg, build scripts and a `tools/` directory,
checksums.

## Capabilities

### New Capabilities

- `ogg-package-manifests`: manifests, README and catalog registration describing
  the Ogg 1.3.6-0 package and its CMake and Vcpkg artifacts.
- `ogg-package-tests`: consumer tests for Ogg 1.3.6-0 covering direct source
  inclusion and installed `find_package` consumption.
- `common-package-tests`: common conventions for standalone CMake consumer tests
  that verify a package can be included directly and consumed after installation
  via `find_package`.

### Modified Capabilities

(none)

## Impact

- New files under `src/ogg/v1.3.6-0/` and `test/ogg/v1.3.6-0/`.
- `package-catalog.json` gains the Ogg entry and the root `README.md` lists Ogg
  under its artifact types.
- Manifests validate against the schemas in `schema/` and follow the example
  package `src/example/v0.1.0-0/`.
- Tests reference the package source repository
  `https://github.com/imesense-packages/ogg.git` at reference `v1.3.6-0`.
