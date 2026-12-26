# vorbis-package-manifests Specification

## Purpose

Defines the manifests and README for the Vorbis 1.3.7-0 package, covering its
identity and CMake artifact.

## Requirements

### Requirement: Vorbis main manifest

`src/vorbis/v1.3.7-0/package-manifest.json` SHALL validate against
`schema/package-manifest.schema.json` and describe package `vorbis`, version
`1.3.7`, revision `0`, name `Vorbis`, license `BSD-3-Clause`.

#### Scenario: Vorbis source and artifacts

- **WHEN** the Vorbis main manifest is read
- **THEN** `source` is a git VCS source at
  `https://github.com/imesense-packages/vorbis.git` with reference `v1.3.7-0`,
  and `artifacts` is `["cmake"]`

#### Scenario: Vorbis dependency on Ogg

- **WHEN** the Vorbis main manifest is read
- **THEN** `dependencies` lists package `ogg` version `1.3.6` revision `0` as
  required

#### Scenario: Vorbis tests listed

- **WHEN** the Vorbis main manifest is read
- **THEN** `tests` lists `test/vorbis/v1.3.7-0/VorbisSingleTreeTest` and
  `test/vorbis/v1.3.7-0/VorbisFindPackageTest`

### Requirement: Vorbis CMake artifact manifest

`src/vorbis/v1.3.7-0/package-manifest-cmake.json` SHALL validate against
`schema/package-manifest-cmake.schema.json` and describe the CMake package
`Vorbis` with config `VorbisConfig.cmake`, namespace `Vorbis`, components `Enc`
and `File` and targets `Vorbis::vorbis`, `Vorbis::vorbisenc` and
`Vorbis::vorbisfile`.

#### Scenario: CMake build description

- **WHEN** the Vorbis CMake artifact manifest is read
- **THEN** it declares the supported generators, host systems, target systems,
  architectures, build options and platform-specific options

#### Scenario: CMake install layout

- **WHEN** the Vorbis CMake artifact manifest is read
- **THEN** `install` declares the `include`, `bin`, `lib`, `cmake` and
  `pkgconfig` layout entries

### Requirement: Vorbis package README

`src/vorbis/v1.3.7-0/README.md` SHALL be written in English, follow the
structure of `src/example/v0.1.0-0/README.md` and stay consistent with the
Vorbis manifests.

#### Scenario: README content matches manifests

- **WHEN** the Vorbis README is compared with the Vorbis manifests
- **THEN** identifier, version, revision, license, source, CMake details and
  test paths match the manifests

#### Scenario: README anchors for catalog links

- **WHEN** the Vorbis README is rendered
- **THEN** it contains a CMake artifact heading with the `#cmake` anchor

### Requirement: Vorbis catalog entry

`package-catalog.json` SHALL contain an entry with `id: "vorbis"` and
`package: "src/vorbis/v1.3.7-0"`.

#### Scenario: Vorbis listed in the catalog

- **WHEN** `package-catalog.json` is read
- **THEN** `packages` contains an entry with `id: "vorbis"` and
  `package: "src/vorbis/v1.3.7-0"`

### Requirement: Vorbis root README listing

The root `README.md` SHALL list Vorbis under `CMake` with a link to the Vorbis
README artifact anchor.

#### Scenario: Vorbis artifact anchors

- **WHEN** the root README package listing is rendered
- **THEN** Vorbis appears under `CMake` linking to
  `./src/vorbis/v1.3.7-0/README.md#cmake`
