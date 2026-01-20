import AVFoundation

class AudioManager {
    static let shared = AudioManager()
    
    private var player: AVAudioPlayer?
    private init() {}
    
    func playSound(_ sound: Sound) {
        guard let url = Bundle.main.url(
            forResource: sound.rawValue, withExtension: "mp3"
        ) else { return }
        
        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.play()
        } catch {
            print(error.localizedDescription)
        }
    }
}

enum Sound: String {
    case chime, completion, energy
}
