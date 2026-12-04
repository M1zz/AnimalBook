import SwiftUI

/// Top-level split used to organize the taxonomy groups.
enum Backbone: String, CaseIterable, Identifiable {
    case vertebrate
    case invertebrate

    var id: String { rawValue }

    var title: String {
        switch self {
        case .vertebrate: return "등뼈가 있는 동물"
        case .invertebrate: return "등뼈가 없는 동물"
        }
    }
}

/// Taxonomy group ("무리").
enum AnimalGroup: String, CaseIterable, Identifiable {
    case mammal, bird, reptile, amphibian, fish
    case insect, arachnid, crustacean, mollusk

    var id: String { rawValue }

    var title: String {
        switch self {
        case .mammal: return "포유류"
        case .bird: return "새(조류)"
        case .reptile: return "파충류"
        case .amphibian: return "양서류"
        case .fish: return "물고기(어류)"
        case .insect: return "곤충"
        case .arachnid: return "거미 무리"
        case .crustacean: return "게·새우 무리"
        case .mollusk: return "문어·달팽이 무리"
        }
    }

    var emoji: String {
        switch self {
        case .mammal: return "🦁"
        case .bird: return "🐧"
        case .reptile: return "🐢"
        case .amphibian: return "🐸"
        case .fish: return "🐠"
        case .insect: return "🦋"
        case .arachnid: return "🕷️"
        case .crustacean: return "🦀"
        case .mollusk: return "🐙"
        }
    }

    var summary: String {
        switch self {
        case .mammal: return "새끼를 낳아 젖을 먹여 키워요. 몸에 털이 있고 허파로 숨을 쉬어요."
        case .bird: return "깃털과 부리, 날개가 있어요. 단단한 껍데기의 알을 낳아요."
        case .reptile: return "몸이 비늘로 덮여 있어요. 햇볕을 쬐어 몸을 따뜻하게 해요."
        case .amphibian: return "어릴 때는 물속에서, 자라면 땅과 물을 오가며 살아요. 피부가 촉촉해요."
        case .fish: return "물속에 살며 아가미로 숨을 쉬고 지느러미로 헤엄쳐요."
        case .insect: return "몸이 머리·가슴·배 세 부분이고 다리가 여섯 개예요."
        case .arachnid: return "다리가 여덟 개예요. 곤충과 달리 더듬이와 날개가 없어요."
        case .crustacean: return "단단한 껍데기를 입고 있어요. 자랄 때 껍데기를 벗어요."
        case .mollusk: return "몸이 말랑말랑하고 뼈가 없어요. 껍데기가 있는 친구도 있어요."
        }
    }

    var backbone: Backbone {
        switch self {
        case .mammal, .bird, .reptile, .amphibian, .fish: return .vertebrate
        case .insect, .arachnid, .crustacean, .mollusk: return .invertebrate
        }
    }

    var color: Color {
        switch self {
        case .mammal: return Color(red: 0.96, green: 0.64, blue: 0.35)
        case .bird: return Color(red: 0.36, green: 0.75, blue: 0.92)
        case .reptile: return Color(red: 0.48, green: 0.79, blue: 0.31)
        case .amphibian: return Color(red: 0.18, green: 0.77, blue: 0.71)
        case .fish: return Color(red: 0.36, green: 0.53, blue: 1.00)
        case .insect: return Color(red: 1.00, green: 0.82, blue: 0.25)
        case .arachnid: return Color(red: 0.62, green: 0.55, blue: 0.85)
        case .crustacean: return Color(red: 0.95, green: 0.45, blue: 0.40)
        case .mollusk: return Color(red: 0.93, green: 0.50, blue: 0.68)
        }
    }
}

/// Where the animal lives ("사는 곳").
enum Habitat: String, CaseIterable, Identifiable {
    case grassland, forest, ocean, polar, freshwater, desert, neighborhood

    var id: String { rawValue }

