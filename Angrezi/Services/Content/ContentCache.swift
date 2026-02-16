import Foundation

final class ContentCache {
    private let cache = NSCache<NSString, CacheEntry>()

    init(countLimit: Int = 50) {
        cache.countLimit = countLimit
    }

    func get<T>(_ key: String) -> T? {
        guard let entry = cache.object(forKey: key as NSString) else { return nil }
        return entry.value as? T
    }

    func set<T>(_ value: T, for key: String) {
        let entry = CacheEntry(value: value)
        cache.setObject(entry, forKey: key as NSString)
    }

    func remove(_ key: String) {
        cache.removeObject(forKey: key as NSString)
    }

    func removeAll() {
        cache.removeAllObjects()
    }
}

private final class CacheEntry: NSObject {
    let value: Any

    init(value: Any) {
        self.value = value
    }
}
