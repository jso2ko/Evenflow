import Foundation

enum AlertMessage {
    static let meditation = """
        Your meditation session has finished. Great work!
        """
    
    static func breath(cycles: Int) -> String {
        "You've completed \(cycles) breathing cycles. Well done!"
    }
}
