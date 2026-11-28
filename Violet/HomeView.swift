import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    VStack(spacing: 8) {
                        Image(systemName: "circle.hexagongrid.fill")
                            .font(.system(size: 42))
                            .foregroundStyle(Color.violetAccent)
                        Text("Violet")
                            .font(.largeTitle.bold())
                            .foregroundStyle(.white)
                        Text("Device tools, diagnostics and research")
                            .font(.subheadline)
                            .foregroundStyle(Color.violetMuted)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 24)

                    VioletPanel(title: "Device") {
                        infoRow("Model", DeviceInfo.model)
                        infoRow("System", "\(DeviceInfo.systemName) \(DeviceInfo.systemVersion)")
                        infoRow("Name", DeviceInfo.deviceName)
                    }

                    VioletPanel(title: "Project status") {
                        Label("Interface prototype", systemImage: "checkmark.circle.fill")
                            .foregroundStyle(.green)
                        Text("Core system functionality is not implemented. No jailbreak operation is performed.")
                            .font(.footnote)
                            .foregroundStyle(Color.violetMuted)
                    }

                    VioletPanel(title: "Quick note") {
                        Text("Violet is a work in progress. Only use components and binaries whose source and origin you trust.")
                            .font(.footnote)
                            .foregroundStyle(Color.violetMuted)
                    }
                }
                .padding()
            }
            .background(Color.violetBackground.ignoresSafeArea())
            .navigationBarHidden(true)
        }
    }

    private func infoRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title).foregroundStyle(Color.violetMuted)
            Spacer()
            Text(value).foregroundStyle(.white)
                .multilineTextAlignment(.trailing)
        }
        .font(.subheadline)
    }
}
