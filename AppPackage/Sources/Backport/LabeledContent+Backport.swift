public import SwiftUI

// The `LabeledContent` initializers taking a `LocalizedStringResource` title arrive in iOS 26; these build the same
// view from the iOS 16 `init(content:label:)`.
extension LabeledContent where Label == Text, Content: View {
    public init(backport title: LocalizedStringResource, @ViewBuilder content: () -> Content) {
        self.init(content: content) {
            Text(title)
        }
    }
}

extension LabeledContent where Label == Text, Content == Text {
    public init(backport title: LocalizedStringResource, value: some StringProtocol) {
        self.init {
            Text(value)
        } label: {
            Text(title)
        }
    }
}
