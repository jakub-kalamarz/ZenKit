import SwiftUI
import ZenKit

struct TextInputShowcaseScreen: View {
    @State private var email = "alex@example.com"
    @State private var password = "secret-password"
    @State private var handle = "zen"
    @State private var amount = ""
    @State private var website = ""
    @State private var notes = ""
    @State private var message = ""
    @State private var draftedReply = "Let's ship the polished version."
    @State private var signupEmail = ""

    private var signupEmailInvalid: Bool { !signupEmail.isEmpty && !signupEmail.contains("@") }

    var body: some View {
        ShowcaseScreen(title: "Text Input") {
            ShowcaseGroup(title: "Live Validation", subtitle: "Shakes and buzzes when the value turns invalid") {
                ZenTextInput(
                    text: $signupEmail,
                    prompt: "Work email",
                    clearButtonMode: .whileEditing,
                    state: signupEmailInvalid ? .invalid : .normal,
                    message: signupEmailInvalid ? "Enter a valid email address." : nil,
                    keyboardType: .emailAddress
                )
            }

            ShowcaseGroup(title: "States", subtitle: "Normal, focused, invalid, and disabled") {
                VStack(spacing: ZenSpacing.small) {
                    ZenTextInput(
                        text: $email,
                        prompt: "Email",
                        leadingIcon: .hugeIcon(.envelope),
                        clearButtonMode: .whileEditing,
                        keyboardType: .emailAddress
                    )
                    ZenTextInput(
                        text: $password,
                        prompt: "Password",
                        leadingIcon: .hugeIcon(.lock),
                        kind: .secure,
                        state: .focused
                    )
                    ZenTextInput(
                        text: $handle,
                        prompt: "Handle",
                        state: .invalid,
                        message: "This handle is already taken."
                    )
                    ZenTextInput(text: .constant("readonly"), prompt: "Disabled", state: .disabled)
                }
            }

            ShowcaseGroup(title: "Slots & Multiline", subtitle: "Prefix/suffix slots, clear button, and multiline alignment") {
                VStack(spacing: ZenSpacing.small) {
                    ZenTextInput(text: $amount, prompt: "0.00", clearButtonMode: .whileEditing, keyboardType: .decimalPad) {
                        Text("$")
                    } trailing: {
                        Text("USD")
                    }

                    ZenTextInput(text: $website, prompt: "example.com", clearButtonMode: .whileEditing, keyboardType: .url) {
                        Text("https://")
                    }

                    ZenTextInput(
                        text: $notes,
                        prompt: "Write a longer note...",
                        leadingIcon: .hugeIcon(.envelope),
                        axis: .vertical(2...5)
                    )
                }
            }

            ShowcaseGroup(title: "Field State Propagation", subtitle: "ZenField passes invalid/disabled state automatically") {
                VStack(spacing: ZenSpacing.small) {
                    ZenField(label: "Email", message: "Used for account access and notifications.") {
                        ZenTextInput(text: $email, prompt: "name@email.com", keyboardType: .emailAddress)
                    }
                    ZenField(label: "Confirm email", message: "Emails do not match.", state: .invalid) {
                        ZenTextInput(text: .constant(""), prompt: "name@email.com")
                    }
                }
            }

            ShowcaseGroup(title: "Input Bar", subtitle: "Composer with click or Return-to-send behavior") {
                VStack(spacing: ZenSpacing.medium) {
                    ZenInputBar(
                        text: $message,
                        prompt: "Ask anything...",
                        submitsOnReturn: true
                    ) {}

                    ZenInputBar(
                        text: $draftedReply,
                        prompt: "Reply...",
                        submitsOnReturn: true
                    ) {}

                    ZenInputBar(
                        text: .constant("Sending this reply"),
                        prompt: "Reply...",
                        isLoading: true
                    ) {}
                }
            }
        }
    }
}
