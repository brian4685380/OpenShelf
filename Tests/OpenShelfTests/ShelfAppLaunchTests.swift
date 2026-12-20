import Foundation
import ShelfCore
import XCTest

final class ShelfAppLaunchTests: XCTestCase {
    func testLinkedCLILaunchesItsOwnBundleEvenWithAnotherInstallation() throws {
        let root = try temporaryDirectory()
        defer { try? FileManager.default.removeItem(at: root) }
        let bundled = try makeApp(in: root, name: "My OpenShelf")
        let other = try makeApp(in: root, name: "OpenShelf")
        let cli = bundled.appendingPathComponent("Contents/MacOS/shelf")
        try Data().write(to: cli)
        let link = root.appendingPathComponent("shelf")
        try FileManager.default.createSymbolicLink(at: link, withDestinationURL: cli)

        XCTAssertEqual(ShelfAppLaunch.arguments(for: link, installedApps: [other]), ["-g", bundled.path])
        XCTAssertEqual(ShelfAppLaunch.arguments(for: cli, installedApps: [other]), ["-g", bundled.path])
    }

    func testStandaloneCLISkipsInvalidAppsAndFallsBackToLaunchServices() throws {
        let root = try temporaryDirectory()
        defer { try? FileManager.default.removeItem(at: root) }
        let other = try makeApp(in: root, name: "Different", identifier: "org.example.Other")
        let broken = try makeApp(in: root, name: "Incomplete", executable: false)
        let installed = try makeApp(in: root, name: "OpenShelf")
        let cli = root.appendingPathComponent("shelf")

        XCTAssertEqual(ShelfAppLaunch.arguments(for: cli, installedApps: [other, broken, installed]),
                       ["-g", installed.path])
        XCTAssertEqual(ShelfAppLaunch.arguments(for: cli, installedApps: [other, broken]),
                       ["-g", "-b", "com.brianyuan.OpenShelf"])
    }

    private func temporaryDirectory() throws -> URL {
        let root = FileManager.default.temporaryDirectory.resolvingSymlinksInPath()
            .appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        return root
    }

    private func makeApp(in root: URL, name: String, identifier: String = ShelfAppLaunch.bundleIdentifier,
                         executable: Bool = true) throws -> URL {
        let app = root.appendingPathComponent("\(name).app")
        let macOS = app.appendingPathComponent("Contents/MacOS")
        try FileManager.default.createDirectory(at: macOS, withIntermediateDirectories: true)
        let plist = ["CFBundleIdentifier": identifier, "CFBundleExecutable": "OpenShelf",
                     "CFBundlePackageType": "APPL"]
        try PropertyListEncoder().encode(plist).write(to: app.appendingPathComponent("Contents/Info.plist"))
        if executable {
            let path = macOS.appendingPathComponent("OpenShelf").path
            XCTAssertTrue(FileManager.default.createFile(atPath: path, contents: Data(),
                                                         attributes: [.posixPermissions: 0o700]))
        }
        return app
    }
}
