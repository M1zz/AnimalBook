import Foundation

/// Static content for the animal edition. Add new entries here.
enum AnimalData {
    static let all: [Animal] = mammals + birds + reptilesAndAmphibians + fish + insects + otherInvertebrates

    static func animal(id: String) -> Animal? {
        all.first { $0.id == id }
    }

    // MARK: - Mammals

    private static let mammals: [Animal] = [
        Animal(id: "lion", emoji: "🦁", name: "사자", englishName: "Lion", group: .mammal, habitat: .grassland, diet: .carnivore,
               home: "아프리카의 넓은 초원", food: "얼룩말, 영양 같은 동물", size: "몸길이 약 2m",
               hint: "수컷은 목 둘레에 멋진 갈기가 있고, 가족과 무리를 지어 초원에 살아요.",
               facts: ["수컷만 목 둘레에 갈기가 있어요.", "가족끼리 무리를 지어 함께 살아요.", "으르렁 소리는 아주 멀리, 8km 밖까지 들려요."]),
        Animal(id: "elephant", emoji: "🐘", name: "코끼리", englishName: "Elephant", group: .mammal, habitat: .grassland, diet: .herbivore,
               home: "아프리카와 아시아의 초원과 숲", food: "풀, 나뭇잎, 열매", size: "어깨 높이 약 3m",
               hint: "땅 위에서 가장 큰 동물이에요. 긴 코로 물을 마시고 먹이를 집어요.",
               facts: ["땅 위에 사는 동물 가운데 가장 커요.", "긴 코에는 뼈가 없고 근육으로만 되어 있어요.", "큰 귀를 펄럭여서 더운 몸을 식혀요."]),
        Animal(id: "giraffe", emoji: "🦒", name: "기린", englishName: "Giraffe", group: .mammal, habitat: .grassland, diet: .herbivore,
               home: "아프리카의 초원", food: "높은 나무의 잎", size: "키 약 5m",
               hint: "세상에서 키가 가장 큰 동물이에요. 긴 목으로 높은 나무의 잎을 먹어요.",
               facts: ["세상에서 키가 가장 큰 동물이에요.", "목이 길지만 목뼈는 사람처럼 7개예요.", "혀가 아주 길고 검푸른 색이에요."]),
        Animal(id: "kangaroo", emoji: "🦘", name: "캥거루", englishName: "Kangaroo", group: .mammal, habitat: .grassland, diet: .herbivore,
               home: "호주의 초원", food: "풀과 나뭇잎", size: "키 약 1.5m",
               hint: "엄마 배에 있는 주머니에서 아기를 키워요. 껑충껑충 뛰어다녀요.",
               facts: ["엄마 배의 주머니 안에서 아기가 자라요.", "갓 태어난 아기는 젤리 한 알만큼 작아요.", "한 번에 8m나 멀리 뛸 수 있어요."]),
        Animal(id: "tiger", emoji: "🐯", name: "호랑이", englishName: "Tiger", group: .mammal, habitat: .forest, diet: .carnivore,
               home: "아시아의 숲", food: "사슴, 멧돼지", size: "꼬리까지 약 3m",
               hint: "주황색 몸에 검은 줄무늬가 있어요. 고양이 가족 중에서 가장 커요.",
               facts: ["고양이 가족 가운데 몸집이 가장 커요.", "줄무늬는 호랑이마다 모두 달라요.", "헤엄을 아주 잘 쳐요."]),
        Animal(id: "panda", emoji: "🐼", name: "판다", englishName: "Giant panda", group: .mammal, habitat: .forest, diet: .herbivore,
               home: "중국의 대나무 숲", food: "대나무", size: "몸길이 약 1.5m",
               hint: "흰 몸에 눈 둘레와 귀, 팔다리가 까만 곰이에요. 대나무를 아주 좋아해요.",
               facts: ["하루의 절반 넘게 대나무를 먹으며 보내요.", "갓 태어난 아기는 손바닥보다 작아요.", "대나무를 쥐기 좋게 손목뼈가 엄지처럼 튀어나와 있어요."]),
        Animal(id: "bat", emoji: "🦇", name: "박쥐", englishName: "Bat", group: .mammal, habitat: .forest, diet: .carnivore,
               home: "동굴, 나무, 오래된 건물", food: "대부분 곤충, 과일을 먹는 박쥐도 있어요", size: "손바닥만 한 것부터 날개를 펴면 1.5m인 것까지",
               hint: "밤에 날아다니고 낮에는 거꾸로 매달려 자요. 새가 아니에요.",
               facts: ["스스로 날 수 있는 하나뿐인 포유류예요.", "거꾸로 매달려서 잠을 자요.", "어두운 밤에도 소리로 먹이를 찾아요."]),
        Animal(id: "chipmunk", emoji: "🐿️", name: "다람쥐", englishName: "Chipmunk", group: .mammal, habitat: .forest, diet: .omnivore,
               home: "숲속의 나무와 땅굴", food: "도토리, 씨앗, 가끔 곤충", size: "몸길이 약 15cm",
               hint: "등에 줄무늬가 있고 볼에 도토리를 가득 넣어 날라요.",
               facts: ["볼주머니에 먹이를 가득 넣어 옮겨요.", "등에 검은 줄무늬가 다섯 개 있어요.", "추운 겨울에는 땅굴에서 겨울잠을 자요."]),
        Animal(id: "whale", emoji: "🐋", name: "대왕고래", englishName: "Blue whale", group: .mammal, habitat: .ocean, diet: .carnivore,
               home: "넓고 깊은 바다", food: "작은 새우를 닮은 크릴", size: "몸길이 최대 약 30m",
               hint: "지구에서 가장 큰 동물이에요. 바다에 살지만 물고기가 아니에요.",
               facts: ["지구에 사는 동물 가운데 가장 커요.", "물고기가 아니라서 물 위로 올라와 숨을 쉬어요.", "심장이 작은 자동차만큼 커요."]),
        Animal(id: "dolphin", emoji: "🐬", name: "돌고래", englishName: "Dolphin", group: .mammal, habitat: .ocean, diet: .carnivore,
               home: "따뜻한 바다", food: "물고기, 오징어", size: "몸길이 약 2~4m",
               hint: "바다에서 친구들과 무리 지어 살아요. 소리를 내어 주변을 알아내요.",
               facts: ["소리를 내고 되돌아오는 소리를 들어 길을 찾아요.", "머리 위 숨구멍으로 숨을 쉬어요.", "잠잘 때 뇌의 반쪽씩 번갈아 쉬어요."]),
        Animal(id: "polarbear", emoji: "🐻‍❄️", name: "북극곰", englishName: "Polar bear", group: .mammal, habitat: .polar, diet: .carnivore,
               home: "북극의 얼음 위", food: "물범", size: "몸길이 약 2~3m",
               hint: "하얀 털을 가졌고 추운 북극의 얼음 위에 살아요.",
               facts: ["털은 사실 투명하고, 피부는 검은색이에요.", "차가운 바다에서도 헤엄을 잘 쳐요.", "땅 위의 고기 먹는 동물 가운데 가장 커요."]),
        Animal(id: "seal", emoji: "🦭", name: "물범", englishName: "Seal", group: .mammal, habitat: .polar, diet: .carnivore,
               home: "차가운 바다와 얼음 위", food: "물고기, 오징어", size: "몸길이 약 1.5~2m",
               hint: "통통한 몸으로 차가운 바다를 헤엄쳐요. 땅에서는 배로 기어 다녀요.",
               facts: ["두꺼운 지방이 추위를 막아 줘요.", "땅 위에서는 배를 대고 꿈틀꿈틀 기어가요.", "물속에서 숨을 오래 참을 수 있어요."]),
        Animal(id: "otter", emoji: "🦦", name: "수달", englishName: "Otter", group: .mammal, habitat: .freshwater, diet: .carnivore,
               home: "맑은 강과 냇가", food: "물고기, 개구리, 게", size: "몸길이 약 70cm",
               hint: "강에 살며 헤엄을 아주 잘 쳐요. 발가락 사이에 물갈퀴가 있어요.",
               facts: ["발가락 사이에 물갈퀴가 있어요.", "수염으로 물고기의 움직임을 느껴요.", "털이 아주 촘촘해서 물에 잘 젖지 않아요."]),
        Animal(id: "camel", emoji: "🐪", name: "낙타", englishName: "Camel", group: .mammal, habitat: .desert, diet: .herbivore,
               home: "덥고 메마른 사막", food: "풀, 가시 있는 나무", size: "어깨 높이 약 2m",
               hint: "등에 혹이 있고, 물 없이도 사막을 오래 걸을 수 있어요.",
               facts: ["등의 혹에는 물이 아니라 지방이 들어 있어요.", "긴 속눈썹이 모래바람을 막아 줘요.", "한 번에 물을 100L 넘게 마실 수 있어요."])
    ]

