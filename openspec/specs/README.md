# Specifications

Applied capability specifications of the project. Each capability lives in its
own directory with a `spec.md` file.

The list is flat and ordered by the time a capability was added to the project,
oldest first. Append an entry when a change that introduces a new capability is
archived, and update the description when the capability purpose changes.

## Capabilities

- [`common-package-schemas`](./common-package-schemas/spec.md) - JSON Schema contracts for the package catalog, the main package manifest and artifact manifests.
- [`common-package-example`](./common-package-example/spec.md) - complete example package that exercises every schema field and serves as the package README template.
- [`common-package-catalog`](./common-package-catalog/spec.md) - root package catalog and root README sections exposing it.
- [`common-package-tests`](./common-package-tests/spec.md) - common conventions for standalone CMake consumer tests.
- [`ogg-package-manifests`](./ogg-package-manifests/spec.md) - manifests, README and catalog registration for the Ogg 1.3.6-0 package.
- [`ogg-package-tests`](./ogg-package-tests/spec.md) - consumer tests for the Ogg 1.3.6-0 package.
- [`vorbis-package-manifests`](./vorbis-package-manifests/spec.md) - manifests, README and catalog registration for the Vorbis 1.3.7-0 package.
- [`vorbis-package-tests`](./vorbis-package-tests/spec.md) - consumer tests for the Vorbis 1.3.7-0 package.
