import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    VioletHeader(subtitle: "iOS utility & research")

                    HStack(spacing: 12) {
                        summaryCard("DEVICE", DeviceInfo.model, "iphone")
                        summaryCard("iOS VERSION", DeviceInfo.systemVersion, "gearshape")
                    }

                    VioletPanel(title: "Project status") {
                        HStack(spacing: 9) {
                            Image(systemName: "checkmark.circle.fill").foregroundStyle(.green)
                            Text("Interface prototype ready").font(.subheadline.weight(.semibold)).foregroundStyle(.white)
                        }
                        Text("The app is prepared for future integration work, but no jailbreak operation is currently implemented.")
                            .font(.footnote).foregroundStyle(Color.violetMuted)
                    }

                    VioletPanel(title: "Quick access") {
                        Label("Read-only device diagnostics", systemImage: "waveform.path.ecg").foregroundStyle(.white)
                        Label("Three selectable interface styles", systemImage: "paintpalette").foregroundStyle(.white)
                        Label("Built-in Violet command console", systemImage: "terminal").foregroundStyle(.white)
                    }

                    Text("Only use components and binaries whose source and origin you trust.")
                        .font(.footnote).foregroundStyle(Color.violetMuted)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding()
            }
            .background(Color.violetBackground.ignoresSafeArea())
            .navigationTitle("Home")
        }
    }

    private func summaryCard(_ title: String, _ value: String, _ icon: String) -> some View {
        VStack(alignment: .leading, spacing: 9) {
            Image(systemName: icon).foregroundStyle(Color.violetAccent)
            Text(title).font(.caption.bold()).tracking(0.7).foregroundStyle(Color.violetMuted)
            Text(value).font(.headline).foregroundStyle(.white).lineLimit(1).minimumScaleFactor(0.75)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(15)
        .background(Color.violetPanel, in: RoundedRectangle(cornerRadius: 19))
        .overlay(RoundedRectangle(cornerRadius: 19).stroke(Color.violetLine, lineWidth: 1))
    }
}
