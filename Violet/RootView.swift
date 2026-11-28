import SwiftUI

enum VioletLayout: String, CaseIterable, Identifiable {
    case violet = "Violet"
    case terminal = "Terminal"
    case dopamine = "Dopamine"

    var id: String { rawValue }
    var subtitle: String {
        switch self {
        case .violet: return "The original Violet experience"
        case .terminal: return "A compact, console-style interface"
        case .dopamine: return "A clean, utility-focused interface"
        }
    }
    var symbol: String {
        switch self {
        case .violet: return "sparkles"
        case .terminal: return "terminal"
        case .dopamine: return "square.grid.2x2"
        }
    }
}

extension Color {
    static let violetBackground = Color(red: 0.035, green: 0.025, blue: 0.065)
    static let violetPanel = Color(red: 0.105, green: 0.075, blue: 0.16)
    static let violetAccent = Color(red: 0.69, green: 0.43, blue: 1.0)
    static let violetMuted = Color(red: 0.68, green: 0.64, blue: 0.76)
    static let violetLine = Color.white.opacity(0.08)
}

struct RootView: View {
    @AppStorage("violet.layout") private var selectedLayout = VioletLayout.violet.rawValue

    private var layout: VioletLayout {
        VioletLayout(rawValue: selectedLayout) ?? .violet
    }

    var body: some View {
        Group {
            switch layout {
            case .violet:
                VioletMainLayout()
            case .terminal:
                TerminalMainLayout()
            case .dopamine:
                DopamineMainLayout()
            }
        }
        .preferredColorScheme(.dark)
        .animation(.easeInOut(duration: 0.2), value: selectedLayout)
    }
}

struct VioletPanel<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 13) {
            Text(title.uppercased())
                .font(.caption.weight(.bold))
                .tracking(1.1)
                .foregroundStyle(Color.violetMuted)
            content
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(Color.violetPanel.gradient)
                .overlay(RoundedRectangle(cornerRadius: 22).stroke(Color.violetLine, lineWidth: 1))
        )
    }
}

struct VioletHeader: View {
    var subtitle: String = "iOS utility & research"

    var body: some View {
        HStack(spacing: 13) {
            ZStack {
                RoundedRectangle(cornerRadius: 17).fill(Color.violetAccent.opacity(0.18))
                Image(systemName: "circle.hexagongrid.fill")
                    .font(.system(size: 28, weight: .medium))
                    .foregroundStyle(Color.violetAccent)
            }
            .frame(width: 56, height: 56)
            VStack(alignment: .leading, spacing: 3) {
                Text("Violet").font(.system(size: 29, weight: .bold, design: .rounded)).foregroundStyle(.white)
                Text(subtitle).font(.subheadline).foregroundStyle(Color.violetMuted)
            }
            Spacer()
            Circle()
                .fill(Color.green)
                .frame(width: 7, height: 7)
                .shadow(color: .green.opacity(0.7), radius: 6)
        }
        .padding(.vertical, 8)
    }
}

struct VioletMainLayout: View {
    var body: some View {
        TabView {
            HomeView().tabItem { Label("Home", systemImage: "house.fill") }
            DiagnosticsView().tabItem { Label("Diagnostics", systemImage: "waveform.path.ecg") }
            PackageManagersView().tabItem { Label("Packages", systemImage: "shippingbox") }
            LayoutSettingsView().tabItem { Label("Interface", systemImage: "slider.horizontal.3") }
            AboutView().tabItem { Label("About", systemImage: "info.circle") }
        }
        .tint(.violetAccent)
    }
}

struct TerminalMainLayout: View {
    var body: some View {
        TabView {
            TerminalDashboardView().tabItem { Label("Overview", systemImage: "square.grid.2x2") }
            VioletTerminalView().tabItem { Label("Terminal", systemImage: "terminal") }
            PackageManagersView().tabItem { Label("Packages", systemImage: "shippingbox") }
            DiagnosticsView().tabItem { Label("Diagnostics", systemImage: "waveform.path.ecg") }
            LayoutSettingsView().tabItem { Label("Interface", systemImage: "slider.horizontal.3") }
        }
        .tint(Color(red: 0.55, green: 1.0, blue: 0.72))
    }
}

struct DopamineMainLayout: View {
    var body: some View {
        TabView {
            DopamineDashboardView().tabItem { Label("Home", systemImage: "square.grid.2x2.fill") }
            DiagnosticsView().tabItem { Label("Device", systemImage: "iphone") }
            PackageManagersView().tabItem { Label("Packages", systemImage: "shippingbox") }
            LayoutSettingsView().tabItem { Label("Appearance", systemImage: "paintpalette") }
            AboutView().tabItem { Label("About", systemImage: "info.circle") }
        }
        .tint(.violetAccent)
    }
}

