import SwiftUI
import SwiftData

struct SettingsView: View {
    @Environment(ProgressService.self) private var progressService
    @Environment(\.dismiss) private var dismiss

    @State private var profile: UserProfile?
    @State private var notificationsEnabled: Bool = UserDefaults.standard.bool(forKey: "notificationsEnabled")
    @State private var autoPlayAudio: Bool = UserDefaults.standard.bool(forKey: "autoPlayAudio")
    @State private var newWordsPerDay: Int = UserDefaults.standard.integer(forKey: "newWordsPerDay").clamped(to: 3...20, default: AppConfig.maxNewVocabPerDay)
    @State private var showingAbout: Bool = false

    var body: some View {
        List {
            profileSection
            audioSection
            learningSection
            appSection
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(Theme.Colors.background)
        .navigationTitle("सेटिंग्स (Settings)")
        .navigationBarTitleDisplayMode(.large)
        .onAppear {
            profile = progressService.getOrCreateProfile()
        }
        .sheet(isPresented: $showingAbout) {
            AboutSheet()
        }
    }

    // MARK: - Profile Section

    private var profileSection: some View {
        Section {
            // Name display
            if let profile {
                HStack(spacing: Theme.Spacing.md) {
                    ZStack {
                        Circle()
                            .fill(Theme.Colors.primary.opacity(0.15))
                            .frame(width: 48, height: 48)

                        Image(systemName: "person.fill")
                            .font(.system(size: 22))
                            .foregroundStyle(Theme.Colors.primary)
                    }

                    VStack(alignment: .leading, spacing: 2) {
                        Text(profile.displayName.isEmpty ? "सीखने वाला" : profile.displayName)
                            .font(Theme.Typography.headline)
                            .foregroundStyle(Theme.Colors.textPrimary)

                        Text("XP: \(profile.totalXP)")
                            .font(Theme.Typography.caption)
                            .foregroundStyle(Theme.Colors.textSecondary)
                    }

                    Spacer()

                    NavigationLink(value: Route.profile) {
                        Image(systemName: "chevron.right")
                            .foregroundStyle(Theme.Colors.textSecondary)
                    }
                }
                .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
            }

            // Script preference toggle
            if let profile {
                HStack(spacing: Theme.Spacing.md) {
                    settingIcon("character.book.closed.fill", color: Theme.Colors.primary)

                    VStack(alignment: .leading, spacing: 2) {
                        Text("लिपि (Script)")
                            .font(Theme.Typography.body)
                            .foregroundStyle(Theme.Colors.textPrimary)
                        Text(profile.preferredScript == .roman ? "Roman (English letters)" : "देवनागरी (Devanagari)")
                            .font(Theme.Typography.caption)
                            .foregroundStyle(Theme.Colors.textSecondary)
                    }

                    Spacer()

                    Picker("", selection: Binding(
                        get: { profile.preferredScript },
                        set: { newValue in
                            profile.preferredScript = newValue
                        }
                    )) {
                        Text("Roman").tag(ScriptPreference.roman)
                        Text("देवनागरी").tag(ScriptPreference.devanagari)
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 180)
                }
                .frame(minHeight: 48)
                .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
            }

            // Font size
            if let profile {
                HStack(spacing: Theme.Spacing.md) {
                    settingIcon("textformat.size", color: Theme.Colors.secondary)

                    VStack(alignment: .leading, spacing: 2) {
                        Text("अक्षर आकार (Font Size)")
                            .font(Theme.Typography.body)
                            .foregroundStyle(Theme.Colors.textPrimary)
                    }

                    Spacer()

                    Picker("", selection: Binding(
                        get: { profile.fontSize },
                        set: { newValue in
                            profile.fontSize = newValue
                        }
                    )) {
                        Text("A").tag(FontSize.standard)
                        Text("A").font(.system(size: 18)).tag(FontSize.large)
                        Text("A").font(.system(size: 22)).tag(FontSize.extraLarge)
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 160)
                }
                .frame(minHeight: 48)
                .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
            }
        } header: {
            sectionHeader(hindi: "प्रोफ़ाइल", english: "Profile")
        }
    }

    // MARK: - Audio Section

    private var audioSection: some View {
        Section {
            // Speed picker
            if let profile {
                HStack(spacing: Theme.Spacing.md) {
                    settingIcon("speaker.wave.2.fill", color: Theme.Colors.warning)

                    VStack(alignment: .leading, spacing: 2) {
                        Text("बोलने की गति (Speech Speed)")
                            .font(Theme.Typography.body)
                            .foregroundStyle(Theme.Colors.textPrimary)
                    }

                    Spacer()

                    Picker("", selection: Binding(
                        get: { profile.audioSpeed },
                        set: { newValue in
                            profile.audioSpeed = newValue
                        }
                    )) {
                        Text("0.5x").tag(0.5)
                        Text("0.75x").tag(0.75)
                        Text("1x").tag(1.0)
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 180)
                }
                .frame(minHeight: 48)
                .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
            }

            // Auto-play toggle
            HStack(spacing: Theme.Spacing.md) {
                settingIcon("play.circle.fill", color: Theme.Colors.success)

                Text("ऑटो-प्ले (Auto-play Audio)")
                    .font(Theme.Typography.body)
                    .foregroundStyle(Theme.Colors.textPrimary)

                Spacer()

                Toggle("", isOn: $autoPlayAudio)
                    .tint(Theme.Colors.primary)
                    .onChange(of: autoPlayAudio) { _, newValue in
                        UserDefaults.standard.set(newValue, forKey: "autoPlayAudio")
                    }
            }
            .frame(minHeight: 48)
            .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
        } header: {
            sectionHeader(hindi: "ऑडियो", english: "Audio")
        }
    }

    // MARK: - Learning Section

    private var learningSection: some View {
        Section {
            // Daily goal
            if let profile {
                VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                    HStack(spacing: Theme.Spacing.md) {
                        settingIcon("target", color: Theme.Colors.primary)

                        Text("दैनिक लक्ष्य (Daily Goal)")
                            .font(Theme.Typography.body)
                            .foregroundStyle(Theme.Colors.textPrimary)

                        Spacer()

                        Text("\(profile.dailyGoalMinutes) मिनट")
                            .font(Theme.Typography.callout)
                            .foregroundStyle(Theme.Colors.primary)
                            .fontWeight(.semibold)
                    }

                    HStack(spacing: Theme.Spacing.sm) {
                        ForEach([5, 10, 15], id: \.self) { minutes in
                            Button {
                                profile.dailyGoalMinutes = minutes
                            } label: {
                                Text("\(minutes) min")
                                    .font(Theme.Typography.callout)
                                    .fontWeight(.medium)
                                    .foregroundStyle(
                                        profile.dailyGoalMinutes == minutes
                                            ? .white
                                            : Theme.Colors.textPrimary
                                    )
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 48)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(
                                                profile.dailyGoalMinutes == minutes
                                                    ? Theme.Colors.primary
                                                    : Theme.Colors.background
                                            )
                                    )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
            }

            // New words per day
            VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                HStack(spacing: Theme.Spacing.md) {
                    settingIcon("text.badge.plus", color: Theme.Colors.success)

                    Text("नए शब्द प्रतिदिन (New Words/Day)")
                        .font(Theme.Typography.body)
                        .foregroundStyle(Theme.Colors.textPrimary)

                    Spacer()

                    Text("\(newWordsPerDay)")
                        .font(Theme.Typography.callout)
                        .foregroundStyle(Theme.Colors.success)
                        .fontWeight(.semibold)
                }

                Stepper(
                    value: $newWordsPerDay,
                    in: 3...20,
                    step: 1
                ) {
                    HStack {
                        Text("3")
                            .font(Theme.Typography.caption)
                            .foregroundStyle(Theme.Colors.textSecondary)
                        ProgressBar(
                            progress: Double(newWordsPerDay - 3) / 17.0,
                            height: 6,
                            backgroundColor: Theme.Colors.background,
                            foregroundColor: Theme.Colors.success
                        )
                        Text("20")
                            .font(Theme.Typography.caption)
                            .foregroundStyle(Theme.Colors.textSecondary)
                    }
                }
                .onChange(of: newWordsPerDay) { _, newValue in
                    UserDefaults.standard.set(newValue, forKey: "newWordsPerDay")
                }
            }
            .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
        } header: {
            sectionHeader(hindi: "सीखना", english: "Learning")
        }
    }

    // MARK: - App Section

    private var appSection: some View {
        Section {
            // Notifications toggle
            HStack(spacing: Theme.Spacing.md) {
                settingIcon("bell.fill", color: Theme.Colors.warning)

                Text("सूचनाएं (Notifications)")
                    .font(Theme.Typography.body)
                    .foregroundStyle(Theme.Colors.textPrimary)

                Spacer()

                Toggle("", isOn: $notificationsEnabled)
                    .tint(Theme.Colors.primary)
                    .onChange(of: notificationsEnabled) { _, newValue in
                        UserDefaults.standard.set(newValue, forKey: "notificationsEnabled")
                    }
            }
            .frame(minHeight: 48)
            .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))

            // About button
            Button {
                showingAbout = true
            } label: {
                HStack(spacing: Theme.Spacing.md) {
                    settingIcon("info.circle.fill", color: Theme.Colors.textSecondary)

                    Text("ऐप के बारे में (About)")
                        .font(Theme.Typography.body)
                        .foregroundStyle(Theme.Colors.textPrimary)

                    Spacer()

                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(Theme.Colors.textSecondary)
                }
            }
            .frame(minHeight: 48)
            .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
        } header: {
            sectionHeader(hindi: "ऐप", english: "App")
        } footer: {
            Text("Angrezi v1.0 -- Made with love for Hindi speakers")
                .font(Theme.Typography.caption)
                .foregroundStyle(Theme.Colors.textSecondary)
                .frame(maxWidth: .infinity)
                .padding(.top, Theme.Spacing.md)
        }
    }

    // MARK: - Helpers

    private func settingIcon(_ name: String, color: Color) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(color.opacity(0.15))
                .frame(width: 36, height: 36)

            Image(systemName: name)
                .font(.system(size: 16))
                .foregroundStyle(color)
        }
    }

    private func sectionHeader(hindi: String, english: String) -> some View {
        Text("\(hindi) (\(english))")
            .font(.system(size: 14, weight: .semibold, design: .rounded))
            .foregroundStyle(Theme.Colors.textSecondary)
            .textCase(nil)
    }
}

