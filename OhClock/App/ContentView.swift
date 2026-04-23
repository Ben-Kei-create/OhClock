import SwiftUI

struct ContentView: View {
    @EnvironmentObject var settings: AppSettings
    @State private var selectedTab: Tab = .clock

    enum Tab {
        case clock
        case settings
    }

    var body: some View {
        ZStack {
            VStack {
                switch selectedTab {
                case .clock:
                    ClockView()
                case .settings:
                    SettingsView()
                }

                Spacer()

                tabBar
            }
        }
        .environmentObject(settings)
    }

    private var tabBar: some View {
        HStack {
            Button(action: { selectedTab = .clock }) {
                VStack {
                    Image(systemName: "clock.fill")
                    Text("Clock")
                        .font(.caption)
                }
                .frame(maxWidth: .infinity)
                .foregroundColor(selectedTab == .clock ? .black : .gray)
            }

            Button(action: { selectedTab = .settings }) {
                VStack {
                    Image(systemName: "gear")
                    Text("Settings")
                        .font(.caption)
                }
                .frame(maxWidth: .infinity)
                .foregroundColor(selectedTab == .settings ? .black : .gray)
            }
        }
        .padding()
        .frame(height: 60)
        .background(Color.white)
        .border(Color.black, width: 1)
    }
}

#Preview {
    ContentView()
        .environmentObject(AppSettings())
}
