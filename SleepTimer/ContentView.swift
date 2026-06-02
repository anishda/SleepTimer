import SwiftUI
import MediaPlayer

struct ContentView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "moon.fill")
                .font(.system(size: 60))
                .foregroundStyle(.indigo)
            Text("Sleep Timer")
                .font(.title2)
            Text("Utilise l'action Raccourcis\n\"Arrêter la musique\"")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .onAppear {
            MPMediaLibrary.requestAuthorization { _ in }
        }
    }
}
