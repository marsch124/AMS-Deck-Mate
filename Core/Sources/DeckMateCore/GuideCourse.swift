import Foundation

/// A numbered circle on a picture in "How it works": its number and its place on the picture, in points.
public struct GuideMark: Equatable, Sendable {
    public let n: Int, x: Double, y: Double
    public init(_ n: Int, _ x: Double, _ y: Double) { self.n = n; self.x = x; self.y = y }
}

/// 0.30 (Mac) / 0.38 (iPhone and iPad): one part of the picture course "How it works".
/// One picture of the real screen (invented values, day and night) and a few lines of one sentence.
/// The first `marks.count` lines belong to the numbered circles, the rest are plain lines.
public struct GuidePart: Identifiable, Equatable, Sendable {
    public let id: String
    public let title: String
    /// The colour of the heading: "settings", "screen", "keys", "profiles", "box" or "raycast".
    public let part: String
    /// The name of the picture (files `guide-<name>-day.png` and `-night.png`), or nil for a part without one.
    public let picture: String?
    public let marks: [GuideMark]
    public let lines: [String]
    public init(_ id: String, _ title: String, _ part: String, picture: String? = nil, marks: [GuideMark] = [], _ lines: [String]) {
        self.id = id; self.title = title; self.part = part; self.picture = picture; self.marks = marks; self.lines = lines
    }
}

/// The course itself. Every detail that does not fit in a few short lines lives in Docs/SPEC.md.
public enum GuideCourse {
    /// The part with the list of signs may be longer than the others: it is a list to look things up in.
    public static let referenceParts: Set<String> = ["signs", "settings"]
    public static let longestLine = 170
    public static let mostLines = 8

    // MARK: Mac

