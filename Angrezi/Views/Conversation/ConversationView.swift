import SwiftUI

struct ConversationView: View {
    @State private var conversationManager = ConversationManager()
    @State private var inputText = ""
    @FocusState private var isInputFocused: Bool

    @Environment(AppRouter.self) private var router

    var body: some View {
        VStack(spacing: 0) {
            // Chat messages
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: Theme.Spacing.md) {
                        if conversationManager.messages.isEmpty && !conversationManager.isTyping {
                            emptyState
                        }

                        ForEach(conversationManager.messages) { message in
                            ConversationBubble(message: message)
                                .id(message.id)
                        }

                        if conversationManager.isTyping {
                            TypingIndicator()
                                .id("typing")
                        }
                    }
                    .padding(.horizontal, Theme.Spacing.md)
                    .padding(.vertical, Theme.Spacing.sm)
                }
                .onChange(of: conversationManager.messages.count) { _, _ in
                    withAnimation {
                        if let last = conversationManager.messages.last {
                            proxy.scrollTo(last.id, anchor: .bottom)
                        }
                    }
                }
            }

            Divider()

            // Input bar
            HStack(spacing: Theme.Spacing.sm) {
                TextField("Type in English...", text: $inputText)
                    .font(Theme.Typography.body)
                    .padding(.horizontal, Theme.Spacing.md)
                    .padding(.vertical, Theme.Spacing.sm)
                    .background(
                        RoundedRectangle(cornerRadius: 24)
                            .fill(Theme.Colors.surface)
                    )
                    .focused($isInputFocused)

                Button {
                    sendMessage()
                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.system(size: 36))
                        .foregroundStyle(inputText.isEmpty ? Theme.Colors.textSecondary.opacity(0.3) : Theme.Colors.primary)
                }
                .disabled(inputText.trimmingCharacters(in: .whitespaces).isEmpty || conversationManager.isTyping)
            }
            .padding(.horizontal, Theme.Spacing.md)
            .padding(.vertical, Theme.Spacing.sm)
            .background(Theme.Colors.background)
        }
        .background(Theme.Colors.background)
        .navigationTitle("बातचीत (Chat)")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button("नया विषय: अभिवादन (Greetings)") {
                        startTopic("Let's practice greetings in English.")
                    }
                    Button("नया विषय: खरीदारी (Shopping)") {
                        startTopic("Let's practice shopping conversations.")
                    }
                    Button("नया विषय: डॉक्टर (Doctor)") {
                        startTopic("Let's practice talking to a doctor.")
                    }
                    Button("नया विषय: स्कूल (School)") {
                        startTopic("Let's practice a conversation about school.")
                    }
                    Divider()
                    Button("साफ करें (Clear)", role: .destructive) {
                        conversationManager.clearHistory()
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                        .foregroundStyle(Theme.Colors.primary)
                }
            }
        }
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: Theme.Spacing.lg) {
            Spacer()

            Image(systemName: "bubble.left.and.bubble.right.fill")
                .font(.system(size: 56))
                .foregroundStyle(Theme.Colors.primary.opacity(0.3))

            Text("अंग्रेज़ी दीदी से बात करें!")
                .font(Theme.Typography.title)
                .foregroundStyle(Theme.Colors.textPrimary)

            Text("Chat with Angrezi Didi to practice English")
                .font(Theme.Typography.callout)
                .foregroundStyle(Theme.Colors.textSecondary)

            // Quick start buttons
            VStack(spacing: Theme.Spacing.sm) {
                QuickStartButton(text: "Hello! How are you?") {
                    inputText = "Hello! How are you?"
                    sendMessage()
                }
                QuickStartButton(text: "My name is...") {
                    inputText = "My name is Maa."
                    sendMessage()
                }
                QuickStartButton(text: "I want to learn English") {
                    inputText = "I want to learn English"
                    sendMessage()
                }
            }

            Spacer()
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Actions

    private func sendMessage() {
        let text = inputText.trimmingCharacters(in: .whitespaces)
        guard !text.isEmpty else { return }
        inputText = ""

        Task {
            await conversationManager.sendMessage(text)
        }
    }

    private func startTopic(_ topic: String) {
        Task {
            await conversationManager.startConversation(topic: topic)
        }
    }
}

// MARK: - Conversation Bubble

private struct ConversationBubble: View {
    let message: ChatMessage

    private var isUser: Bool { message.role == .user }

    var body: some View {
        HStack {
            if isUser { Spacer(minLength: 60) }

            VStack(alignment: isUser ? .trailing : .leading, spacing: Theme.Spacing.xs) {
                // Role label
                if !isUser {
                    HStack(spacing: Theme.Spacing.xs) {
                        Image(systemName: "graduationcap.fill")
                            .font(.system(size: 12))
                        Text("अंग्रेज़ी दीदी")
                            .font(.system(size: 11, weight: .medium, design: .rounded))
                    }
                    .foregroundStyle(Theme.Colors.primary)
                }

                Text(message.text)
                    .font(Theme.Typography.body)
                    .foregroundStyle(isUser ? .white : Theme.Colors.textPrimary)
                    .padding(.horizontal, Theme.Spacing.md)
                    .padding(.vertical, Theme.Spacing.sm)
                    .background(
                        RoundedRectangle(cornerRadius: 18)
                            .fill(isUser ? Theme.Colors.primary : Theme.Colors.surface)
                    )
            }

            if !isUser { Spacer(minLength: 60) }
        }
    }
}

// MARK: - Typing Indicator

private struct TypingIndicator: View {
    @State private var dotScale: CGFloat = 0.5

    var body: some View {
        HStack {
            HStack(spacing: 4) {
                ForEach(0..<3, id: \.self) { i in
                    Circle()
                        .fill(Theme.Colors.textSecondary)
                        .frame(width: 8, height: 8)
                        .scaleEffect(dotScale)
                        .animation(
                            .easeInOut(duration: 0.5)
                                .repeatForever()
                                .delay(Double(i) * 0.15),
                            value: dotScale
                        )
                }
            }
            .padding(.horizontal, Theme.Spacing.md)
            .padding(.vertical, Theme.Spacing.sm)
            .background(
                RoundedRectangle(cornerRadius: 18)
                    .fill(Theme.Colors.surface)
            )

            Spacer()
        }
        .onAppear { dotScale = 1.0 }
    }
}

// MARK: - Quick Start Button

private struct QuickStartButton: View {
    let text: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(text)
                .font(Theme.Typography.callout)
                .foregroundStyle(Theme.Colors.primary)
                .padding(.horizontal, Theme.Spacing.md)
                .padding(.vertical, Theme.Spacing.sm)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Theme.Colors.primary.opacity(0.3), lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}
