# vorbis-package-tests Specification

## Purpose

Defines the consumer tests for the Vorbis 1.3.7-0 package that verify direct
source inclusion and installed `find_package` consumption together with the Ogg
dependency.

## Requirements

### Requirement: Vorbis source fetch helper

`test/vorbis/v1.3.7-0/FetchSource.cmake` SHALL provide `ensure_ogg_source()`
and `ensure_vorbis_source()` which ensure the Ogg and Vorbis source trees exist
in `OGG_SOURCE_DIR` and `VORBIS_SOURCE_DIR`, cloning
`https://github.com/imesense-packages/ogg.git` at branch `v1.3.6-0` and
`https://github.com/imesense-packages/vorbis.git` at branch `v1.3.7-0` when
missing, with the dependency handled before the package that depends on it.

#### Scenario: Source already present

- **WHEN** `OGG_SOURCE_DIR/CMakeLists.txt` or `VORBIS_SOURCE_DIR/CMakeLists.txt`
  already exists
- **THEN** the corresponding helper returns without cloning

#### Scenario: Source missing

- **WHEN** a source tree does not exist
- **THEN** the corresponding helper clones the repository at the expected tag or
  fails with a fatal error

### Requirement: Vorbis single-tree inclusion test

`VorbisSingleTreeTest` SHALL include the Ogg and Vorbis source trees with
`add_subdirectory`, build `VorbisTestApplication` linked against all installed
Vorbis targets (`vorbis`, `vorbisenc`, `vorbisfile`) and register a CTest test
when `BUILD_TESTING` is enabled.

#### Scenario: Test application runs

- **WHEN** the `VorbisSingleTreeTest` CTest test executes
- **THEN** `VorbisTestApplication` exercises every installed component and
  exits successfully

### Requirement: Vorbis find-package consumption test

`VorbisFindPackageTest` SHALL build and install Ogg and Vorbis into a temporary
prefix using `ExternalProject`, then configure and build
`VorbisTestApplication` against the installed package with
`find_package(Vorbis 1.3.7 CONFIG REQUIRED COMPONENTS Enc File)`.

#### Scenario: Consumer resolves installed package

- **WHEN** the `VorbisFindPackageTest` project is configured and built
- **THEN** `VorbisTestApplication` compiles and links `Vorbis::vorbis`,
  `Vorbis::vorbisenc` and `Vorbis::vorbisfile` from the temporary install
  prefix

#### Scenario: Test application runs after install

- **WHEN** the `VorbisFindPackageTest` CTest test executes
- **THEN** `VorbisTestApplication` exercises every installed component and
  exits successfully

### Requirement: Vorbis test application

Both Vorbis tests SHALL share a `VorbisTestApplication` program that exercises
every installed component: `vorbis` (version query and `vorbis_info`
lifecycle), `vorbisenc` (`vorbis_encode_init_vbr()`) and `vorbisfile`
(`ov_fopen()` on a missing file), and exits successfully.

#### Scenario: Test application program

- **WHEN** `VorbisTestApplication` runs
- **THEN** it exercises the `vorbis`, `vorbisenc` and `vorbisfile` components
  and exits successfully
