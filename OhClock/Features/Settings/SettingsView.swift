import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var settings: AppSettings

    var body: some View {
        VStack(spacing: 20) {
            Text("Settings")
                .font(.largeTitle)
                .fontWeight(.bold)

            VStack(alignment: .leading, spacing: 15) {
                Text("Time Unit")
                    .font(.headline)

                VStack(spacing: 10) {
                    ForEach(TimeUnit.allCases, id: \.self) { unit in
                        Button(action: { settings.selectedTimeUnit = unit }) {
                            HStack {
                                Text(unit.displayName)
                                    .foregroundColor(.black)

                                Spacer()

                                if settings.selectedTimeUnit == unit {
                                    Image(systemName: "checkmark")
                                        .foregroundColor(.black)
                                }
                            }
                            .padding()
                            .border(Color.black, width: 1)
                        }
                    }
                }
            }
            .padding()

            Spacer()
        }
        .padding()
    }
}

#Preview {
    SettingsView()
        .environmentObject(AppSettings())
}
