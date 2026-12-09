# ZenKit

ZenKit is a library of modern, reusable SwiftUI primitives used across the ZenKit ecosystem.

## Features

- **Design-driven**: Components are built on shared tokens for color, typography, and spacing.
- **Composable**: Prefer `ViewBuilder` composition over rigid string-based APIs.
- **Platform support**: iOS 17.0+ and macOS 13.0+.
- **Showcase app**: Includes a demo app covering all available components.

## Library Structure

Components in `Sources/ZenKit/Components/` are grouped into categories:

- **DataDisplay**: Data presentation primitives such as Avatar, Badge, Progress, and Metrics.
- **Feedback**: Feedback components such as Alert, Spinner, Loading, and Skeleton.
- **Inputs**: Form controls such as Button, TextInput, MultiSelect, and Toggle.
- **Layout**: Screen and section structure such as ZenScreen, ListScreen, and Sections.
- **Navigation**: Navigation primitives such as Menu and Rows.
- **Surfaces**: Container and content surfaces such as Card, Sheet, and Settings.
- **System**: Technical infrastructure such as Overlays and Toasts.

## Components

Every component below is live in the showcase app. GIFs are recorded from the iOS simulator with `scripts/record_gifs.sh` (interactions are driven by `App/ZenKitShowcase/UITests/GifDemoTests.swift`).

All interactive components share one motion and haptics language: press feedback, animated selection, error shake, and haptics that follow `ZenTheme.haptics` (`.standard`, `.reduced`, `.off`, or `.zenHaptics(_:)` per view). Animations are skipped when Reduce Motion is on or the theme uses `motion: .reduced`.

### AI

<table>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/agentWorkspace.gif" width="240" alt="Agent Workspace"><br><b>Agent Workspace</b><br><sub><code>ZenScreen</code> · <code>ZenAgentChat</code> · <code>ZenAgentTaskRow</code> · <code>ZenAgentToolChip</code> · <code>ZenAgentApprovalCard</code> · <code>ZenAgentRecommendationCard</code> · <code>ZenAgentContextCard</code> · <code>ZenAgentResearchAnswerCard</code> · <code>ZenAgentResponseFooter</code> · <code>ZenMarkdownText</code></sub></td>
</tr>
</table>

### Foundations

<table>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/theme.gif" width="240" alt="Theme"><br><b>Theme</b><br><sub><code>ZenCard</code> · <code>ZenScreen</code> · <code>ZenScreenHeader</code> · <code>ZenBackground</code> · <code>ZenBackgroundView</code></sub></td>
</tr>
</table>

### Inputs

<table>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/buttons.gif" width="240" alt="Buttons"><br><b>Buttons</b><br><sub><code>ZenCard</code> · <code>ZenButton</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/login.gif" width="240" alt="Login"><br><b>Login</b><br><sub><code>ZenCard</code> · <code>ZenFieldSection</code> · <code>ZenFieldGroup</code> · <code>ZenField</code> · <code>ZenTextInput</code> · <code>ZenButton</code> · <code>ZenStatusBanner</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/textInput.gif" width="240" alt="Text Input"><br><b>Text Input</b><br><sub><code>ZenCard</code> · <code>ZenTextInput</code> · <code>ZenInputBar</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/toggle.gif" width="240" alt="Toggle"><br><b>Toggle</b><br><sub><code>ZenCard</code> · <code>ZenToggle</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/segmentedControl.gif" width="240" alt="Segmented Control"><br><b>Segmented Control</b><br><sub><code>ZenCard</code> · <code>ZenSegmentedControl</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/pickerRow.gif" width="240" alt="Picker Row"><br><b>Picker Row</b><br><sub><code>ZenCard</code> · <code>ZenPickerRow</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/multiSelect.gif" width="240" alt="Multi Select"><br><b>Multi Select</b><br><sub><code>ZenCard</code> · <code>ZenMultiSelect</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/selectCard.gif" width="240" alt="Select Card"><br><b>Select Card</b><br><sub><code>ZenCard</code> · <code>ZenSelectCard</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/stepper.gif" width="240" alt="Stepper"><br><b>Stepper</b><br><sub><code>ZenCard</code> · <code>ZenStepper</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/searchBar.gif" width="240" alt="Search Bar"><br><b>Search Bar</b><br><sub><code>ZenCard</code> · <code>ZenSearchBar</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/tagInput.gif" width="240" alt="Tag Input"><br><b>Tag Input</b><br><sub><code>ZenCard</code> · <code>ZenTagInput</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/datePicker.gif" width="240" alt="Date Picker"><br><b>Date Picker</b><br><sub><code>ZenCard</code> · <code>ZenDatePicker</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/label.gif" width="240" alt="Label"><br><b>Label</b><br><sub><code>ZenCard</code> · <code>ZenLabel</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/radioGroup.gif" width="240" alt="Radio Group"><br><b>Radio Group</b><br><sub><code>ZenCard</code> · <code>ZenRadioGroup</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/sensitiveInput.gif" width="240" alt="Sensitive Input"><br><b>Sensitive Input</b><br><sub><code>ZenCard</code> · <code>ZenSensitiveInput</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/inputGroup.gif" width="240" alt="Input Group"><br><b>Input Group</b><br><sub><code>ZenCard</code> · <code>ZenInputGroup</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/autocomplete.gif" width="240" alt="Autocomplete"><br><b>Autocomplete</b><br><sub><code>ZenCard</code> · <code>ZenAutocomplete</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/combobox.gif" width="240" alt="Combobox"><br><b>Combobox</b><br><sub><code>ZenCard</code> · <code>ZenCombobox</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/rangeInputs.gif" width="240" alt="Ranges & Steppers"><br><b>Ranges & Steppers</b><br><sub><code>ZenCard</code> · <code>ZenWeekStrip</code> · <code>ZenSegmentedRangePicker</code> · <code>ZenClipSelector</code> · <code>ZenInlineStepper</code> · <code>ZenControlGroup</code> · <code>ZenButton</code></sub></td>
</tr>
</table>

