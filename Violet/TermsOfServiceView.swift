import SwiftUI

struct TermsOfServiceView: View {
    let onAccept: () -> Void
    let onDecline: () -> Void

    var body: some View {
        ZStack {
            Color.violetBackground.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(spacing: 12) {
                        Image(systemName: "doc.text.magnifyingglass")
                            .font(.system(size: 42))
                            .foregroundStyle(Color.violetAccent)
                        Text("Terms of Service")
                            .font(.largeTitle.bold())
                            .foregroundStyle(.white)
                        Text("Please read these terms before using Violet.")
                            .font(.subheadline)
                            .foregroundStyle(Color.violetMuted)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 26)

                    termsSection("1. Experimental software", """
                    Violet is an independent utility and jailbreak research project. Features, exploit integrations and compatibility information may be experimental, incomplete or unavailable. No particular result or compatibility with any device or iOS version is guaranteed.
                    """)

                    termsSection("2. Risks and device responsibility", """
                    Jailbreaking, exploit use, payloads and system modifications can cause data loss, instability, security issues, boot problems or a device that needs restoring. You are responsible for your device, your backups, the files you choose to use and the decision to proceed. Only use software and files you trust, and make a current backup first.

                    To the maximum extent permitted by applicable law, the Violet app creator and the exploit author identified below provide the app and related materials without warranties and disclaim responsibility for loss or damage arising from use, misuse or inability to use them. Nothing in these terms excludes or limits liability or consumer rights that cannot legally be excluded or limited.
                    """)

                    termsSection("3. User agreement", """
                    By selecting “Agree & Continue”, you confirm that you have read and understood these terms, accept the risks of using experimental jailbreak-related software, and take responsibility for decisions made about your own device. If you do not agree, select “Decline” and do not use Violet.
                    """)

                    termsSection("4. Credits and contact", """
                    App creator: David (@1_david.2024 on Discord) — Violet app and interface.

                    Exploit author: Misa (@ilovejapuszko_ on Discord) — exploit.

                    Credit does not mean either person provides support, guarantees compatibility or endorses every third-party file used with Violet.
                    """)

                    VStack(spacing: 12) {
                        Button(action: onAccept) {
                            Text("Agree & Continue")
                                .font(.headline)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color.violetAccent, in: Capsule())
                        }
                        Button(role: .destructive, action: onDecline) {
                            Text("Decline")
                                .font(.headline)
                                .foregroundStyle(Color.violetMuted)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                        }
                    }
                    .padding(.top, 6)
                    .padding(.bottom, 28)
                }
                .padding(.horizontal, 22)
                .frame(maxWidth: 620)
                .frame(maxWidth: .infinity)
            }
        }
    }

    private func termsSection(_ title: String, _ body: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundStyle(.white)
            Text(body)
                .font(.subheadline)
                .foregroundStyle(Color.violetMuted)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Color.violetPanel, in: RoundedRectangle(cornerRadius: 18))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(Color.violetLine, lineWidth: 1))
    }
}

struct TermsDeclinedView: View {
    var body: some View {
        ZStack {
            Color.violetBackground.ignoresSafeArea()
            VStack(spacing: 16) {
                Image(systemName: "hand.raised.fill")
                    .font(.system(size: 46))
                    .foregroundStyle(Color.violetAccent)
                Text("Terms not accepted")
                    .font(.title.bold())
                    .foregroundStyle(.white)
                Text("You cannot access Violet unless you agree to the Terms of Service. Please close the app.")
                    .font(.body)
                    .foregroundStyle(Color.violetMuted)
                    .multilineTextAlignment(.center)
                Text("You can reopen Violet and review the terms again.")
                    .font(.footnote)
                    .foregroundStyle(Color.violetMuted.opacity(0.8))
            }
            .padding(30)
            .frame(maxWidth: 440)
        }
    }
}