    // MARK: - Birds

    private static let birds: [Animal] = [
        Animal(id: "penguin", emoji: "🐧", name: "황제펭귄", englishName: "Emperor penguin", group: .bird, habitat: .polar, diet: .carnivore,
               home: "남극", food: "물고기, 크릴, 오징어", size: "키 약 1.1m",
               hint: "새지만 날지 못해요. 대신 추운 남극 바다에서 헤엄을 잘 쳐요.",
               facts: ["날지는 못하지만 헤엄은 아주 잘 쳐요.", "아빠가 발 위에 알을 올려 두 달 동안 품어요.", "추울 때는 서로 꼭 붙어 서서 몸을 녹여요."]),
        Animal(id: "owl", emoji: "🦉", name: "올빼미", englishName: "Owl", group: .bird, habitat: .forest, diet: .carnivore,
               home: "숲", food: "쥐, 작은 새", size: "키 약 15~70cm",
               hint: "밤에 활동하는 새예요. 고개를 뒤까지 돌릴 수 있어요.",
               facts: ["주로 밤에 사냥해요.", "고개를 뒤쪽까지 아주 많이 돌릴 수 있어요.", "날 때 날갯소리가 거의 나지 않아요."]),
        Animal(id: "eagle", emoji: "🦅", name: "독수리", englishName: "Eagle", group: .bird, habitat: .forest, diet: .carnivore,
               home: "높은 산과 물가", food: "물고기, 작은 동물", size: "날개를 펴면 약 2m",
               hint: "눈이 아주 좋아서 하늘 높이 날면서도 땅 위의 먹이를 찾아내요.",
               facts: ["사람보다 몇 배나 멀리 잘 볼 수 있어요.", "갈고리처럼 생긴 발톱으로 먹이를 잡아요.", "바람을 타고 날개를 편 채 오래 날아요."]),
        Animal(id: "parrot", emoji: "🦜", name: "앵무새", englishName: "Parrot", group: .bird, habitat: .forest, diet: .herbivore,
               home: "따뜻한 숲", food: "씨앗, 과일", size: "키 약 10cm~1m",
               hint: "알록달록한 깃털을 가졌고 사람 말을 흉내 낼 수 있어요.",
               facts: ["사람의 말소리를 따라 할 수 있어요.", "발로 먹이를 쥐고 먹어요.", "큰 앵무새는 50년 넘게 살기도 해요."]),
        Animal(id: "flamingo", emoji: "🦩", name: "홍학", englishName: "Flamingo", group: .bird, habitat: .freshwater, diet: .omnivore,
               home: "얕은 호수와 바닷가", food: "작은 새우와 물풀", size: "키 약 1.2~1.5m",
               hint: "분홍색 깃털을 가졌고 한 다리로 서서 쉬어요.",
               facts: ["먹이 속 색소 때문에 깃털이 분홍색이 돼요.", "한 다리로 서서 쉬어요.", "아기 홍학은 분홍색이 아니라 회색이에요."]),
        Animal(id: "duck", emoji: "🦆", name: "오리", englishName: "Duck", group: .bird, habitat: .freshwater, diet: .omnivore,
               home: "강, 호수, 연못", food: "물풀, 씨앗, 작은 물벌레", size: "몸길이 약 50cm",
               hint: "넓적한 부리와 물갈퀴 발이 있고 물 위에 둥둥 떠다녀요.",
               facts: ["발에 물갈퀴가 있어 헤엄을 잘 쳐요.", "깃털에 기름을 발라서 물에 젖지 않아요.", "아기 오리는 엄마 뒤를 줄지어 따라다녀요."]),
        Animal(id: "sparrow", emoji: "🐦", name: "참새", englishName: "Sparrow", group: .bird, habitat: .neighborhood, diet: .omnivore,
               home: "마을, 공원, 논밭", food: "씨앗, 곡식, 곤충", size: "몸길이 약 14cm",
               hint: "우리 동네에서 가장 쉽게 만나는 작은 갈색 새예요. 짹짹 울어요.",
               facts: ["사람이 사는 곳 가까이에 살아요.", "걷지 않고 두 발로 콩콩 뛰어다녀요.", "모래에 몸을 비비며 목욕을 해요."])
    ]

