import Backport
public import SwiftUI

/// Keeps dismissal beside the sheet's title, including when other tools use a vertical bar.
public struct SheetCloseToolbar: ToolbarContent {
    @Environment(\.dismiss) private var dismiss

    public init() {}

    public var body: some ToolbarContent {
        // iOS 18 backport: `axisBehavior` exists only in the iOS 27.1 SDK.
        #if compiler(>=6.4)
        if #available(iOS 27.1, *) {
            closeItem.axisBehavior(.horizontalOnly)
        } else {
            closeItem
        }
        #else
        closeItem
        #endif
    }

    private var closeItem: some ToolbarContent {
        ToolbarItem(placement: .topBarLeading) {
            BackportRoleButton(role: .close, action: dismiss.callAsFunction)
        }
    }
}
