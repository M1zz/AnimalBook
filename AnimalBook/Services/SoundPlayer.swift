import AVFoundation
import UIKit

/// Plays recorded animal calls.
final class SoundPlayer: NSObject, ObservableObject, AVAudioPlayerDelegate {
    @Published private(set) var playingID: String?

    private var player: AVAudioPlayer?

    override init() {
        super.init()
        try? AVAudioSession.sharedInstance().setCategory(.playback, options: [.mixWithOthers])
    }

    @discardableResult
    func playCry(of animal: Animal) -> Bool {
        guard animal.hasCry,
              let url = Bundle.main.url(forResource: "cry_\(animal.id)", withExtension: "m4a"),
              let newPlayer = try? AVAudioPlayer(contentsOf: url) else { return false }
        stop()
        newPlayer.delegate = self
        newPlayer.play()
        player = newPlayer
        playingID = animal.id
        return true
    }

    func stop() {
        player?.stop()
        player = nil
        playingID = nil
    }

    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        DispatchQueue.main.async {
            if self.player === player { self.playingID = nil }
        }
    }
}

enum Haptics {
    static func tap() {
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
    }

    static func success() {
        UINotificationFeedbackGenerator().notificationOccurred(.success)
    }
}
