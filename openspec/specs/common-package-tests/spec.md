# common-package-tests Specification

## Purpose

Defines the common conventions for standalone CMake consumer tests that verify a
package can be included directly into a build tree and consumed after
installation via `find_package`.

## Requirements

### Requirement: Test layout and naming

Tests SHALL live under `test/<package-id>/v<version>-<revision>/`, with each
test named `<Package><TestName>Test` in its own directory. Each test SHALL have
a `CMakeLists.txt` entry point and a `src/` test application project named
`<Package>TestApplication` that links the package target.

#### Scenario: Test directories follow layout

- **WHEN** a package test tree is inspected
- **THEN** every test directory is named `<Package><TestName>Test` and contains
  `CMakeLists.txt` and `src/CMakeLists.txt`

#### Scenario: Test application project naming

- **WHEN** a test `src/CMakeLists.txt` is read
- **THEN** it defines a project named `<Package>TestApplication` that links the
  package target

### Requirement: Single-tree inclusion test

A package SHALL provide a test that includes the package source tree with
`add_subdirectory`, builds `<Package>TestApplication` against the package target
and registers a CTest test when `BUILD_TESTING` is enabled.

#### Scenario: Single-tree test registers CTest test

- **WHEN** a single-tree inclusion test is configured with `BUILD_TESTING`
  enabled
- **THEN** it registers a CTest test that runs `<Package>TestApplication`

### Requirement: Find-package consumption test

A package SHALL provide a test that builds and installs the package into a
temporary prefix using `ExternalProject`, then configures and builds
`<Package>TestApplication` against the installed package with
`find_package(<Package> CONFIG REQUIRED)`.

#### Scenario: Consumer resolves installed package

- **WHEN** the find-package consumption test is configured and built
- **THEN** `<Package>TestApplication` compiles and links the installed package
  target from the temporary install prefix

#### Scenario: Multi-config install isolation

- **WHEN** a multi-config generator is used
- **THEN** each configuration installs into its own prefix under the test
  binary directory
