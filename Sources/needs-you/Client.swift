import Foundation
import NeedsYouShared

/// The socket round trip shared by the CLI commands, `needs-you mcp` and `needs-you hook`.
enum Client {
    /// Environment the app may use: where the caller runs and which pane it is in.
    static func callerEnv(_ env: [String: String] = ProcessInfo.processInfo.environment) -> [String: String] {
        env.filter { k, _ in
            k == "PATH" || k == "HOME" || k.hasPrefix("CLAUDE") || k == "NVM_DIR" || k == "NODE_PATH"
                || k.hasPrefix("HERDR_") || k == "TMUX" || k == "TMUX_PANE"
        }
    }

    /// Sends one request and returns the raw response line, or nil when the app is
    /// not running. It never starts the app: when the user quits Needs You, it stays
    /// quit (TASK-75).
    static func send(_ request: Request) -> Data? {
        guard let sock = UnixSocket.connect(Wire.socketPath) else { return nil }
        defer { close(sock) }
        guard let body = try? LineIO.encoder.encode(request), LineIO.writeLine(fd: sock, body) else { return nil }
        return LineIO.readLine(fd: sock)
    }

    static func response(_ request: Request) -> Response? {
        send(request).flatMap { try? LineIO.decoder.decode(Response.self, from: $0) }
    }
}
