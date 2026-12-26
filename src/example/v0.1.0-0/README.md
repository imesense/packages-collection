# <Name> <Version>-<Revision>

<!--
Package README template.
Placeholders are wrapped in <...>.
Optional sections and fields are wrapped in "optional" comments
and should be removed when not applicable to the package.
-->

<Short description of the package.>

## Package

- Identifier: `<id>`
- Version: <version> (revision <revision>)
- License: <license>
- Source:
  - Repository: [<repo-name>](<url>)
  - Reference: `<reference>`

## Artifacts

### CMake

- Package: `<package>`
<!-- optional: components -->
- Components:
  - `<component>`
<!-- /optional -->
- Namespace: `<namespace>`
- Targets:
  - `<target>`
- Minimum CMake version: <minimumVersion>
<!-- optional: generators -->
- Generators:
  - <generator>
<!-- /optional -->
<!-- optional: hostSystems -->
- Host systems:
  - <hostSystem>
<!-- /optional -->
<!-- optional: targetSystems -->
- Target systems:
  - <targetSystem>
<!-- /optional -->
<!-- optional: architectures -->
- Architectures:
  - <architecture>
<!-- /optional -->
<!-- optional: options -->
- Options:
  - `<OPTION>=<value>`
<!-- /optional -->
<!-- optional: install -->
- Install layout:
  - `<directory>`
<!-- /optional -->
- Usage:

  ```cmake
  find_package(<package> <version> CONFIG REQUIRED)
  target_link_libraries(app PRIVATE <target>)
  ```

### NuGet

- Package: `<id>`
- Version: `<version>`
<!-- optional: feeds -->
- Feeds:
  - <feed>
<!-- /optional -->
<!-- optional: packageTypes -->
- Package types:
  - <packageType>
<!-- /optional -->
<!-- optional: symbols -->
- Symbols: <format>
<!-- /optional -->
<!-- optional: targetFrameworks -->
- Target frameworks:
  - <targetFramework>
<!-- /optional -->
<!-- optional: dependencies -->
- Dependencies:
  - `<id>` <version>
<!-- /optional -->

### Vcpkg

- Port: `<port>`
- Version: <version>
<!-- optional: revision -->
- Revision: <revision>
<!-- /optional -->
- Registry: <registry.type>
<!-- optional: registry.url -->
- Repository: [<repo-name>](<registry.url>)
<!-- /optional -->
<!-- optional: registry.reference -->
- Reference: `<registry.reference>`
<!-- /optional -->
<!-- optional: registry.baseline -->
- Baseline: `<registry.baseline>`
<!-- /optional -->
<!-- optional: registry.path -->
- Path: `<registry.path>`
<!-- /optional -->

## Tests

- `<test-path>`
