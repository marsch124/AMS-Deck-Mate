import Foundation

/// Fan keys (0.18): switch keys that ask AMS Fan Menu, his other Mac app, for one of its choices and
/// show which choice is on. Deck Mate never touches the fans itself.
///
/// A fan key is a switch key whose target is "fan:<choice>", the choice in Fan Menu's own word.
/// Unlike the other switches a press never switches it off: it asks for its choice, every time.
/// Cool and Full are asked for ten minutes (0.19); Fan Menu then goes back to Automatic by itself.
public enum FanKeys {
    public static let prefix = "fan:"
    /// The choices offered in "Set up keys", in Fan Menu's own words.
    public static let choices = ["automatic", "cool", "full"]

    /// AMS Fan Menu: its bundle identifier, the notification it hears a wish on (the choice word is
    /// the notification's object), the one it sends after every change, and the file it writes then
    /// (inside the home folder).
    public static let app = "com.schabbauer.AMSFanMenu"
    public static let ask = "com.schabbauer.AMSFanMenu.choose"
    public static let changed = "com.schabbauer.AMSFanMenu.changed"
    public static let stateFile = "Library/Application Support/AMS Fan Menu/state.json"

    public static func target(_ choice: String) -> String { prefix + choice }
    public static func isFan(_ target: String) -> Bool { choice(of: target) != nil }

    /// The choice a fan key asks for; nil for any other switch (and for "fan:" with nothing behind it).
    public static func choice(of target: String) -> String? {
        guard target.hasPrefix(prefix) else { return nil }
        var word = String(target.dropFirst(prefix.count))
        // A time of its own (0.29): "fan:cool:1" = Cool for 1 minute. Only whole minutes, 1 to 600.
        if let colon = word.firstIndex(of: ":") {
            let digits = word[word.index(after: colon)...]
            guard !digits.isEmpty, digits.allSatisfy(\.isASCII), digits.allSatisfy(\.isNumber),
                  let count = Int(digits), (1...600).contains(count) else { return nil }
            word = String(word[..<colon])
        }
        return word.isEmpty || word.contains(where: { !$0.isLetter }) ? nil : word
    }

    /// A fan key with a time of its own (0.29): "fan:cool:1" asks for Cool for 1 minute. Used for the
    /// double press of the Cool and Full keys (his pick, 30 Nov 2026).
    public static func target(_ choice: String, minutes: Int) -> String { prefix + choice + ":\(minutes)" }

    /// The extra choices offered in "Set up keys" (0.29): Cool and Full for 1 minute.
    public static let oneMinuteTargets = [target("cool", minutes: 1), target("full", minutes: 1)]

    /// The minutes a fan key asks for: its own time ("fan:cool:1" = 1), else 10 for Cool and Full;
    /// nil = no time (Automatic) or not a fan key.
    public static func minutes(of target: String) -> Int? {
        guard let choice = choice(of: target), seconds(for: choice) != nil else { return nil }
        if let colon = target.dropFirst(prefix.count).firstIndex(of: ":") {
            return Int(target[target.index(after: colon)...])
        }
        return minutes
    }

    /// What a press of this fan key asks AMS Fan Menu for: "automatic", "cool:600", "cool:60".
    public static func wish(target: String) -> String? {
        guard let choice = choice(of: target) else { return nil }
        return minutes(of: target).map { "\(choice):\($0 * 60)" } ?? choice
    }

    /// In lists and notes, from the key's target: "Automatic", "Cool for 10 minutes", "Cool for 1 minute".
    public static func targetLongWords(_ target: String) -> String {
        guard let choice = choice(of: target) else { return "" }
        guard let minutes = minutes(of: target) else { return words(choice) }
        return "\(words(choice)) for \(minutes) minute" + (minutes == 1 ? "" : "s")
    }

