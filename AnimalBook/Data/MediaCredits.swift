// Generated from Wikimedia Commons metadata. Photos were resized and their backgrounds removed for cutouts;
// sounds were trimmed and normalized.
import Foundation

struct MediaCredit: Identifiable {
    enum Kind { case photo, sound }
    let animalID: String
    let kind: Kind
    let author: String
    let license: String
    let source: String
    let note: String
    var id: String { "\(animalID)-\(kind)" }
}

enum MediaCredits {
    static let all: [MediaCredit] = [
        MediaCredit(animalID: "lion", kind: .photo, author: "Giles Laurent", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:020_The_lion_king_Snyggve_in_the_Serengeti_National_Park_Photo_by_Giles_Laurent.jpg", note: ""),
        MediaCredit(animalID: "elephant", kind: .photo, author: "Giles Laurent", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:178_Male_African_bush_elephant_in_Etosha_National_Park_Photo_by_Giles_Laurent.jpg", note: ""),
        MediaCredit(animalID: "giraffe", kind: .photo, author: "Charles J. Sharp", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:Angolan_giraffe_(Giraffa_camelopardalis_angolensis)_males.jpg", note: ""),
        MediaCredit(animalID: "kangaroo", kind: .photo, author: "Charles J. Sharp", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:Kangaroo_Island_Western_grey_kangaroo_(Macropus_fuliginosus_fuliginosus)_male.jpg", note: ""),
        MediaCredit(animalID: "tiger", kind: .photo, author: "Charles J. Sharp", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:Bengal_tiger_(Panthera_tigris_tigris)_female_3_crop.jpg", note: ""),
        MediaCredit(animalID: "panda", kind: .photo, author: "J. Patrick Fischer", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:Grosser_Panda.JPG", note: ""),
        MediaCredit(animalID: "bat", kind: .photo, author: "Giles Laurent", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:047_Indian_flying_fox_in_Keoladeo_National_Park_Photo_by_Giles_Laurent.jpg", note: ""),
        MediaCredit(animalID: "chipmunk", kind: .photo, author: "AndiW", license: "Public domain", source: "https://commons.wikimedia.org/wiki/File:Streifenhoernchen.jpg", note: ""),
        MediaCredit(animalID: "whale", kind: .photo, author: "NOAA Fisheries", license: "Public domain", source: "https://commons.wikimedia.org/wiki/File:Blue_Whale_001_noaa_body_color.jpg", note: ""),
        MediaCredit(animalID: "dolphin", kind: .photo, author: "NASA", license: "Public domain", source: "https://commons.wikimedia.org/wiki/File:Tursiops_truncatus_01-cropped.jpg", note: ""),
        MediaCredit(animalID: "polarbear", kind: .photo, author: "Alan Wilson", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:Polar_Bear_-_Alaska.jpg", note: ""),
        MediaCredit(animalID: "seal", kind: .photo, author: "Charles J. Sharp", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:Common_seal_(Phoca_vitulina)_2.jpg", note: ""),
        MediaCredit(animalID: "otter", kind: .photo, author: "Bernard Landgraf", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:Fischotter,_Lutra_Lutra.JPG", note: ""),
        MediaCredit(animalID: "camel", kind: .photo, author: "Florian Prischl", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:Camelus_dromedarius_in_Nuweiba.jpg", note: ""),
        MediaCredit(animalID: "penguin", kind: .photo, author: "Ian Duffy", license: "CC BY 2.0", source: "https://commons.wikimedia.org/wiki/File:Aptenodytes_forsteri_-Snow_Hill_Island,_Antarctica_-adults_and_juvenile-8.jpg", note: ""),
        MediaCredit(animalID: "owl", kind: .photo, author: "Jyrki Salmi", license: "CC BY-SA 2.0", source: "https://commons.wikimedia.org/wiki/File:Strix_uralensis,_Kotka,_Finland_1.jpg", note: ""),
        MediaCredit(animalID: "eagle", kind: .photo, author: "Andy Morffew", license: "CC BY 2.0", source: "https://commons.wikimedia.org/wiki/File:Bald_eagle_about_to_fly_in_Alaska_(2016).jpg", note: ""),
        MediaCredit(animalID: "parrot", kind: .photo, author: "Charles J. Sharp", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:Scarlet_macaw_(Ara_macao_cyanopterus)_Copan.jpg", note: ""),
        MediaCredit(animalID: "flamingo", kind: .photo, author: "JeffreyGammon", license: "CC BY 4.0", source: "https://commons.wikimedia.org/wiki/File:American_Flamingo_JG.jpg", note: ""),
        MediaCredit(animalID: "duck", kind: .photo, author: "Richard Bartz", license: "CC BY-SA 2.5", source: "https://commons.wikimedia.org/wiki/File:Anas_platyrhynchos_male_female_quadrat.jpg", note: ""),
        MediaCredit(animalID: "sparrow", kind: .photo, author: "Laitche", license: "Public domain", source: "https://commons.wikimedia.org/wiki/File:Tree_Sparrow_August_2007_Osaka_Japan.jpg", note: ""),
        MediaCredit(animalID: "turtle", kind: .photo, author: "Charles J. Sharp", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:Green_sea_turtle_(Chelonia_mydas)_Moorea.jpg", note: ""),
        MediaCredit(animalID: "crocodile", kind: .photo, author: "Dewet", license: "CC BY-SA 2.0", source: "https://commons.wikimedia.org/wiki/File:NileCrocodile.jpg", note: ""),
        MediaCredit(animalID: "chameleon", kind: .photo, author: "Charles J. Sharp", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:Panther_chameleon_(Furcifer_pardalis)_male_Nosy_Be.jpg", note: ""),
        MediaCredit(animalID: "snake", kind: .photo, author: "Charles J. Sharp", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:Grass_snake_(Natrix_natrix)_Pieniny.jpg", note: ""),
        MediaCredit(animalID: "frog", kind: .photo, author: "Stijn99", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:European_tree_frog_(Hyla_arborea)_on_hemp-agrimony_(Eupatorium_cannabinum).jpg", note: ""),
        MediaCredit(animalID: "shark", kind: .photo, author: "Terry Goss", license: "CC BY 2.5", source: "https://commons.wikimedia.org/wiki/File:White_shark.jpg", note: ""),
        MediaCredit(animalID: "clownfish", kind: .photo, author: "Ritiks", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:Clown_fish_in_the_Andaman_Coral_Reef.jpg", note: ""),
        MediaCredit(animalID: "pufferfish", kind: .photo, author: "Paul Kli", license: "CC BY-SA 2.0", source: "https://commons.wikimedia.org/wiki/File:Arothron_nigropunctatus_(26455331130).jpg", note: ""),
        MediaCredit(animalID: "butterfly", kind: .photo, author: "Peellden", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:Papilio_xuthus_20130804.jpg", note: ""),
        MediaCredit(animalID: "bee", kind: .photo, author: "Andreas Trepte", license: "CC BY-SA 2.5", source: "https://commons.wikimedia.org/wiki/File:Apis_mellifera_Western_honey_bee.jpg", note: ""),
        MediaCredit(animalID: "ant", kind: .photo, author: "Katja Schulz", license: "CC BY 2.0", source: "https://commons.wikimedia.org/wiki/File:Black_Garden_Ant_tending_Citrus_Mealybug_(16063538972).jpg", note: ""),
        MediaCredit(animalID: "ladybug", kind: .photo, author: "Dominik Stodulski", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:7-Spotted-Ladybug-Coccinella-septempunctata-sq1.jpg", note: ""),
        MediaCredit(animalID: "spider", kind: .photo, author: "Didier Descouens", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:Araneus_diadematus_MHNT_Femelle_Fronton.jpg", note: ""),
        MediaCredit(animalID: "scorpion", kind: .photo, author: "Rosa Pineda", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:Female_Emperor_Scorpion.jpg", note: ""),
        MediaCredit(animalID: "crab", kind: .photo, author: "Nosferattus", license: "CC0", source: "https://commons.wikimedia.org/wiki/File:Sally_Lightfoot_Crab_2019.jpg", note: ""),
        MediaCredit(animalID: "shrimp", kind: .photo, author: "Хомелка", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:Lysmata_amboinensis_in_Tropicarium-Oceanarium_Budapest.JPG", note: ""),
        MediaCredit(animalID: "octopus", kind: .photo, author: "albert kok", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:Octopus2.jpg", note: ""),
        MediaCredit(animalID: "squid", kind: .photo, author: "Diego Delso", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:Calamar_de_arrecifes_(Sepioteuthis_lessoniana),_Nosy_Iranja,_Madagascar,_2025-09-17,_DD_134.jpg", note: ""),
        MediaCredit(animalID: "snail", kind: .photo, author: "Waugsberg", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:Helix_pomatia_89a.jpg", note: ""),
        MediaCredit(animalID: "lion", kind: .sound, author: "Jonathan Growcott et al.", license: "CC BY 4.0", source: "https://commons.wikimedia.org/wiki/File:Lionroar.wav", note: ""),
        MediaCredit(animalID: "elephant", kind: .sound, author: "தகவலுழவன்", license: "CC0", source: "https://commons.wikimedia.org/wiki/File:Elephant_voice_-_trumpeting.ogg", note: ""),
        MediaCredit(animalID: "giraffe", kind: .sound, author: "Anton Baotic, Florian Sicks and Angela S. Stoeger", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:Giraffe_Hum.oga", note: "Giraffe hum"),
        MediaCredit(animalID: "tiger", kind: .sound, author: "schots", license: "CC0", source: "https://commons.wikimedia.org/wiki/File:439280_schots_angry-tiger.wav", note: ""),
        MediaCredit(animalID: "panda", kind: .sound, author: "Wikimedia Commons user", license: "Public domain", source: "https://commons.wikimedia.org/wiki/File:Giant_panda_twittering.ogg", note: ""),
        MediaCredit(animalID: "bat", kind: .sound, author: "AvsoftBioAcoustics", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:Pipistrellus.ogg", note: "Pipistrellus pipistrellus, time-expanded"),
        MediaCredit(animalID: "whale", kind: .sound, author: "NOAA", license: "Public domain", source: "https://commons.wikimedia.org/wiki/File:Blue_Whale_NE_Pacific.ogg", note: "Blue whale, sped up"),
        MediaCredit(animalID: "dolphin", kind: .sound, author: "Felix Blume (Freesound)", license: "CC0", source: "https://commons.wikimedia.org/wiki/File:161691_felixblume_dolphin-screaming-underwater-in-caribbean-sea-mexico.wav", note: ""),
        MediaCredit(animalID: "otter", kind: .sound, author: "Ganesh Mohan T", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:Smooth-coated_otter_sound.wav", note: "Smooth-coated otter"),
        MediaCredit(animalID: "camel", kind: .sound, author: "J.P Longre et al.", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:Cri_du_chameau.ogg", note: ""),
        MediaCredit(animalID: "owl", kind: .sound, author: "SanoAK: Alexander Kürthy", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:DM550173_Ural_owl_male_and_female_territorial_calls.ogg", note: "Strix uralensis"),
        MediaCredit(animalID: "eagle", kind: .sound, author: "National Park Service", license: "Public domain", source: "https://commons.wikimedia.org/wiki/File:Bald_Eagle_Yellowstone_National_Park.ogg", note: "Bald eagle"),
        MediaCredit(animalID: "parrot", kind: .sound, author: "Ganesh Mohan T", license: "CC BY-SA 4.0", source: "https://commons.wikimedia.org/wiki/File:Scarlet_macaw_01.wav", note: "Scarlet macaw"),
        MediaCredit(animalID: "duck", kind: .sound, author: "Jonathon Jongsma", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:Anas_platyrhynchos_-_Mallard_-_XC62258.ogg", note: "Mallard"),
        MediaCredit(animalID: "sparrow", kind: .sound, author: "Vladimir Yu. Arkhipov", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:Passer_montanus.ogg", note: "Eurasian tree sparrow"),
        MediaCredit(animalID: "crocodile", kind: .sound, author: "Borisblue", license: "Public domain", source: "https://commons.wikimedia.org/wiki/File:Alligatorbellowedit.ogg", note: "American alligator"),
        MediaCredit(animalID: "frog", kind: .sound, author: "XN", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:XN_Hyla_arborea_01.ogg", note: "European tree frog"),
        MediaCredit(animalID: "flamingo", kind: .sound, author: "Olaf Oliviero Riemer", license: "CC BY-SA 3.0", source: "https://commons.wikimedia.org/wiki/File:Phoenicopterus_roseus_(Rosaflamingo_-_Greater_Flamingo)_%E2%80%94_Weltvogelpark_Walsrode_2013.ogg", note: "Greater flamingo"),
        MediaCredit(animalID: "bee", kind: .sound, author: "YLE Arkisto (Freesound)", license: "CC BY 3.0", source: "https://commons.wikimedia.org/wiki/File:263673_ylearkisto_mehilainen-tarhamehilainen-parvi-bees-honeybees-a-swarm-of-bees-buzzing-among-the-flowers-apis-mellifera.wav", note: ""),
    ]

    static let soundIDs: Set<String> = Set(all.filter { $0.kind == .sound }.map(\.animalID))
}
