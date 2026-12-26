# ogg-package-tests Specification

## Purpose

Defines the consumer tests for the Ogg 1.3.6-0 package that verify direct source
inclusion and installed `find_package` consumption.

## Requirements

### Requirement: Ogg source fetch helper

`test/ogg/v1.3.6-0/FetchSource.cmake` SHALL provide `ensure_ogg_source()` which
ensures the Ogg source tree exists in `OGG_SOURCE_DIR`, cloning
`https://github.com/imesense-packages/ogg.git` at branch `v1.3.6-0` when missing.

#### Scenario: Source already present

- **WHEN** `OGG_SOURCE_DIR/CMakeLists.txt` already exists
- **THEN** `ensure_ogg_source()` returns without cloning

#### Scenario: Source missing

- **WHEN** `OGG_SOURCE_DIR/CMakeLists.txt` does not exist
- **THEN** `ensure_ogg_source()` clones the Ogg repository at `v1.3.6-0` or
  fails with a fatal error

### Requirement: Ogg single-tree inclusion test

`OggSingleTreeTest` SHALL include the Ogg source tree with `add_subdirectory`,
build `OggTestApplication` against `Ogg::ogg` and register a CTest test when
`BUILD_TESTING` is enabled.

#### Scenario: Test application runs

- **WHEN** the `OggSingleTreeTest` CTest test executes
- **THEN** `OggTestApplication` initializes and clears `ogg_sync_state` and
  exits successfully

### Requirement: Ogg find-package consumption test

`OggFindPackageTest` SHALL build and install Ogg into a temporary prefix using
`ExternalProject`, then configure and build `OggTestApplication` against the
installed package with `find_package(Ogg 1.3.6 CONFIG REQUIRED)`.

#### Scenario: Consumer resolves installed package

- **WHEN** the `OggFindPackageTest` project is configured and built
- **THEN** `OggTestApplication` compiles and links `Ogg::ogg` from the temporary
  install prefix

#### Scenario: Test application runs after install

- **WHEN** the `OggFindPackageTest` CTest test executes
- **THEN** `OggTestApplication` initializes and clears `ogg_sync_state` and
  exits successfully

### Requirement: Ogg test application

Both Ogg tests SHALL share an `OggTestApplication` program that initializes and
clears `ogg_sync_state` and exits successfully.

#### Scenario: Test application program

- **WHEN** `OggTestApplication` runs
- **THEN** it initializes and clears `ogg_sync_state` and exits successfully
