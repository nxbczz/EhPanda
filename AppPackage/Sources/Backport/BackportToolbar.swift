import SFSafeSymbols
public import SwiftUI

extension ToolbarContent {
    /// Hides the item's shared glass background on iOS 26 and later; earlier toolbars draw no such background.
    public func backportSharedBackgroundHidden() -> some ToolbarContent {
        BackportSharedBackgroundHidden(content: self)
    }
}

private struct BackportSharedBackgroundHidden<Content: ToolbarContent>: ToolbarContent {
    let content: Content

    var body: some ToolbarContent {
        if #available(iOS 26.0, *) {
            content.sharedBackgroundVisibility(.hidden)
        } else {
            content
        }
    }
}

/// A flexible `ToolbarSpacer` on iOS 26 and later; a toolbar item holding a `Spacer` before that.
public struct BackportFlexibleToolbarSpacer: ToolbarContent {
    private let placement: ToolbarItemPlacement

    public init(placement: ToolbarItemPlacement) {
        self.placement = placement
    }

    public var body: some ToolbarContent {
        if #available(iOS 26.0, *) {
            ToolbarSpacer(.flexible, placement: placement)
        } else {
            ToolbarItem(placement: placement) {
                Spacer()
            }
        }
    }
}

/// The iOS 27 `ToolbarOverflowMenu`, which the iOS 26 SDK lacks: a trailing "More" menu holding the same actions.
public struct BackportToolbarOverflowMenu<Content: View>: ToolbarContent {
    private let content: Content

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Menu {
                content
            } label: {
                Label {
                    Text("More", bundle: .module)
                } icon: {
                    Image(systemSymbol: .ellipsisCircle)
                }
            }
        }
    }
}