    /// The words on a key with this target while it is off: "Cool 10 min", "Cool 1 min".
    public static func keyWords(target: String, isOn: Bool, left: Int?) -> String {
        guard let choice = choice(of: target) else { return "" }
        if !isOn, let minutes = minutes(of: target) { return "\(words(choice)) \(minutes) min" }
        return keyWords(choice, isOn: isOn, left: left)
    }

    /// The words for a choice: "Automatic", "Cool", "Full" (Fan Menu's "mySpeed" becomes "My speed").
    public static func words(_ choice: String) -> String {
        switch choice {
        case "mySpeed": return "My speed"
        case "follow": return "Follow"
        default: return choice.prefix(1).uppercased() + choice.dropFirst()
        }
    }

    /// Cool and Full last ten minutes, then AMS Fan Menu gives the fans back to the Mac and its choice
    /// goes to Automatic (his ask, 0.19). Automatic has no time.
    public static let minutes = 10
    public static func seconds(for choice: String) -> Int? {
        choice == "cool" || choice == "full" ? minutes * 60 : nil
    }

    /// What a press asks AMS Fan Menu for: the choice word, with its time in seconds behind a colon
    /// when it has one ("automatic", "cool:600"). Fan Menu 0.3.1 or later understands the time.
    public static func wish(_ choice: String) -> String {
        seconds(for: choice).map { "\(choice):\($0)" } ?? choice
    }

    /// The words on the key: "Automatic", "Cool 10 min", "Full 10 min" — the key itself says how long.
    public static func keyWords(_ choice: String) -> String {
        seconds(for: choice) == nil ? words(choice) : "\(words(choice)) \(minutes) min"
    }

    /// What is left of the timed choice that is on, from the bytes of Fan Menu's state file (`endsAt`,
    /// seconds since 1970): whole minutes, rounded up, as Fan Menu itself says them; 0 = under a minute.
    /// nil = no end (set in Fan Menu with "Until I change"), no file, or an end that passed a while ago.
    public static func minutesLeft(state data: Data?, now: Double) -> Int? {
        struct State: Decodable { var choice: String; var endsAt: Double? }
        guard let data, let state = try? JSONDecoder().decode(State.self, from: data),
              let endsAt = state.endsAt else { return nil }
        let left = endsAt - now
        if left <= -5 { return nil }
        return left <= 60 ? 0 : Int((left / 60).rounded(.up))
    }

    /// The words on a fan key. Off: what a press gives ("Cool 10 min"). On with an end: what is left
    /// ("Cool · 8 min", "Cool · <1 min"). On without an end: the choice alone ("Cool").
    public static func keyWords(_ choice: String, isOn: Bool, left: Int?) -> String {
        guard isOn, seconds(for: choice) != nil || left != nil else { return keyWords(choice) }
        guard let left else { return words(choice) }
        return left == 0 ? "\(words(choice)) · <1 min" : "\(words(choice)) · \(left) min"
    }

    /// In lists and notes: "Automatic", "Cool for 10 minutes".
    public static func longWords(_ choice: String) -> String {
        seconds(for: choice) == nil ? words(choice) : "\(words(choice)) for \(minutes) minutes"
    }

    /// The switch that is on, from the bytes of Fan Menu's state file: "fan:cool". nil when the file
    /// is missing or cannot be read, so no fan key is lit.
    public static func on(state data: Data?) -> String? {
        struct State: Decodable { var choice: String }
        guard let data, let state = try? JSONDecoder().decode(State.self, from: data),
              choice(of: target(state.choice)) != nil else { return nil }
        return target(state.choice)
    }
}

/// The chip temperature key (0.21): a switch-kind key whose target is "fanmenu:chip". It shows the Mac's chip
/// temperature live ("Chip 56°"), read from AMS Fan Menu's now.json (Fan Menu 0.6 or later), and a press opens
/// Fan Menu's large graph window. It is a figure, not a state: it never shows the switch mark and is never "on".
/// The keys file keeps the old format: an older Deck Mate sees an ordinary switch it does not know.
public enum ChipKey {
    public static let target = "fanmenu:chip"
    public static func isChip(_ target: String) -> Bool { target == Self.target }

