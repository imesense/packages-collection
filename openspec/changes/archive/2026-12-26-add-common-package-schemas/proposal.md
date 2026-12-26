# Proposal

## Why

The repository is becoming a catalog of ImeSense packages described by
machine-readable JSON manifests. Without JSON schemas there is no formal
contract for validating the package catalog, the main package manifest or the
per-artifact manifests, and tooling cannot reliably check or generate them.

## What Changes

- Add `schema/package-catalog.schema.json` for the root package catalog.
- Add `schema/package-manifest.schema.json` for the main package manifest:
  identity, version/revision, source (`archive` or `vcs`), dependencies, tests
  and the list of artifact types.
- Add `schema/package-manifest-cmake.schema.json` for the CMake artifact
  manifest: package name, config, namespace, components, targets, optional build
  restrictions/options and optional install layout.
- Add `schema/package-manifest-nuget.schema.json` for the NuGet artifact
  manifest: id, version, optional feeds, package types, symbols format, target
  frameworks and dependencies.
- Add `schema/package-manifest-vcpkg.schema.json` for the Vcpkg artifact
  manifest: port, version, optional revision (port-version) and registry
  (`git` or `filesystem`).
- Keep schema `description` fields generic: no tool-specific option names or
  concrete examples.
- Artifact manifest and schema names use a hyphen separator:
  `package-manifest-<type>.json` / `package-manifest-<type>.schema.json`.
- Add the example package `src/example/v0.1.0-0/`: a fully populated main
  manifest and CMake, NuGet and Vcpkg artifact manifests that exercise every
  schema field, plus `README.md` as the package README template.

Out of scope: manifest instances for real packages, the root catalog file,
package tests, build scripts, a `tools/` directory, checksums.

## Capabilities

### New Capabilities

- `common-package-schemas`: JSON schemas (draft 2020-12) that define the structure of
  the package catalog, the main package manifest and artifact manifests.
- `common-package-example`: a complete example package that exercises the schemas and
  provides the package README template.

### Modified Capabilities

(none)

## Impact

- New files under `schema/` and `src/example/v0.1.0-0/`.
- Manifests reference these schemas through relative `$schema` paths.
- Future manifests and tooling rely on these schemas as the validation contract.
