import SwiftUI

enum Route: Hashable {
    case mystery(Animal)
    case page(Animal)
}

/// A quiet page of question marks. Each one hides an animal; solving its quiz fills it in.
struct HomeView: View {
    @EnvironmentObject private var progress: ProgressStore
    @State private var path: [Route] = []
    @State private var showsCredits = false
    @State private var featuredID: String?

    private let habitats: [Habitat] = [.neighborhood, .forest, .freshwater, .grassland, .desert, .ocean, .polar]
    private let columns = [GridItem(.adaptive(minimum: 72), spacing: 14)]

    private var featured: Animal? {
        if let id = featuredID, let animal = AnimalData.animal(id: id), !progress.isSolved(animal) {
            return animal
        }
        return nil
    }

    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                VStack(alignment: .leading, spacing: 48) {
                    header
                    ForEach(habitats) { habitat in
                        section(habitat)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 24)
                .padding(.bottom, 60)
                .frame(maxWidth: 700, alignment: .leading)
                .frame(maxWidth: .infinity)
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showsCredits = true
                    } label: {
                        Label("사진과 소리 출처", systemImage: "info.circle")
                    }
                }
            }
            .sheet(isPresented: $showsCredits) {
                CreditsView()
            }
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .mystery(let animal):
                    MysteryView(animal: animal, path: $path)
                        .id(animal.id)
                case .page(let animal):
                    AnimalPageView(animal: animal, path: $path)
                }
            }
            .onAppear(perform: pickFeatured)
            .onChange(of: path) { _, newPath in
                if newPath.isEmpty { pickFeatured() }
            }
        }
        .fontDesign(.rounded)
    }

    // MARK: - Header

    private var header: some View {
        VStack(alignment: .leading, spacing: 28) {
            VStack(alignment: .leading, spacing: 6) {
                Text("물음표 도감")
                    .font(.system(size: 40, weight: .heavy, design: .rounded))
                Text("\(AnimalData.all.count)개 중 \(progress.solvedCount)개를 풀었어요")
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }

            if let animal = featured {
                Button {
                    path = [.mystery(animal)]
                } label: {
                    VStack(spacing: 20) {
                        QuestionMark(size: 120)
                            .padding(.top, 12)
                        Text("누구일까?")
                            .font(.title.bold())
                        Text(verbatim: AppLanguage.isKorean ? animal.hint : "…")
                            .font(.title3)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                        Text("눌러서 물음표 풀기")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 12)
                            .background(.black, in: Capsule())
                    }
                    .foregroundStyle(.primary)
                    .padding(28)
                    .frame(maxWidth: .infinity)
                    .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 36))
                }
                .buttonStyle(PressableStyle())
            } else {
                VStack(spacing: 12) {
                    Text(verbatim: "!")
                        .font(.system(size: 120, weight: .heavy, design: .rounded))
                    Text("모든 물음표를 풀었어요!")
                        .font(.title2.bold())
                }
                .padding(28)
                .frame(maxWidth: .infinity)
                .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 36))
            }
        }
    }

    // MARK: - Sections

    private func section(_ habitat: Habitat) -> some View {
        let animals = AnimalData.all.filter { $0.habitat == habitat }
        let solved = animals.filter { progress.isSolved($0) }.count

        return VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .firstTextBaseline) {
                Text(habitat.localizedTitle)
                    .font(.title2.bold())
                Spacer()
                Text(verbatim: "\(solved) / \(animals.count)")
                    .font(.title3)
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
            }
            LazyVGrid(columns: columns, spacing: 14) {
                ForEach(animals) { animal in
                    Button {
                        path = [progress.isSolved(animal) ? .page(animal) : .mystery(animal)]
                    } label: {
                        MysteryTile(animal: animal, stars: progress.stars(for: animal))
                    }
                    .buttonStyle(PressableStyle())
                }
            }
        }
    }

    private func pickFeatured() {
        guard featured == nil else { return }
        featuredID = AnimalData.all.filter { !progress.isSolved($0) }.randomElement()?.id
    }
}

/// A square that shows "?" until its animal has been solved.
private struct MysteryTile: View {
    let animal: Animal
    let stars: Int

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 22)
                .fill(stars > 0 ? animal.group.color.opacity(0.22) : Color(.secondarySystemBackground))
            if stars > 0 {
                VStack(spacing: 2) {
                    Image(animal.cutoutName)
                        .resizable()
                        .scaledToFit()
                        .padding(.horizontal, 8)
                        .padding(.top, 8)
                    StarRow(stars: stars, size: 12)
                        .padding(.bottom, 8)
                }
            } else {
                Text(verbatim: "?")
                    .font(.system(size: 38, weight: .heavy, design: .rounded))
                    .foregroundStyle(.tertiary)
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(stars > 0 ? Text(verbatim: animal.displayName) : Text("풀지 않은 물음표"))
        .accessibilityAddTraits(.isButton)
    }
}

/// A big, gently rocking question mark.
struct QuestionMark: View {
    let size: CGFloat

    var body: some View {
        Text(verbatim: "?")
            .font(.system(size: size, weight: .heavy, design: .rounded))
            .phaseAnimator([-7.0, 7.0]) { content, angle in
                content.rotationEffect(.degrees(angle), anchor: .bottom)
            } animation: { _ in
                .easeInOut(duration: 1.4)
            }
            .accessibilityHidden(true)
    }
}

struct StarRow: View {
    let stars: Int
    var size: CGFloat = 28

    var body: some View {
        HStack(spacing: size * 0.15) {
            ForEach(0..<3, id: \.self) { index in
                Image(systemName: index < stars ? "star.fill" : "star")
                    .resizable()
                    .scaledToFit()
                    .frame(width: size, height: size)
                    .foregroundStyle(index < stars ? Color.yellow : Color.secondary.opacity(0.4))
            }
        }
        .accessibilityHidden(true)
    }
}

/// Shrinks slightly under the finger and springs back.
struct PressableStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.94 : 1)
            .animation(.spring(response: 0.25, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

#Preview {
    HomeView()
        .environmentObject(ProgressStore())
        .environmentObject(SoundPlayer())
}
