# ogg-package-manifests Specification

## Purpose

Defines the manifests and README for the Ogg 1.3.6-0 package, covering its
identity, CMake artifact and Vcpkg port.

## Requirements

### Requirement: Ogg main manifest

`src/ogg/v1.3.6-0/package-manifest.json` SHALL validate against
`schema/package-manifest.schema.json` and describe package `ogg`, version
`1.3.6`, revision `0`, name `Ogg`, license `BSD-3-Clause`.

#### Scenario: Ogg source and artifacts

- **WHEN** the Ogg main manifest is read
- **THEN** `source` is a git VCS source at
  `https://github.com/imesense-packages/ogg.git` with reference `v1.3.6-0`, and
  `artifacts` is `["cmake", "vcpkg"]`

#### Scenario: Ogg tests listed

- **WHEN** the Ogg main manifest is read
- **THEN** `tests` lists `test/ogg/v1.3.6-0/OggSingleTreeTest` and
  `test/ogg/v1.3.6-0/OggFindPackageTest`

### Requirement: Ogg CMake artifact manifest

`src/ogg/v1.3.6-0/package-manifest-cmake.json` SHALL validate against
`schema/package-manifest-cmake.schema.json` and describe the CMake package
`Ogg` with config `OggConfig.cmake`, namespace `Ogg` and target `Ogg::ogg`.

#### Scenario: CMake build description

- **WHEN** the Ogg CMake artifact manifest is read
- **THEN** it declares the supported generators, host systems, target systems,
  architectures, build options and platform-specific options

#### Scenario: CMake install layout

- **WHEN** the Ogg CMake artifact manifest is read
- **THEN** `install` declares the `include`, `bin`, `lib`, `cmake` and
  `pkgconfig` layout entries

### Requirement: Ogg Vcpkg artifact manifest

`src/ogg/v1.3.6-0/package-manifest-vcpkg.json` SHALL validate against
`schema/package-manifest-vcpkg.schema.json` and describe port `libogg` version
`1.3.6` in a `filesystem` registry.

#### Scenario: Vcpkg registry location

- **WHEN** the Ogg Vcpkg artifact manifest is read
- **THEN** the registry points to
  `https://github.com/imesense/vcpkg-ports-registry` reference `default` at path
  `ports/libogg/1.3.6`

### Requirement: Ogg package README

`src/ogg/v1.3.6-0/README.md` SHALL be written in English, follow the structure
of `src/example/v0.1.0-0/README.md` and stay consistent with the Ogg manifests.

#### Scenario: README content matches manifests

- **WHEN** the Ogg README is compared with the Ogg manifests
- **THEN** identifier, version, revision, license, source, CMake details, Vcpkg
  details and test paths match the manifests

#### Scenario: README anchors for catalog links

- **WHEN** the Ogg README is rendered
- **THEN** it contains CMake and Vcpkg artifact headings with `#cmake` and
  `#vcpkg` anchors

### Requirement: Ogg catalog entry

`package-catalog.json` SHALL contain an entry with `id: "ogg"` and
`package: "src/ogg/v1.3.6-0"`.

#### Scenario: Ogg listed in the catalog

- **WHEN** `package-catalog.json` is read
- **THEN** `packages` contains an entry with `id: "ogg"` and
  `package: "src/ogg/v1.3.6-0"`

### Requirement: Ogg root README listing

The root `README.md` SHALL list Ogg under `CMake` and `Vcpkg` with links to the
Ogg README artifact anchors.

#### Scenario: Ogg artifact anchors

- **WHEN** the root README package listing is rendered
- **THEN** Ogg appears under `CMake` linking to
  `./src/ogg/v1.3.6-0/README.md#cmake` and under `Vcpkg` linking to
  `./src/ogg/v1.3.6-0/README.md#vcpkg`
