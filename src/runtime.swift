import Cocoa
import WebKit
import UserNotifications

class ZunderWindow: NSWindow {
    override func keyDown(with event: NSEvent) {
    }
}

class ZunderWebView: WKWebView {
    override init(frame: CGRect, configuration: WKWebViewConfiguration) {
        super.init(frame: frame, configuration: configuration)
        registerForDraggedTypes([.fileURL])
    }
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        registerForDraggedTypes([.fileURL])
    }
    override func draggingEntered(_ sender: NSDraggingInfo) -> NSDragOperation {
        return .copy
    }
    override func performDragOperation(_ sender: NSDraggingInfo) -> Bool {
        let pb = sender.draggingPasteboard
        if let urls = pb.readObjects(forClasses: [NSURL.self], options: [.urlReadingFileURLsOnly: true]) as? [URL], !urls.isEmpty {
            let paths = urls.map { $0.path }
            if let json = try? JSONSerialization.data(withJSONObject: paths), let js = String(data: json, encoding: .utf8) {
                evaluateJavaScript("window.__zunderOnFileDrop && window.__zunderOnFileDrop(\(js))")
            }
            return true
        }
        return false
    }
}

class ZunderAppDelegate: NSObject, NSApplicationDelegate, WKUIDelegate, WKScriptMessageHandler, UNUserNotificationCenterDelegate {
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
        config.userContentController.add(self, name: "zunderDialog")
        config.userContentController.add(self, name: "zunderNotify")
        config.userContentController.add(self, name: "zunderTitle")
        config.userContentController.add(self, name: "zunderWindow")
        if Bundle.main.bundleIdentifier != nil {
            let center = UNUserNotificationCenter.current()
            center.delegate = self
            center.requestAuthorization(options: [.alert, .sound]) { _, _ in }
        }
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
        webView = ZunderWebView(frame: rect, configuration: config)
        webView.uiDelegate = self
        window.contentView = webView
        window.makeFirstResponder(webView)
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
        let wantFullscreen = ProcessInfo.processInfo.environment["ZUNDER_FULLSCREEN"] == "1" || CommandLine.arguments.contains("--fullscreen")
        if wantFullscreen {
            window.collectionBehavior.insert(.fullScreenPrimary)
            func enterFullscreen(_ attemptsLeft: Int) {
                guard attemptsLeft > 0, !self.window.styleMask.contains(.fullScreen) else { return }
                NSApp.activate(ignoringOtherApps: true)
                self.window.makeKeyAndOrderFront(nil)
                if self.window.isKeyWindow {
                    self.window.toggleFullScreen(nil)
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    enterFullscreen(attemptsLeft - 1)
                }
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                enterFullscreen(12)
            }
        }

        let url = URL(fileURLWithPath: filePath)
        webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
    }

    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        if message.name == "zunderTitle", let t = message.body as? String {
            window.title = t
            return
        }
        if message.name == "zunderWindow", let payload = message.body as? [String: Any], let op = payload["op"] as? String {
            if op == "size", let w = payload["w"] as? Double, let h = payload["h"] as? Double {
                window.setContentSize(NSSize(width: max(120, w), height: max(80, h)))
                window.center()
            } else if op == "center" {
                window.center()
            } else if op == "fullscreen", let flag = payload["flag"] as? Bool {
                window.collectionBehavior.insert(.fullScreenPrimary)
                let isFs = window.styleMask.contains(.fullScreen)
                if flag != isFs {
                    window.toggleFullScreen(nil)
                }
            } else if op == "top", let flag = payload["flag"] as? Bool {
                window.level = flag ? .floating : .normal
            }
            return
        }
        if message.name == "zunderNotify", let payload = message.body as? [String: Any] {
            let title = (payload["title"] as? String) ?? "Zunder"
            let text = (payload["body"] as? String) ?? ""
            if Bundle.main.bundleIdentifier != nil {
                let center = UNUserNotificationCenter.current()
                center.requestAuthorization(options: [.alert, .sound]) { _, _ in
                    let content = UNMutableNotificationContent()
                    content.title = title
                    content.body = text
                    content.sound = .default
                    let req = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: nil)
                    center.add(req)
                }
            } else {
                let escTitle = title.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "\"", with: "\\\"")
                let escText = text.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "\"", with: "\\\"")
                let proc = Process()
                proc.executableURL = URL(fileURLWithPath: "/usr/bin/osascript")
                proc.arguments = ["-e", "display notification \"\(escText)\" with title \"\(escTitle)\""]
                try? proc.run()
            }
            return
        }
        guard let body = message.body as? [String: Any], let action = body["action"] as? String else { return }
        if action == "open" {
            let panel = NSOpenPanel()
            panel.canChooseFiles = true
            panel.canChooseDirectories = false
            panel.allowsMultipleSelection = false
            var payload: [String: Any] = ["ok": false]
            if panel.runModal() == .OK, let url = panel.url, let text = try? String(contentsOf: url, encoding: .utf8) {
                payload = ["ok": true, "data": text, "path": url.path]
            }
            if let json = try? JSONSerialization.data(withJSONObject: payload), let js = String(data: json, encoding: .utf8) {
                webView.evaluateJavaScript("window.__zunderDialogDone && window.__zunderDialogDone(\(js))")
            }
        } else if action == "save" {
            let panel = NSSavePanel()
            let cur = (body["path"] as? String) ?? "app.zndr"
            panel.nameFieldStringValue = URL(fileURLWithPath: cur).lastPathComponent.isEmpty ? "app.zndr" : URL(fileURLWithPath: cur).lastPathComponent
            var payload: [String: Any] = ["ok": false]
            if panel.runModal() == .OK, let url = panel.url {
                let text = (body["data"] as? String) ?? ""
                do {
                    try text.write(to: url, atomically: true, encoding: .utf8)
                    payload = ["ok": true, "path": url.path]
                } catch {}
            }
            if let json = try? JSONSerialization.data(withJSONObject: payload), let js = String(data: json, encoding: .utf8) {
                webView.evaluateJavaScript("window.__zunderDialogDone && window.__zunderDialogDone(\(js))")
            }
        }
    }

    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        completionHandler([.banner, .sound])
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return true
    }
}

let rawArgs = CommandLine.arguments.dropFirst().filter { !$0.hasPrefix("-psn_") }
let args = ["zunder-runtime"] + Array(rawArgs)
let resDir = Bundle.main.resourcePath ?? ""
let bundledHtml = resDir.isEmpty ? "index.html" : "\(resDir)/index.html"
let bundledIcon = resDir.isEmpty ? "" : "\(resDir)/AppIcon.png"
let bundledName = (Bundle.main.object(forInfoDictionaryKey: "CFBundleName") as? String) ?? "Zunder App"
let htmlFile = args.count > 1 ? args[1] : bundledHtml
let title = args.count > 2 ? args[2] : bundledName
let iconFile = args.count > 3 ? args[3] : (FileManager.default.fileExists(atPath: bundledIcon) ? bundledIcon : "")

let app = NSApplication.shared
app.setActivationPolicy(.regular)
let delegate = ZunderAppDelegate(filePath: htmlFile, appTitle: title, iconPath: iconFile)
app.delegate = delegate
app.run()
