public import UIKit

extension UIScrollView {
    /// Gives the top edge the soft scroll edge effect on iOS 26 and later; earlier systems have no edge effect.
    public func backportUseSoftTopEdgeEffect() {
        if #available(iOS 26.0, *) {
            topEdgeEffect.style = .soft
        }
    }
}
