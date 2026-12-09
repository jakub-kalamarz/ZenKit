import SwiftUI
import ZenKit

struct TextInputShowcaseScreen: View {
    @State private var email = "alex@example.com"
    @State private var password = ""
    @State private var handle = "zen"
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
                    state: signupEmailInvalid ? .invalid : .normal,
                    message: signupEmailInvalid ? "Enter a valid email address." : nil
                )
            }

            ShowcaseGroup(title: "States", subtitle: "Normal, focused, invalid, and disabled") {
                VStack(spacing: ZenSpacing.small) {
                    ZenTextInput(text: $email, prompt: "Email")
                    ZenTextInput(text: $password, prompt: "Password", kind: .secure, state: .focused)
                    ZenTextInput(text: $handle, prompt: "Handle", state: .invalid, message: "This handle is already taken.")
                    ZenTextInput(text: .constant("readonly"), prompt: "Disabled", state: .disabled)
                }
            }

            ShowcaseGroup(title: "With Message", subtitle: "Helper and error text below the field") {
                VStack(spacing: ZenSpacing.small) {
                    ZenTextInput(text: $email, prompt: "Email", message: "Used for account access and notifications.")
                    ZenTextInput(text: .constant(""), prompt: "Confirm email", state: .invalid, message: "Emails do not match.")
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
