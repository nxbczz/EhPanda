public import SwiftUI

/// The scroll edge effect styles, spelled so they exist on iOS 18 too.
public enum BackportScrollEdgeEffectStyle: Sendable {
    case automatic
    case soft
    case hard

    @available(iOS 26.0, *)
    var native: ScrollEdgeEffectStyle {
        switch self {
        case .automatic:
            .automatic

        case .soft:
            .soft

        case .hard:
            .hard
        }
    }
}

extension View {
    /// `scrollEdgeEffectStyle(_:for:)` on iOS 26 and later; nothing before that, where scroll views have no edge
    /// effect to style.
    @ViewBuilder
    public func backportScrollEdgeEffectStyle(
        _ style: BackportScrollEdgeEffectStyle?, for edges: Edge.Set
    ) -> some View {
        if #available(iOS 26.0, *) {
            scrollEdgeEffectStyle(style?.native, for: edges)
        } else {
            self
        }
    }

    /// `scrollEdgeEffectHidden(_:for:)` on iOS 26 and later; nothing before that.
    @ViewBuilder
    public func backportScrollEdgeEffectHidden(_ hidden: Bool = true, for edges: Edge.Set = .all) -> some View {
        if #available(iOS 26.0, *) {
            scrollEdgeEffectHidden(hidden, for: edges)
        } else {
            self
        }
    }

    /// `safeAreaBar(edge:alignment:spacing:content:)` on iOS 26 and later; before that, a safe area inset whose
    /// content sits on the bar material, so scrolled content does not show through the controls.
    @ViewBuilder
    public func backportSafeAreaBar(
        edge: VerticalEdge,
        alignment: HorizontalAlignment = .center,
        spacing: CGFloat? = nil,
        @ViewBuilder content: () -> some View
    ) -> some View {
        if #available(iOS 26.0, *) {
            safeAreaBar(edge: edge, alignment: alignment, spacing: spacing, content: content)
        } else {
            safeAreaInset(edge: edge, alignment: alignment, spacing: spacing) {
                content()
                    .frame(maxWidth: .infinity)
                    .background(.bar)
            }
        }
    }

    /// A `safeAreaBar` that exists only to drive the iOS 26 scroll edge effect; nothing before that, where there is no
    /// edge effect for an invisible bar to drive.
    @ViewBuilder
    public func backportEdgeEffectSafeAreaBar(
        edge: VerticalEdge,
        spacing: CGFloat? = nil,
        @ViewBuilder content: () -> some View
    ) -> some View {
        if #available(iOS 26.0, *) {
            safeAreaBar(edge: edge, spacing: spacing, content: content)
        } else {
            self
        }
    }

    /// `labelIconToTitleSpacing(_:)` on iOS 26 and later; the system spacing before that.
    @ViewBuilder
    public func backportLabelIconToTitleSpacing(_ spacing: CGFloat) -> some View {
        if #available(iOS 26.0, *) {
            labelIconToTitleSpacing(spacing)
        } else {
            self
        }
    }

    /// `navigationSubtitle(_:)` on iOS 26 and later; no subtitle before that.
    @ViewBuilder
    public func backportNavigationSubtitle(_ subtitle: String) -> some View {
        if #available(iOS 26.0, *) {
            navigationSubtitle(subtitle)
        } else {
            self
        }
    }

    /// `labelReservedIconWidth(_:)` on iOS 26 and later; a frame of that width before that.
    @ViewBuilder
    public func backportLabelReservedIconWidth(_ width: CGFloat) -> some View {
        if #available(iOS 26.0, *) {
            labelReservedIconWidth(width)
        } else {
            frame(minWidth: width)
        }
    }

    /// `compositingGroup()` on iOS 26 and later only. Before that the view is clipped without first being flattened
    /// offscreen, which keeps the same shape while saving older devices an offscreen pass per scrolling cell.
    @ViewBuilder
    public func backportCompositingGroupOnModernSystems() -> some View {
        if #available(iOS 26.0, *) {
            compositingGroup()
        } else {
            self
        }
    }
}