    public static let mac: [GuidePart] = [
        GuidePart("start", "Your keys", "screen", picture: "keys",
                  marks: [GuideMark(1, 30, 58), GuideMark(2, 14, 36), GuideMark(3, 226, 36)], [
            "A key is one button: press it and something happens on your Mac, such as opening an app.",
            "Fifteen keys make one page, and the page has a name: here Default · Page 1.",
            "Search finds a key by its name, Set up changes your keys, and Hide closes the window.",
            "The same keys show on the Stream Deck box, in this window and on your iPhone and iPad.",
            "Open this window with Control-Option-D, or from the small icon in the menu bar at the top of the screen.",
            "To change a key, go to “Change a key in six steps” just below."
        ]),
        GuidePart("press", "Press, hold, press twice", "screen", picture: "says",
                  marks: [GuideMark(1, 138, 206), GuideMark(2, 60, 56), GuideMark(3, 97, 62)], [
            "Rest the pointer on a key for a second and this plate says in words what a click, a hold and a double click do.",
            "A small ×2 in the corner means the key does something else when you press it twice quickly.",
            "A small white dot in the corner means the key does something else when you hold it for half a second.",
            "A key without ×2 or a dot simply does its one job when you press it.",
            "On the iPhone and iPad you hold with a finger, and the Explain button reads a key without pressing it."
        ]),
        GuidePart("change", "Change a key in six steps", "keys", picture: "setup",
                  marks: [GuideMark(1, 7, 47), GuideMark(2, 262, 174), GuideMark(3, 688, 44), GuideMark(4, 688, 94), GuideMark(5, 688, 167), GuideMark(6, 1004, 700)], [
            "On the left, pick a page group: a set of pages, such as Default.",
            "In the middle, pick a page, then click the key you want to change; it gets a white frame.",
            "Type the words you want under the key into Title.",
            "Pick a picture in Icon and a Colour, or leave both on Automatic.",
            "Under What it does, choose the job of the key; the next part shows the choices.",
            "Click Save to keep the change, or Cancel (or Escape) to throw it away.",
            "Open Set up keys with the word Set up on the keys window, or from the menu bar icon.",
            "Changed the wrong thing? Command-Z goes back, and every older state is also kept as a safety copy."
        ]),
        GuidePart("kinds", "Choose what a key does", "keys", picture: "kinds",
                  marks: [GuideMark(1, 288, 20), GuideMark(2, 288, 50), GuideMark(3, 288, 68)], [
            "Under What it does you get this list: type a few letters at the top to find a kind, for example timer.",
            "The kinds sit in coloured groups: Open, Type and press, Music and sound, Time, At a glance, On the Mac, Moving around.",
            "Open an app is the usual choice: pick the app and the key takes its icon and its name.",
            "Fastest of all: drop an app, a file or a web address on an empty key and the key makes itself.",
            "Other favourites are Keyboard shortcut, Type text, Raycast and Open a link or a file."
        ]),
        GuidePart("look", "Icon, colour and title", "keys", picture: "icons", [
            "Icon opens a grid of hand-drawn pictures; pick one, or choose Automatic to let the key choose.",
            "A key that opens an app wears that app’s own icon and takes the main colour of that icon.",
            "Colour opens Apple’s colour picker, and Kind’s colour puts the standard colour back.",
            "The words on a key are the Title; if you write none, an app key shows the app’s name.",
            "In Settings › Keys you can choose Whole icon, so the app’s icon fills the whole key."
        ]),
        GuidePart("holdset", "Set a hold, a double press, ask first", "keys", picture: "setuplong",
                  marks: [GuideMark(1, 6, 239), GuideMark(2, 6, 354), GuideMark(3, 6, 497)], [
            "Long press: choose a second job that runs when you hold the key for half a second.",
            "Double press: choose a third job that runs when you press the key twice within a third of a second.",
            "Ask first: tick this and the key asks “Sure?” before it does its job.",
            "A key with a double press waits a third of a second before it acts, to see if a second press follows.",
            "Choose Nothing in a picker and that press does the key’s usual job."
        ]),
        GuidePart("ask", "Keys that ask first", "screen", picture: "ask", [
            "A small light-grey ring at the bottom left of a key means it asks first: Lock, Quit all, Empty bin and Eject here.",
            "Press such a key once: it turns red and says “Sure?” with “Press again” under it.",
            "Press it again within 3 seconds and it does its job; wait, and nothing happens.",
            "Deck Mate sets this by itself for risky keys: quit all, empty the bin, eject, lock, and keep awake.",
            "You can tick or untick Ask first on any key in Set up keys."
        ]),
        GuidePart("move", "Move, copy, add and remove keys", "keys", picture: "move",
                  marks: [GuideMark(1, 17, 135), GuideMark(2, 180, 8), GuideMark(3, 203, 132)], [
            "Click a key to pick it; its settings open on the right.",
            "Drop a key on a page name at the top and it moves to that page, to the same place.",
            "Drop a key on another key and the two swap places.",
            "Command-C copies the picked key and Command-V pastes it onto another place.",
            "Clear key empties a key; Try it presses the key once so you can see what it does.",
            "Duplicate page copies a whole page; Delete page removes it."
        ]),
        GuidePart("pages", "Pages, page groups and folders", "profiles", picture: "pages",
                  marks: [GuideMark(1, 10, 12), GuideMark(2, 252, 62), GuideMark(3, 236, 16)], [
            "A page group is a set of pages for one purpose, such as Default or Writing.",
            "A page holds 15 keys; “Next page” and “Back a page” keys move between the pages.",
            "All pages shows every page as a small picture; click one to change its keys.",
            "A folder is a page that a key opens, with a key to come back.",
            "+ Page group and + Page add new ones; Duplicate copies; Delete removes."
        ]),
        GuidePart("follow", "Page groups follow the app in front", "profiles", picture: "follow",
                  marks: [GuideMark(1, 14, 41), GuideMark(2, 122, 203), GuideMark(3, 8, 261)], [
            "The page group marked Default shows for every app that has none of its own.",
            "Add an app… ties this page group to an app: when that app is in front, these keys show by themselves.",
            "Show at these hours lets a page group take over only at certain times of day.",
            "Pick a page group by hand in the menu bar icon and it stays, with a small lock, until you choose Automatic.",
            "An app belongs to one page group only; adding it somewhere else takes it off the first."
        ]),
        GuidePart("favourites", "Favourites: five keys that stay", "keys", picture: "favourites",
                  marks: [GuideMark(1, 12, 46), GuideMark(2, 219, 72)], [
            "The favourites row holds five keys that stay on every page and in every page group.",
            "Click an empty place and make a key there like any other key.",
            "They show on the iPhone and iPad under the 15 keys, not on the box and not on the Mac window.",
            "A favourite can be anything except a folder or Back."
        ]),
        GuidePart("several", "Several pages at once", "profiles", picture: "several",
                  marks: [GuideMark(1, 20, 27), GuideMark(2, 122, 27), GuideMark(3, 20, 98), GuideMark(4, 122, 98)], [
            "An iPad on its side can show four pages at once: place 1 is top left.",
            "Place 2 is top right.",
            "Place 3 is bottom left.",
            "Place 4 is bottom right; an iPhone shows only places 1 and 2.",
            "Drag a page from the row of pages into a place; the cross in its corner empties the place.",
            "Let the app choose empties all four places, and then the app picks the pages."
        ]),
        GuidePart("hub", "Hubs: start screens", "profiles", picture: "hub",
                  marks: [GuideMark(1, 22, 16)], [
            "Tick “Hub — a start screen” and the page group becomes a start screen.",
            "On an iPad a Hub shows all its pages at once, and the Hub key under the favourites moves between Hubs.",
            "An app that has no page group of its own shows the first Hub, which is where Deck Mate starts.",
            "A page group that is not a Hub shows one page at a time, with the biggest keys."
        ]),
        GuidePart("live", "Keys that show things", "keys", picture: "live",
                  marks: [GuideMark(1, 17, 17), GuideMark(2, 181, 17), GuideMark(3, 99, 99), GuideMark(4, 259, 99), GuideMark(5, 341, 99)], [
            "A world clock key shows the time in a town, here Tokyo.",
            "Free until shows when your next meeting starts.",
            "Fan keys: Cool and Full run the fans for 10 minutes, and the key counts the minutes left.",
            "Chip 56° is the heat of the Mac’s chip, read from AMS Fan Menu.",
            "Fans 1,650 is how fast the fastest fan turns; press it to open the graphs.",
            "Many more kinds show a figure: weather, Body Battery, steps, battery, Training today and more.",
            "A figure that is out of date turns grey-blue, so you do not trust an old number."
        ]),
        GuidePart("find", "Find a key and the keyboard", "screen", picture: "find", [
            "Click Search in the top line, or press Space right after Control-Option-D, and type a few letters.",
            "Return runs the key that is highlighted and shows its page.",
            "Right after the window opens, 1 to 5, Q W E R T and A S D F G press the three rows of keys.",
            "The arrow keys change page, and Escape hides the window."
        ]),
        GuidePart("menubar", "The menu bar icon", "settings", [
            "Deck Mate has no Dock icon: it lives as a small icon in the menu bar at the top of the screen.",
            "Click it for Show keys on screen, Set up keys…, Page group, Settings… and Quit.",
            "Page group lets you pick a page group by hand or choose Automatic.",
            "New key from… makes a key from what you copied or from the app in front."
        ]),
        GuidePart("box", "The box", "box", picture: "box", [
            "Plug the box into the Mac and the keys light up; Deck Mate needs no Elgato app.",
            "Quit Elgato’s app first if it is running; Settings warns you and has a button for it.",
            "The brightness slider and Dim in the evening are in Settings › The box.",
            "The box itself is not yet tried: the first real test is planned for January 2027."
        ]),
        GuidePart("phone", "iPhone and iPad", "settings", picture: "phone", [
            "The iPhone and iPad app shows the same keys; a tap does the job on the Mac, as if you pressed the box.",
            "Both must be on the same Wi-Fi; the first time the Mac shows a 4-digit number to compare.",
            "Choose Allow only when both screens show the same number.",
            "You change keys on the Mac, never on the iPhone or iPad.",
            "The iPhone and iPad app has its own How it works with pictures of its own screens."
        ]),
        GuidePart("settings", "Settings, part by part", "settings", picture: "settings",
                  marks: (0..<12).map { GuideMark($0 + 1, 194, [93, 116, 140, 162, 186, 208, 232, 254, 278, 300, 324, 346][$0]) }, [
            "The box: brightness, and the evening dimming.",
            "First time with the box: three steps, and the box’s own diary if something fails.",
            "Keys on screen: where the window shows, hiding after a key, and the size.",
            "iPhone: which devices may use your keys, and the link to the Mac.",
            "Raycast and links: pressing keys from Raycast and from web links.",
            "Keys: whether app keys wear their app’s colour or the whole icon.",
            "Page groups: changing page group with the app in front.",
            "Check keys: lists every key that is broken, with its reason.",
            "Key use: how often you press each key, and a suggestion for a new key.",
            "This Mac: open at login, and what the Mac has allowed.",
            "From Elgato: bring over keys from Elgato’s app again.",
            "Where it is kept: the files, the iCloud copy and the safety copies."
        ]),
        GuidePart("safe", "Safety copies", "settings", picture: "restore", [
            "Deck Mate keeps your keys in a file and makes a safety copy before every change.",
            "A list of the safety copies lets you bring an earlier state back.",
            "Undo and Redo in Set up keys go back through your last 30 changes.",
            "The code of the app is on GitHub, but your own keys are never put there."
        ]),
        GuidePart("signs", "Signs in this app", "settings", picture: "ask", [
            "Small white dot, top right of a key: the key does something else when held.",
            "Small white ×2, top right of a key: the key does something else when pressed twice.",
            "Light-grey ring, bottom left of a key: the key asks first, so press it twice.",
            "Red key saying “Sure?”: the key waits 3 seconds for your second press.",
            "Small red triangle in a key’s corner: the key is broken, its app or file is gone.",
            "Round white mark with a letter or number, top left: that letter presses the key right now.",
            "Small lock beside the page name: the page group is locked until you choose Automatic.",
            "White frame round a key in Set up keys: the key you are changing.",
            "Cross in Set up keys: remove, and nothing else.",
            "Numbers 1 to 4 in Several pages at once: the four places on an iPad.",
            "Small switch in a key’s corner: the key turns something on or off.",
            "Links are raspberry, Raycast red, shortcuts and switches purple, text amber, music and sound green, moving around grey-blue.",
            "An app key wears the colour of its app’s icon, which says which app it is and is not a warning.",
            "Grey-blue figure on a key: the number is old and has not been renewed.",
            "Red means real trouble or a key waiting for a second press; green means all is well; amber means it needs you.",
            "Green dot in Settings: allowed or on; red dot: not allowed or off."
        ])
    ]

