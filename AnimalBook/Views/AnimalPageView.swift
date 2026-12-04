import SwiftUI

/// The encyclopedia page of an animal whose question mark has been solved.
struct AnimalPageView: View {
    @EnvironmentObject private var progress: ProgressStore
    @EnvironmentObject private var sound: SoundPlayer
    let animal: Animal
    @Binding var path: [Route]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 40) {
                header
                facts
                details
                credits
            }
            .padding(.horizontal, 24)
            .padding(.top, 12)
            .padding(.bottom, 60)
            .frame(maxWidth: 700, alignment: .leading)
            .frame(maxWidth: .infinity)
        }
        .navigationBarTitleDisplayMode(.inline)
        .fontDesign(.rounded)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    path = [.mystery(animal)]
                } label: {
                    Label("다시 풀기", systemImage: "questionmark.circle")
                }
            }
        }
        .onDisappear { sound.stop() }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 20) {
            Color.clear
                .frame(height: 280)
                .overlay {
                    Image(animal.photoName)
                        .resizable()
                        .scaledToFill()
                }
                .clipShape(RoundedRectangle(cornerRadius: 32))
                .accessibilityHidden(true)

            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(verbatim: animal.displayName)
                        .font(.system(size: 44, weight: .heavy, design: .rounded))
                    if AppLanguage.isKorean {
                        Text(verbatim: animal.englishName)
                            .font(.title3)
                            .foregroundStyle(.secondary)
                    }
                }
                Spacer(minLength: 12)
                StarRow(stars: progress.stars(for: animal), size: 24)
                    .padding(.bottom, 8)
            }

            if animal.hasCry {
                Button {
                    Haptics.tap()
                    sound.playCry(of: animal)
                } label: {
                    Label("울음소리 듣기", systemImage: sound.playingID == animal.id ? "speaker.wave.3.fill" : "speaker.wave.2.fill")
                }
                .buttonStyle(BigButtonStyle())
            }
        }
    }

    private var facts: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("알고 있나요?")
                .font(.title3.bold())
                .foregroundStyle(.secondary)
                .accessibilityAddTraits(.isHeader)
            ForEach(animal.facts, id: \.self) { fact in
                HStack(alignment: .firstTextBaseline, spacing: 12) {
                    Text(verbatim: "!")
                        .font(.title2.weight(.heavy))
                        .foregroundStyle(animal.group.color)
                        .accessibilityHidden(true)
                    Text(verbatim: fact)
                        .font(.title3)
                }
            }
        }
    }

    private var details: some View {
        VStack(alignment: .leading, spacing: 20) {
            detail("사는 곳", animal.home)
            detail("먹는 것", animal.food)
            detail("크기", animal.size)
            detail("무리", AppLanguage.text(animal.group.title))
        }
    }

    private func detail(_ label: LocalizedStringKey, _ text: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.body.weight(.semibold))
                .foregroundStyle(.secondary)
            Text(verbatim: text)
                .font(.title3)
        }
        .accessibilityElement(children: .combine)
    }

    private var credits: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("사진과 소리 출처")
                .font(.body.weight(.semibold))
                .foregroundStyle(.secondary)
                .accessibilityAddTraits(.isHeader)
            ForEach(MediaCredits.all.filter { $0.animalID == animal.id }) { credit in
                CreditRow(credit: credit)
            }
        }
    }
}

#Preview {
    NavigationStack {
        AnimalPageView(animal: AnimalData.all[0], path: .constant([]))
    }
    .environmentObject(ProgressStore())
    .environmentObject(SoundPlayer())
}
