import XCTest

/// One test per interactive showcase screen. `scripts/record_gifs.sh` records the simulator
/// between the `.start` and `.done` markers, so each test is a short, watchable demo.
/// Screens without a test here are recorded idle.
final class GifDemoTests: XCTestCase {
    private var app: XCUIApplication!

    override func setUp() {
        continueAfterFailure = true
    }

    private func open(_ screen: String) {
        app = XCUIApplication()
        app.launchArguments = ["-showcaseScreen", screen]
        app.launch()
        _ = app.wait(for: .runningForeground, timeout: 10)
        pause(1)
        mark("start")
        pause(1) // recorder warm-up
    }

    private func finish() {
        pause(1.2)
        mark("done")
        pause(0.5)
    }

    private func mark(_ name: String) {
        guard let base = ProcessInfo.processInfo.environment["GIF_MARKER"] else { return }
        FileManager.default.createFile(atPath: "\(base).\(name)", contents: Data())
    }

    private func pause(_ seconds: TimeInterval) {
        Thread.sleep(forTimeInterval: seconds)
    }

    /// Taps the first hittable element with this label (any type), then waits so the animation is visible.
    private func tap(_ label: String, wait: TimeInterval = 1) {
        let element = app.descendants(matching: .any).matching(NSPredicate(format: "label == %@", label)).firstMatch
        if element.waitForExistence(timeout: 3) { element.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).tap() } else { XCTFail("No element '\(label)'") }
        pause(wait)
    }

    /// Presses and holds so the press state (scale/highlight) is visible in the recording.
    private func hold(_ label: String, duration: TimeInterval = 0.4, wait: TimeInterval = 0.8) {
        let element = app.descendants(matching: .any).matching(NSPredicate(format: "label == %@", label)).firstMatch
        if element.waitForExistence(timeout: 3) { element.press(forDuration: duration) } else { XCTFail("No element '\(label)'") }
        pause(wait)
    }

    private func type(_ text: String, into label: String) {
        let field = app.textFields.matching(NSPredicate(format: "label == %@ OR placeholderValue == %@", label, label)).firstMatch
        if field.waitForExistence(timeout: 3) {
            field.tap()
            field.typeText(text)
        } else {
            XCTFail("No field '\(label)'")
        }
        pause(1)
    }

    /// Taps the nth (0-based) element whose label matches exactly.
    private func tap(_ label: String, index: Int, wait: TimeInterval = 1) {
        let query = app.descendants(matching: .any).matching(NSPredicate(format: "label == %@", label))
        let element = query.element(boundBy: index)
        if element.waitForExistence(timeout: 3) { element.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).tap() } else { XCTFail("No element '\(label)' #\(index)") }
        pause(wait)
    }

    /// Taps the nth button inside the first-viewport (for unlabeled icon buttons).
    private func tapButton(_ index: Int, wait: TimeInterval = 1) {
        let element = app.buttons.element(boundBy: index)
        if element.waitForExistence(timeout: 3) { element.tap() } else { XCTFail("No button #\(index)") }
        pause(wait)
    }

    private func swipeLeft(_ label: String, wait: TimeInterval = 1) {
        let element = app.descendants(matching: .any).matching(NSPredicate(format: "label CONTAINS %@", label)).firstMatch
        if element.waitForExistence(timeout: 3) { element.swipeLeft() } else { XCTFail("No element '\(label)'") }
        pause(wait)
    }

    private func longPress(_ label: String, duration: TimeInterval = 1.2, wait: TimeInterval = 1.2) {
        let element = app.descendants(matching: .any).matching(NSPredicate(format: "label == %@", label)).firstMatch
        if element.waitForExistence(timeout: 3) { element.press(forDuration: duration) } else { XCTFail("No element '\(label)'") }
        pause(wait)
    }

    /// Long-presses the nth icon-only (glyph) static text.
    private func longPressGlyph(_ index: Int) {
        let glyphs = app.staticTexts.matching(NSPredicate(format: "NOT label MATCHES '.*[A-Za-z].*'"))
        let element = glyphs.element(boundBy: index)
        if element.waitForExistence(timeout: 3) { element.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).press(forDuration: 1.2) } else { XCTFail("No glyph #\(index)") }
        pause(1.2)
    }

    /// Taps empty space near the top to dismiss overlays/keyboard.
    private func tapOutside() {
        app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.97)).tap()
        pause(0.8)
    }

    private func typeInFirst(_ text: String) {
        let field = app.textFields.firstMatch
        if field.waitForExistence(timeout: 3) { field.tap(); field.typeText(text) } else { XCTFail("No text field") }
        pause(1)
    }

    // MARK: - Demos

    func test_buttons() {
        open("buttons")
        hold("Default")
        hold("Outline")
        hold("Destructive")
        finish()
    }

    func test_login() {
        open("login")
        tap("Login", wait: 1)
        type("alex@example.com", into: "Email")
        tap("Magic Link")
        tap("Email + Password")
        finish()
    }

    func test_textInput() {
        open("textInput")
        type("alex", into: "Work email")
        let field = app.textFields.matching(NSPredicate(format: "placeholderValue == %@", "Work email")).firstMatch
        field.typeText("@zenkit.dev")
        pause(1)
        tapOutside()
        finish()
    }

    func test_toggle() {
        open("toggle")
        // Tapping a Toggle's label doesn't flip it on iOS; tap the switch itself.
        for index in [1, 0, 1] {
            let toggle = app.switches.element(boundBy: index)
            if toggle.waitForExistence(timeout: 3) {
                toggle.coordinate(withNormalizedOffset: CGVector(dx: 0.9, dy: 0.5)).tap()
            } else {
                XCTFail("No switch #\(index)")
            }
            pause(0.8)
        }
        finish()
    }

    func test_segmentedControl() {
        open("segmentedControl")
        tap("Grid", wait: 0.8)
        tap("Board", wait: 0.8)
        tap("7D", index: 0, wait: 0.8)
        finish()
    }

    func test_pickerRow() {
        open("pickerRow")
        tap("Language, Used for notifications, English")
        tap("Polish")
        tap("Timezone, UTC")
        tap("EST")
        finish()
    }

    func test_multiSelect() {
        open("multiSelect")
        tap("Columns")
        tap("Owner", wait: 0.8)
        tap("Updated", wait: 0.8)
        tapOutside()
        finish()
    }

    func test_selectCard() {
        open("selectCard")
        tap("Invoices", wait: 0.8)
        tap("Reports", wait: 0.8)
        tap("Pro", wait: 0.8)
        finish()
    }

    func test_stepper() {
        open("stepper")
        for _ in 0..<3 { tap("\u{F150C}", index: 0, wait: 0.5) }
        tap("\u{F150C}", index: 1, wait: 0.5)
        tap("\u{F2139}", index: 0, wait: 0.5)
        finish()
    }

    func test_searchBar() {
        open("searchBar")
        typeInFirst("zenkit")
        tapOutside()
        finish()
    }

    func test_tagInput() {
        open("tagInput")
        typeInFirst("Combine\n")
        pause(0.5)
        tapOutside()
        finish()
    }

    func test_datePicker() {
        open("datePicker")
        tap("Start date")
        pause(0.8)
        tapOutside()
        finish()
    }

    func test_radioGroup() {
        open("radioGroup")
        tap("Yearly", wait: 0.8)
        tap("Enterprise", wait: 0.8)
        tap("Free", wait: 0.8)
        finish()
    }

    func test_sensitiveInput() {
        open("sensitiveInput")
        let secure = app.secureTextFields.firstMatch
        if secure.waitForExistence(timeout: 3) { secure.tap(); secure.typeText("hunter2") } else { XCTFail("No secure field") }
        pause(0.8)
        tap("\u{F1C4A}", index: 0, wait: 1)
        tap("\u{F1C4A}", index: 0, wait: 0.8)
        finish()
    }

    func test_inputGroup() {
        open("inputGroup")
        typeInFirst("zenkit.dev")
        tapOutside()
        finish()
    }

    func test_autocomplete() {
        open("autocomplete")
        typeInFirst("un")
        pause(1)
        tap("United Kingdom")
        finish()
    }

    func test_combobox() {
        open("combobox")
        tap("\u{F15FC}", wait: 1)
        tap("Rust", wait: 0.8)
        tap("Go", wait: 0.8)
        tapOutside()
        finish()
    }

    func test_statusBanner() {
        open("statusBanner")
        tap("Invalid email or password.", wait: 0.8)
        finish()
    }

    func test_alert() {
        open("alert")
        tap("Update billing", wait: 1)
        tap("Upgrade plan", wait: 1)
        finish()
    }

    func test_popover() {
        open("popover")
        tap("Tap me", wait: 1.5)
        tapOutside()
        tapButton(1, wait: 1.5)
        tapOutside()
        finish()
    }

    func test_tooltip() {
        open("tooltip")
        longPressGlyph(0)
        longPressGlyph(2)
        finish()
    }

    func test_navigationRow() {
        open("navigationRow")
        hold("Account", duration: 0.5)
        hold("Notifications", duration: 0.5)
        finish()
    }

    func test_menu() {
        open("menu")
        tap("Open menu", wait: 1.2)
        tap("Duplicate", wait: 1)
        tap("Open menu", wait: 1.2)
        tapOutside()
        finish()
    }

    func test_swipeRow() {
        open("swipeRow")
        swipeLeft("Sprint Planning", wait: 1.2)
        swipeLeft("Design Review", wait: 1.2)
        finish()
    }

    func test_link() {
        open("link")
        hold("Inline link")
        hold("Plain link")
        finish()
    }

    func test_breadcrumbs() {
        open("breadcrumbs")
        hold("Home")
        hold("Settings")
        finish()
    }

    func test_pagination() {
        open("pagination")
        tap("6", index: 0, wait: 0.8)
        tap("1", index: 0, wait: 0.8)
        tap("3", index: 0, wait: 0.8)
        finish()
    }

    func test_menubar() {
        open("menubar")
        tap("italic", wait: 0.8)
        tap("underline", wait: 0.8)
        tap("Search", wait: 0.8)
        finish()
    }

    func test_sidebar() {
        open("sidebar")
        tap("Analytics", index: 0, wait: 0.8)
        tap("Settings", index: 0, wait: 1)
        tap("Team", index: 0, wait: 0.8)
        finish()
    }

    func test_commandPalette() {
        open("commandPalette")
        tap("Open Command Palette", wait: 1.2)
        typeInFirst("sa")
        tap("Save", wait: 1)
        finish()
    }

    func test_tableOfContents() {
        open("tableOfContents")
        tap("Installation", wait: 0.8)
        tap("API Reference", wait: 0.8)
        tap("FAQ", wait: 0.8)
        finish()
    }

    func test_field() {
        open("field")
        type("!", into: "Email")
        tapOutside()
        finish()
    }

    func test_settings() {
        open("settings")
        hold("Account", duration: 0.5)
        tap("Language", index: 0, wait: 1.2)
        tapOutside()
        finish()
    }

    func test_disclosure() {
        open("disclosure")
        tap("Getting Started", wait: 1)
        tap("Billing & Plans", wait: 1)
        tap("Getting Started", wait: 1)
        finish()
    }

    func test_sheet() {
        open("sheet")
        tap("Open sheet", wait: 1.5)
        tap("Cancel", wait: 1)
        finish()
    }

    func test_rating() {
        open("rating")
        tap("\u{F26D7}", index: 1, wait: 0.7)
        tap("\u{F26D7}", index: 4, wait: 0.7)
        tap("\u{F26D7}", index: 2, wait: 0.7)
        finish()
    }

    func test_pageIndicator() {
        open("pageIndicator")
        tap("Next →", wait: 0.7)
        tap("Next →", wait: 0.7)
        tap("← Prev", wait: 0.7)
        finish()
    }

    func test_clipboardText() {
        open("clipboardText")
        tapButton(1, wait: 1.5)
        finish()
    }

    func test_codeBlock() {
        open("codeBlock")
        tap("Copy", wait: 1.5)
        finish()
    }




    func test_agentWorkspace() {
        open("agentWorkspace")
        tap("Core launch", wait: 1)
        tap("Continue", wait: 1)
        finish()
    }

    func test_charts() {
        open("charts")
        tap("Shuffle data", wait: 1.2)
        tap("Shuffle data", wait: 1.2)
        finish()
    }

    func test_toast() {
        open("toast")
        tap("Success", wait: 1.2)
        tap("Warning", wait: 1.2)
        tap("Error", wait: 1.5)
        finish()
    }

    func test_callout() {
        open("callout")
        tap("Next", wait: 0.8)
        tap("Next", wait: 0.8)
        tap("Back", wait: 0.8)
        finish()
    }

    func test_rangeInputs() {
        open("rangeInputs")
        tap("28d", wait: 0.8)
        tap("90d", wait: 0.8)
        tap("24h", wait: 0.8)
        finish()
    }

    func test_subscription() {
        open("subscription")
        hold("Account", duration: 0.5)
        hold("Language", duration: 0.5)
        finish()
    }

    func test_metricsTable() {
        open("metricsTable")
        tap("Last 28 days (28)", wait: 0.8)
        tap("Last 90 days (90)", wait: 0.8)
        finish()
    }
}
