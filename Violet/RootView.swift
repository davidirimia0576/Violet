import SwiftUI

extension Color {
    static let violetBackground = Color(red: 0.045, green: 0.035, blue: 0.075)
    static let violetPanel = Color(red: 0.105, green: 0.075, blue: 0.16)
    static let violetAccent = Color(red: 0.66, green: 0.43, blue: 1.0)
    static let violetMuted = Color(red: 0.66, green: 0.63, blue: 0.74)
}

struct RootView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "sparkles")
                }

            DiagnosticsView()
                .tabItem {
                    Label("Diagnostics", systemImage: "waveform.path.ecg")
                }

            AboutView()
                .tabItem {
                    Label("About", systemImage: "info.circle")
                }
        }
        .tint(.violetAccent)
        .background(Color.violetBackground)
    }
}

struct VioletPanel<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .foregroundStyle(.white)
            content
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.violetPanel, in: RoundedRectangle(cornerRadius: 18))
    }
}
