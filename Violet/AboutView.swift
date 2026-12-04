import SwiftUI

struct AboutView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 18) {
                Image(systemName: "circle.hexagongrid.fill")
                    .font(.system(size: 54))
                    .foregroundStyle(Color.violetAccent)

                Text("Violet")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                Text("An independent iOS utility prototype.")
                    .foregroundStyle(Color.violetMuted)

                VioletPanel(title: "About this build") {
                    infoRow("App version", DeviceInfo.appVersion)
                    infoRow("Minimum iOS", "16.0")
                    infoRow("Status", "Pre-release prototype")
                }

                VioletPanel(title: "Credits") {
                    infoRow("App creator", "David • @1_david.2024")
                    infoRow("Exploit author", "Misa • @ilovejapuszko_")
                }

                Text("Not affiliated with Apple or Dopamine.")
                    .font(.caption)
                    .foregroundStyle(Color.violetMuted)
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.violetBackground.ignoresSafeArea())
            .navigationTitle("About")
        }
    }

    private func infoRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title).foregroundStyle(Color.violetMuted)
            Spacer()
            Text(value).foregroundStyle(.white)
        }
        .font(.subheadline)
    }
}
