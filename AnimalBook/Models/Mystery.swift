import Foundation

/// One hint in the "who am I?" stage. Hints are opened one at a time.
enum MysteryClue: Hashable {
    /// A sentence describing the animal without naming it.
    case riddle(String)
    /// The recorded call.
    case sound
    /// Labelled fact such as where it lives. `label` is a String Catalog key.
    case fact(label: String, text: String)
    /// The animal's outline.
    case silhouette

    static func clues(for animal: Animal) -> [MysteryClue] {
        var clues: [MysteryClue] = [.riddle(animal.hint)]
        if animal.hasCry { clues.append(.sound) }
        clues.append(.fact(label: "사는 곳", text: animal.home))
        clues.append(.silhouette)
        clues.append(.fact(label: "먹는 것", text: animal.food))
        return clues
    }
}

/// A sentence with a blank to fill in, asked after the animal has been revealed.
struct BlankQuestion: Identifiable {
    struct Option: Identifiable, Hashable {
        let id: String
        let emoji: String
        let label: String
    }

    let id: String
    /// Text before the blank.
    let lead: String
    /// Text after the blank (may be empty).
    let tail: String
    let options: [Option]
    let answerID: String
    /// Shown once the blank is filled in correctly.
    let explanation: String

    static func questions(for animal: Animal) -> [BlankQuestion] {
        let korean = AppLanguage.isKorean
        let name = animal.displayName
        let topic = korean ? "\(name)\(AppLanguage.particle(after: name, "은", "는"))" : "The \(name.lowercased())"
        var questions: [BlankQuestion] = []

        // Where does it live?
        let habitats = ([animal.habitat] + Habitat.allCases.filter { $0 != animal.habitat }.shuffled().prefix(3)).shuffled()
        questions.append(BlankQuestion(
            id: "habitat",
            lead: korean ? topic : "\(topic) lives in",
            tail: korean ? "에 살아요." : "",
            options: habitats.map { Option(id: $0.rawValue, emoji: $0.emoji, label: AppLanguage.text($0.title)) },
            answerID: animal.habitat.rawValue,
            explanation: animal.home))

        // What does it eat?
        questions.append(BlankQuestion(
            id: "diet",
            lead: korean ? "\(topic) 주로" : "\(topic) mostly eats",
            tail: korean ? "먹어요." : "",
            options: Diet.allCases.map { Option(id: $0.rawValue, emoji: $0.emoji, label: AppLanguage.text($0.blankLabel)) },
            answerID: animal.diet.rawValue,
            explanation: animal.food))

        // Bigger or smaller than a child? Skipped when it is too close to call.
        if let meters = animal.sizeInMeters, meters > 1.6 || meters < 0.9 {
            questions.append(BlankQuestion(
                id: "size",
                lead: korean ? "\(topic) 일곱 살 어린이보다" : "Next to a seven-year-old, \(topic.lowercased()) is",
                tail: "",
                options: [
                    Option(id: "bigger", emoji: "🐘", label: AppLanguage.text("커요")),
                    Option(id: "smaller", emoji: "🐜", label: AppLanguage.text("작아요")),
                ],
                answerID: meters > 1.2 ? "bigger" : "smaller",
                explanation: animal.size))
        }

        // Which group does it belong to?
        let groups = ([animal.group] + AnimalGroup.allCases.filter { $0 != animal.group }.shuffled().prefix(3)).shuffled()
        questions.append(BlankQuestion(
            id: "group",
            lead: korean ? "\(topic) 어느 무리일까요?" : "Which group is \(topic.lowercased()) in?",
            tail: "",
            options: groups.map { Option(id: $0.rawValue, emoji: $0.emoji, label: AppLanguage.text($0.title)) },
            answerID: animal.group.rawValue,
            explanation: animal.group.summary))

        return questions
    }
}

extension Diet {
    /// Wording that completes "…주로 [ ] 먹어요." String Catalog key.
    var blankLabel: String {
        switch self {
        case .herbivore: return "식물을"
        case .carnivore: return "다른 동물을"
        case .omnivore: return "식물도 동물도"
        }
    }
}
