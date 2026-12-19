import Foundation

public enum AppServerExecutable {
    public static let candidates = [
        "/Applications/ChatGPT.app/Contents/Resources/codex-cli/CodexCLI.app/Contents/MacOS/codex",
        "/Applications/ChatGPT.app/Contents/Resources/codex"
    ]

    // Resolve on every reconnect: an app update can move the executable while
    // the HUD remains running. An explicit test override must never fall back
    // to the real account when the test executable is missing.
    public static func resolve(
        override: String? = ProcessInfo.processInfo.environment["CODEX_HUD_APP_SERVER_PATH"],
        isExecutable: (String) -> Bool = { FileManager.default.isExecutableFile(atPath: $0) }
    ) -> String? {
        if let override { return isExecutable(override) ? override : nil }
        return candidates.first(where: isExecutable)
    }
}
