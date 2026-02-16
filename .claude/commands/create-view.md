Create a new SwiftUI View + ViewModel following Angrezi project patterns.

Argument: $ARGUMENTS (the view name, e.g., "ProfileView")

Steps:
1. Create `Views/<appropriate-folder>/$ARGUMENTS.swift` with:
   - SwiftUI import
   - @Environment for dependencies
   - Body with placeholder content
   - Preview provider
   - SF Rounded typography, 48pt touch targets, bilingual labels
2. Create `ViewModels/<ViewName>ViewModel.swift` with:
   - @Observable class
   - Relevant service dependencies
   - Computed properties and methods
3. Register the view's route in `Navigation/Route.swift` if needed