### Feedback

<table>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/spinner.gif" width="240" alt="Spinner"><br><b>Spinner</b><br><sub><code>ZenCard</code> · <code>ZenSpinner</code> · <code>ZenLoading</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/statusBanner.gif" width="240" alt="Status Banner"><br><b>Status Banner</b><br><sub><code>ZenCard</code> · <code>ZenStatusBanner</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/alert.gif" width="240" alt="Alert"><br><b>Alert</b><br><sub><code>ZenCard</code> · <code>ZenAlert</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/skeleton.gif" width="240" alt="Skeleton"><br><b>Skeleton</b><br><sub><code>ZenCard</code> · <code>ZenSkeleton</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/emptyState.gif" width="240" alt="Empty State"><br><b>Empty State</b><br><sub><code>ZenCard</code> · <code>ZenEmpty</code> · <code>ZenEmptyHeader</code> · <code>ZenEmptyMedia</code> · <code>ZenIcon</code> · <code>ZenEmptyTitle</code> · <code>ZenEmptyDescription</code> · <code>ZenEmptyContent</code> · <code>ZenButton</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/popover.gif" width="240" alt="Popover"><br><b>Popover</b><br><sub><code>ZenCard</code> · <code>ZenPopover</code> · <code>ZenIcon</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/tooltip.gif" width="240" alt="Tooltip"><br><b>Tooltip</b><br><sub><code>ZenCard</code> · <code>ZenTooltip</code> · <code>ZenIcon</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/toast.gif" width="240" alt="Toast"><br><b>Toast</b><br><sub><code>ZenCard</code> · <code>ZenButton</code> · <code>ZenToastHost</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/callout.gif" width="240" alt="Callout & Progress"><br><b>Callout & Progress</b><br><sub><code>ZenCallout</code> · <code>ZenCard</code> · <code>ZenSegmentedProgressBar</code> · <code>ZenButton</code> · <code>ZenThinkingIndicator</code> · <code>ZenLoadingStateView</code></sub></td>
</tr>
</table>

### Navigation

<table>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/navigationRow.gif" width="240" alt="Navigation Row"><br><b>Navigation Row</b><br><sub><code>ZenCard</code> · <code>ZenNavigationRow</code> · <code>ZenNavigationLink</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/menu.gif" width="240" alt="Menu"><br><b>Menu</b><br><sub><code>ZenCard</code> · <code>ZenMenu</code> · <code>ZenMenuTrigger</code> · <code>ZenButton</code> · <code>ZenMenuContent</code> · <code>ZenMenuItem</code> · <code>ZenMenuSeparator</code> · <code>ZenAvatar</code> · <code>ZenMenuIcon</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/swipeRow.gif" width="240" alt="Swipe Row"><br><b>Swipe Row</b><br><sub><code>ZenCard</code> · <code>ZenSwipeRow</code> · <code>ZenNavigationRow</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/link.gif" width="240" alt="Link"><br><b>Link</b><br><sub><code>ZenCard</code> · <code>ZenLink</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/breadcrumbs.gif" width="240" alt="Breadcrumbs"><br><b>Breadcrumbs</b><br><sub><code>ZenCard</code> · <code>ZenBreadcrumbs</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/pagination.gif" width="240" alt="Pagination"><br><b>Pagination</b><br><sub><code>ZenCard</code> · <code>ZenPagination</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/menubar.gif" width="240" alt="Menubar"><br><b>Menubar</b><br><sub><code>ZenCard</code> · <code>ZenMenubar</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/sidebar.gif" width="240" alt="Sidebar"><br><b>Sidebar</b><br><sub><code>ZenCard</code> · <code>ZenSidebar</code> · <code>ZenSidebarToggle</code> · <code>ZenIcon</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/commandPalette.gif" width="240" alt="Command Palette"><br><b>Command Palette</b><br><sub><code>ZenCard</code> · <code>ZenCommandPalette</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/tableOfContents.gif" width="240" alt="Table of Contents"><br><b>Table of Contents</b><br><sub><code>ZenCard</code> · <code>ZenTableOfContents</code></sub></td>
</tr>
</table>

