# common-package-example Specification

## Purpose

Provides a complete example package that exercises every schema field and serves
as the template for package READMEs.

## Requirements

### Requirement: Example package manifests

`src/example/v0.1.0-0/` SHALL contain `package-manifest.json`,
`package-manifest-cmake.json`, `package-manifest-nuget.json` and
`package-manifest-vcpkg.json`. Each example manifest SHALL reference its matching
schema through a relative `$schema` path and SHALL validate against it.

#### Scenario: Example manifests validate

- **WHEN** the example package manifests are validated against their matching
  schemas
- **THEN** validation succeeds for all four manifests

#### Scenario: Schema fields exercised

- **WHEN** the example manifests are inspected
- **THEN** they populate the optional schema fields, including build
  restrictions, build options, platform options, install layout, package types,
  symbols format, target frameworks, dependencies and both registry variants

### Requirement: Example package README template

`src/example/v0.1.0-0/README.md` SHALL be the package README template. It SHALL
start with `# <Name> <Version>-<Revision>`, use `<...>` placeholders for
package-specific values and mark optional sections with `optional` comments.

#### Scenario: README template structure

- **WHEN** the example README is reviewed
- **THEN** it contains the `Package`, `Artifacts` (CMake, NuGet, Vcpkg) and
  `Tests` sections with placeholders and optional markers
