# Tasks

## 1. Package catalog

- [ ] 1.1 Confirm `package-catalog.json` validates against
  `schema/package-catalog.schema.json` and declares `schemaVersion` `1`
- [ ] 1.2 Confirm the catalog `$schema` is the relative path
  `./schema/package-catalog.schema.json`
- [ ] 1.3 Confirm each catalog entry pairs a kebab-case `id` with a package
  directory containing `package-manifest.json` whose `id` matches

## 2. Root README

- [ ] 2.1 Confirm the root `README.md` has a package listing grouped by artifact
  type with links to package README artifact anchors
- [ ] 2.2 Confirm the root `README.md` describes the file structure for
  `schema/`, `src/` (including `example/v0.1.0-0/`), `test/` and
  `package-catalog.json`

## 3. Verification

- [ ] 3.1 Verify every link in the root README package listing resolves to an
  existing anchor in the linked package README
- [ ] 3.2 Verify every package directory present under `src/` excluding the
  example package is listed in the catalog
