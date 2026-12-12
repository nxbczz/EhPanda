public import SwiftUI

extension ToolbarContent {
    /// Hides the item's shared glass background on iOS 26 and later; earlier toolbars draw no such background.
    @ToolbarContentBuilder
    public func backportSharedBackgroundHidden() -> some ToolbarContent {
        if #available(iOS 26.0, *) {
            sharedBackgroundVisibility(.hidden)
        } else {
            self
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
