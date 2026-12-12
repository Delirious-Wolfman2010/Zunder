import Cocoa
import WebKit

class ZunderWindow: NSWindow {
    override func keyDown(with event: NSEvent) {
    }
}

class ZunderAppDelegate: NSObject, NSApplicationDelegate, WKUIDelegate {
    var window: ZunderWindow!
    var webView: WKWebView!
    let filePath: String
    let appTitle: String
    let iconPath: String

    init(filePath: String, appTitle: String, iconPath: String) {
        self.filePath = filePath
        self.appTitle = appTitle
        self.iconPath = iconPath
    }

    func setupMainMenu() {
        let mainMenu = NSMenu()
        let appItem = NSMenuItem()
        mainMenu.addItem(appItem)
        let appMenu = NSMenu()
        appMenu.addItem(withTitle: "Quit", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
        appItem.submenu = appMenu

        let editItem = NSMenuItem()
        mainMenu.addItem(editItem)
        let editMenu = NSMenu(title: "Edit")
        editMenu.addItem(withTitle: "Undo", action: Selector(("undo:")), keyEquivalent: "z")
        let redo = editMenu.addItem(withTitle: "Redo", action: Selector(("redo:")), keyEquivalent: "z")
        redo.keyEquivalentModifierMask = [.command, .shift]
        editMenu.addItem(.separator())
        editMenu.addItem(withTitle: "Cut", action: #selector(NSText.cut(_:)), keyEquivalent: "x")
        editMenu.addItem(withTitle: "Copy", action: #selector(NSText.copy(_:)), keyEquivalent: "c")
        editMenu.addItem(withTitle: "Paste", action: #selector(NSText.paste(_:)), keyEquivalent: "v")
        editMenu.addItem(withTitle: "Select All", action: #selector(NSText.selectAll(_:)), keyEquivalent: "a")
        editItem.submenu = editMenu
        NSApp.mainMenu = mainMenu
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        setupMainMenu()
        if !iconPath.isEmpty, let img = NSImage(contentsOfFile: iconPath) {
            NSApp.applicationIconImage = img
        }
        let config = WKWebViewConfiguration()
        config.preferences.setValue(true, forKey: "allowFileAccessFromFileURLs")
        config.setValue(true, forKey: "allowUniversalAccessFromFileURLs")
        let rect = NSRect(x: 0, y: 0, width: 960, height: 640)
        window = ZunderWindow(
            contentRect: rect,
            styleMask: [.titled, .closable, .miniaturizable, .resizable],
            backing: .buffered,
            defer: false
        )
        window.center()
        window.title = appTitle
        window.backgroundColor = NSColor(red: 0.06, green: 0.09, blue: 0.16, alpha: 1.0)
        webView = WKWebView(frame: rect, configuration: config)
        webView.uiDelegate = self
        window.contentView = webView
        window.makeFirstResponder(webView)
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)

        let url = URL(fileURLWithPath: filePath)
        webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return true
    }
}

let args = CommandLine.arguments
let htmlFile = args.count > 1 ? args[1] : "index.html"
let title = args.count > 2 ? args[2] : "Zunder App"
let iconFile = args.count > 3 ? args[3] : ""

let app = NSApplication.shared
app.setActivationPolicy(.regular)
let delegate = ZunderAppDelegate(filePath: htmlFile, appTitle: title, iconPath: iconFile)
app.delegate = delegate
app.run()
