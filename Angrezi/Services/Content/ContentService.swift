import Foundation

@Observable
final class ContentService {
    private let cache = ContentCache()
    private(set) var courses: [Course] = []
    private(set) var vocabulary: [VocabularyEntry] = []
    private(set) var grammarRules: [GrammarRule] = []

    func loadAllContent() {
        loadCourses()
        loadVocabulary()
        loadGrammar()
    }

    // MARK: - Courses

    func loadCourses() {
        if let cached: [Course] = cache.get("courses") {
            courses = cached
            return
        }

        do {
            let course = try ContentLoader.load(Course.self, from: "course_a1_01", in: "Content/courses")
            courses = [course]
            cache.set(courses, for: "courses")
        } catch {
            print("Failed to load courses: \(error)")
            courses = []
        }
    }

    func course(byId id: String) -> Course? {
        courses.first { $0.id == id }
    }

    func module(courseId: String, moduleId: String) -> Module? {
        course(byId: courseId)?.modules.first { $0.id == moduleId }
    }

    func lesson(courseId: String, moduleId: String, lessonId: String) -> Lesson? {
        module(courseId: courseId, moduleId: moduleId)?.lessons.first { $0.id == lessonId }
    }

    // MARK: - Vocabulary

    func loadVocabulary() {
        if let cached: [VocabularyEntry] = cache.get("vocabulary") {
            vocabulary = cached
            return
        }

        do {
            let entries = try ContentLoader.loadArray(VocabularyEntry.self, from: "vocabulary_a1", in: "Content/vocabulary")
            vocabulary = entries
            cache.set(vocabulary, for: "vocabulary")
        } catch {
            print("Failed to load vocabulary: \(error)")
            vocabulary = []
        }
    }

    func vocabularyEntry(byId id: String) -> VocabularyEntry? {
        vocabulary.first { $0.id == id }
    }

    func vocabulary(forCategory category: String) -> [VocabularyEntry] {
        vocabulary.filter { $0.categories.contains(category) }
    }

    // MARK: - Grammar

    func loadGrammar() {
        if let cached: [GrammarRule] = cache.get("grammar") {
            grammarRules = cached
            return
        }

        do {
            let rules = try ContentLoader.loadArray(GrammarRule.self, from: "grammar_a1", in: "Content/grammar")
            grammarRules = rules
            cache.set(grammarRules, for: "grammar")
        } catch {
            print("Failed to load grammar: \(error)")
            grammarRules = []
        }
    }
}
