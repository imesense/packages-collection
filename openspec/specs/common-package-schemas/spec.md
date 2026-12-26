# common-package-schemas Specification

## Purpose

Defines the JSON Schema contracts that validate the package catalog, the main
package manifest and the per-artifact manifests used by this repository.

## Requirements

### Requirement: Schema set and naming

The repository SHALL provide JSON Schema (draft 2020-12) files under `schema/`
named `package-catalog.schema.json`, `package-manifest.schema.json` and
`package-manifest-<type>.schema.json` for each supported artifact type. Artifact
schema names SHALL use a hyphen separator.

#### Scenario: Schema files are discoverable

- **WHEN** a consumer lists `schema/`
- **THEN** the catalog schema, the main manifest schema and the `cmake`,
  `nuget`, `vcpkg` artifact schemas are present with hyphenated names

#### Scenario: Manifests reference matching schemas

- **WHEN** a manifest declares `$schema`
- **THEN** the value is a relative path to the schema matching the manifest kind

### Requirement: Catalog schema

`package-catalog.schema.json` SHALL require `schemaVersion` (const `1`) and a
`packages` array whose items require `id` (kebab-case pattern
`^[a-z0-9][a-z0-9-]*$`) and `package` (non-empty path to the package directory
containing `package-manifest.json`). Unknown properties SHALL be rejected.

#### Scenario: Valid catalog entry

- **WHEN** a catalog contains an entry with a kebab-case `id` and a package
  directory path
- **THEN** the entry validates against the catalog schema

#### Scenario: Unknown property rejected

- **WHEN** a catalog package entry contains an undeclared property
- **THEN** validation fails

### Requirement: Main package manifest schema

`package-manifest.schema.json` SHALL require `schemaVersion` (const `1`), `id`,
`name`, `license`, `version`, `revision` (integer >= 0), `source`, `artifacts`
(non-empty unique array of type names) and define optional `dependencies` and
`tests`.

#### Scenario: Source variants accepted

- **WHEN** `source` has `type: "archive"` with `url`, or `type: "vcs"` with
  `vcs` (`git`, `svn`, `hg`), `url` and optional `reference`
- **THEN** the manifest validates against the main schema

#### Scenario: Dependency with revision

- **WHEN** a dependency entry specifies `id`, `version` and `revision`
- **THEN** the dependency validates against the main schema

#### Scenario: Empty artifacts rejected

- **WHEN** `artifacts` is an empty array or contains duplicates
- **THEN** validation fails

### Requirement: CMake artifact schema

`package-manifest-cmake.schema.json` SHALL require `type` const `cmake` and
define optional `version`, `package`, `config`, `namespace`, `components`,
`targets`, `build` and `install` objects. Build restrictions (`generators`,
`hostSystems`, `targetSystems`, `architectures`) and install layout entries
SHALL be optional.

#### Scenario: Minimal CMake manifest

- **WHEN** a CMake manifest contains only `type: "cmake"`
- **THEN** it validates against the CMake schema

#### Scenario: Install layout subset

- **WHEN** `install` declares only some layout entries such as `include` and `lib`
- **THEN** it validates against the CMake schema

### Requirement: NuGet artifact schema

`package-manifest-nuget.schema.json` SHALL require `type` const `nuget`, `id`
and `version`, and define optional `feeds` (non-empty array of unique URIs),
`packageTypes`, `symbols` (`format` enum `snupkg` or `symbols.nupkg`),
`targetFrameworks` and `dependencies`.

#### Scenario: Multiple feeds

- **WHEN** `feeds` lists several package feed URIs
- **THEN** the manifest validates against the NuGet schema

#### Scenario: Manifest without feeds

- **WHEN** a NuGet manifest omits `feeds`
- **THEN** the manifest validates against the NuGet schema

#### Scenario: Empty feeds rejected

- **WHEN** `feeds` is an empty array or contains duplicate URIs
- **THEN** validation fails

#### Scenario: Symbol package format

- **WHEN** `symbols.format` is `snupkg` or `symbols.nupkg`
- **THEN** the manifest validates against the NuGet schema

#### Scenario: Unsupported symbol format

- **WHEN** `symbols.format` is not one of the allowed values
- **THEN** validation fails

### Requirement: Vcpkg artifact schema

`package-manifest-vcpkg.schema.json` SHALL require `type` const `vcpkg`, `port`
and `registry`, and define optional `version` and `revision` (integer >= 1,
port-version). `registry` SHALL accept a `git` registry (`url`, `baseline`,
optional `reference`) or a `filesystem` registry (`path`, optional `url`,
`reference`).

#### Scenario: Filesystem registry

- **WHEN** `registry` has `type: "filesystem"` and a non-empty `path`
- **THEN** the manifest validates against the Vcpkg schema

#### Scenario: Git registry without baseline

- **WHEN** `registry` has `type: "git"` but omits `baseline`
- **THEN** validation fails

### Requirement: Generic schema descriptions

Schema `description` fields SHALL describe concepts generically and SHALL NOT
name concrete tool options or concrete example values.

#### Scenario: Schema review

- **WHEN** a schema `description` field is reviewed
- **THEN** it contains no specific tool option names or example values