    // MARK: - Reptiles and amphibians

    private static let reptilesAndAmphibians: [Animal] = [
        Animal(id: "turtle", emoji: "🐢", name: "바다거북", englishName: "Sea turtle", group: .reptile, habitat: .ocean, diet: .omnivore,
               home: "따뜻한 바다", food: "해파리, 바다풀", size: "등딱지 길이 약 1m",
               hint: "단단한 등딱지를 지고 바다를 헤엄쳐요. 알은 모래밭에 낳아요.",
               facts: ["등딱지는 몸의 일부라서 벗을 수 없어요.", "바닷가 모래밭에 구멍을 파고 알을 낳아요.", "아주 먼 바다를 여행하고 태어난 곳 근처로 돌아와요."]),
        Animal(id: "crocodile", emoji: "🐊", name: "악어", englishName: "Crocodile", group: .reptile, habitat: .freshwater, diet: .carnivore,
               home: "강, 호수, 늪", food: "물고기와 여러 동물", size: "몸길이 최대 약 6m",
               hint: "큰 입과 날카로운 이빨이 있어요. 물속에 숨어서 눈만 내밀고 있어요.",
               facts: ["공룡이 살던 때부터 지금까지 살아온 동물이에요.", "이빨이 빠지면 새 이빨이 계속 나요.", "무는 힘이 아주 세요."]),
        Animal(id: "chameleon", emoji: "🦎", name: "카멜레온", englishName: "Chameleon", group: .reptile, habitat: .forest, diet: .carnivore,
               home: "아프리카와 마다가스카르의 숲", food: "곤충", size: "몸길이 약 3~60cm",
               hint: "몸 색깔을 바꿀 수 있고, 긴 혀를 쏘아 벌레를 잡아요.",
               facts: ["두 눈을 따로따로 움직일 수 있어요.", "혀를 몸보다 길게 쭉 뻗어 벌레를 잡아요.", "기분이나 온도에 따라 몸 색깔이 바뀌어요."]),
        Animal(id: "snake", emoji: "🐍", name: "뱀", englishName: "Snake", group: .reptile, habitat: .forest, diet: .carnivore,
               home: "숲, 풀밭, 사막, 물가", food: "쥐, 개구리, 새알", size: "10cm부터 7m가 넘는 것까지",
               hint: "다리가 없어서 몸을 구불구불 움직여 기어 다녀요.",
               facts: ["다리도 없고 눈꺼풀도 없어요.", "혀를 날름거려 냄새를 맡아요.", "자라면서 허물을 벗어요."]),
        Animal(id: "frog", emoji: "🐸", name: "개구리", englishName: "Frog", group: .amphibian, habitat: .freshwater, diet: .carnivore,
               home: "연못, 논, 물가", food: "파리, 모기 같은 곤충", size: "몸길이 약 3~10cm",
               hint: "어릴 때는 꼬리가 달린 올챙이였어요. 폴짝폴짝 뛰어요.",
               facts: ["알에서 올챙이로, 올챙이에서 개구리로 자라요.", "허파뿐 아니라 피부로도 숨을 쉬어요.", "끈적한 긴 혀로 곤충을 잡아요."])
    ]

