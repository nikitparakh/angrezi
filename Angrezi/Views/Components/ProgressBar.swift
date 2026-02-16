import SwiftUI

struct ProgressBar: View {
    let progress: Double
    var height: CGFloat = 8
    var backgroundColor: Color = Theme.Colors.surface
    var foregroundColor: Color = Theme.Colors.primary

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: height / 2)
                    .fill(backgroundColor)

                RoundedRectangle(cornerRadius: height / 2)
                    .fill(foregroundColor)
                    .frame(width: geometry.size.width * min(max(progress, 0), 1))
                    .animation(.spring(duration: 0.4), value: progress)
            }
        }
        .frame(height: height)
    }
}

struct CircularProgress: View {
    let progress: Double
    var lineWidth: CGFloat = 6
    var size: CGFloat = 60
    var backgroundColor: Color = Theme.Colors.surface
    var foregroundColor: Color = Theme.Colors.primary

    var body: some View {
        ZStack {
            Circle()
                .stroke(backgroundColor, lineWidth: lineWidth)

            Circle()
                .trim(from: 0, to: min(max(progress, 0), 1))
                .stroke(foregroundColor, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.spring(duration: 0.4), value: progress)
        }
        .frame(width: size, height: size)
    }
}

#Preview {
    VStack(spacing: 24) {
        ProgressBar(progress: 0.65)
        ProgressBar(progress: 0.3, foregroundColor: Theme.Colors.success)
        CircularProgress(progress: 0.7)
        CircularProgress(progress: 0.45, foregroundColor: Theme.Colors.success)
    }
    .padding()
}
