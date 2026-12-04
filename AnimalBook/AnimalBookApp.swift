import SwiftUI

@main
struct AnimalBookApp: App {
    @StateObject private var progress = ProgressStore()
    @StateObject private var sound = SoundPlayer()

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environmentObject(progress)
                .environmentObject(sound)
        }
    }
}
