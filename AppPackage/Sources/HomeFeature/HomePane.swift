import SwiftUI
import UIKit

/// Physical sides of Home's two-pane layout, independent of reading direction.
public enum HomePane: Equatable, Sendable {
    case left
    case right

    var opposite: Self { self == .left ? .right : .left }

    // iOS 18 backport: sheet placements exist only in the iOS 27 SDK; earlier systems center the sheet.
    #if compiler(>=6.4)
    @available(iOS 27.0, *)
    func placement(layoutDirection: LayoutDirection) -> UISheetPresentationController.Placement {
        switch (self, layoutDirection) {
        case (.left, .leftToRight), (.right, .rightToLeft):
            return .leading
        default:
            return .trailing
        }
    }
    #endif
}
