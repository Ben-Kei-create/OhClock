import Foundation

enum TimeUnit: Int, CaseIterable, Codable {
    case full = 60        // 60 minutes
    case half = 30        // 30 minutes
    case third = 20       // 20 minutes
    case quarter = 15     // 15 minutes
    case sixth = 10       // 10 minutes
    case twelfth = 5      // 5 minutes

    var displayName: String {
        switch self {
        case .full: return "60 min"
        case .half: return "30 min"
        case .third: return "20 min"
        case .quarter: return "15 min"
        case .sixth: return "10 min"
        case .twelfth: return "5 min"
        }
    }

    var divisor: Int {
        rawValue
    }
}