### Surfaces

<table>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/card.gif" width="240" alt="Card"><br><b>Card</b><br><sub><code>ZenCard</code> · <code>ZenCardHeader</code> · <code>ZenInfoCard</code> · <code>ZenInlineAction</code> · <code>ZenCollectionCard</code> · <code>ZenCardSection</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/section.gif" width="240" alt="Section"><br><b>Section</b><br><sub><code>ZenSection</code> · <code>ZenSectionHeader</code> · <code>ZenSectionFooter</code> · <code>ZenPickerRow</code> · <code>ZenSectionDivider</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/field.gif" width="240" alt="Field"><br><b>Field</b><br><sub><code>ZenCard</code> · <code>ZenFieldGroup</code> · <code>ZenField</code> · <code>ZenTextInput</code> · <code>ZenFieldSection</code> · <code>ZenFieldLabel</code> · <code>ZenFieldMessage</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/settings.gif" width="240" alt="Settings"><br><b>Settings</b><br><sub><code>ZenScreen</code> · <code>ZenSection</code> · <code>ZenSectionHeader</code> · <code>ZenSectionFooter</code> · <code>ZenPickerRow</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/disclosure.gif" width="240" alt="Disclosure"><br><b>Disclosure</b><br><sub><code>ZenCard</code> · <code>ZenDisclosure</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/sheet.gif" width="240" alt="Sheet"><br><b>Sheet</b><br><sub><code>ZenCard</code> · <code>ZenButton</code> · <code>ZenSheetContainer</code> · <code>ZenFieldGroup</code> · <code>ZenField</code> · <code>ZenTextInput</code> · <code>ZenSheetCloseButton</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/layerCard.gif" width="240" alt="Layer Card"><br><b>Layer Card</b><br><sub><code>ZenCard</code> · <code>ZenLayerCard</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/grid.gif" width="240" alt="Grid"><br><b>Grid</b><br><sub><code>ZenCard</code> · <code>ZenGrid</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/subscription.gif" width="240" alt="Subscription & Rows"><br><b>Subscription & Rows</b><br><sub><code>ZenSubscriptionCard</code> · <code>ZenNavigationButtonRow</code> · <code>ZenCard</code> · <code>ZenSettingGroup</code> · <code>ZenNavigationRow</code> · <code>ZenIconBadge</code></sub></td>
</tr>
</table>

### Data Display