struct LayoutSettingsView: View {
    @AppStorage("violet.layout") private var selectedLayout = VioletLayout.violet.rawValue

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    VioletHeader(subtitle: "Choose your interface")
                    Text("INTERFACE STYLE").font(.caption.bold()).tracking(1.2).foregroundStyle(Color.violetMuted)
                    ForEach(VioletLayout.allCases) { option in
                        Button {
                            withAnimation(.easeInOut) { selectedLayout = option.rawValue }
                        } label: {
                            HStack(spacing: 14) {
                                Image(systemName: option.symbol)
                                    .font(.title2)
                                    .foregroundStyle(selectedLayout == option.rawValue ? Color.violetAccent : Color.violetMuted)
                                    .frame(width: 42, height: 42)
                                    .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 13))
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(option.rawValue).font(.headline).foregroundStyle(.white)
                                    Text(option.subtitle).font(.caption).foregroundStyle(Color.violetMuted)
                                }
                                Spacer()
                                Image(systemName: selectedLayout == option.rawValue ? "checkmark.circle.fill" : "circle")
                                    .font(.title3)
                                    .foregroundStyle(selectedLayout == option.rawValue ? Color.violetAccent : Color.violetMuted)
                            }
                            .padding(15)
                            .background(Color.violetPanel, in: RoundedRectangle(cornerRadius: 18))
                            .overlay(RoundedRectangle(cornerRadius: 18).stroke(selectedLayout == option.rawValue ? Color.violetAccent.opacity(0.8) : Color.violetLine, lineWidth: 1))
                        }
                        .buttonStyle(.plain)
                    }
                    Text("Your choice is saved automatically on this device.")
                        .font(.footnote).foregroundStyle(Color.violetMuted)
                }
                .padding()
            }
            .background(Color.violetBackground.ignoresSafeArea())
            .navigationTitle("Interface")
        }
    }
}

struct TerminalDashboardView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 17) {
                    VStack(alignment: .leading, spacing: 7) {
                        Text("VIOLET // CONSOLE").font(.caption.monospaced().weight(.bold)).tracking(1.4).foregroundStyle(Color.green)
                        Text("System overview").font(.largeTitle.bold()).foregroundStyle(.white)
                        Text("A terminal-inspired view of your device tools.").font(.subheadline).foregroundStyle(Color.violetMuted)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading).padding(.top, 12)
                    VioletPanel(title: "Device") {
                        terminalRow("Model", DeviceInfo.model)
                        terminalRow("System", "\(DeviceInfo.systemName) \(DeviceInfo.systemVersion)")
                        terminalRow("App", DeviceInfo.appVersion)
                    }
                    VioletPanel(title: "Session") {
                        Label("Violet interface active", systemImage: "checkmark.circle.fill").foregroundStyle(Color.green)
                        Text("No privileged commands are available in this prototype.").font(.footnote).foregroundStyle(Color.violetMuted)
                    }
                }.padding()
            }
            .background(Color.violetBackground.ignoresSafeArea())
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }

    private func terminalRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title.lowercased()).font(.system(.caption, design: .monospaced)).foregroundStyle(Color.violetMuted)
            Spacer()
            Text(value).font(.system(.caption, design: .monospaced)).foregroundStyle(.white)
        }
    }
}

struct DopamineDashboardView: View {
    private let tiles: [(String, String, String)] = [
        ("Device information", "Read basic model and iOS details", "iphone"),
        ("Diagnostics", "View available read-only checks", "waveform.path.ecg"),
        ("Research status", "Exploit integration is not available yet", "hourglass")
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 19) {
                    VioletHeader(subtitle: "Your device, at a glance")
                    HStack(spacing: 12) {
                        metric("DEVICE", DeviceInfo.model, "iphone")
                        metric("iOS", DeviceInfo.systemVersion, "gearshape")
                    }
                    ForEach(tiles, id: \.0) { tile in
                        HStack(spacing: 14) {
                            Image(systemName: tile.2).font(.title2).foregroundStyle(Color.violetAccent)
                                .frame(width: 46, height: 46).background(Color.violetAccent.opacity(0.13), in: RoundedRectangle(cornerRadius: 14))
                            VStack(alignment: .leading, spacing: 4) {
                                Text(tile.0).font(.headline).foregroundStyle(.white)
                                Text(tile.1).font(.caption).foregroundStyle(Color.violetMuted)
                            }
                            Spacer()
                            Image(systemName: "chevron.right").font(.caption.bold()).foregroundStyle(Color.violetMuted)
                        }
                        .padding(15)
                        .background(Color.violetPanel, in: RoundedRectangle(cornerRadius: 18))
                        .overlay(RoundedRectangle(cornerRadius: 18).stroke(Color.violetLine, lineWidth: 1))
                    }
                    Text("Violet is a prototype. No jailbreak operation is performed.").font(.footnote).foregroundStyle(Color.violetMuted)
                }.padding()
            }
            .background(Color.violetBackground.ignoresSafeArea())
            .navigationTitle("Dashboard")
        }
    }

    private func metric(_ title: String, _ value: String, _ icon: String) -> some View {
        VStack(alignment: .leading, spacing: 9) {
            Image(systemName: icon).foregroundStyle(Color.violetAccent)
            Text(title).font(.caption.bold()).foregroundStyle(Color.violetMuted)
            Text(value).font(.headline).foregroundStyle(.white).lineLimit(1).minimumScaleFactor(0.75)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(15).background(Color.violetPanel, in: RoundedRectangle(cornerRadius: 18))
    }
}
