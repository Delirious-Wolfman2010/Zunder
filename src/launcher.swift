import Cocoa

class Delegate: NSObject, NSApplicationDelegate {
    var handled = false
    func launch(_ url: URL) {
        handled = true
        let p = Process()
        let home = FileManager.default.homeDirectoryForCurrentUser.path
        let candidates = ["\(home)/.local/bin/zunder", "/usr/local/bin/zunder", "/opt/homebrew/bin/zunder"]
        let bin = candidates.first { FileManager.default.isExecutableFile(atPath: $0) } ?? candidates[0]
        p.executableURL = URL(fileURLWithPath: bin)
        p.arguments = ["run", url.path]
        p.currentDirectoryURL = url.deletingLastPathComponent()
        try? p.run()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { NSApp.terminate(nil) }
    }
    func application(_ application: NSApplication, open urls: [URL]) {
        if let first = urls.first { launch(first) }
    }
    func applicationDidFinishLaunching(_ notification: Notification) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            if !self.handled { NSApp.terminate(nil) }
        }
    }
}

let app = NSApplication.shared
let del = Delegate()
app.delegate = del
app.run()