<table>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/badge.gif" width="240" alt="Badge"><br><b>Badge</b><br><sub><code>ZenCard</code> · <code>ZenBadge</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/progressBar.gif" width="240" alt="Progress Bar"><br><b>Progress Bar</b><br><sub><code>ZenCard</code> · <code>ZenProgressBar</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/avatar.gif" width="240" alt="Avatar"><br><b>Avatar</b><br><sub><code>ZenCard</code> · <code>ZenAvatar</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/metrics.gif" width="240" alt="Metrics"><br><b>Metrics</b><br><sub><code>ZenCard</code> · <code>ZenMetricStrip</code> · <code>ZenStatRow</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/rating.gif" width="240" alt="Rating"><br><b>Rating</b><br><sub><code>ZenCard</code> · <code>ZenRatingRow</code> · <code>ZenRating</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/pageIndicator.gif" width="240" alt="Page Indicator"><br><b>Page Indicator</b><br><sub><code>ZenCard</code> · <code>ZenPageIndicator</code> · <code>ZenButton</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/colorSwatch.gif" width="240" alt="Color Swatch"><br><b>Color Swatch</b><br><sub><code>ZenCard</code> · <code>ZenColorSwatch</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/timeline.gif" width="240" alt="Timeline"><br><b>Timeline</b><br><sub><code>ZenCard</code> · <code>ZenTimeline</code> · <code>ZenTimelineItem</code> · <code>ZenTimelineHeader</code> · <code>ZenTimelineTitle</code> · <code>ZenTimelineDate</code> · <code>ZenTimelineContent</code> · <code>ZenTimelineIndicator</code> · <code>ZenBadge</code> · <code>ZenIcon</code> · <code>ZenTimelineSeparator</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/buttonLabel.gif" width="240" alt="Button Label"><br><b>Button Label</b><br><sub><code>ZenScreen</code> · <code>ZenSection</code> · <code>ZenSectionHeader</code> · <code>ZenButtonLabel</code> · <code>ZenIcon</code> · <code>ZenButtonTextLabel</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/text.gif" width="240" alt="Text"><br><b>Text</b><br><sub><code>ZenCard</code> · <code>ZenText</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/meter.gif" width="240" alt="Meter"><br><b>Meter</b><br><sub><code>ZenCard</code> · <code>ZenMeter</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/clipboardText.gif" width="240" alt="Clipboard Text"><br><b>Clipboard Text</b><br><sub><code>ZenCard</code> · <code>ZenClipboardText</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/codeBlock.gif" width="240" alt="Code Block"><br><b>Code Block</b><br><sub><code>ZenCard</code> · <code>ZenCodeBlock</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/table.gif" width="240" alt="Table"><br><b>Table</b><br><sub><code>ZenCard</code> · <code>ZenTable</code> · <code>ZenBadge</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/globe.gif" width="240" alt="Globe"><br><b>Globe</b><br><sub><code>ZenCard</code> · <code>ZenGlobe</code> · <code>ZenToggle</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="33%"><img src="docs/gifs/charts.gif" width="240" alt="Charts"><br><b>Charts</b><br><sub><code>ZenButton</code> · <code>ZenStatTile</code> · <code>ZenCard</code> · <code>ZenDelta</code> · <code>ZenSparkline</code> · <code>ZenAreaChartCard</code> · <code>ZenBarChart</code> · <code>ZenTrendChartCard</code></sub></td>
<td align="center" valign="top" width="33%"><img src="docs/gifs/metricsTable.gif" width="240" alt="Metrics Table"><br><b>Metrics Table</b><br><sub><code>ZenMetricsTable</code> · <code>ZenMetricsTableHeader</code> · <code>ZenMetricsTableRow</code></sub></td>
</tr>
</table>

`ZenListScreen` is deprecated; use `ZenScreen(containerStyle: .list, ...)`.

## Installation (Swift Package Manager)

Add ZenKit as a dependency in your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/zenshi/ZenKit.git", branch: "main")
]
```

## Quick Start

```swift
import SwiftUI
import ZenKit

struct MyView: View {
    var body: some View {
        ZenScreen(navigationTitle: "Dashboard") {
            ZenCard(title: "Welcome") {
                Text("This is your new dashboard.")
                ZenButton("Get Started") {
                    print("Start!")
                }
            }
        }
    }
}
```

## Variable Fonts

ZenKit also supports variable fonts via `ZenFontSource.variable(...)`.
The font must already be added to the app and registered by the host bundle.

```swift
let displayFont = ZenVariableFont(
    name: "Skia",
    axes: .init(width: 110, opticalSize: 28),
    weights: .init(regular: 420, medium: 520, semibold: 640)
)

let theme = ZenTheme(
    typography: ZenTypography(
        display: .init(source: .variable(displayFont)),
        text: .init(source: .system(.rounded))
    )
)
```

## Development and Testing

- **Unit tests**: `swift test`
- **Showcase app**: Open `ZenKit.xcworkspace` and run the `ZenKitShowcase` scheme. Launch with `-showcaseScreen <id>` to open one screen directly.
- **README GIFs**: `scripts/record_gifs.sh [screen-id ...]` rebuilds the showcase and re-records `docs/gifs/` on the iPhone 17 Pro simulator.

## Using ZenKit with AI

- **Agent Workspace**: `ZenAgentChat` provides a provider-neutral transcript, streaming state, prompt bar, tool status, response sources, copy/feedback actions, follow-up prompts, recommendations, and approvals. Supply your own models/backend through bindings and callbacks; ZenKit never imports an AI SDK.

```swift
ZenAgentChat(
    messages: messages,
    draft: $draft,
    approvalSelections: $approvalSelections,
    feedbackSelections: $feedbackSelections,
    isStreaming: isStreaming,
    onSubmit: send,
    onMessageAction: handleAgentMessageAction
)
```

- Use `ZenInputBar`, `ZenAgentTaskRow`, `ZenAgentToolChip`, `ZenAgentApprovalCard`, `ZenAgentRecommendationCard`, and `ZenAgentContextCard` independently when composing a custom agent experience.
- Start with [LLM.md](LLM.md). It is the main entry point for models and agents working with ZenKit.
- For component selection, use `LLM.md` together with `docs/ai/selection-matrix.md` and `docs/ai/component-catalog.md`.
- For ready-made screen compositions, see `docs/ai/composition-recipes.md`.
- In Codex, you can reference these skills directly:
  - `$zenkit-component-selector`
  - `$zenkit-screen-composer`
  - `$zenkit-migration-advisor`

For more technical details, see [LLM.md](LLM.md).
