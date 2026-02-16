import SwiftUI

struct ContinueLessonCard: View {
    let lessonTitle: String
    let courseId: String
    let moduleId: String
    let lessonId: String

    var body: some View {
        NavigationLink(value: Route.lessonPlayer(courseId: courseId, moduleId: moduleId, lessonId: lessonId)) {
            HStack(spacing: Theme.Spacing.md) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("जारी रखें")
                        .font(.system(size: 13, weight: .medium, design: .rounded))
                        .foregroundStyle(Theme.Colors.primary)

                    Text(lessonTitle)
                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                        .foregroundStyle(Theme.Colors.textPrimary)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)

                    Text("Continue Learning")
                        .font(.system(size: 13, weight: .regular, design: .rounded))
                        .foregroundStyle(Theme.Colors.textSecondary)
                }

                Spacer()

                ZStack {
                    Circle()
                        .fill(Theme.Colors.primary)
                        .frame(width: 52, height: 52)

                    Image(systemName: "play.fill")
                        .font(.system(size: 20))
                        .foregroundStyle(.white)
                }
            }
            .padding(Theme.Spacing.cardPadding)
            .background(
                LinearGradient(
                    colors: [Theme.Colors.primary.opacity(0.08), Theme.Colors.primary.opacity(0.02)],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius))
            .overlay(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                    .strokeBorder(Theme.Colors.primary.opacity(0.2), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ContinueLessonCard(
        lessonTitle: "नमस्ते और अलविदा",
        courseId: "course_a1_01",
        moduleId: "mod_a1_01_01",
        lessonId: "les_a1_01_01_01"
    )
    .padding()
    .background(Theme.Colors.background)
}
