# ZenKit

## Overview

ZenKit is a reusable SwiftUI component library and design system (`ZenKit` SPM package) with an accompanying iOS showcase app (`ZenKitShowcase`) and DocC documentation catalog. It provides themeable UI primitives across AI agent workspaces, inputs, feedback, navigation, surfaces, data display, layout, system overlays/toasts, and bundled HugeIcons.

> For AI-assisted component selection and screen composition, start with `LLM.md` and `docs/ai/`.

## Tech Stack

- **Language & Frameworks**: Swift (`swift-tools-version: 5.9`), SwiftUI, Swift Testing (`Testing`), XCTest (showcase tests).
- **Platforms** (`Package.swift`): iOS 17.0+, macOS 14.0+ (`ZenKitShowcase` app target is iOS 17.0+).
- **Package & Project Tools**: Swift Package Manager (`Package.swift`), Tuist (`Project.swift`, `Workspace.swift` generating `ZenKit.xcodeproj` / `ZenKit.xcworkspace`).
- **Dependencies** (`Package.swift` / `Package.resolved`):
  - `ZenAvatar` (`2.0.0+`) — linked into the `ZenKit` target.
  - `swift-docc-plugin` (`1.4.0+`, resolved `1.5.0`) — docs generation/preview only, not linked into `ZenKit`.
- **Scripts & CI**: Bash, Python 3 (`scripts/update_hugeicons.py`), `ripgrep` (`rg`, used by `scripts/check_ai_docs.sh`), `xcodebuild`/`xcrun simctl` + `ffmpeg` (`scripts/record_demos.sh`), GitHub Actions (`.github/workflows/docs.yml` builds and deploys DocC to GitHub Pages).

## Project Structure

- `Package.swift` — SwiftPM manifest defining the `ZenKit` library product/target and `ZenKitTests` test target.
- `Project.swift`, `Workspace.swift`, `Tuist/` — Tuist definitions for `ZenKitShowcase`, `ZenKitShowcaseTests`, and `ZenKitShowcaseUITests`.
- `Sources/ZenKit/` — Core library source:
  - `Components/` — Public components grouped into `AI/`, `DataDisplay/`, `Feedback/`, `Inputs/`, `Layout/`, `Navigation/`, `Surfaces/`, and `System/`.
  - `Tokens/` — `ZenTheme`, `ZenThemeColors`, `ZenTypography`, `ZenMetrics`, `ZenColor`, `ZenThemeStore`.
  - `Foundation/` — `ZenHaptics`, `ZenMicroInteractions`, `ZenCornerRadiusContext`, `ZenScrollEdgeEffect`, shimmer, accessibility IDs, and helpers.
  - `Icons/` — `HugeIcon.generated.swift`, `HugeIconFont.swift`, `hugeicons-manifest.json`, and `Resources/HugeiconsStrokeRounded.subset.ttf`.
  - `Resources/` — `Localizable.xcstrings`.
  - `ZenKit.docc/` — DocC catalog (`ZenKit.md`, `Articles/`, `Components/`, `Resources/demos/`).
- `App/ZenKitShowcase/` — iOS showcase app (`Sources/ZenKitShowcaseApp.swift`, `Catalog/`, `Screens/`, `Tests/`, `UITests/`).
- `Tests/ZenKitTests/` — Swift Testing unit and convention tests (including `ZenKitAPIConventionsTests.swift`).
- `scripts/` — `check_ai_docs.sh`, `record_demos.sh`, `update_hugeicons.py`.
- `docs/ai/` — `component-catalog.md`, `composition-recipes.md`, `selection-matrix.md`, `smoke-evals.md`.
- `.codex/skills/` — Repo-local Codex skills (`zenkit-component-selector`, `zenkit-screen-composer`, `zenkit-migration-advisor`).

## Commands

Verified in `Package.swift`, `LLM.md`, `README.md`, `scripts/`, and `.github/workflows/docs.yml`:

- **Run package unit tests**:
  ```bash
  swift test
  ```
- **Generate Tuist Xcode project/workspace** (required if `ZenKit.xcodeproj` / `ZenKit.xcworkspace` are absent or out of date; both are gitignored):
  ```bash
  tuist generate --no-open
  ```
- **Build showcase app (iOS Simulator)**:
  ```bash
  xcodebuild -workspace ZenKit.xcworkspace -scheme ZenKitShowcase -destination 'generic/platform=iOS Simulator' build
  ```
- **Verify AI docs match public `Zen*` component surface**:
  ```bash
  ./scripts/check_ai_docs.sh
  ```
- **Preview DocC documentation locally**:
  ```bash
  swift package --disable-sandbox preview-documentation --target ZenKit
  ```
- **Build static DocC site** (from `.github/workflows/docs.yml`):
  ```bash
  swift package --allow-writing-to-directory ./site generate-documentation --target ZenKit --disable-indexing --transform-for-static-hosting --hosting-base-path ZenKit --output-path ./site --experimental-skip-synthesized-symbols
  ```
- **Record showcase demo videos for DocC** (requires Xcode, `tuist`, `ffmpeg`, iOS Simulator):
  ```bash
  scripts/record_demos.sh [screen-id ...]
  ```

## Conventions & Notes

- **Public Naming (`Zen*` vs `Zenshi*`)**: All public API types must use the `Zen` prefix (`ZenButton`, `ZenTheme`, `ZenScreen`). Legacy `Zenshi*` filenames remain on disk for several files, and `ZenKitAPIConventionsTests.swift` fails if any `public struct/enum/protocol/class/typealias/let Zenshi*` is exported.
- **No App-Specific Leakage**: `ZenKitAPIConventionsTests.swift` forbids app-specific symbols (e.g., `ZenBrandMark`, `ZenNavigationContextRoute`, `ZenKitCatalog`) inside `Sources/ZenKit/`.
- **Localization**: Static UI copy on component APIs must accept `LocalizedStringKey` rather than raw `String` (enforced on core component files in `ZenKitAPIConventionsTests.swift`); translations live in `Sources/ZenKit/Resources/Localizable.xcstrings`.
- **AI Docs Sync**: Every new public `Zen*` type under `Sources/ZenKit/Components/**` must have a matching `### \`Zen...\`` entry in `docs/ai/component-catalog.md` (checked by `./scripts/check_ai_docs.sh`, which relies on `rg`).
- **Showcase Registration**: New showcase screens go under `App/ZenKitShowcase/Sources/Screens/<Category>/` and must be registered in `ShowcaseScreenID.swift`, `ShowcaseSection.swift`, and `ShowcaseRootView.swift` (which also supports `-showcaseScreen <id>` launch arguments).
- **Icons**: `Sources/ZenKit/Icons/HugeIcon.generated.swift` and `HugeiconsStrokeRounded.subset.ttf` are generated by `scripts/update_hugeicons.py` from `hugeicons-manifest.json`—do not hand-edit `HugeIcon.generated.swift`.
- **Legacy Empty Directories**: `Sources/ZenKit/Plugins/`, `Sources/ZenKitMixpanel/`, `Sources/ZenKitSurvicate/`, and `Tests/ZenKitMixpanelTests/` exist as empty directories and are not declared in `Package.swift`.
- **Sibling Workspace Note**: Per workspace rules, `apps/boardly` maintains its own separate checkout of `ZenKit` rather than consuming this directory directly.
