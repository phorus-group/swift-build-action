# swift-build-action

[![GitHub license](https://img.shields.io/badge/license-Apache%20License%202.0-blue.svg?style=flat)](https://www.apache.org/licenses/LICENSE-2.0)

GitHub Action that builds a Swift package or an Xcode project on a macOS runner and uploads the
result.

---

## Table of contents

- [Usage](#usage)
- [Inputs](#inputs)
- [Building and contributing](#building-and-contributing)

---

## Usage

```yaml
- uses: phorus-group/swift-build-action@main
  with:
    working-directory: app
    products: MyApp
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

Run the tests with `tests/run.sh`.

## Authors and acknowledgment

Developed and maintained by the [Phorus Group](https://phorus.group) team.