    // MARK: - Fish

    private static let fish: [Animal] = [
        Animal(id: "shark", emoji: "🦈", name: "상어", englishName: "Shark", group: .fish, habitat: .ocean, diet: .carnivore,
               home: "바다", food: "물고기, 물범", size: "작은 상어 20cm, 고래상어는 12m 넘게",
               hint: "바다에 살고 뾰족한 이빨이 여러 줄 있어요. 등지느러미가 세모 모양이에요.",
               facts: ["뼈가 말랑말랑한 물렁뼈로 되어 있어요.", "이빨이 빠지면 뒤에서 새 이빨이 나와요.", "공룡보다도 먼저 지구에 살았어요."]),
        Animal(id: "clownfish", emoji: "🐠", name: "흰동가리", englishName: "Clownfish", group: .fish, habitat: .ocean, diet: .omnivore,
               home: "따뜻한 바다의 산호초", food: "작은 플랑크톤과 바다풀", size: "몸길이 약 10cm",
               hint: "주황색 몸에 흰 줄무늬가 있고 말미잘 속에서 살아요.",
               facts: ["독이 있는 말미잘 속에서 안전하게 살아요.", "몸의 미끈한 막이 말미잘의 독을 막아 줘요.", "말미잘을 청소해 주며 서로 도와요."]),
        Animal(id: "pufferfish", emoji: "🐡", name: "복어", englishName: "Pufferfish", group: .fish, habitat: .ocean, diet: .carnivore,
               home: "바다", food: "조개, 게, 새우", size: "몸길이 약 10~60cm",
               hint: "위험하면 물을 들이마셔 몸을 공처럼 부풀려요.",
               facts: ["놀라면 물을 마셔 몸을 동그랗게 부풀려요.", "몸에 강한 독이 있어요.", "이빨이 새의 부리처럼 단단해요."])
    ]

