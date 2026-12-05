import SwiftUI

extension Color {
    static let violetBackground = Color(red: 0.035, green: 0.025, blue: 0.065)
    static let violetPanel = Color(red: 0.105, green: 0.075, blue: 0.16)
    static let violetAccent = Color(red: 0.69, green: 0.43, blue: 1.0)
    static let violetMuted = Color(red: 0.68, green: 0.64, blue: 0.76)
    static let violetLine = Color.white.opacity(0.08)
}

struct RootView: View {
    @AppStorage("violet.terms.accepted") private var termsAccepted = false
    @State private var termsDeclined = false

    var body: some View {
        Group {
            if termsAccepted {
                DopamineMainLayout()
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

struct DopamineMainLayout: View {
    var body: some View {
        DopamineDashboardView()
            .preferredColorScheme(.dark)
    }
}

struct DopamineDashboardView: View {
    @State private var showingSettings = false
    @State private var showingCredits = false
    @State private var showingMessage = false
    @State private var showingInstallOptions = false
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
                            showingInstallOptions = true
                        } label: {
                            HStack(spacing: 10) {
                                Image(systemName: "bolt.fill")
                                Text("Jailbreak")
                            }
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundStyle(.white.opacity(0.92))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 17)
                            .background(Color.violetAccent.opacity(0.30), in: Capsule())
                            .overlay(Capsule().stroke(Color.violetAccent.opacity(0.55), lineWidth: 1))
                        }
                        Text("Choose which components Violet should prepare to install")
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
        .sheet(isPresented: $showingInstallOptions) {
            JailbreakInstallOptionsView()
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

private struct JailbreakInstallOptionsView: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage("violet.install.procursus") private var installProcursus = true
    @AppStorage("violet.install.sileo") private var installSileo = true
    @AppStorage("violet.install.zebra") private var installZebra = false
    @AppStorage("violet.install.tweakInjection") private var installTweakInjection = true
    @AppStorage("violet.install.openssh") private var installOpenSSH = false
    @AppStorage("violet.install.trollstore") private var installTrollStore = false
    @AppStorage("violet.install.trollstoreLite") private var installTrollStoreLite = false
    @AppStorage("violet.install.newterm3") private var installNewTerm3 = false
    @AppStorage("violet.install.gestaltSuper") private var installGestaltSuper = false
    @AppStorage("violet.install.filza") private var installFilza = false
    @State private var showingUnavailable = false

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Toggle(isOn: $installProcursus) {
                        optionLabel("Procursus", detail: "Bootstrap environment and core command-line tools", symbol: "shippingbox.fill")
                    }
                } header: {
                    Text("Bootstrap")
                } footer: {
                    Text("A bootstrap is required before package managers and many jailbreak components can work.")
                }

                Section {
                    Toggle(isOn: $installSileo) {
                        optionLabel("Sileo", detail: "Modern package manager", symbol: "shippingbox")
                    }
                    Toggle(isOn: $installZebra) {
                        optionLabel("Zebra", detail: "Alternative package manager", symbol: "shippingbox")
                    }
                } header: {
                    Text("Package managers")
                } footer: {
                    Text("You can select one or both. These choices are saved locally.")
                }

                Section {
                    Toggle(isOn: $installTweakInjection) {
                        optionLabel("Tweak injection (ElleKit)", detail: "Load compatible tweaks into supported processes", symbol: "puzzlepiece.extension")
                    }
                    Toggle(isOn: $installOpenSSH) {
                        optionLabel("OpenSSH", detail: "Remote shell access over SSH", symbol: "terminal")
                    }
                } header: {
                    Text("Additional components")
                } footer: {
                    Text("Component availability and compatibility depend on the eventual jailbreak and iOS version.")
                }

                Section {
                    Toggle(isOn: $installTrollStore) {
                        optionLabel("TrollStore", detail: "Persistent IPA installer (firmware compatibility required)", symbol: "app.badge.checkmark")
                    }
                    Toggle(isOn: $installTrollStoreLite) {
                        optionLabel("TrollStore Lite", detail: "Jailbreak-dependent IPA installer variant", symbol: "app.badge")
                    }
                } header: {
                    Text("IPA installation")
                } footer: {
                    Text("TrollStore and TrollStore Lite have different requirements. Neither is confirmed compatible with iOS 27; selecting them does not install or enable signing.")
                }

                Section {
                    Toggle(isOn: $installNewTerm3) {
                        optionLabel("NewTerm 3 Beta", detail: "On-device terminal emulator", symbol: "terminal")
                    }
                    Toggle(isOn: $installGestaltSuper) {
                        optionLabel("Gestalt Super", detail: "Device configuration and customisation utility", symbol: "slider.horizontal.3")
                    }
                    Toggle(isOn: $installFilza) {
                        optionLabel("Filza", detail: "On-device file manager", symbol: "folder")
                    }
                } header: {
                    Text("Extra utilities")
                } footer: {
                    Text("These tools require compatible builds and the appropriate jailbreak environment. iOS 27 support has not been verified.")
                }

                Section {
                    Label("Installation is not available yet", systemImage: "lock.fill")
                        .font(.subheadline.weight(.semibold))
                    Text("Violet is waiting for a verified exploit and a compatible installation method. This menu currently saves your preferences only; it does not install anything or modify your device.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Jailbreak options")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") { dismiss() }
                        .fontWeight(.semibold)
                }
            }
            .safeAreaInset(edge: .bottom) {
                Button {
                    showingUnavailable = true
                } label: {
                    Text("Continue")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                }
                .buttonStyle(.borderedProminent)
                .tint(Color.violetAccent)
                .padding(.horizontal)
                .padding(.top, 8)
                .background(.ultraThinMaterial)
            }
            .alert("Jailbreak unavailable", isPresented: $showingUnavailable) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Your installation choices have been saved. Actual installation will be enabled only after Violet has a verified exploit and compatible installer.")
            }
        }
        .preferredColorScheme(.dark)
    }

    private func optionLabel(_ title: String, detail: String, symbol: String) -> some View {
        HStack(spacing: 11) {
            Image(systemName: symbol)
                .foregroundStyle(Color.violetAccent)
                .frame(width: 24)
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(.body.weight(.medium))
                Text(detail).font(.caption).foregroundStyle(.secondary)
            }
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