    var title: String {
        switch self {
        case .grassland: return "초원"
        case .forest: return "숲과 산"
        case .ocean: return "바다"
        case .polar: return "추운 극지방"
        case .freshwater: return "강과 호수"
        case .desert: return "사막"
        case .neighborhood: return "우리 주변"
        }
    }

    var emoji: String {
        switch self {
        case .grassland: return "🌾"
        case .forest: return "🌳"
        case .ocean: return "🌊"
        case .polar: return "🧊"
        case .freshwater: return "🏞️"
        case .desert: return "🏜️"
        case .neighborhood: return "🏡"
        }
    }

    var summary: String {
        switch self {
        case .grassland: return "풀이 넓게 펼쳐진 들판이에요. 빨리 달리는 동물이 많아요."
        case .forest: return "나무가 많은 곳이에요. 숨을 곳과 먹을 것이 많아요."
        case .ocean: return "짠물이 가득한 넓은 곳이에요. 지구에서 가장 큰 동물도 여기 살아요."
        case .polar: return "눈과 얼음으로 덮인 아주 추운 곳이에요. 두꺼운 털이나 지방으로 추위를 견뎌요."
        case .freshwater: return "짜지 않은 물이 흐르거나 고여 있는 곳이에요."
        case .desert: return "비가 거의 오지 않는 메마른 땅이에요. 물 없이도 오래 버티는 동물이 살아요."
        case .neighborhood: return "마을, 공원, 풀밭처럼 우리 가까이에 있는 곳이에요."
        }
    }

    var color: Color {
        switch self {
        case .grassland: return Color(red: 0.85, green: 0.75, blue: 0.30)
        case .forest: return Color(red: 0.30, green: 0.65, blue: 0.40)
        case .ocean: return Color(red: 0.25, green: 0.55, blue: 0.90)
        case .polar: return Color(red: 0.55, green: 0.80, blue: 0.95)
        case .freshwater: return Color(red: 0.20, green: 0.70, blue: 0.70)
        case .desert: return Color(red: 0.90, green: 0.60, blue: 0.30)
        case .neighborhood: return Color(red: 0.90, green: 0.50, blue: 0.60)
        }
    }
}

/// What the animal eats ("먹이").
enum Diet: String, CaseIterable, Identifiable {
    case herbivore, carnivore, omnivore

    var id: String { rawValue }

    var title: String {
        switch self {
        case .herbivore: return "식물을 먹는 동물"
        case .carnivore: return "다른 동물을 먹는 동물"
        case .omnivore: return "골고루 먹는 동물"
        }
    }

    var shortTitle: String {
        switch self {
        case .herbivore: return "초식"
        case .carnivore: return "육식"
        case .omnivore: return "잡식"
        }
    }

    var emoji: String {
        switch self {
        case .herbivore: return "🌿"
        case .carnivore: return "🍖"
        case .omnivore: return "🍽️"
        }
    }

    var summary: String {
        switch self {
        case .herbivore: return "풀, 나뭇잎, 열매, 꿀 같은 식물을 먹어요. 초식 동물이라고 불러요."
        case .carnivore: return "다른 동물이나 곤충을 잡아먹어요. 육식 동물이라고 불러요."
        case .omnivore: return "식물도 먹고 동물도 먹어요. 잡식 동물이라고 불러요."
        }
    }

    var color: Color {
        switch self {
        case .herbivore: return Color(red: 0.45, green: 0.75, blue: 0.35)
        case .carnivore: return Color(red: 0.90, green: 0.45, blue: 0.35)
        case .omnivore: return Color(red: 0.95, green: 0.70, blue: 0.25)
        }
    }
}

struct Animal: Identifiable, Hashable {
    let id: String
    let emoji: String
    let name: String
    let englishName: String
    let group: AnimalGroup
    let habitat: Habitat
    let diet: Diet
    let home: String
    let food: String
    let size: String
    let hint: String
    let facts: [String]
}
