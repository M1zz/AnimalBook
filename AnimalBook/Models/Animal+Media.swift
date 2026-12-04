import SwiftUI

extension Animal {
    /// Full photo in the asset catalog.
    var photoName: String { "photo_\(id)" }

    /// The same photo with its background removed, used in scenes and thumbnails.
    var cutoutName: String { "cutout_\(id)" }

    /// Whether a recorded call ships with the app for this animal.
    var hasCry: Bool { MediaCredits.soundIDs.contains(id) }

    /// Korean name when the app runs in Korean, English name otherwise.
    var displayName: String { AppLanguage.isKorean ? name : englishName }

    /// The largest length mentioned in the size text, in meters.
    var sizeInMeters: Double? {
        let pattern = /(\d+(?:\.\d+)?)\s*(cm|mm|m)/
        guard let match = size.matches(of: pattern).last, let value = Double(match.1) else { return nil }
        switch match.2 {
        case "mm": return value / 1000
        case "cm": return value / 100
        default: return value
        }
    }
}

enum AppLanguage {
    static var isKorean: Bool { Bundle.main.preferredLocalizations.first?.hasPrefix("ko") ?? true }

    /// Looks up a Korean source string in the String Catalog.
    static func text(_ key: String) -> String {
        String(localized: String.LocalizationValue(key))
    }

    /// Picks the Korean particle that fits the word's last syllable, e.g. ("은", "는").
    static func particle(after word: String, _ withFinalConsonant: String, _ withoutFinalConsonant: String) -> String {
        guard let scalar = word.unicodeScalars.last, (0xAC00...0xD7A3).contains(scalar.value) else { return withoutFinalConsonant }
        return (scalar.value - 0xAC00) % 28 == 0 ? withoutFinalConsonant : withFinalConsonant
    }
}

extension Habitat {
    var localizedTitle: LocalizedStringKey { LocalizedStringKey(title) }
}
