import SwiftUI

struct DiagnosticsView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    VioletPanel(title: "Diagnostics") {
                        Label("Basic device information available", systemImage: "checkmark.circle")
                            .foregroundStyle(.green)
                        Text("This prototype does not inspect protected system areas, change security settings, or execute privileged code.")
                            .font(.footnote)
                            .foregroundStyle(Color.violetMuted)
                    }

                    VioletPanel(title: "Available information") {
                        diagnosticRow("Device", DeviceInfo.model)
                        diagnosticRow("Operating system", DeviceInfo.systemName)
                        diagnosticRow("OS version", DeviceInfo.systemVersion)
                    }

                    VioletPanel(title: "Coming later") {
                        Text("Additional read-only diagnostics may be added after their data sources and permissions are reviewed.")
                            .font(.footnote)
                            .foregroundStyle(Color.violetMuted)
                    }
                }
                .padding()
            }
            .background(Color.violetBackground.ignoresSafeArea())
            .navigationTitle("Diagnostics")
        }
    }

    private func diagnosticRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title).foregroundStyle(Color.violetMuted)
            Spacer()
            Text(value).foregroundStyle(.white)
        }
        .font(.subheadline)
    }
}