    // MARK: iPhone and iPad

    private static func shared(_ id: String) -> GuidePart { mac.first { $0.id == id }! }

    public static let phone: [GuidePart] = [
        GuidePart("start", "Your keys on the iPhone", "screen", picture: "phone-keys",
                  marks: [GuideMark(1, 22, 154), GuideMark(2, 12, 384), GuideMark(3, 200, 467), GuideMark(4, 34, 70), GuideMark(5, 84, 70), GuideMark(6, 367, 70)], [
            "Tap a key and your Mac does the job, as if you had pressed it on the box.",
            "The round keys at the bottom are your five favourites; they stay on every page.",
            "The three dots show which page you are on; swipe sideways to change page, up or down to change page group.",
            "The green dot says the Mac is connected; a lock beside it means the page group is locked.",
            "Explain reads a key to you without pressing it.",
            "Settings is where you choose what the iPhone follows and how it looks.",
            "The keys are the same as on the box and on the Mac window; you change them on the Mac."
        ]),
        GuidePart("explain", "Explain: read a key first", "screen", picture: "phone-explain", [
            "Tap Explain (the pink question mark), then tap any key: a plate says what a tap, a hold and two quick taps would do.",
            "Nothing is pressed while Explain is on; tap Explain again to turn it off.",
            "A small white dot on a key means a hold does something else.",
            "A small ×2 on a key means two quick taps do something else."
        ]),
        shared("change"),
        shared("kinds"),
        shared("ask"),
        shared("live"),
        shared("favourites"),
        shared("several"),
        GuidePart("ipad", "The iPad on its side", "screen", picture: "phone-ipad",
                  marks: [GuideMark(1, 24, 198), GuideMark(2, 1297, 195), GuideMark(3, 1272, 862), GuideMark(4, 995, 984)], [
            "Up to four pages show at once, each in its own coloured frame; you choose them on the Mac.",
            "The favourites stand in a column on the right.",
            "The Pages key opens the list of page groups; hold it to jump to another group.",
            "Explain and Settings sit at the bottom, with the name of the Mac on the left.",
            "Turned upright, an iPhone shows one page; on its side it shows a picture of all your pages."
        ]),
        GuidePart("hubs", "Hubs and the navigation picture", "profiles", picture: "phone-hubs",
                  marks: [GuideMark(1, 135, 188), GuideMark(2, 225, 226), GuideMark(3, 225, 436), GuideMark(4, 89, 948)], [
            "4 pages / 1 page switches between four small pages and one big page.",
            "Now is a Hub, a start screen: its pages show as little pictures, and a tap on one goes to that page.",
            "The other page groups wait underneath; tap a page to go there, and the picture hides by itself after a while.",
            "Settings, Playing, Private and Explain sit at the bottom: Private means the line to the Mac is private.",
            "A swipe left over the picture hides it, and the purple Pages tab brings it back."
        ]),
        GuidePart("settings", "Settings on the iPhone and iPad", "settings", picture: "phone-settings",
                  marks: [GuideMark(1, 176, 128), GuideMark(2, 10, 188), GuideMark(3, 10, 353), GuideMark(4, 10, 581)], [
            "The three tabs are Settings, How it works and What’s new.",
            "Your Mac: it says Connected, and Forget this Mac makes the iPhone ask again.",
            "Keys: Follow the Mac, or My own keys; Automatic follows the app in front on the Mac.",
            "Look: day and night background, and a colour for each page group."
        ]),
        GuidePart("link", "Connecting to your Mac", "settings", [
            "Both must be on the same Wi-Fi; the iPhone finds the Mac by itself.",
            "The first time, the Mac shows a 4-digit number and the iPhone shows one too.",
            "Choose Allow on the Mac only when both numbers are the same.",
            "Don’t Allow makes the iPhone say Ask again; the Mac remembers an allowed iPhone.",
            "Green dot: connected. Amber: looking for the Mac or waiting for it to allow. Red: the Mac said no."
        ]),
        GuidePart("signs", "Signs in this app", "settings", [
            "Small white dot on a key: the key does something else when held.",
            "Small white ×2 on a key: the key does something else when tapped twice.",
            "Light-grey ring, bottom left of a key: the key asks first, so tap it twice.",
            "Red key saying “Sure?”: the key waits 3 seconds for your second tap.",
            "Green dot with Mac: connected; a small lock beside it: the page group is locked or the line is private.",
            "Pink question mark: Explain, which reads a key without pressing it.",
            "Purple header in the navigation picture: the page group you are in; blue frame: the page you are on.",
            "Thin purple Pages tab at the left edge: the picture is hidden; tap it to bring the picture back.",
            "Grey-blue figure on a key: the number is old and has not been renewed.",
            "An app key wears the colour of its app’s icon, which says which app it is and is not a warning.",
            "Red means real trouble or a key waiting for a second tap; green means all is well; amber means it needs you."
        ])
    ]
}
