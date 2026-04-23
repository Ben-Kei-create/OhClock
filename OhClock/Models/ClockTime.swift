import Foundation

struct ClockTime {
    let hour: Int
    let minute: Int
    let second: Int

    init(from date: Date = Date()) {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.hour, .minute, .second], from: date)

        self.hour = components.hour ?? 0
        self.minute = components.minute ?? 0
        self.second = components.second ?? 0
    }

    func formatted() -> String {
        String(format: "%02d:%02d:%02d", hour, minute, second)
    }
}
