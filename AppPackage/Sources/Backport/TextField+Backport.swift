public import SwiftUI

extension TextField where Label == Text {
    /// The `TextField` initializer taking a `LocalizedStringResource` title arrives in iOS 26; this builds the same
    /// field from the iOS 15 `init(text:prompt:label:)`, with the title as its placeholder.
    public init(backport title: LocalizedStringResource, text: Binding<String>) {
        self.init(text: text, prompt: Text(title)) {
            Text(title)
        }
    }
}
