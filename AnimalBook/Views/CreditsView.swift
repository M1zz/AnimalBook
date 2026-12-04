import SwiftUI

/// Attribution for the freely licensed photos and recordings bundled with the app.
struct CreditsView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text("이 앱의 사진과 소리는 위키미디어 공용에서 가져온 자유 라이선스 자료예요. 사진은 크기를 줄이고 배경을 지웠고, 소리는 짧게 잘라 음량을 맞췄어요.")
                        .font(.body)
                }
                ForEach(AnimalData.all) { animal in
                    let credits = MediaCredits.all.filter { $0.animalID == animal.id }
                    if !credits.isEmpty {
                        Section {
                            ForEach(credits) { credit in
                                CreditRow(credit: credit)
                            }
                        } header: {
                            Text(animal.displayName)
                                .font(.headline)
                        }
                    }
                }
            }
            .navigationTitle("사진과 소리 출처")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("닫기") { dismiss() }
                }
            }
        }
    }
}

struct CreditRow: View {
    let credit: MediaCredit

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Label {
                Text(credit.kind == .photo ? "사진" : "소리")
                    .font(.body.weight(.semibold))
            } icon: {
                Image(systemName: credit.kind == .photo ? "photo" : "speaker.wave.2")
            }
            Text(verbatim: "\(credit.author) · \(credit.license)")
                .font(.body)
            if !credit.note.isEmpty {
                Text(verbatim: credit.note)
                    .font(.body)
                    .foregroundStyle(.secondary)
            }
            if let url = URL(string: credit.source) {
                Link("출처 보기", destination: url)
                    .font(.body)
            }
        }
        .padding(.vertical, 2)
    }
}

#Preview {
    CreditsView()
}
