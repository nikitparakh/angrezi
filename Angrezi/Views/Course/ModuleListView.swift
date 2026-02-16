import SwiftUI

struct ModuleListView: View {
    let courseId: String
    @Environment(ContentService.self) private var contentService
    @Environment(ProgressService.self) private var progressService
    @State private var viewModel: ModuleListViewModel?

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.Spacing.md) {
                if let vm = viewModel {
                    ForEach(vm.modules) { item in
                        NavigationLink(value: Route.lessonList(courseId: courseId, moduleId: item.id)) {
                            ModuleCardView(
                                module: item.module,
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
        .navigationTitle(viewModel?.courseTitle ?? "")
        .navigationBarTitleDisplayMode(.large)
        .onAppear {
            if viewModel == nil {
                viewModel = ModuleListViewModel(courseId: courseId, contentService: contentService, progressService: progressService)
            }
            viewModel?.loadModules()
        }
    }
}
