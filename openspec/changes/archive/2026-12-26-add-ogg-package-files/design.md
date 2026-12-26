# Design

## Context

See proposal.md - Why. The schemas in `schema/` and the example package in
`src/example/v0.1.0-0/` define the manifest and README conventions. Ogg
1.3.6-0 is the first package that applies them, together with consumer tests
already present under `test/ogg/v1.3.6-0/`.

## Goals / Non-Goals

**Goals:**

- Record the Ogg package metadata and its CMake and Vcpkg artifacts.
- Register Ogg in the root catalog and the root README package listing.
- Verify the package as an end user would consume it: direct source inclusion
  and installed `find_package` consumption.

**Non-Goals:**

- A NuGet artifact for Ogg, build scripts and a `tools/` directory.

## Decisions

- **Example package as reference**: Ogg manifests and README follow
  `src/example/v0.1.0-0/`, keeping field names, ordering and README section
  structure aligned with the schema example. Alternative: define conventions
  only in AGENTS.md, which loses the executable example.
- **Vcpkg filesystem registry**: the ImeSense ports registry is consumed as a
  filesystem registry with a repository URL, reference `default` and port path
  `ports/libogg/1.3.6`. Alternative: git registry with a baseline, which is not
  how the registry is currently used.
- **Shared source fetch helper**: `FetchSource.cmake` centralizes the clone of
  `https://github.com/imesense-packages/ogg.git` at `v1.3.6-0` for both tests
  instead of duplicating download logic.
- **ExternalProject for find_package test**: the consumer test builds and
  installs Ogg in nested subprojects, mirroring a real installed package
  instead of relying on the in-tree build. Per-config install prefixes keep
  multi-config generators from mixing Debug and Release libraries.
- **Split test specs**: common test layout and naming conventions live in
  `common-package-tests`, while Ogg-specific fetch helper, tests and test
  application live in `ogg-package-tests`, so the conventions can be reused by other
  packages without duplicating Ogg details.
- **Test application**: both tests share the same minimal C program that
  initializes and clears `ogg_sync_state`, proving headers, linking and runtime
  startup without exercising unrelated Ogg behavior.

## Risks / Trade-offs

- [Tests clone the Ogg source at configure time] -> `OGG_SOURCE_DIR` can be
  overridden to a local checkout; the clone is skipped when sources exist.
- [Ogg manifest data can drift from upstream CMake options] -> README and
  manifests are reviewed together and validated against the schemas.
