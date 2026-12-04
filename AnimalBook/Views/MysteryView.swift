import SwiftUI

/// Solving one question mark: guess who it is from hints opened one at a time, then fill in the blanks.
struct MysteryView: View {
    private enum Stage: Equatable {
        case guess
        case revealed
        case blank(Int)
        case done
    }

    @EnvironmentObject private var progress: ProgressStore
    @EnvironmentObject private var sound: SoundPlayer
    let animal: Animal
    @Binding var path: [Route]

    @State private var stage: Stage = .guess
    @State private var clues: [MysteryClue] = []
    @State private var choices: [Animal] = []
    @State private var questions: [BlankQuestion] = []
    @State private var cluesShown = 1
    @State private var wrongGuessIDs: Set<String> = []
    @State private var wrongOptionIDs: Set<String> = []
    @State private var isBlankFilled = false
    @State private var mistakes = 0
    @State private var shakeCount = 0
    @State private var earnedStars = 0

    private var isSilhouetteShown: Bool {
        clues.prefix(cluesShown).contains(.silhouette)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                stepDots
                switch stage {
                case .guess: guessStage
                case .revealed: revealedStage
                case .blank(let index): blankStage(questions[index], index: index)
                case .done: doneStage
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, 12)
            .padding(.bottom, 48)
            .frame(maxWidth: 600)
            .frame(maxWidth: .infinity)
        }
        .navigationBarTitleDisplayMode(.inline)
        .fontDesign(.rounded)
        .onAppear(perform: prepare)
        .onDisappear { sound.stop() }
    }

    private func prepare() {
        guard clues.isEmpty else { return }
        clues = MysteryClue.clues(for: animal)
        choices = ([animal] + AnimalData.all.filter { $0.id != animal.id }.shuffled().prefix(3)).shuffled()
        questions = BlankQuestion.questions(for: animal)
    }

    /// One dot per step: the guess, then each blank.
    private var stepDots: some View {
        let current: Int = {
            switch stage {
            case .guess, .revealed: return 0
            case .blank(let index): return index + 1
            case .done: return questions.count + 1
            }
        }()
        return HStack(spacing: 8) {
            ForEach(0...questions.count, id: \.self) { index in
                Capsule()
                    .fill(index < current ? Color.primary : (index == current ? Color.primary.opacity(0.5) : Color.primary.opacity(0.12)))
                    .frame(width: index == current ? 28 : 10, height: 10)
            }
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.8), value: current)
        .accessibilityHidden(true)
    }

    // MARK: - Who am I?

    private var guessStage: some View {
        VStack(spacing: 32) {
            ZStack {
                if isSilhouetteShown {
                    Image(animal.cutoutName)
                        .renderingMode(.template)
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(.primary)
                        .frame(maxWidth: 240, maxHeight: 200)
                        .transition(.scale(scale: 0.6).combined(with: .opacity))
                } else {
                    QuestionMark(size: 170)
                        .transition(.scale(scale: 0.6).combined(with: .opacity))
                }
            }
            .frame(height: 210)
            .accessibilityHidden(true)

            Text("나는 누구일까요?")
                .font(.title.bold())

            VStack(alignment: .leading, spacing: 16) {
                ForEach(Array(clues.enumerated()), id: \.offset) { index, clue in
                    ClueRow(number: index + 1, clue: index < cluesShown ? clue : nil, animal: animal)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            if cluesShown < clues.count {
                Button {
                    Haptics.tap()
                    openNextClue()
                } label: {
                    Label("힌트 하나 더", systemImage: "plus")
                        .font(.headline)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .overlay(Capsule().strokeBorder(Color.primary.opacity(0.25), lineWidth: 2))
                }
                .buttonStyle(PressableStyle())
                .foregroundStyle(.primary)
            }

            LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 12) {
                ForEach(choices) { choice in
                    let isWrong = wrongGuessIDs.contains(choice.id)
                    Button {
                        guess(choice)
                    } label: {
                        Text(verbatim: choice.displayName)
                            .font(.title3.bold())
                            .strikethrough(isWrong)
                            .foregroundStyle(isWrong ? .tertiary : .primary)
                            .frame(maxWidth: .infinity, minHeight: 64)
                            .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 20))
                    }
                    .buttonStyle(PressableStyle())
                    .disabled(isWrong)
                }
            }
            .modifier(Shake(trigger: shakeCount))
        }
    }

    private func openNextClue() {
        guard cluesShown < clues.count else { return }
        withAnimation(.spring(response: 0.45, dampingFraction: 0.75)) { cluesShown += 1 }
        if clues[cluesShown - 1] == .sound {
            sound.playCry(of: animal)
        }
    }

    private func guess(_ choice: Animal) {
        if choice.id == animal.id {
            Haptics.success()
            sound.playCry(of: animal)
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) { stage = .revealed }
        } else {
            // A wrong guess crosses the name out and opens another hint.
            Haptics.tap()
            mistakes += 1
            shakeCount += 1
            wrongGuessIDs.insert(choice.id)
            openNextClue()
        }
    }

    // MARK: - Revealed

    private var revealedStage: some View {
        VStack(spacing: 24) {
            Image(animal.cutoutName)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: 280, maxHeight: 240)
                .shadow(color: .black.opacity(0.15), radius: 10, y: 8)
                .transition(.scale(scale: 0.3).combined(with: .opacity))
                .accessibilityHidden(true)

            VStack(spacing: 6) {
                Text("정답!")
                    .font(.title3.bold())
                    .foregroundStyle(.secondary)
                Text(verbatim: animal.displayName)
                    .font(.system(size: 44, weight: .heavy, design: .rounded))
                if AppLanguage.isKorean {
                    Text(verbatim: animal.englishName)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
            }

            if animal.hasCry {
                Button {
                    sound.playCry(of: animal)
                } label: {
                    Label("소리 듣기", systemImage: "speaker.wave.2.fill")
                        .font(.headline)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .overlay(Capsule().strokeBorder(Color.primary.opacity(0.25), lineWidth: 2))
                }
                .buttonStyle(PressableStyle())
                .foregroundStyle(.primary)
            }

            Button("다음") {
                withAnimation(.spring(response: 0.45, dampingFraction: 0.8)) { stage = .blank(0) }
            }
            .buttonStyle(BigButtonStyle())
            .padding(.top, 12)
        }
        .padding(.top, 16)
    }

    // MARK: - Fill in the blank

    private func blankStage(_ question: BlankQuestion, index: Int) -> some View {
        let answer = question.options.first { $0.id == question.answerID }

        return VStack(spacing: 28) {
            Image(animal.cutoutName)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: 160, maxHeight: 130)
                .accessibilityHidden(true)

            VStack(spacing: 16) {
                Text(verbatim: question.lead)
                    .font(.title2.bold())
                    .multilineTextAlignment(.center)

                // The blank itself.
                ZStack {
                    if isBlankFilled, let answer {
                        Text(verbatim: "\(answer.emoji) \(answer.label)")
                            .font(.title2.bold())
                            .transition(.scale(scale: 0.5).combined(with: .opacity))
                    } else {
                        Text(verbatim: "?")
                            .font(.system(size: 34, weight: .heavy, design: .rounded))
                            .foregroundStyle(.tertiary)
                    }
                }
                .padding(.horizontal, 28)
                .frame(minWidth: 200, minHeight: 68)
                .background {
                    if isBlankFilled {
                        RoundedRectangle(cornerRadius: 20).fill(Color.green.opacity(0.22))
                    } else {
                        RoundedRectangle(cornerRadius: 20)
                            .strokeBorder(style: StrokeStyle(lineWidth: 3, dash: [8, 8]))
                            .foregroundStyle(Color.primary.opacity(0.3))
                    }
                }

                if !question.tail.isEmpty {
                    Text(verbatim: question.tail)
                        .font(.title2.bold())
                }
            }

            if isBlankFilled {
                Text(verbatim: question.explanation)
                    .font(.title3)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .transition(.opacity)

                Button("다음") { finishBlank(index) }
                    .buttonStyle(BigButtonStyle())
            } else {
                VStack(spacing: 12) {
                    ForEach(question.options) { option in
                        let isWrong = wrongOptionIDs.contains(option.id)
                        Button {
                            pick(option, in: question)
                        } label: {
                            HStack(spacing: 12) {
                                Text(verbatim: option.emoji)
                                    .font(.system(size: 30))
                                Text(verbatim: option.label)
                                    .font(.title3.bold())
                                    .strikethrough(isWrong)
                                Spacer(minLength: 0)
                            }
                            .foregroundStyle(isWrong ? .tertiary : .primary)
                            .padding(.horizontal, 20)
                            .frame(maxWidth: .infinity, minHeight: 64)
                            .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 20))
                        }
                        .buttonStyle(PressableStyle())
                        .disabled(isWrong)
                    }
                }
                .modifier(Shake(trigger: shakeCount))
            }
        }
        .padding(.top, 8)
        .id(question.id)
        .transition(.asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity), removal: .opacity))
    }

    private func pick(_ option: BlankQuestion.Option, in question: BlankQuestion) {
        if option.id == question.answerID {
            Haptics.success()
            withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) { isBlankFilled = true }
        } else {
            Haptics.tap()
            mistakes += 1
            shakeCount += 1
            wrongOptionIDs.insert(option.id)
        }
    }

    private func finishBlank(_ index: Int) {
        wrongOptionIDs = []
        isBlankFilled = false
        if index + 1 < questions.count {
            withAnimation(.spring(response: 0.45, dampingFraction: 0.85)) { stage = .blank(index + 1) }
        } else {
            earnedStars = mistakes == 0 ? 3 : (mistakes <= 2 ? 2 : 1)
            progress.solve(animal, stars: earnedStars)
            Haptics.success()
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) { stage = .done }
        }
    }

    // MARK: - Solved

    private var doneStage: some View {
        let next = AnimalData.all.filter { !progress.isSolved($0) }.randomElement()

        return VStack(spacing: 28) {
            Text(verbatim: "!")
                .font(.system(size: 130, weight: .heavy, design: .rounded))
                .transition(.scale(scale: 0.3).combined(with: .opacity))
                .accessibilityHidden(true)

            VStack(spacing: 12) {
                Text("물음표를 풀었어요!")
                    .font(.title.bold())
                StarRow(stars: earnedStars, size: 40)
            }

            VStack(alignment: .leading, spacing: 20) {
                Text("알고 있나요?")
                    .font(.title3.bold())
                    .foregroundStyle(.secondary)
                ForEach(animal.facts, id: \.self) { fact in
                    HStack(alignment: .firstTextBaseline, spacing: 12) {
                        Text(verbatim: "!")
                            .font(.title2.weight(.heavy))
                            .foregroundStyle(animal.group.color)
                        Text(verbatim: fact)
                            .font(.title3)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, 8)

            VStack(spacing: 12) {
                if let next {
                    Button("다음 물음표") { path = [.mystery(next)] }
                        .buttonStyle(BigButtonStyle())
                }
                Button {
                    path = [.page(animal)]
                } label: {
                    Text("도감에서 보기")
                        .font(.headline)
                        .frame(maxWidth: .infinity, minHeight: 56)
                        .overlay(Capsule().strokeBorder(Color.primary.opacity(0.25), lineWidth: 2))
                }
                .buttonStyle(PressableStyle())
                .foregroundStyle(.primary)
            }
        }
    }
}

/// One numbered hint. Until it is opened it is just a number and an empty line.
private struct ClueRow: View {
    @EnvironmentObject private var sound: SoundPlayer
    let number: Int
    /// `nil` while the hint is still closed.
    let clue: MysteryClue?
    let animal: Animal

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 14) {
            Text(verbatim: "\(number)")
                .font(.headline)
                .monospacedDigit()
                .foregroundStyle(clue == nil ? .tertiary : .secondary)
                .frame(width: 22)

            switch clue {
            case .none:
                Capsule()
                    .fill(Color.primary.opacity(0.08))
                    .frame(height: 16)
                    .frame(maxWidth: number.isMultiple(of: 2) ? 160 : 220)
            case .riddle(let text):
                Text(verbatim: AppLanguage.isKorean ? text : "…")
                    .font(.title3)
            case .fact(let label, let text):
                Text("\(Text(LocalizedStringKey(label))) · \(Text(verbatim: text))")
                    .font(.title3)
            case .sound:
                Button {
                    sound.playCry(of: animal)
                } label: {
                    Label("소리 듣기", systemImage: sound.playingID == animal.id ? "speaker.wave.3.fill" : "speaker.wave.2.fill")
                        .font(.title3.bold())
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color(.secondarySystemBackground), in: Capsule())
                }
                .buttonStyle(PressableStyle())
                .foregroundStyle(.primary)
            case .silhouette:
                Label("그림자가 나타났어요", systemImage: "eye.fill")
                    .font(.title3)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .transition(.opacity)
    }
}

/// Full-width black capsule used for the main action on each step.
struct BigButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.title3.bold())
            .foregroundStyle(Color(.systemBackground))
            .frame(maxWidth: .infinity, minHeight: 60)
            .background(Color.primary, in: Capsule())
            .scaleEffect(configuration.isPressed ? 0.95 : 1)
            .animation(.spring(response: 0.25, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

/// Side-to-side shake for a wrong answer.
struct Shake: ViewModifier {
    let trigger: Int

    func body(content: Content) -> some View {
        content.keyframeAnimator(initialValue: CGFloat(0), trigger: trigger) { view, x in
            view.offset(x: x)
        } keyframes: { _ in
            KeyframeTrack {
                CubicKeyframe(-10, duration: 0.06)
                CubicKeyframe(9, duration: 0.09)
                CubicKeyframe(-6, duration: 0.08)
                CubicKeyframe(4, duration: 0.07)
                CubicKeyframe(0, duration: 0.07)
            }
        }
    }
}

#Preview {
    NavigationStack {
        MysteryView(animal: AnimalData.all[0], path: .constant([]))
    }
    .environmentObject(ProgressStore())
    .environmentObject(SoundPlayer())
}
