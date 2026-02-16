import SwiftUI

struct LargeButton: View {
    let title: String
    let subtitle: String?
    let icon: String?
    let style: ButtonVariant
    let action: () -> Void

    enum ButtonVariant {
        case primary
        case secondary
        case success
    }

    init(
        _ title: String,
        subtitle: String? = nil,
        icon: String? = nil,
        style: ButtonVariant = .primary,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
        self.style = style
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                if let icon {
                    Image(systemName: icon)
                        .font(.system(size: 20, weight: .semibold))
                }

                VStack(spacing: 2) {
                    Text(title)
                        .font(.system(size: 17, weight: .semibold, design: .rounded))

                    if let subtitle {
                        Text(subtitle)
                            .font(.system(size: 13, weight: .regular, design: .rounded))
                            .opacity(0.8)
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 52)
            .foregroundStyle(foregroundColor)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay {
                if style == .secondary {
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Theme.Colors.primary, lineWidth: 2)
                }
            }
        }
        .buttonStyle(.plain)
    }

    private var backgroundColor: Color {
        switch style {
        case .primary: Theme.Colors.primary
        case .secondary: .clear
        case .success: Theme.Colors.success
        }
    }

    private var foregroundColor: Color {
        switch style {
        case .primary: .white
        case .secondary: Theme.Colors.primary
        case .success: .white
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        LargeButton("शुरू करें (Start)", icon: "play.fill") {}
        LargeButton("अगला (Next)", style: .secondary) {}
        LargeButton("पूरा हुआ! (Complete)", icon: "checkmark", style: .success) {}
    }
    .padding()
}