    // MARK: - Insects

    private static let insects: [Animal] = [
        Animal(id: "butterfly", emoji: "🦋", name: "나비", englishName: "Butterfly", group: .insect, habitat: .neighborhood, diet: .herbivore,
               home: "꽃이 있는 들과 공원", food: "꽃의 꿀", size: "날개를 펴면 약 3~10cm",
               hint: "애벌레였다가 번데기를 거쳐 예쁜 날개를 달고 나와요.",
               facts: ["알, 애벌레, 번데기를 거쳐 나비가 돼요.", "발로 맛을 느껴요.", "빨대처럼 생긴 입으로 꿀을 빨아 먹어요."]),
        Animal(id: "bee", emoji: "🐝", name: "꿀벌", englishName: "Honeybee", group: .insect, habitat: .neighborhood, diet: .herbivore,
               home: "벌집", food: "꽃의 꿀과 꽃가루", size: "몸길이 약 1.2cm",
               hint: "꽃을 찾아다니며 꿀을 모아요. 집에는 여왕이 한 마리 있어요.",
               facts: ["춤을 춰서 친구에게 꽃이 있는 곳을 알려 줘요.", "꽃가루를 옮겨 열매가 열리게 도와줘요.", "벌집마다 여왕벌이 한 마리 있어요."]),
        Animal(id: "ant", emoji: "🐜", name: "개미", englishName: "Ant", group: .insect, habitat: .neighborhood, diet: .omnivore,
               home: "땅속의 개미집", food: "씨앗, 죽은 곤충, 단것", size: "몸길이 약 2~10mm",
               hint: "작지만 힘이 세고 땅속에 집을 지어 많은 식구와 함께 살아요.",
               facts: ["자기 몸무게보다 훨씬 무거운 것을 들어요.", "냄새로 길을 표시해서 줄지어 다녀요.", "여왕개미와 일개미가 일을 나누어 해요."]),
        Animal(id: "ladybug", emoji: "🐞", name: "무당벌레", englishName: "Ladybug", group: .insect, habitat: .neighborhood, diet: .carnivore,
               home: "풀밭과 밭", food: "진딧물", size: "몸길이 약 5~8mm",
               hint: "빨간 등에 검은 점이 있는 작고 동그란 곤충이에요.",
               facts: ["식물을 괴롭히는 진딧물을 먹어 줘요.", "화려한 색은 \"나는 맛없어!\" 하는 경고예요.", "단단한 겉날개 아래에 얇은 속날개가 숨어 있어요."])
    ]

    // MARK: - Arachnids, crustaceans, mollusks

