# Design

## Context

See proposal.md - Why. The catalog schema is defined in
`schema/package-catalog.schema.json`, and package directories follow
`src/<package-id>/v<version>-<revision>/`.

## Goals / Non-Goals

**Goals:**

- A single root catalog that maps package ids to package directories.
- A root README that mirrors the catalog grouped by artifact type.

**Non-Goals:**

- Generating the README from the catalog or validating the catalog in CI.
- Adding or modifying packages.

## Decisions

- **Directory path in catalog**: entries store the package directory
  (`src/<package-id>/v<version>-<revision>/`) rather than the manifest file
  path, so the catalog stays stable if manifest file names change. Alternative:
  full manifest path, which duplicates the manifest naming convention.
- **Grouped README listing**: the root README groups packages by artifact type
  and links to artifact anchors inside package READMEs, so each link points to
  the relevant artifact section instead of the whole package card.
- **Manual synchronization for now**: the catalog and README are maintained by
  hand; scripts and a `tools/` directory are out of scope for this repository.

## Risks / Trade-offs

- [Catalog and README can drift from package directories] -> Changes adding or
  renaming packages update the catalog and root README in the same change.
