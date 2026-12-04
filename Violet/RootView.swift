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
    @AppStorage("violet.terms.accepted") private var termsAccepted = false
    @AppStorage("violet.layout") private var selectedLayout = VioletLayout.violet.rawValue
    @State private var termsDeclined = false

    private var layout: VioletLayout {
        VioletLayout(rawValue: selectedLayout) ?? .violet
    }

    var body: some View {
        Group {
            if termsAccepted {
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
            } else if termsDeclined {
                TermsDeclinedView()
            } else {
                TermsOfServiceView(
                    onAccept: { termsAccepted = true },
                    onDecline: { termsDeclined = true }
                )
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
        DopamineDashboardView()
            .preferredColorScheme(.dark)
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
    @AppStorage("violet.layout") private var selectedLayout = VioletLayout.dopamine.rawValue
    @State private var showingSettings = false
    @State private var showingCredits = false
    @State private var showingMessage = false
    @State private var message = ""

    private let menu: [(String, String, String)] = [
        ("Settings", "Configure Violet options", "gearshape"),
        ("Restart SpringBoard", "Restart the iOS home screen", "arrow.clockwise"),
        ("Reboot Userspace", "Restart the userspace environment", "restart"),
        ("Credits", "Project information", "person.2")
    ]

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.30, green: 0.10, blue: 0.52),
                    Color(red: 0.16, green: 0.055, blue: 0.31),
                    Color(red: 0.045, green: 0.025, blue: 0.09)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 22) {
                    HStack {
                        Spacer()
                        Menu {
                            ForEach(VioletLayout.allCases) { option in
                                Button {
                                    withAnimation(.easeInOut(duration: 0.2)) {
                                        selectedLayout = option.rawValue
                                    }
                                } label: {
                                    if selectedLayout == option.rawValue {
                                        Label(option.rawValue, systemImage: "checkmark")
                                    } else {
                                        Text(option.rawValue)
                                    }
                                }
                            }
                        } label: {
                            Label("Change layout", systemImage: "slider.horizontal.3")
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(.white)
                                .padding(.horizontal, 13)
                                .padding(.vertical, 9)
                                .background(.white.opacity(0.12), in: Capsule())
                                .overlay(Capsule().stroke(.white.opacity(0.18), lineWidth: 1))
                        }
                    }
                    .padding(.top, 8)

                    VStack(spacing: 9) {
                        ZStack {
                            Circle().fill(Color.violetAccent.opacity(0.22)).frame(width: 92, height: 92)
                                .overlay(Circle().stroke(Color.violetAccent.opacity(0.45), lineWidth: 1))
                            Image(systemName: "circle.hexagongrid.fill")
                                .font(.system(size: 48, weight: .medium))
                                .foregroundStyle(.white)
                        }
                        Text("Violet")
                            .font(.system(size: 38, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                        Text("iOS utility & jailbreak research")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.78))
                        Text("A15  •  iOS \(DeviceInfo.systemVersion)")
                            .font(.caption.monospaced())
                            .foregroundStyle(.white.opacity(0.62))
                    }
                    .padding(.top, 28)

                    VStack(spacing: 0) {
                        ForEach(Array(menu.enumerated()), id: \.offset) { index, item in
                            Button {
                                handleMenu(item.0)
                            } label: {
                                HStack(spacing: 14) {
                                    Image(systemName: item.2)
                                        .font(.system(size: 17, weight: .medium))
                                        .foregroundStyle(.white.opacity(0.92))
                                        .frame(width: 25)
                                    VStack(alignment: .leading, spacing: 3) {
                                        Text(item.0)
                                            .font(.system(size: 16, weight: .semibold))
                                            .foregroundStyle(.white)
                                        Text(item.1)
                                            .font(.system(size: 12))
                                            .foregroundStyle(.white.opacity(0.58))
                                    }
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 12, weight: .semibold))
                                        .foregroundStyle(.white.opacity(0.48))
                                }
                                .padding(.horizontal, 17)
                                .padding(.vertical, 16)
                                .contentShape(Rectangle())
                            }
                            .buttonStyle(.plain)
                            if index != menu.count - 1 {
                                Rectangle()
                                    .fill(.white.opacity(0.10))
                                    .frame(height: 1)
                                    .padding(.leading, 55)
                            }
                        }
                    }
                    .background(.black.opacity(0.28), in: RoundedRectangle(cornerRadius: 19, style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: 19).stroke(.white.opacity(0.12), lineWidth: 1))

                    VStack(spacing: 9) {
                        Button {
                            message = "The jailbreak engine has not been implemented. Violet is currently an interface prototype and cannot jailbreak this device."
                            showingMessage = true
                        } label: {
                            HStack(spacing: 10) {
                                Image(systemName: "lock")
                                Text("Jailbreak unavailable")
                            }
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundStyle(.white.opacity(0.92))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 17)
                            .background(Color.violetAccent.opacity(0.30), in: Capsule())
                            .overlay(Capsule().stroke(Color.violetAccent.opacity(0.55), lineWidth: 1))
                        }
                        Text("Prototype only • No jailbreak is active")
                            .font(.caption2)
                            .foregroundStyle(.white.opacity(0.58))
                    }
                    .padding(.top, 2)
                    .padding(.bottom, 30)
                }
                .padding(.horizontal, 22)
                .frame(maxWidth: 520)
                .frame(maxWidth: .infinity)
            }
        }
        .sheet(isPresented: $showingSettings) {
            DopamineStyleSettings()
        }
        .sheet(isPresented: $showingCredits) {
            NavigationStack {
                VStack(spacing: 12) {
                    Image(systemName: "circle.hexagongrid.fill")
                        .font(.system(size: 48))
                        .foregroundStyle(Color.violetAccent)
                    Text("Violet").font(.title.bold())
                    Text("An independent iOS utility and jailbreak research prototype.")
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.secondary)
                    Text("App creator: David (@1_david.2024)")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.primary)
                    Text("Exploit author: Misa (@ilovejapuszko_)")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.primary)
                    Text("Inspired by the compact action-menu layout of jailbreak utilities; not affiliated with Dopamine.")
                        .font(.footnote)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.secondary)
                }
                .padding(30)
                .navigationTitle("Credits")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Done") { showingCredits = false }
                    }
                }
            }
            .presentationDetents([.medium])
        }
        .alert("Violet", isPresented: $showingMessage) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(message)
        }
    }

    private func handleMenu(_ title: String) {
        switch title {
        case "Settings":
            showingSettings = true
        case "Credits":
            showingCredits = true
        case "Restart SpringBoard", "Reboot Userspace":
            message = "This action requires a working jailbreak environment. It is disabled in this Violet prototype."
            showingMessage = true
        default:
            break
        }
    }
}

