import SwiftUI

struct DiagnosticsView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    VioletPanel(title: "System check") {
                        Label("Basic device information available", systemImage: "checkmark.circle.fill")
                            .foregroundStyle(.green)
                        Text("This prototype only reads information exposed through standard iOS APIs. It does not inspect protected areas or execute privileged code.")
                            .font(.footnote).foregroundStyle(Color.violetMuted)
                    }

                    VioletPanel(title: "Device information") {
                        diagnosticRow("Device", DeviceInfo.model)
                        diagnosticRow("Operating system", DeviceInfo.systemName)
                        diagnosticRow("OS version", DeviceInfo.systemVersion)
                        diagnosticRow("App version", DeviceInfo.appVersion)
                    }

                    VioletPanel(title: "Integration readiness") {
                        readinessRow("Interface", true)
                        readinessRow("Device identification", true)
                        readinessRow("Exploit engine", false)
                        readinessRow("Bootstrap", false)
                        readinessRow("Package manager", false)
                        Text("Unavailable items require verified release components and a supported installation method.")
                            .font(.footnote).foregroundStyle(Color.violetMuted).padding(.top, 3)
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
            Text(value).foregroundStyle(.white).multilineTextAlignment(.trailing)
        }
        .font(.subheadline)
    }

    private func readinessRow(_ title: String, _ ready: Bool) -> some View {
        HStack {
            Text(title).font(.subheadline).foregroundStyle(.white)
            Spacer()
            Label(ready ? "Ready" : "Pending", systemImage: ready ? "checkmark.circle.fill" : "clock")
                .font(.caption.weight(.semibold))
                .foregroundStyle(ready ? Color.green : Color.orange)
        }
    }
}
