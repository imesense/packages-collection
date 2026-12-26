# Proposal

## Why

The package catalog is the machine-readable entry point of the collection. It
lists every package directory so tooling and the root README can discover
packages without scanning the repository tree. The catalog schema exists, so the
catalog file and its documentation need a common, package-agnostic definition
before real packages register in it.

## What Changes

- Add `package-catalog.json` conforming to
  `schema/package-catalog.schema.json`, with `schemaVersion` `1` and a
  `packages` array.
- Define the root `README.md` sections: a package listing grouped by artifact
  type with links to package README artifact anchors, and a file structure
  section describing `schema/`, `src/`, `test/` and `package-catalog.json`.

Out of scope: registering concrete packages in the catalog and the root README
listing (done in the corresponding package change), tooling that generates or
validates the catalog, build scripts and a `tools/` directory.

## Capabilities

### New Capabilities

- `common-package-catalog`: the root machine-readable package catalog and the
  root README sections that expose it to readers.

### Modified Capabilities

(none)

## Impact

- New `package-catalog.json` at the repository root.
- Root `README.md` gains package listing and file structure sections.
- Catalog entries must reference existing package directories containing
  `package-manifest.json`.
