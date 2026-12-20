import Foundation

package enum ShelfAppLaunch {
    package static let bundleIdentifier = "com.brianyuan.OpenShelf"

    /// Arguments for /usr/bin/open. Keep the terminal in front and prefer the
    /// app that shipped this CLI, even when another build is registered first.
    package static func arguments(for cli: URL?, installedApps: [URL] = [
        FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Applications/OpenShelf.app"),
        URL(fileURLWithPath: "/Applications/OpenShelf.app"),
    ]) -> [String] {
        var candidates = installedApps
        // Both Homebrew and the menu installer link to Contents/MacOS/shelf.
        if let macOS = cli?.resolvingSymlinksInPath().deletingLastPathComponent(),
           macOS.lastPathComponent == "MacOS" {
            let contents = macOS.deletingLastPathComponent()
            let app = contents.deletingLastPathComponent()
            if contents.lastPathComponent == "Contents", app.pathExtension == "app" {
                candidates.insert(app, at: 0)
            }
        }

        for url in candidates {
            guard let app = Bundle(url: url), app.bundleIdentifier == bundleIdentifier,
                  let executable = app.executableURL,
                  FileManager.default.isExecutableFile(atPath: executable.path) else { continue }
            return ["-g", url.path]
        }
        // A standalone CLI can still find a custom installation through macOS.
        return ["-g", "-b", bundleIdentifier]
    }
}
