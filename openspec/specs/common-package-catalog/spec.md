# common-package-catalog Specification

## Purpose

Defines the root package catalog that lists packages in the collection and the
root README sections that expose the catalog to readers.

## Requirements

### Requirement: Root package catalog file

`package-catalog.json` SHALL validate against
`schema/package-catalog.schema.json`, declare `schemaVersion` `1` and list
packages with `id` and `package` directory path.

#### Scenario: Catalog schema reference

- **WHEN** `package-catalog.json` is validated
- **THEN** its `$schema` is the relative path
  `./schema/package-catalog.schema.json`

#### Scenario: Catalog entry shape

- **WHEN** a package is listed in `package-catalog.json`
- **THEN** the entry pairs a kebab-case `id` with the path to its package
  directory

#### Scenario: Catalog entries resolve to packages

- **WHEN** each `package` path in the catalog is resolved
- **THEN** the directory exists and contains `package-manifest.json` whose `id`
  matches the catalog `id`

### Requirement: Root README package listing

The root `README.md` SHALL list packages grouped by artifact type, with package
name followed by version-revision links to the package README artifact anchors.

#### Scenario: Artifact type grouping

- **WHEN** the root README package listing is rendered
- **THEN** packages are grouped under headings named after their artifact types

#### Scenario: Artifact anchors

- **WHEN** a package is listed in the root README
- **THEN** each version-revision link points to
  `./<package-directory>/README.md#<artifact-type>` in the package README

### Requirement: Root README file structure

The root `README.md` SHALL describe the repository file structure, covering
`schema/`, `src/`, `test/` and `package-catalog.json`.

#### Scenario: File structure section

- **WHEN** the root README is read
- **THEN** the file structure section describes the schema directory, package
  directories including the example package, test directories and the catalog
  manifest
