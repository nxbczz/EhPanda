public import SwiftUI

/// A description of a Liquid Glass material that also renders on iOS 18.
///
/// iOS 26 and later draw the real `Glass`; earlier systems fall back to a system material, so the call sites can
/// keep one spelling (`.regular.tint(...).interactive()`) on every supported system.
public struct BackportGlass: Sendable {
    enum Variant: Sendable {
        case regular
        case clear
    }

    let variant: Variant
    let tintColor: Color?
    let isInteractive: Bool

    public static let regular = Self(variant: .regular, tintColor: nil, isInteractive: false)
    public static let clear = Self(variant: .clear, tintColor: nil, isInteractive: false)

    public func tint(_ color: Color?) -> Self {
        .init(variant: variant, tintColor: color, isInteractive: isInteractive)
    }

    public func interactive(_ isEnabled: Bool = true) -> Self {
        .init(variant: variant, tintColor: tintColor, isInteractive: isEnabled)
    }

    @available(iOS 26.0, *)
    var native: Glass {
        let base: Glass = variant == .regular ? .regular : .clear
        return base
            .tint(tintColor)
            .interactive(isInteractive)
    }

    var fallbackMaterial: Material {
        variant == .regular ? .thinMaterial : .ultraThinMaterial
    }
}

extension View {
    /// `glassEffect(_:in:)` on iOS 26 and later; a material background clipped to `shape` before that.
    @ViewBuilder
    public func backportGlassEffect(_ glass: BackportGlass = .regular, in shape: some Shape = Capsule()) -> some View {
        if #available(iOS 26.0, *) {
            glassEffect(glass.native, in: shape)
        } else {
            background {
                ZStack {
                    shape.fill(glass.fallbackMaterial)
                    if let tintColor = glass.tintColor {
                        shape.fill(tintColor.opacity(0.6))
                    }
                }
            }
        }
    }

    /// The glass button style on iOS 26 and later; the bordered style before that.
    @ViewBuilder
    public func backportGlassButtonStyle(_ glass: BackportGlass = .regular) -> some View {
        if #available(iOS 26.0, *) {
            buttonStyle(.glass(glass.native))
        } else if glass.variant == .clear {
            buttonStyle(.borderless)
        } else {
            buttonStyle(.bordered)
        }
    }

    /// The prominent glass button style on iOS 26 and later; the prominent bordered style before that.
    @ViewBuilder
    public func backportGlassProminentButtonStyle() -> some View {
        if #available(iOS 26.0, *) {
            buttonStyle(.glassProminent)
        } else {
            buttonStyle(.borderedProminent)
        }
    }
}

/// `GlassEffectContainer` on iOS 26 and later; its content unchanged before that.
public struct BackportGlassEffectContainer<Content: View>: View {
    private let spacing: CGFloat?
    private let content: Content

    public init(spacing: CGFloat? = nil, @ViewBuilder content: () -> Content) {
        self.spacing = spacing
        self.content = content()
    }

    public var body: some View {
        if #available(iOS 26.0, *) {
            GlassEffectContainer(spacing: spacing) {
                content
            }
        } else {
            content
        }
    }
}
