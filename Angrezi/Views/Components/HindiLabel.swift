import SwiftUI

struct HindiLabel: View {
    let hindi: String
    let english: String
    var style: LabelStyle = .standard

    enum LabelStyle {
        case standard    // Hindi primary, English secondary
        case compact     // Hindi only with English tooltip
        case englishFirst // English primary, Hindi secondary
    }

    var body: some View {
        switch style {
        case .standard:
            VStack(alignment: .leading, spacing: 2) {
                Text(hindi)
                    .font(.system(size: 17, weight: .medium, design: .rounded))
                    .foregroundStyle(Theme.Colors.textPrimary)
                Text(english)
                    .font(.system(size: 14, weight: .regular, design: .rounded))
                    .foregroundStyle(Theme.Colors.textSecondary)
            }

        case .compact:
            Text(hindi)
                .font(.system(size: 17, weight: .medium, design: .rounded))
                .foregroundStyle(Theme.Colors.textPrimary)

        case .englishFirst:
            VStack(alignment: .leading, spacing: 2) {
                Text(english)
                    .font(.system(size: 17, weight: .medium, design: .rounded))
                    .foregroundStyle(Theme.Colors.textPrimary)
                Text(hindi)
                    .font(.system(size: 14, weight: .regular, design: .rounded))
                    .foregroundStyle(Theme.Colors.textSecondary)
            }
        }
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 16) {
        HindiLabel(hindi: "नमस्ते", english: "Hello")
        HindiLabel(hindi: "नमस्ते", english: "Hello", style: .compact)
        HindiLabel(hindi: "नमस्ते", english: "Hello", style: .englishFirst)
    }
    .padding()
}
