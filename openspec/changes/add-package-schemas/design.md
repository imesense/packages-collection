# Design

## Context

See proposal.md - Why. The repository already holds the schema files; this
change records the contract they implement so future manifests and tooling can
rely on it. Schemas use JSON Schema draft 2020-12 and live under `schema/`.

## Goals / Non-Goals

**Goals:**

- One schema per document kind: catalog, main manifest, per-artifact manifests.
- Extensible artifact support without touching the main manifest schema.
- Strict validation for identity and naming, permissive for future fields.

**Non-Goals:**

- Manifest instances, catalog contents, READMEs and tests (separate changes).
- Checksums, build scripts, a `tools/` directory.

## Decisions

- **Separate artifact schemas**: each artifact type has its own schema file
  named `package-manifest-<type>.schema.json`. Alternative: one monolithic
  schema with `oneOf` branches. Separate files keep the main manifest schema
  small and allow adding new artifact types without editing it.
- **Artifact list by type name**: `artifacts` in the main manifest lists type
  names (e.g. `cmake`, `vcpkg`); the matching artifact manifest file is implied
  by the type. Alternative: paths to manifest files. Type names avoid duplicating
  naming conventions in every manifest.
- **Hyphen separator**: artifact manifest and schema names use a hyphen
  (`package-manifest-<type>.json`) so related files sort together.
- **Open objects, strict identities**: top-level manifest objects use
  `additionalProperties: true` for forward compatibility, while catalog entries
  use `additionalProperties: false` and `id` uses a kebab-case pattern.
- **Relative `$schema`**: manifests point to schemas via relative paths so the
  repository validates without network access; `$id` uses the GitHub raw URL.
- **Example package as schema fixture**: `src/example/v0.1.0-0/` is a complete
  package directory rather than a separate `schema/examples/` tree, so the same
  files serve as the validation example, the README template and the reference
  for new packages. Alternative: keep examples next to schemas, which duplicates
  package layout conventions.

## Risks / Trade-offs

- [Open schemas may accept typos] -> Required fields and patterns catch the
  most common mistakes; strictness can be added per artifact later.
- [Relative `$schema` breaks if a package moves depth] -> Package directories
  keep a fixed depth (`src/<id>/v<version>-<revision>/`).
