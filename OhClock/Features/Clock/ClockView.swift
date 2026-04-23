import SwiftUI

struct ClockView: View {
    @EnvironmentObject var settings: AppSettings
    @State private var currentTime = ClockTime()
    @State private var timer: Timer?

    var body: some View {
        VStack(spacing: 40) {
            Text("OhClock")
                .font(.largeTitle)
                .fontWeight(.bold)

            VStack(spacing: 20) {
                Text(currentTime.formatted())
                    .font(.system(size: 80, weight: .bold, design: .monospaced))
                    .monospacedDigit()

                Text("Unit: \(settings.selectedTimeUnit.displayName)")
                    .font(.body)
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .border(Color.black, width: 1)

            Spacer()
        }
        .padding()
        .onAppear {
            startTimer()
        }
        .onDisappear {
            stopTimer()
        }
    }

    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            currentTime = ClockTime()
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
}

#Preview {
    ClockView()
        .environmentObject(AppSettings())
}
