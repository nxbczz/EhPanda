import SFSafeSymbols
public import SwiftUI

/// The roles of the label-less role buttons iOS 26 introduced.
public enum BackportButtonRole: Sendable {
    case cancel
    case close
    case confirm
}

/// `Button(role:action:)` without a label on iOS 26 and later; before that, a button with the label the system
/// would have drawn for the role.
public struct BackportRoleButton: View {
    private let role: BackportButtonRole
    private let action: @MainActor () -> Void

    public init(role: BackportButtonRole, action: @escaping @MainActor () -> Void) {
        self.role = role
        self.action = action
    }

    public var body: some View {
        if #available(iOS 26.0, *) {
            Button(role: nativeRole, action: action)
        } else {
            switch role {
            case .cancel:
                Button(role: .cancel, action: action) {
                    Text("Cancel", bundle: .module)
                }

            case .close:
                Button(action: action) {
                    Label {
                        Text("Close", bundle: .module)
                    } icon: {
                        Image(systemSymbol: .xmark)
                    }
                }

            case .confirm:
                Button(action: action) {
                    Text("Done", bundle: .module)
                        .fontWeight(.semibold)
                }
            }
        }
    }

    @available(iOS 26.0, *)
    private var nativeRole: ButtonRole {
        switch role {
        case .cancel:
            .cancel

        case .close:
            .close

        case .confirm:
            .confirm
        }
    }
}