// MARK: - About Sheet

private struct AboutSheet: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Theme.Spacing.xl) {
                    Spacer(minLength: Theme.Spacing.lg)

                    // App icon
                    ZStack {
                        RoundedRectangle(cornerRadius: 24)
                            .fill(
                                LinearGradient(
                                    colors: [Theme.Colors.primary, Theme.Colors.primary.opacity(0.7)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 100, height: 100)

                        Text("A")
                            .font(.system(size: 48, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                    }

                    VStack(spacing: Theme.Spacing.xs) {
                        Text("Angrezi")
                            .font(Theme.Typography.largeTitle)
                            .foregroundStyle(Theme.Colors.textPrimary)

                        Text("अंग्रेज़ी सीखो, आसानी से")
                            .font(Theme.Typography.callout)
                            .foregroundStyle(Theme.Colors.textSecondary)

                        Text("Learn English, the easy way")
                            .font(Theme.Typography.caption)
                            .foregroundStyle(Theme.Colors.textSecondary)
                    }

                    VStack(alignment: .leading, spacing: Theme.Spacing.md) {
                        aboutRow(icon: "book.fill", text: "हिंदी बोलने वालों के लिए बनाया गया (Built for Hindi speakers)")
                        aboutRow(icon: "mic.fill", text: "AI-powered बातचीत अभ्यास (AI conversation practice)")
                        aboutRow(icon: "brain.head.profile", text: "स्मार्ट दोहराव प्रणाली (Spaced repetition system)")
                        aboutRow(icon: "speaker.wave.2.fill", text: "उच्चारण अभ्यास (Pronunciation practice)")
                    }
                    .padding(.horizontal, Theme.Layout.screenPadding)

                    Text("Version 1.0")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(Theme.Colors.textSecondary)

                    Spacer(minLength: Theme.Spacing.lg)
                }
            }
            .background(Theme.Colors.background)
            .navigationTitle("ऐप के बारे में (About)")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("बंद करें") {
                        dismiss()
                    }
                    .font(Theme.Typography.callout)
                    .foregroundStyle(Theme.Colors.primary)
                }
            }
        }
    }

    private func aboutRow(icon: String, text: String) -> some View {
        HStack(alignment: .top, spacing: Theme.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundStyle(Theme.Colors.primary)
                .frame(width: 28)

            Text(text)
                .font(Theme.Typography.callout)
                .foregroundStyle(Theme.Colors.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

// MARK: - Int Clamping Helper

private extension Int {
    func clamped(to range: ClosedRange<Int>, default defaultValue: Int) -> Int {
        if self == 0 { return defaultValue }
        return Swift.min(Swift.max(self, range.lowerBound), range.upperBound)
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}
