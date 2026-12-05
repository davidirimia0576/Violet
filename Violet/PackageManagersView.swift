import SwiftUI

private struct PackageTool: Identifiable {
    let name: String
    let kind: String
    let detail: String
    let symbol: String
    let url: String
    let status: String
    var id: String { name }
}

struct PackageManagersView: View {
    private let managers: [PackageTool] = [
        PackageTool(name: "Sileo", kind: "Package manager", detail: "Modern APT frontend commonly used with current jailbreak bootstraps.", symbol: "shippingbox.fill", url: "https://github.com/Sileo/Sileo", status: "Requires jailbreak + bootstrap"),
        PackageTool(name: "Zebra", kind: "Package manager", detail: "A lightweight alternative package manager with repository support.", symbol: "shippingbox", url: "https://getzbra.com", status: "Requires jailbreak + bootstrap"),
        PackageTool(name: "Installer 5", kind: "Alternative manager", detail: "Another package manager option; compatibility depends on the jailbreak environment.", symbol: "square.stack.3d.up", url: "https://apptapp.me", status: "Legacy / verify compatibility")
    ]

    private let signingTools: [PackageTool] = [
        PackageTool(name: "TrollStore", kind: "Persistent IPA installer", detail: "Uses a CoreTrust signing vulnerability on specifically supported firmware. The published compatibility guide does not include iOS 27.", symbol: "checkmark.seal", url: "https://github.com/opa334/TrollStore", status: "Not supported on documented iOS 27 builds"),
        PackageTool(name: "TrollStore Lite", kind: "Jailbreak-dependent IPA installer", detail: "A separate variant intended for jailbroken environments; it is not a standalone TrollStore exploit.", symbol: "app.badge.checkmark", url: "https://havoc.app/package/trollstorelite", status: "Requires jailbreak; iOS 27 compatibility unverified")
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VioletHeader(subtitle: "Package & app installation tools")

                    VioletPanel(title: "Bootstrap environment") {
                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "shippingbox.fill")
                                .font(.title2)
                                .foregroundStyle(Color.violetAccent)
                                .frame(width: 44, height: 44)
                                .background(Color.violetAccent.opacity(0.14), in: RoundedRectangle(cornerRadius: 13))
                            VStack(alignment: .leading, spacing: 5) {
                                HStack {
                                    Text("Procursus").font(.headline).foregroundStyle(.white)
                                    Spacer()
                                    Text("PLANNED").font(.caption2.bold()).tracking(0.7)
                                        .foregroundStyle(.orange)
                                }
                                Text("Modern open-source bootstrap for Darwin-based systems. Designed to provide core Unix tools and support package managers such as Sileo and Zebra.")
                                    .font(.caption).foregroundStyle(Color.violetMuted)
                                Link("Official Procursus project ↗", destination: URL(string: "https://github.com/ProcursusTeam/Procursus")!)
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(Color.violetAccent)
                            }
                        }
                        .padding(.vertical, 4)

                        HStack(spacing: 9) {
                            Image(systemName: "hourglass")
                                .foregroundStyle(.orange)
                            VStack(alignment: .leading, spacing: 3) {
                                Text("Waiting for exploit integration")
                                    .font(.subheadline.weight(.semibold)).foregroundStyle(.white)
                                Text("Violet cannot install Procursus yet. A compatible exploit, device-specific installation method and verified bootstrap package are required first.")
                                    .font(.caption).foregroundStyle(Color.violetMuted)
                            }
                        }
                        .padding(12)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.white.opacity(0.045), in: RoundedRectangle(cornerRadius: 14))

                        Button {} label: {
                            Label("Bootstrap installer unavailable", systemImage: "lock.fill")
                                .font(.subheadline.weight(.semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                        }
                        .buttonStyle(.bordered)
                        .tint(Color.violetAccent)
                        .disabled(true)
                    }

                    VioletPanel(title: "Package managers") {
                        Text("These manage tweak and package repositories after a compatible jailbreak bootstrap is installed.")
                            .font(.footnote).foregroundStyle(Color.violetMuted)
                        ForEach(managers) { tool in
                            toolRow(tool)
                        }
                    }

                    VioletPanel(title: "IPA installers") {
                        Text("These install apps; they are not substitutes for Sileo or Zebra.")
                            .font(.footnote).foregroundStyle(Color.violetMuted)
                        ForEach(signingTools) { tool in
                            toolRow(tool)
                        }
                    }

                    VioletPanel(title: "Violet status") {
                        Label("No package manager is installed by Violet yet", systemImage: "info.circle.fill")
                            .font(.subheadline.weight(.semibold)).foregroundStyle(.white)
                        Text("This screen is an information and launch-links hub only. It does not install packages, modify the filesystem, or claim jailbreak access.")
                            .font(.footnote).foregroundStyle(Color.violetMuted)
                    }
                }
                .padding()
            }
            .background(Color.violetBackground.ignoresSafeArea())
            .navigationTitle("Packages")
        }
    }

    @ViewBuilder
    private func toolRow(_ tool: PackageTool) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: tool.symbol)
                .font(.title3)
                .foregroundStyle(Color.violetAccent)
                .frame(width: 40, height: 40)
                .background(Color.violetAccent.opacity(0.13), in: RoundedRectangle(cornerRadius: 12))
            VStack(alignment: .leading, spacing: 5) {
                HStack {
                    Text(tool.name).font(.headline).foregroundStyle(.white)
                    Spacer()
                    Link("Project ↗", destination: URL(string: tool.url)!)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.violetAccent)
                }
                Text(tool.kind.uppercased()).font(.caption2.bold()).tracking(0.8).foregroundStyle(Color.violetMuted)
                Text(tool.detail).font(.caption).foregroundStyle(Color.violetMuted)
                Text(tool.status).font(.caption.weight(.semibold)).foregroundStyle(.orange)
            }
        }
        .padding(.vertical, 7)
    }
}
