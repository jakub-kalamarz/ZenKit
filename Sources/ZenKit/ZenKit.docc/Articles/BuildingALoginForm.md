# Building a login form

Combine ``ZenCard``, ``ZenField``, ``ZenTextInput`` and ``ZenButton`` into a sign-in screen.

@Video(source: "demo-login", poster: "demo-login-poster", alt: "Login form with email and password fields")

## Overview

Wrap the form in a ``ZenCard`` and group inputs with ``ZenFieldSection`` and ``ZenFieldGroup``. Each input gets a ``ZenField`` label, the password field uses `kind: .secure`, and ``ZenStatusBanner`` reports the result.

```swift
@State private var email = ""
@State private var password = ""
@State private var didSubmit = false

ZenCard(title: "Authentication", subtitle: "Sign in to continue") {
    ZenFieldSection {
        ZenFieldGroup {
            ZenField(label: "Email") {
                ZenTextInput(text: $email, prompt: "Email", leadingIcon: .hugeIcon(.envelope))
            }
            ZenField(label: "Password") {
                ZenTextInput(text: $password, prompt: "Password", leadingIcon: .hugeIcon(.lock), kind: .secure)
            }
            ZenButton("Login", fullWidth: true) { didSubmit = true }
        }
    }
}
if didSubmit {
    ZenStatusBanner(tone: .success, message: "Ready to sign in.")
}
```
