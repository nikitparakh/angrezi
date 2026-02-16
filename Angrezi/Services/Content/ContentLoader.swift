import Foundation

enum ContentLoadError: Error, LocalizedError {
    case fileNotFound(String)
    case decodingFailed(String, Error)

    var errorDescription: String? {
        switch self {
        case .fileNotFound(let name):
            "Content file not found: \(name)"
        case .decodingFailed(let name, let error):
            "Failed to decode \(name): \(error.localizedDescription)"
        }
    }
}

enum ContentLoader {
    private static let decoder = JSONDecoder()

    static func load<T: Decodable>(_ type: T.Type, from filename: String, in subdirectory: String? = nil) throws -> T {
        guard let url = Bundle.main.url(
            forResource: filename,
            withExtension: "json",
            subdirectory: subdirectory
        ) else {
            throw ContentLoadError.fileNotFound(filename)
        }

        do {
            let data = try Data(contentsOf: url)
            return try decoder.decode(T.self, from: data)
        } catch let error as DecodingError {
            throw ContentLoadError.decodingFailed(filename, error)
        }
    }

    static func loadArray<T: Decodable>(_ type: T.Type, from filename: String, in subdirectory: String? = nil) throws -> [T] {
        try load([T].self, from: filename, in: subdirectory)
    }
}
