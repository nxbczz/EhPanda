public import SwiftUI

extension View {
    /// `scrollPosition(id:anchor:)`, which on systems older than iOS 26 hands the position to `id` only while the
    /// scroll view is at rest: a moving grid then updates the binding, and whatever store it reaches, once per stop
    /// rather than once per row passed. iOS 26 and later bind `id` directly, as the app was designed.
    @ViewBuilder
    public func backportScrollPosition(id: Binding<String?>, anchor: UnitPoint? = nil) -> some View {
        if BackportDevice.prefersReducedEffects {
            modifier(DeferredScrollPosition(committedID: id, anchor: anchor))
        } else {
            scrollPosition(id: id, anchor: anchor)
        }
    }
}

private struct DeferredScrollPosition: ViewModifier {
    @Binding var committedID: String?
    let anchor: UnitPoint?

    /// The position the scroll view itself reports and follows.
    @State private var liveID: String?
    /// The last value written to `committedID`, so its echo is not mistaken for a request to move.
    @State private var lastCommittedID: String?
    @State private var isScrolling = false

    init(committedID: Binding<String?>, anchor: UnitPoint?) {
        _committedID = committedID
        self.anchor = anchor
        _liveID = State(initialValue: committedID.wrappedValue)
        _lastCommittedID = State(initialValue: committedID.wrappedValue)
    }

    func body(content: Content) -> some View {
        content
            .scrollPosition(id: $liveID, anchor: anchor)
            .onScrollPhaseChange { _, phase in
                isScrolling = phase.isScrolling
                if !phase.isScrolling {
                    commit()
                }
            }
            // A position that changes without a scroll, such as the first layout or a rotation, is handed over now.
            .onChange(of: liveID) { _, _ in
                guard !isScrolling else { return }
                commit()
            }
            // A new position from outside, such as a restored anchor, moves the scroll view.
            .onChange(of: committedID) { _, id in
                guard id != lastCommittedID else { return }
                lastCommittedID = id
                liveID = id
            }
    }

    private func commit() {
        guard liveID != committedID else { return }
        lastCommittedID = liveID
        committedID = liveID
    }
}
