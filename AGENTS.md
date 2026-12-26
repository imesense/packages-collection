# AGENTS.md

Instructions for coding agents working in this repository.

## Project overview

Monorepository for package manifests, build recipes and package tests provided by ImeSense.
A package is described by machine-readable JSON manifests (with JSON schemas) and a
human-readable `README.md`.

## Repository layout

- `schema/` - JSON schemas:
  - `package-catalog.schema.json` - schema for the root package catalog;
  - `package-manifest.schema.json` - schema for the main package manifest;
  - `package-manifest-<type>.schema.json` - schemas for artifact manifests
    (`cmake`, `nuget`, `vcpkg`, ...).
- `src/` - packages:
  - `<package-id>/v<version>-<revision>/` - package directory, for example
    `src/ogg/v1.3.6-0/`;
  - `example/v0.1.0-0/` - full example of all manifests and README template.
- `test/` - package tests, mirroring package paths:
  - `<package-id>/v<version>-<revision>/` - standalone test projects.
- `package-catalog.json` - root machine-readable catalog of packages.
- `openspec/` - OpenSpec project (spec-driven workflow), with `config.yaml`,
  `specs/` and `changes/`.
- `.agents/skills/` - agent skills deployed from `skills-lock.json` via `npx skills`
  (OpenSpec and other workflows).

## Package files

Each package directory contains:

- `package-manifest.json` - main package manifest;
- `package-manifest-<type>.json` - one artifact manifest per listed artifact type;
- `README.md` - human-readable package card in English.

Naming rules:

- Package id is kebab-case (`^[a-z0-9][a-z0-9-]*$`).
- Use hyphen as separator in artifact file and schema names:
  `package-manifest-<type>.json` and `package-manifest-<type>.schema.json`.
- `$schema` in every manifest must point to the matching schema via a relative path.
- Artifact manifest files must correspond to entries in `package-manifest.json`
  `artifacts` array (which lists artifact types, e.g. `["cmake", "vcpkg"]`).

## Manifest conventions

Main manifest (`package-manifest.json`):

- `schemaVersion` - currently `1`;
- `id`, `name`, `license` - package identity and license;
- `version` - upstream package version; `revision` - recipe revision (integer >= 0);
- `source` - either `type: "vcs"` with `vcs` (`git`/`svn`/`hg`), `url` and optional
  `reference`, or `type: "archive"` with `url`;
- `dependencies` - array of `{ "id", "version"?, "revision"?, "optional"? }`;
- `tests` - array of repository-relative test paths;
- `artifacts` - array of artifact type names.

Artifact manifests:

- CMake (`package-manifest-cmake.json`): `type`, `version`, `package` (name for
  `find_package`), `config`, optional `namespace`, `components`, `targets`,
  `build` (`system`, `minimumVersion`, optional `generators`, `hostSystems`,
  `targetSystems`, `architectures`, `toolchainFile`, `configurations`, `buildType`,
  `presets`, `environment`, `options`, `platformOptions`) and optional `install`
  layout entries (`include`, `bin`, `lib`, `cmake`, `pkgconfig`, `share`, `doc`,
  `license`, `pdb`, `libexec`, `data`).
- NuGet (`package-manifest-nuget.json`): `type`, `id`, `version`, optional
  `feeds`, `packageTypes`, `symbols` (`format`: `snupkg` or `symbols.nupkg`),
  `targetFrameworks`, `dependencies`.
- Vcpkg (`package-manifest-vcpkg.json`): `type`, `port`, `version`, optional
  `revision` (vcpkg `port-version`), `registry` with `type: "git"` (`url`,
  `baseline`, optional `reference`) or `type: "filesystem"` (`path`, optional
  `url`, `reference`).

Schema descriptions must stay generic; do not hardcode specific CMake option names
or other tool-specific examples in schema `description` fields.

## Readme conventions

- Write package readmes and repository documentation in English.
- Follow the structure in `src/example/v0.1.0-0/README.md` (template):
  `# <Name> <Version>-<Revision>`, short description, `## Package`,
  `## Artifacts` with `### CMake`, `### NuGet`, `### Vcpkg` subsections,
  `## Tests`.
- Keep readme data consistent with the package manifests (id, version, revision,
  license, source, artifact details, tests).
- Root `README.md` lists packages grouped by artifact type with links to package
  readme anchors (for example `README.md#cmake`, `README.md#vcpkg`).

## Tests

- Tests are standalone CMake projects under `test/<package-id>/v<version>-<revision>/`.
- Test naming: `<Package><TestName>Test` in its own directory, for example
  `OggSingleTreeTest` and `OggFindPackageTest`.
- Test layout: `CMakeLists.txt` as the main entry and `src/` with the test
  application project (`OggTestApplication`), which links `Ogg::ogg`.
- `OggSingleTreeTest` checks direct `add_subdirectory` inclusion of package
  sources; `OggFindPackageTest` builds and installs the package into a temporary
  prefix and consumes it via `find_package` using `ExternalProject`.
- Typical commands:

  ```powershell
  cmake -S test/<package-id>/v<version>-<revision>/<TestName> -B build-<test>
  cmake --build build-<test> --config Debug
  ctest --test-dir build-<test> -C Debug --output-on-failure
  ```

## Skills and OpenSpec workflow

- Agent skills live in `.agents/skills/` and are deployed from `skills-lock.json`
  via `npx skills`; they are not limited to OpenSpec.
- This project is initialized for OpenSpec (`openspec/config.yaml`, schema
  `spec-driven`).
- For non-trivial changes, use the OpenSpec workflow: propose a change
  (`openspec` skills in `.agents/skills/`), keep specs in `openspec/specs/` and
  change proposals in `openspec/changes/`.
- Available OpenSpec skills: `openspec-propose`, `openspec-explore`,
  `openspec-apply-change`, `openspec-update-change`, `openspec-sync-specs`,
  `openspec-archive-change`.
- Index files track OpenSpec artifacts and are updated on every archive:
  - `openspec/changes/archive/README.md` - flat chronological list of archived
    changes, oldest first; append an entry `- [\`<date>-<change-name>\`](./<date>-<change-name>/proposal.md) - <short summary>`
    using the archive directory name with its date prefix;
  - `openspec/specs/README.md` - flat list of applied capabilities in the order
    they were added to the project, oldest first; append an entry when a change
    introduces a new capability and update the description when its purpose
    changes.

## Working rules

- Prefer minimal, focused changes; follow the existing style and indentation
  (JSON and CMake files use 4 spaces).
- Git mutation commands (`commit`, `push`, `reset`, `rebase`, etc.) are manual
  only; do not run them.
- Do not run builds/tests unless the user asks for it.
- Keep documentation and manifests in English; respond to the user in the language
  they use.
