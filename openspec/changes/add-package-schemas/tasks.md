# Tasks

## 1. Core schemas

- [x] 1.1 Confirm `schema/package-catalog.schema.json` parses as a draft 2020-12
  schema and enforces `schemaVersion` const `1`, `id` kebab-case pattern, `package`
  path and rejected unknown properties
- [x] 1.2 Confirm `schema/package-manifest.schema.json` parses as a draft 2020-12
  schema and requires `schemaVersion`, `id`, `name`, `license`, `version`,
  `revision`, `source` (`archive` or `vcs`) and non-empty unique `artifacts`

## 2. Artifact schemas

- [x] 2.1 Confirm `schema/package-manifest-cmake.schema.json` parses and requires
  `type` const `cmake` while keeping `build` restrictions and `install` entries
  optional
- [x] 2.2 Confirm `schema/package-manifest-nuget.schema.json` parses and requires
  `type` const `nuget`, `id`, `version`, with optional `feeds` (non-empty unique
  array of URIs) and `symbols.format` enum `snupkg`/`symbols.nupkg`
- [x] 2.3 Confirm `schema/package-manifest-vcpkg.schema.json` parses and requires
  `type` const `vcpkg`, `port`, `registry` with `git` (requires `baseline`) and
  `filesystem` (requires `path`) variants
- [x] 2.4 Review schema `description` fields and verify they stay generic with no
  tool-specific option names or concrete examples

## 3. Example package

- [x] 3.1 Confirm `src/example/v0.1.0-0/package-manifest.json` populates the
  main manifest fields (identity, source, dependencies with revision and
  optional flag, tests, artifacts)
- [x] 3.2 Confirm `src/example/v0.1.0-0/package-manifest-cmake.json` exercises
  the optional build and install fields, including build restrictions, options,
  platform options and install layout
- [x] 3.3 Confirm `src/example/v0.1.0-0/package-manifest-nuget.json` and
  `package-manifest-vcpkg.json` exercise package types, symbols format, target
  frameworks, dependencies and registry variants
- [x] 3.4 Confirm `src/example/v0.1.0-0/README.md` is the README template with
  placeholders, optional markers and the Package, Artifacts and Tests sections

## 4. Verification

- [x] 4.1 Verify manifests in `src/example/v0.1.0-0` reference the matching
  schema files through relative `$schema` paths
- [x] 4.2 Validate the example manifests against the schemas and verify the
  negative cases from the spec (unknown catalog property, empty `artifacts`,
  git registry without `baseline`) are rejected
