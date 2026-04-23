import Foundation
import Combine

class AppSettings: ObservableObject {
    @Published var selectedTimeUnit: TimeUnit = .full {
        didSet {
            UserDefaults.standard.set(selectedTimeUnit.rawValue, forKey: "selectedTimeUnit")
        }
    }

    init() {
        if let savedValue = UserDefaults.standard.object(forKey: "selectedTimeUnit") as? Int,
           let unit = TimeUnit(rawValue: savedValue) {
            self.selectedTimeUnit = unit
        }
    }
}
