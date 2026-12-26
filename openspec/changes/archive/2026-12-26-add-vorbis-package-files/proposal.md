# Proposal

## Why

Vorbis 1.3.7-0 is the next package in the collection and depends on the
existing Ogg package. Its manifests, README and consumer tests extend the
package contract established by the JSON schemas, the example package
(`src/example/v0.1.0-0/`) and the Ogg 1.3.6-0 package.

## What Changes

- Add `src/vorbis/v1.3.7-0/package-manifest.json` describing the Vorbis
  package: id `vorbis`, version `1.3.7`, revision `0`, BSD-3-Clause license,
  git source reference `v1.3.7-0`, dependency on Ogg 1.3.6-0, tests and
  artifacts `cmake`.
- Add `src/vorbis/v1.3.7-0/package-manifest-cmake.json` for the CMake
  artifact: package `Vorbis`, config `VorbisConfig.cmake`, namespace `Vorbis`,
  components `Enc` and `File`, targets `Vorbis::vorbis`, `Vorbis::vorbisenc`
  and `Vorbis::vorbisfile`, build restrictions/options, platform options and
  install layout.
- Add `src/vorbis/v1.3.7-0/README.md` following the template from
  `src/example/v0.1.0-0/README.md`.
- Add consumer tests under `test/vorbis/v1.3.7-0/`: `FetchSource.cmake`
  (clones the Ogg dependency and Vorbis, dependency first),
  `VorbisSingleTreeTest` (direct `add_subdirectory` of Ogg and Vorbis sources)
  and `VorbisFindPackageTest` (builds, installs and consumes Ogg and Vorbis
  via `find_package`). Both tests link and exercise every installed component:
  `vorbis`, `vorbisenc` and `vorbisfile`.
- Register the Vorbis package in `package-catalog.json` with
  `{ "id": "vorbis", "package": "src/vorbis/v1.3.7-0" }` and list it in the
  root `README.md` under `CMake` linking to the Vorbis README anchor.

Out of scope: Vcpkg and NuGet artifacts for Vorbis, build scripts and a
`tools/` directory, checksums, and changes to the Vcpkg registry itself.

## Capabilities

### New Capabilities

- `vorbis-package-manifests`: manifests, README and catalog registration
  describing the Vorbis 1.3.7-0 package and its CMake artifact.
- `vorbis-package-tests`: consumer tests for Vorbis 1.3.7-0 covering direct
  source inclusion and installed `find_package` consumption of all installed
  components.

### Modified Capabilities

(none)

## Impact

- New files under `src/vorbis/v1.3.7-0/` and `test/vorbis/v1.3.7-0/`.
- `package-catalog.json` gains the Vorbis entry and the root `README.md` lists
  Vorbis under its artifact types.
- Manifests validate against the schemas in `schema/` and follow the example
  package `src/example/v0.1.0-0/`.
- Tests reference the package source repository
  `https://github.com/imesense-packages/vorbis.git` at reference `v1.3.7-0`
  and the Ogg dependency repository at reference `v1.3.6-0`.
