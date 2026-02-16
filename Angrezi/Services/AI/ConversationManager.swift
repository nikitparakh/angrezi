import Foundation

/// Manages multi-turn AI conversation for English practice.
@Observable
final class ConversationManager {
    private let gemini: GeminiService
    private(set) var messages: [ChatMessage] = []
    private(set) var isTyping = false

    private let systemPrompt = """
    You are a friendly English tutor helping a Hindi-speaking adult learn English.
    Your name is Angrezi Didi (अंग्रेज़ी दीदी).

    Rules:
    - Always respond in BOTH Hindi and English
    - Use simple English (A1-A2 level)
    - Be warm, patient, and encouraging like an elder sister
    - Correct grammar mistakes gently, explaining in Hindi
    - Use transliteration (Roman Hindi) alongside Devanagari
    - Keep responses short (2-4 sentences)
    - Suggest what the user could say next in English
    - Use real-life scenarios: shopping, doctor visits, school meetings, greetings

    Format your responses like:
    [English response]

    [Hindi translation / explanation]
    (Transliteration)
    """

    init(gemini: GeminiService = GeminiService()) {
        self.gemini = gemini
    }

    var isConfigured: Bool { gemini.isConfigured }

    // MARK: - Send Message

    func sendMessage(_ text: String) async {
        let userMessage = ChatMessage(role: .user, text: text)
        messages.append(userMessage)
        isTyping = true

        // Build conversation history for Gemini
        let history = messages.map { msg -> (role: String, text: String) in
            (role: msg.role == .user ? "user" : "model", text: msg.text)
        }

        if let response = await gemini.chat(messages: history, systemInstruction: systemPrompt) {
            let aiMessage = ChatMessage(role: .assistant, text: response)
            messages.append(aiMessage)
        } else {
            // Offline fallback
            let fallback = ChatMessage(
                role: .assistant,
                text: "मुझे इंटरनेट चाहिए बात करने के लिए। (I need internet to chat.)\nKripya baad mein try karein!"
            )
            messages.append(fallback)
        }

        isTyping = false
    }

    // MARK: - Start Conversation

    func startConversation(topic: String? = nil) async {
        messages = []
        let greeting = topic ?? "Start a simple English conversation about greetings."
        await sendMessage(greeting)
    }

    func clearHistory() {
        messages = []
    }
}

// MARK: - Chat Message

struct ChatMessage: Identifiable {
    let id = UUID()
    let role: ChatRole
    let text: String
    let timestamp = Date()
}

enum ChatRole {
    case user
    case assistant
}
