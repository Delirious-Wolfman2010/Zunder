from pathlib import Path

sp = Path("studio.zunder")
ss = sp.read_text(encoding="utf-8")

ss = ss.replace('use "fs"\n', 'use "fs"\nuse "str"\n', 1)

old_vars = '''let docsMode to false
let lblDocs to "Command Docs"
let docsRef to ""
readFile docsRef "COMMANDS.md"'''

new_vars = '''let docsMode to false
let lblDocs to "Command Docs"
let docsAll to ""
let docsRef to ""
let docsQuery to ""
let docsCat to "ALL"
let docsCountText to "All 192 commands"
readFile docsAll "COMMANDS.md"
let docsRef to docsAll

fn filterDocs
    if docsCat is "ALL"
        if docsQuery is ""
            let docsRef to docsAll
            let docsCountText to "Showing all 192 commands"
            return
        end
    end
    list docLines
    splitStr docLines docsAll "\n"
    let outDocs to ""
    let matchCount to 0
    let qLower to ""
    toLower qLower docsQuery
    each ln in docLines
        let lnLower to ""
        toLower lnLower ln
        let catOk to false
        if docsCat is "ALL"
            let catOk to true
        elif docsCat is "CORE"
            contains catOk ln "(core)"
        elif docsCat is "UI"
            contains catOk ln "(ui)"
        elif docsCat is "CANVAS"
            contains catOk ln "(canvas)"
        elif docsCat is "3D"
            contains catOk ln "(threeD)"
        elif docsCat is "INPUT"
            contains catOk ln "(input)"
        elif docsCat is "AUDIO"
            contains catOk ln "(audio)"
        elif docsCat is "NET"
            contains catOk ln "(net)"
        elif docsCat is "STRFS"
            let h1 to false
            let h2 to false
            let h3 to false
            contains h1 ln "(str)"
            contains h2 ln "(fs)"
            contains h3 ln "(sys)"
            if h1
                let catOk to true
            elif h2
                let catOk to true
            elif h3
                let catOk to true
            end
        elif docsCat is "MATHANIM"
            let m1 to false
            let m2 to false
            contains m1 ln "(math)"
            contains m2 ln "(anim)"
            if m1
                let catOk to true
            elif m2
                let catOk to true
            end
        end
        if catOk
            let qOk to false
            if qLower is ""
                let qOk to true
            else
                contains qOk lnLower qLower
            end
            if qOk
                appendStr outDocs ln
                appendStr outDocs "\n"
                add matchCount by 1
            end
        end
    end
    let docsRef to outDocs
    let docsCountText to "Matches: {matchCount}"
end'''

assert old_vars in ss, "old_vars not found"
ss = ss.replace(old_vars, new_vars, 1)

old_view = '''    if docsMode
        editor docsRef 22 "Command Syntax Reference..."
    elif inspectMode'''

new_view = '''    if docsMode
        box
            row
                input docsQuery "Search 192 commands (e.g. cube, tone, save, if)..."
                button "Search"
                    call filterDocs
                end
                button "Reset"
                    let docsQuery to ""
                    let docsCat to "ALL"
                    call filterDocs
                end
            end
            row
                button "All"
                    let docsCat to "ALL"
                    call filterDocs
                end
                button "Core"
                    let docsCat to "CORE"
                    call filterDocs
                end
                button "UI"
                    let docsCat to "UI"
                    call filterDocs
                end
                button "Canvas"
                    let docsCat to "CANVAS"
                    call filterDocs
                end
                button "3D"
                    let docsCat to "3D"
                    call filterDocs
                end
                button "Input"
                    let docsCat to "INPUT"
                    call filterDocs
                end
                button "Audio"
                    let docsCat to "AUDIO"
                    call filterDocs
                end
                button "Net"
                    let docsCat to "NET"
                    call filterDocs
                end
                button "Str/FS/Sys"
                    let docsCat to "STRFS"
                    call filterDocs
                end
                button "Math/Anim"
                    let docsCat to "MATHANIM"
                    call filterDocs
                end
            end
            watch docsCountText
            editor docsRef 18 "Command Syntax Reference..."
        end
    elif inspectMode'''

assert old_view in ss, "old_view not found"
ss = ss.replace(old_view, new_view, 1)
sp.write_text(ss, encoding="utf-8")
print("Upgraded studio.zunder with interactive Command Docs search & category pills!")
