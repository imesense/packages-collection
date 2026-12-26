# Design

## Context

See proposal.md - Why. The schemas in `schema/` and the example package in
`src/example/v0.1.0-0/` define the manifest and README conventions. Vorbis
1.3.7-0 is the second real package in the collection and builds on Ogg
1.3.6-0 as a required dependency.

## Goals / Non-Goals

**Goals:**

- Record the Vorbis package metadata and its CMake artifact.
- Register Vorbis in the root catalog and the root README package listing.
- Verify the package as an end user would consume it: direct source inclusion
  and installed `find_package` consumption with Ogg available, covering all
  installed components.

**Non-Goals:**

- Vcpkg and NuGet artifacts for Vorbis, build scripts and a `tools/`
  directory.
- Adding or updating a Vcpkg port in the ports registry.

## Decisions

- **Example package as reference**: Vorbis manifests and README follow
  `src/example/v0.1.0-0/`, keeping field names, ordering and README section
  structure aligned with the schema example. Alternative: define conventions
  only in AGENTS.md, which loses the executable example.
- **Dependency-first ordering**: the Ogg dependency is resolved before Vorbis
  everywhere: `ensure_ogg_source()` is defined and called before
  `ensure_vorbis_source()`, the single-tree test includes Ogg before Vorbis,
  and the find-package test installs Ogg before Vorbis. Alternative: order by
  package name, which hides the build dependency.
- **Shared source fetch helper**: `FetchSource.cmake` centralizes cloning of
  the Ogg dependency at `v1.3.6-0` and
  `https://github.com/imesense-packages/vorbis.git` at `v1.3.7-0` for both
  tests instead of duplicating download logic.
- **Single-tree dependency handling**: `VorbisSingleTreeTest` includes both
  the Ogg and Vorbis source trees with `add_subdirectory`. Since Vorbis
  resolves Ogg through its bundled `FindOgg` module, the test points
  `OGG_INCLUDE_DIR` and `OGG_LIBRARY` at the in-tree Ogg target and headers so
  no installed Ogg is required at configure time.
- **ExternalProject for find_package test**: the consumer test builds and
  installs Ogg and Vorbis into a shared per-config temporary prefix, mirroring
  a real installed package and its dependency instead of relying on the
  in-tree build. Per-config install prefixes keep multi-config generators from
  mixing Debug and Release libraries.
- **Split test specs**: common test layout and naming conventions live in
  `common-package-tests`, while Vorbis-specific fetch helper, tests and test
  application live in `vorbis-package-tests`, so the conventions can be reused
  by other packages without duplicating Vorbis details.
- **Test application**: both tests share the same C program that links all
  installed targets (`vorbis`, `vorbisenc`, `vorbisfile`) and exercises a
  representative API call from each component: version query and `vorbis_info`
  lifecycle from `vorbis`, `vorbis_encode_init_vbr()` from `vorbisenc`, and
  `ov_fopen()` failure handling from `vorbisfile`. This proves headers, linking
  and runtime startup for every installed component without depending on test
  data files.

## Risks / Trade-offs

- [Tests clone the Ogg and Vorbis sources at configure time] ->
  `OGG_SOURCE_DIR` and `VORBIS_SOURCE_DIR` can be overridden to local
  checkouts; cloning is skipped when sources exist.
- [Vorbis manifest data can drift from upstream CMake options] -> README and
  manifests are reviewed together and validated against the schemas.