private struct DopamineStyleSettings: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage("violet.dopamine.tweaks") private var tweakInjection = true
    @AppStorage("violet.dopamine.hideStatus") private var hideJailbreakStatus = false
    @AppStorage("violet.dopamine.safeMode") private var safeMode = false
    @AppStorage("violet.dopamine.verbose") private var verboseLogs = false
    @AppStorage("violet.dopamine.haptics") private var haptics = true
    @AppStorage("violet.dopamine.confirmActions") private var confirmActions = true
    @AppStorage("violet.dopamine.showDeviceInfo") private var showDeviceInfo = true
    @AppStorage("violet.dopamine.packageManager") private var packageManager = "Sileo"
    @State private var showingResetConfirmation = false
    @State private var showingInfo = false

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Preferred manager", selection: $packageManager) {
                        Text("Sileo").tag("Sileo")
                        Text("Zebra").tag("Zebra")
                    }
                    LabeledContent("Current selection", value: packageManager)
                } header: {
                    Text("Package manager")
                } footer: {
                    Text("This sets Violet's preference only. It does not install, launch, or switch package managers.")
                }

                Section {
                    Toggle("Tweak injection", isOn: $tweakInjection)
                    Toggle("Hide jailbreak status", isOn: $hideJailbreakStatus)
                    Toggle("Safe mode preference", isOn: $safeMode)
                } header: {
                    Text("Jailbreak")
                } footer: {
                    Text("These are saved UI preferences for a future supported integration. They do not enable injection, hide a jailbreak, or change system security.")
                }

                Section {
                    Toggle("Haptic feedback", isOn: $haptics)
                    Toggle("Confirm sensitive actions", isOn: $confirmActions)
                    Toggle("Show device details on home", isOn: $showDeviceInfo)
                } header: {
                    Text("User experience")
                }

                Section {
                    Toggle("Verbose logging", isOn: $verboseLogs)
                    Button {
                        showingInfo = true
                    } label: {
                        Label("About diagnostics and logs", systemImage: "info.circle")
                    }
                } header: {
                    Text("Diagnostics")
                } footer: {
                    Text("Verbose logging is a preference placeholder; this build does not collect or export system logs.")
                }

                Section {
                    LabeledContent("Device", value: DeviceInfo.model)
                    LabeledContent("System", value: "\(DeviceInfo.systemName) \(DeviceInfo.systemVersion)")
                    LabeledContent("Violet version", value: DeviceInfo.appVersion)
                } header: {
                    Text("Device information")
                }

                Section {
                    Button("Reset Violet settings", role: .destructive) {
                        showingResetConfirmation = true
                    }
                } footer: {
                    Text("Resets the preferences on this screen to their defaults.")
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
            .confirmationDialog("Reset all Violet settings?", isPresented: $showingResetConfirmation, titleVisibility: .visible) {
                Button("Reset settings", role: .destructive) {
                    packageManager = "Sileo"
                    tweakInjection = true
                    hideJailbreakStatus = false
                    safeMode = false
                    verboseLogs = false
                    haptics = true
                    confirmActions = true
                    showDeviceInfo = true
                }
                Button("Cancel", role: .cancel) { }
            }
            .alert("Diagnostics", isPresented: $showingInfo) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Violet currently reads only standard device information. These settings do not access protected files, run privileged commands, or create diagnostic reports.")
            }
        }
    }
}
