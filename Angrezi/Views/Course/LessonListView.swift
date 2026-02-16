import SwiftUI

struct LessonListView: View {
    let courseId: String
    let moduleId: String
    @Environment(ContentService.self) private var contentService
    @Environment(ProgressService.self) private var progressService
    @State private var viewModel: LessonListViewModel?

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.Spacing.sm) {
                if let vm = viewModel {
                    ForEach(vm.lessons) { item in
                        NavigationLink(value: Route.lessonPlayer(courseId: courseId, moduleId: moduleId, lessonId: item.id)) {
                            LessonCardView(
                                lesson: item.lesson,
                                isCompleted: item.isCompleted,
                                bestScore: item.bestScore,
                                isAvailable: item.isAvailable
                            )
                        }
                        .buttonStyle(.plain)
                        .disabled(!item.isAvailable)
                    }
                }
            }
            .padding(Theme.Spacing.screenPadding)
        }
        .background(Theme.Colors.background)
        .navigationTitle(viewModel?.moduleTitle ?? "")
        .navigationBarTitleDisplayMode(.large)
        .onAppear {
            if viewModel == nil {
                viewModel = LessonListViewModel(courseId: courseId, moduleId: moduleId, contentService: contentService, progressService: progressService)
            }
            viewModel?.loadLessons()
        }
    }
}
