import Foundation

/// Remembers which question marks the child has solved, and with how many stars. Persisted in UserDefaults.
final class ProgressStore: ObservableObject {
    private static let storageKey = "solvedStars"

    /// Animal id → best star count (1...3).
    @Published private(set) var stars: [String: Int]

    init() {
        stars = (UserDefaults.standard.dictionary(forKey: ProgressStore.storageKey) as? [String: Int]) ?? [:]
    }

    var solvedCount: Int {
        AnimalData.all.filter { stars[$0.id] != nil }.count
    }

    func isSolved(_ animal: Animal) -> Bool {
        stars[animal.id] != nil
    }

    func stars(for animal: Animal) -> Int {
        stars[animal.id] ?? 0
    }

    /// Records a solved question mark, keeping the best result.
    func solve(_ animal: Animal, stars earned: Int) {
        guard earned > stars[animal.id] ?? 0 else { return }
        stars[animal.id] = earned
        UserDefaults.standard.set(stars, forKey: ProgressStore.storageKey)
    }
}