    /// What a press posts (no object): Fan Menu opens its graph window.
    public static let openGraph = "com.schabbauer.AMSFanMenu.openGraph"
    /// The file Fan Menu rewrites every 5 seconds while it runs (inside the home folder).
    public static let nowFile = "Library/Application Support/AMS Fan Menu/now.json"
    /// A reading older than this many seconds counts as no reading (Fan Menu is not running).
    public static let staleAfter = 30.0

    /// The whole degrees of the chip from the bytes of now.json; nil when the file is missing, unreadable,
    /// has no "chip" or a figure that is not a number, or its "time" is missing or more than 30 seconds old.
    public static func degrees(file data: Data?, now: Double) -> Int? {
        struct Now: Decodable { var time: Double?; var chip: Double? }
        guard let data, let reading = try? JSONDecoder().decode(Now.self, from: data),
              let time = reading.time, let chip = reading.chip, chip.isFinite,
              now - time <= staleAfter, abs(chip) < 1000 else { return nil }
        return Int(chip.rounded())
    }

    /// The words on the key: "Chip 56°", or "Chip –" without a fresh reading.
    public static func keyWords(_ degrees: Int?) -> String {
        degrees.map { "Chip \($0)°" } ?? "Chip –"
    }

    /// In lists and notes.
    public static let longWords = "Fans: chip temperature"
    public static let says = "Shows the chip temperature. Click: opens AMS Fan Menu's graphs."
}

/// The fan speed key (0.22): like the chip key, a switch-kind key whose target is "fanmenu:fans". It shows the
/// speed of the faster fan live ("Fans 1,650"), read from the same now.json as the chip key, and a press opens Fan
/// Menu's graph window. A figure, not a state: no switch mark, never "on". Same file format as before.
public enum FanSpeedKey {
    public static let target = "fanmenu:fans"
    public static func isFans(_ target: String) -> Bool { target == Self.target }

    /// Either Fan Menu key (chip or fans): the keys that read now.json and open the graph.
    public static func isFanMenuFigure(_ target: String) -> Bool { ChipKey.isChip(target) || isFans(target) }

    /// The speed in turns per minute of the FASTER fan, from the bytes of now.json ("fans": [1590, 1648]);
    /// 0 = every fan stands still. nil when the file is missing, unreadable, has no "fans" (or an empty list),
    /// no "time", or its "time" is more than 30 seconds old (`ChipKey.staleAfter`).
    public static func speed(file data: Data?, now: Double) -> Int? {
        struct Now: Decodable { var time: Double?; var fans: [Double]? }
        guard let data, let reading = try? JSONDecoder().decode(Now.self, from: data),
              let time = reading.time, let fans = reading.fans, !fans.isEmpty,
              now - time <= ChipKey.staleAfter, fans.allSatisfy({ $0.isFinite && $0 >= 0 && $0 < 100_000 }),
              let fastest = fans.max() else { return nil }
        return Int(fastest.rounded())
    }

    /// The figure with a comma between the thousands, the same on every Mac: 1650 -> "1,650".
    public static func grouped(_ number: Int) -> String {
        let digits = String(abs(number))
        var out = ""
        for (index, digit) in digits.reversed().enumerated() {
            if index > 0, index % 3 == 0 { out.append(",") }
            out.append(digit)
        }
        return (number < 0 ? "-" : "") + String(out.reversed())
    }

    /// The words on the key: "Fans 1,650", "Fans off" when every fan stands still, "Fans –" without a fresh reading.
    public static func keyWords(_ speed: Int?) -> String {
        guard let speed else { return "Fans –" }
        return speed == 0 ? "Fans off" : "Fans \(grouped(speed))"
    }

    /// In lists and notes.
    public static let longWords = "Fans: fan speed"
    public static let says = "Shows the fan speed. Click: opens AMS Fan Menu's graphs."
}
