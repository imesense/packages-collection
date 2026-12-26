# Packages Collection

<div>
  <p>
    <a href="./LICENSE">
      <img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License" />
    </a>
  </p>
</div>

Monorepository for custom build recipes and manifests of various provided packages

## Packages

### CMake

- Ogg
  - [1.3.6-0](./src/ogg/v1.3.6-0/README.md#cmake)
- Vorbis
  - [1.3.7-0](./src/vorbis/v1.3.7-0/README.md#cmake)

### Vcpkg

- Ogg
  - [1.3.6-0](./src/ogg/v1.3.6-0/README.md#vcpkg)

## File structure

- `schema/` - JSON schemas for catalog, package manifests and artifact manifests.
- `src/` - package files:
  - `<package-name>/<package-version>/` - package manifest, artifact manifests and readme.
  - `example/v0.1.0-0/` - full example of package manifests and readme template.
- `test/` - package tests:
  - `<package-name>/<package-version>/` - connection and launch tests.
- `package-catalog.json` - package catalog manifest.

## License

Contents of this repository licensed under terms of the __MIT license__ unless otherwise specified. See [this](./LICENSE) file for details
