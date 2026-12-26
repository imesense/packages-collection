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
  `type` const `nuget`, `id`, `version`, `feed`, with `symbols.format` enum
  `snupkg`/`symbols.nupkg`
- [x] 2.3 Confirm `schema/package-manifest-vcpkg.schema.json` parses and requires
  `type` const `vcpkg`, `port`, `registry` with `git` (requires `baseline`) and
  `filesystem` (requires `path`) variants
- [x] 2.4 Review schema `description` fields and verify they stay generic with no
  tool-specific option names or concrete examples

## 3. Verification

- [ ] 3.1 Verify manifests in `src/example/v0.1.0-0` reference the matching
  schema files through relative `$schema` paths
- [ ] 3.2 Validate the example manifests against the schemas and verify the
  negative cases from the spec (unknown catalog property, empty `artifacts`,
  git registry without `baseline`) are rejected
