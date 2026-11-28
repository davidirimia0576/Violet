import SwiftUI

struct VioletTerminalView: View {
    @State private var command = ""
    @State private var output: [String] = [
        "Violet Console [prototype]",
        "Type 'help' to see available commands.",
        ""
    ]

    private let promptColor = Color(red: 0.55, green: 1.0, blue: 0.72)

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                HStack {
                    Circle().fill(Color.red.opacity(0.9)).frame(width: 9, height: 9)
                    Circle().fill(Color.yellow.opacity(0.9)).frame(width: 9, height: 9)
                    Circle().fill(Color.green.opacity(0.9)).frame(width: 9, height: 9)
                    Spacer()
                    Text("VIOLET SHELL").font(.caption.monospaced().bold()).tracking(1.2).foregroundStyle(promptColor)
                    Spacer()
                    Text("LOCAL").font(.caption2.monospaced()).foregroundStyle(Color.violetMuted)
                }
                .padding(14)
                .background(Color.black.opacity(0.35))

                ScrollView {
                    VStack(alignment: .leading, spacing: 7) {
                        ForEach(Array(output.enumerated()), id: \.offset) { _, line in
                            Text(line.isEmpty ? " " : line)
                                .font(.system(size: 12, weight: .medium, design: .monospaced))
                                .foregroundStyle(line.hasPrefix("$") ? promptColor : Color.white.opacity(0.86))
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .textSelection(.enabled)
                        }
                    }
                    .padding(14)
                }

                HStack(spacing: 9) {
                    Text("$").font(.system(.body, design: .monospaced).bold()).foregroundStyle(promptColor)
                    TextField("Enter a Violet command", text: $command)
                        .font(.system(.body, design: .monospaced))
                        .foregroundStyle(.white)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                        .submitLabel(.send)
                        .onSubmit(runCommand)
                    Button(action: runCommand) {
                        Image(systemName: "arrow.up.circle.fill").font(.title2).foregroundStyle(promptColor)
                    }
                    .disabled(command.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                .padding(13)
                .background(Color.white.opacity(0.06))
            }
            .background(Color(red: 0.025, green: 0.035, blue: 0.035).ignoresSafeArea())
            .navigationTitle("Terminal")
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }

    private func runCommand() {
        let input = command.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !input.isEmpty else { return }
        output.append("$ " + input)
        switch input.lowercased() {
        case "help":
            output += ["Available commands:", "  help       Show this help", "  device     Show basic device details", "  version    Show iOS and Violet versions", "  status     Show prototype status", "  clear      Clear the console"]
        case "device":
            output += ["Model: \(DeviceInfo.model)", "Name: \(DeviceInfo.deviceName)"]
        case "version":
            output += ["iOS: \(DeviceInfo.systemVersion)", "Violet: \(DeviceInfo.appVersion)"]
        case "status":
            output += ["UI: operational", "Jailbreak engine: not installed", "Privilege access: unavailable"]
        case "clear":
            output = ["Violet Console [prototype]", ""]
        default:
            output.append("Command not found. Type 'help'.")
        }
        command = ""
    }
}