    private static let otherInvertebrates: [Animal] = [
        Animal(id: "spider", emoji: "🕷️", name: "거미", englishName: "Spider", group: .arachnid, habitat: .neighborhood, diet: .carnivore,
               home: "숲, 풀밭, 집 구석", food: "곤충", size: "몸길이 약 1mm~9cm",
               hint: "다리가 여덟 개이고 줄을 뽑아 그물 집을 지어요. 곤충이 아니에요.",
               facts: ["다리가 여덟 개라서 곤충이 아니에요.", "몸에서 줄을 뽑아 거미줄을 쳐요.", "눈이 여덟 개인 거미가 많아요."]),
        Animal(id: "scorpion", emoji: "🦂", name: "전갈", englishName: "Scorpion", group: .arachnid, habitat: .desert, diet: .carnivore,
               home: "사막과 메마른 땅", food: "곤충, 거미", size: "몸길이 약 1~20cm",
               hint: "집게발이 있고, 위로 말아 올린 꼬리 끝에 독침이 있어요.",
               facts: ["꼬리 끝에 독침이 있어요.", "엄마가 아기들을 등에 업고 다녀요.", "깜깜한 곳에서 특별한 빛을 비추면 몸이 푸르게 빛나요."]),
        Animal(id: "crab", emoji: "🦀", name: "게", englishName: "Crab", group: .crustacean, habitat: .ocean, diet: .omnivore,
               home: "바닷가, 갯벌, 바다 밑", food: "작은 물고기, 조개, 바다풀", size: "등딱지 너비 약 1~20cm",
               hint: "단단한 껍데기와 집게발이 있고 옆으로 걸어요.",
               facts: ["집게발까지 다리가 모두 열 개예요.", "대부분 옆으로 걸어요.", "자랄 때 낡은 껍데기를 벗고 새 껍데기를 얻어요."]),
        Animal(id: "shrimp", emoji: "🦐", name: "새우", englishName: "Shrimp", group: .crustacean, habitat: .ocean, diet: .omnivore,
               home: "바다와 강", food: "작은 플랑크톤, 바다풀", size: "몸길이 약 2~20cm",
               hint: "등이 굽었고 긴 수염이 있어요. 놀라면 뒤로 톡 튀어요.",
               facts: ["놀라면 꼬리를 접어 뒤로 톡 튀어 달아나요.", "긴 더듬이로 주변을 살펴요.", "자랄 때 껍데기를 벗어요."]),
        Animal(id: "octopus", emoji: "🐙", name: "문어", englishName: "Octopus", group: .mollusk, habitat: .ocean, diet: .carnivore,
               home: "바다 밑 바위틈", food: "게, 조개, 새우", size: "다리를 펴면 약 1~3m",
               hint: "다리가 여덟 개이고 뼈가 없어요. 위험하면 먹물을 뿜어요.",
               facts: ["심장이 세 개이고 피가 파란색이에요.", "뼈가 없어서 좁은 틈도 쏙 지나가요.", "위험하면 먹물을 뿜고 달아나요."]),
        Animal(id: "squid", emoji: "🦑", name: "오징어", englishName: "Squid", group: .mollusk, habitat: .ocean, diet: .carnivore,
               home: "바다", food: "작은 물고기, 새우", size: "몸길이 약 30cm, 아주 큰 오징어는 10m 넘게",
               hint: "다리가 열 개이고, 물을 뿜어 로켓처럼 빠르게 헤엄쳐요.",
               facts: ["다리가 열 개이고 그중 두 개는 더 길어요.", "물을 세게 뿜어 로켓처럼 나아가요.", "위험하면 먹물을 뿜어요."]),
        Animal(id: "snail", emoji: "🐌", name: "달팽이", englishName: "Snail", group: .mollusk, habitat: .neighborhood, diet: .herbivore,
               home: "축축한 풀밭과 화단", food: "나뭇잎, 풀", size: "껍데기 약 1~4cm",
               hint: "등에 집을 지고 다니며 아주 천천히 기어가요.",
               facts: ["껍데기 집을 등에 지고 다녀요.", "미끈한 물을 내어 그 위를 미끄러지듯 가요.", "긴 더듬이 끝에 눈이 있어요."])
    ]
}
