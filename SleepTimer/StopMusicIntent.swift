import AppIntents
import MediaPlayer

struct StopMusicIntent: AppIntent {
    static var title: LocalizedStringResource = "Arrêter la musique"
    static var description = IntentDescription("Arrête toute lecture audio en cours")

    func perform() async throws -> some IntentResult {
        await MainActor.run {
            MPMusicPlayerController.systemMusicPlayer.stop()
        }
        return .result()
    }
}
