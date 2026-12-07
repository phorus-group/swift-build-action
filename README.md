# swift-build-action

[![GitHub license](https://img.shields.io/badge/license-Apache%20License%202.0-blue.svg?style=flat)](https://www.apache.org/licenses/LICENSE-2.0)

GitHub Action that builds a Swift package or an Xcode project on a macOS runner and uploads the
result.

---

## Table of contents

- [What this action does](#what-this-action-does)
- [Usage](#usage)
- [Inputs](#inputs)
- [Building and contributing](#building-and-contributing)

---

## What this action does

- Without `xcode-project`, runs `swift build -c <configuration>` for each product of `products`, or
  for the whole package, and copies the executables and resource bundles of the build to the
  output.
- With `xcode-project`, runs `xcodebuild` with the scheme of `xcode-scheme` and code signing off,
  and copies the built `.app` to the output. Signing is the job of `mac-sign-action`.
- Writes the result, the build time and the Swift version to the step summary.
- Packs the output into `<artifact-name>.tar`, which keeps the file modes, and uploads it.

## Usage

```yaml
- uses: phorus-group/swift-build-action@main
  with:
    working-directory: app
    products: HighballApp
```

## Inputs

| Input | Default | What it sets |
|---|---|---|
| `working-directory` | `.` | Directory with `Package.swift` or the Xcode project |
| `configuration` | `release` | `release` or `debug` |
| `products` | | SwiftPM products, empty for all |
| `xcode-project` | | Xcode project, which switches to `xcodebuild` |
| `xcode-scheme` | | Scheme of the Xcode project |
| `artifact-name` | `swift-build` | Name of the uploaded artifact |

## Building and contributing

`tests/run.sh` runs the build script on the fixture package in `tests/fixture`.

## Authors and acknowledgment

Developed and maintained by the [Phorus Group](https://phorus.group) team.
