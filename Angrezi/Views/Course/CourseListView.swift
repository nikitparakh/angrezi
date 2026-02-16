import SwiftUI

struct CourseListView: View {
    @Environment(ContentService.self) private var contentService
    @Environment(ProgressService.self) private var progressService
    @State private var viewModel: CourseListViewModel?

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.Spacing.md) {
                // Header
                VStack(alignment: .leading, spacing: 4) {
                    Text("सीखो")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundStyle(Theme.Colors.textPrimary)
                    Text("Learn English Step by Step")
                        .font(.system(size: 15, weight: .regular, design: .rounded))
                        .foregroundStyle(Theme.Colors.textSecondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom, Theme.Spacing.sm)

                if let vm = viewModel {
                    ForEach(vm.courses) { item in
                        NavigationLink(value: Route.moduleList(courseId: item.id)) {
                            CourseCardView(
                                course: item.course,
                                isUnlocked: item.isUnlocked,
                                completionPercentage: item.completionPercentage
                            )
                        }
                        .buttonStyle(.plain)
                        .disabled(!item.isUnlocked)
                    }
                }
            }
            .padding(Theme.Spacing.screenPadding)
        }
        .background(Theme.Colors.background)
        .onAppear {
            if viewModel == nil {
                viewModel = CourseListViewModel(contentService: contentService, progressService: progressService)
            }
            viewModel?.loadCourses()
        }
    }
}
