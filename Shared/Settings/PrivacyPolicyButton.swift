import ScrechKit

#if !os(macOS)
import SafariCover
#endif

struct PrivacyPolicyButton: View {
#if os(macOS)
    @Environment(\.openURL) private var openURL
#else
    @State private var safariCover = false
#endif
    
    private let url = URL(string: "https://topscrech.dev/privacy.pdf")!
    
    var body: some View {
        Button(action: openPrivacyPolicy) {
            Label("Privacy Policy", systemImage: "text.document")
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(WorkspaceTheme.raised, in: .rect(cornerRadius: 12))
                .contentShape(.rect(cornerRadius: 12))
        }
        .buttonStyle(.plain)
#if !os(macOS)
        .safariCover($safariCover, url: url)
#endif
    }
    
    private func openPrivacyPolicy() {
#if os(macOS)
        openURL(url)
#else
        safariCover = true
#endif
    }
}

#Preview {
    PrivacyPolicyButton()
        .padding()
        .darkSchemePreferred()
}
