import SwiftUI
import DeckMateCore

/// Settings in three tabs, like the Mac: Settings, How it works, What's new.
struct PhoneSettings: View {
    enum Tab: String, CaseIterable, Identifiable {
        case settings = "Settings", guide = "How it works", news = "What’s new"
        var id: String { rawValue }
        var part: String {
            switch self {
            case .settings: return "settings"
            case .guide: return "screen"
            case .news: return "raycast"
            }
        }
    }

    @ObservedObject var link: LinkClient
    @Environment(\.dismiss) private var dismiss
    @State private var tab: Tab = .settings
    @AppStorage("ground") private var ground = PhonePrefs.Ground.auto
    @AppStorage("profileGrounds") private var profileGrounds = ""
    @AppStorage("batteryWarning") private var warnBattery = true
    @AppStorage("darkWhenMacSleeps") private var darkWhenMacSleeps = true
    @AppStorage("keyShape") private var keyShape = PhonePrefs.Shape.rounded
    @AppStorage("keyGap") private var keyGap = PhonePrefs.Gap.normal
    @AppStorage("keySize") private var keySize = PhonePrefs.Size.largest
    @AppStorage("keysPlace") private var keysPlace = PhonePrefs.Place.bottom
    @AppStorage("showClock") private var showClock = false
    @AppStorage("restAfter") private var restAfter = 0
    @AppStorage("tapBuzz") private var tapBuzz = true
    @AppStorage("tapClick") private var tapClick = false
    @AppStorage("swipeProfiles") private var swipeProfiles = true
    @AppStorage("showNote") private var showNote = true
    @AppStorage("showDots") private var showDots = true
    @AppStorage("stayAwake") private var stayAwake = true
    @AppStorage("ownKeys") private var ownKeys = false
    @AppStorage("ownProfile") private var ownProfile = ""
    @AppStorage("showFavourites") private var showFavourites = true
    @AppStorage("groupLook") private var groupLook = GroupLook.standard.rawValue
    @AppStorage("showMusic") private var showMusic = true
    @AppStorage("showGlance") private var showGlance = true
    @AppStorage("showMap") private var showMap = true
    @AppStorage("mapHidesBySelf") private var mapHidesBySelf = true
    @AppStorage("mapQuietSeconds") private var mapQuietSeconds = 60
    @AppStorage("widePages") private var widePages = false
    @AppStorage("eveningRest") private var eveningRest = false
    @AppStorage("eveningFrom") private var eveningFrom = PhoneEvening.defaultFrom
    @AppStorage("eveningTo") private var eveningTo = PhoneEvening.defaultTo

    /// A time of day kept as minutes since midnight.
    private func minutesBinding(_ minutes: Binding<Int>) -> Binding<Date> {
        Binding(get: { Calendar.current.date(bySettingHour: minutes.wrappedValue / 60, minute: minutes.wrappedValue % 60, second: 0, of: Date()) ?? Date() },
                set: { let c = Calendar.current.dateComponents([.hour, .minute], from: $0); minutes.wrappedValue = (c.hour ?? 0) * 60 + (c.minute ?? 0) })
    }

    private var version: String {
        let info = Bundle.main.infoDictionary
        return "Version \(info?["CFBundleShortVersionString"] as? String ?? "?") (\(info?["CFBundleVersion"] as? String ?? "?"))"
    }

    @StateObject private var guideScroll = GuideScrollState()

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Deck Mate").font(.title3.weight(.semibold))
                Spacer()
                Button("Done") { dismiss() }
                    .buttonStyle(PhoneMainButton(part: "settings"))
                    .accessibilityIdentifier("doneButton")
            }
            HStack(spacing: 6) {
                ForEach(Tab.allCases) { item in
                    Button { tab = item } label: {
                        Text(item.rawValue)
                            .font(.callout.weight(.medium))
                            .foregroundStyle(item == tab ? Color.white : PhonePalette.part(item.part))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(item == tab ? PhonePalette.fill(item.part) : PhonePalette.part(item.part).opacity(0.14),
                                        in: Capsule())
                            .contentShape(Capsule())
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("tab-\(item.rawValue)")
                }
            }
            ScrollViewReader { proxy in
            ScrollView {
                Group {
                    switch tab {
                    case .settings: settingsPage
                    case .guide: guidePage
                    case .news: newsPage
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .onAppear { guideScroll.proxy = proxy }
            .overlay(alignment: .bottomTrailing) { backToTop }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("phoneSettings")
    }

    // MARK: Settings

    private var settingsPage: some View {
        VStack(alignment: .leading, spacing: 10) {
            VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 6) {
                    PhoneIcon(name: "iconLink", size: 20)
                    Text("Your Mac").font(.headline)
                }
                .foregroundStyle(PhonePalette.part("screen"))
                Text(link.macName.map { "Connected to \($0)" } ?? "No Mac yet. Open AMS Deck Mate on your Mac.")
                    .fixedSize(horizontal: false, vertical: true)
                if link.macName != nil {
                    Button("Forget this Mac") { link.forget() }
                        .buttonStyle(PhonePlainButton())
                        .accessibilityIdentifier("forgetMac")
                    Text("The \(DeckScreen.device) then looks for a Mac again, and the Mac asks before it lets this \(DeckScreen.device) in.")
                        .font(.caption).foregroundStyle(.secondary)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            .background(Color.primary.opacity(0.05), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
            card("Keys", "screen") {
                chips([false, true], Binding(get: { ownKeys }, set: { ownKeys = $0; link.sendOwn() }), "screen", "own") {
                    $0 ? "My own keys" : "Follow the Mac"
                }
                if ownKeys {
                    if let profiles = link.status?.profiles, !profiles.isEmpty {
                        row("Page group") {
                            chips(profiles.map(\.id),
                                  Binding(get: { ownProfile.isEmpty ? (link.status?.current ?? "") : ownProfile },
                                          set: { ownProfile = $0; link.sendOwn() }),
                                  "screen", "ownGroup") { id in profiles.first { $0.id == id }?.name ?? "?" }
                        }
                    }
                    note("This \(DeckScreen.device) moves through its own page group. The Mac’s keys on screen and the Stream Deck stay where they are; the Mac still does what you tap.")
                } else {
                    note("This \(DeckScreen.device) shows the page group and page the Mac shows.")
                    if let status = link.status, !status.profiles.isEmpty {
                        row("Page group") { lockChips(status) }
                        note("Automatic follows the app in front on the Mac. Pick a page group to lock it: it then stays, on the Mac too, until you choose Automatic.")
                    }
                }
                if link.macName != nil, !link.newMac {
                    Text("Needs AMS Deck Mate 0.5 on the Mac")
                        .font(.callout.weight(.semibold))
                        .foregroundStyle(PhonePalette.problem)
                        .accessibilityIdentifier("needsNewMac")
                }
            }
            card("Look", "profiles") {
                row("Background") { chips(PhonePrefs.Ground.allCases, $ground, "profiles", "ground") { $0.title } }
                VStack(alignment: .leading, spacing: 6) {
                    Text("A colour for each page group").font(.subheadline).foregroundStyle(.secondary)
                    if let profiles = link.status?.profiles, !profiles.isEmpty {
                        ForEach(profiles, id: \.id) { profile in
                            VStack(alignment: .leading, spacing: 3) {
                                Text(profile.name).font(.callout.weight(.medium))
                                chips([PhonePrefs.Ground?.none] + PhonePrefs.profileGrounds.map { Optional($0) },
                                      Binding(get: { PhonePrefs.profileGround(profile.id, in: profileGrounds) },
                                              set: { profileGrounds = PhonePrefs.setProfileGround($0, for: profile.id, in: profileGrounds) }),
                                      "profiles", "colour-\(profile.name)") { $0?.title ?? "Same as background" }
                            }
                        }
                        note("When a page group shows, the background takes its colour, so you see which one is up.")
                    } else {
                        note("Your page groups are listed here once a Mac is connected.")
                    }
                }
                row("Key shape") { chips(PhonePrefs.Shape.allCases, $keyShape, "profiles", "shape") { $0.title } }
                row("Gaps between keys") { chips(PhonePrefs.Gap.allCases, $keyGap, "profiles", "gap") { $0.title } }
                row("Key size") { chips(PhonePrefs.Size.allCases, $keySize, "profiles", "size") { $0.title } }
                row("Where the keys sit") { chips(PhonePrefs.Place.allCases, $keysPlace, "profiles", "place") { $0.title } }
            }
            card("Clock", "box") {
                Toggle("Clock above the keys", isOn: $showClock).accessibilityIdentifier("showClock")
                note("A large clock with the date in the free room above the keys. It shows when there is room for it.")
                row("Resting clock") {
                    chips(PhonePrefs.restChoices, $restAfter, "box", "rest") { $0 == 0 ? "Never" : "\($0) min" }
                }
                note("After that long without a touch only a dimmed clock shows, like a desk clock, and the screen gets dim too. One tap brings the keys and the light back.")
                Toggle("Rest sooner in the evening", isOn: $eveningRest).accessibilityIdentifier("eveningRest")
                if eveningRest {
                    DatePicker("From", selection: minutesBinding($eveningFrom), displayedComponents: .hourAndMinute)
                        .accessibilityIdentifier("eveningFrom")
                    DatePicker("To", selection: minutesBinding($eveningTo), displayedComponents: .hourAndMinute)
                        .accessibilityIdentifier("eveningTo")
                }
                note("Between these times the resting clock comes after 1 minute without a touch, also when Resting clock says Never.")
            }
            card("Touch", "raycast") {
                Toggle("Tap buzz", isOn: $tapBuzz).accessibilityIdentifier("tapBuzz")
                Toggle("Click sound", isOn: $tapClick).accessibilityIdentifier("tapClick")
                Toggle("Swipe up or down changes page group", isOn: $swipeProfiles).accessibilityIdentifier("swipeProfiles")
                note("Swiping left or right for pages always works.")
                note("Hold a key for half a second for its long-press action (keys with a small dot have one).")
            }
            card("Showing", "settings") {
                Toggle("Several pages at once", isOn: Binding(get: { widePages }, set: { link.setWide($0) }))
                    .accessibilityIdentifier("widePages")
                note(DeckScreen.device == "iPad"
                     ? "For using the iPad without the Stream Deck: four pages at once, two above two (60 keys). They are the pages you put into the four places in “Set up keys” on the Mac (AMS Deck Mate 0.19); without that, the page you are on comes first, then the next ones of the page group. The same switch sits on top of the navigation picture."
                     : "For using the iPhone without the Stream Deck: two pages side by side (30 keys). They are the pages you put into places 1 and 2 in “Set up keys” on the Mac (AMS Deck Mate 0.19); without that, the page you are on comes first, then the next one of the page group. The same switch sits on top of the navigation picture.")
                if widePages, link.macName != nil, case .connected = link.state, !link.wideMac {
                    note("Your Mac's AMS Deck Mate is older than 0.17: it shows one page until you update it.")
                }
                Toggle("The note on what a key did", isOn: $showNote).accessibilityIdentifier("showNote")
                note("A key that did not work always shows its note, also when this is off.")
                Picker("Groups", selection: $groupLook) {
                    Text("Frames").tag(GroupLook.frames.rawValue)
                    Text("Plates").tag(GroupLook.plates.rawValue)
                    Text("Heading lines").tag(GroupLook.lines.rawValue)
                }
                .accessibilityIdentifier("groupLook")
                note("How the pages shown at once are set apart.")
                Toggle("Favourites row", isOn: $showFavourites).accessibilityIdentifier("showFavourites")
                note("Five keys under the others that stay in place on every page and in every page group. You fill them on the Mac, in Set up keys.")
                Toggle("Music button", isOn: $showMusic).accessibilityIdentifier("showMusic")
                note(DeckScreen.device == "iPad"
                     ? "A small round button at the bottom left. Tap it for what is playing on the Mac (Spotify or Music), with play, next and volume."
                     : "A small round button in the column beside the keys. Tap it for what is playing on the Mac (Spotify or Music), with play, next and volume.")
                Toggle("Mac at a glance", isOn: $showGlance).accessibilityIdentifier("showGlance")
                note("The app in front on the Mac, in one small pill.")
                Toggle("Navigation picture", isOn: $showMap).accessibilityIdentifier("showMap")
                note("Every page group and page as a small picture on the left. Tap one to go there. Swipe it to the left to hide it; the purple \"Pages\" tab brings it back (a tap or a pull to the right).")
                Toggle("Hide the picture by itself", isOn: $mapHidesBySelf).accessibilityIdentifier("mapHidesBySelf")
                if mapHidesBySelf {
                    Picker("After", selection: $mapQuietSeconds) {
                        Text("30 seconds").tag(30)
                        Text("1 minute").tag(60)
                        Text("2 minutes").tag(120)
                    }
                    .accessibilityIdentifier("mapQuietSeconds")
                }
                note("With the \(DeckScreen.device) on its side, the picture slides away by itself when the screen has not been touched for the time you pick; the \"Pages\" tab nudges twice to show where it went and brings it back.")
                Toggle("Page dots", isOn: $showDots).accessibilityIdentifier("showDots")
                Toggle("Keep the screen awake while connected", isOn: $stayAwake).accessibilityIdentifier("stayAwake")
                Toggle("Warn when the battery is low", isOn: $warnBattery).accessibilityIdentifier("batteryWarningSwitch")
                note("At 20 % or less, and not charging, a small amber line says so, also on the resting clock.")
                Toggle("Dark while the Mac sleeps", isOn: $darkWhenMacSleeps).accessibilityIdentifier("darkWhenMacSleeps")
                note("When the Mac's screen goes to sleep, this screen goes black and may lock itself. A tap shows the keys. Needs Mac 0.7.")
            }
            Text(version)
                .font(.caption)
                .foregroundStyle(.secondary)
                .accessibilityIdentifier("phoneVersion")
        }
    }

    private func card<Content: View>(_ title: String, _ part: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.headline).foregroundStyle(PhonePalette.part(part))
            content()
        }
        .tint(PhonePalette.fill(part))
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(Color.primary.opacity(0.05), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    private func row<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.subheadline).foregroundStyle(.secondary)
            content()
        }
    }

    private func note(_ text: String) -> some View {
        Text(text).font(.caption).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
    }

    /// A few choices in a row: the picked one is full colour.
    private func chips<Value: Hashable>(_ values: [Value], _ picked: Binding<Value>, _ part: String, _ id: String,
                                        title: @escaping (Value) -> String) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 6) {
                ForEach(values, id: \.self) { value in
                    let isOn = value == picked.wrappedValue
                    Button { picked.wrappedValue = value } label: {
                        Text(title(value))
                            .font(.callout.weight(.medium))
                            .foregroundStyle(isOn ? Color.white : PhonePalette.part(part))
                            .padding(.horizontal, 11)
                            .padding(.vertical, 5)
                            .background(isOn ? PhonePalette.fill(part) : PhonePalette.part(part).opacity(0.14), in: Capsule())
                            .contentShape(Capsule())
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("\(id)-\(title(value))")
                    .accessibilityAddTraits(isOn ? .isSelected : [])
                }
            }
        }
    }

    /// Automatic, or lock one page group; the locked one carries a small lock drawing.
    private func lockChips(_ status: PhoneLink.Status) -> some View {
        let choices: [(id: String?, name: String)] = [(nil, "Automatic")] + status.profiles.map { ($0.id, $0.name) }
        return ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 6) {
                ForEach(choices, id: \.name) { choice in
                    let isOn = choice.id == nil ? !status.held : (status.held && status.current == choice.id)
                    Button { link.pickProfile(choice.id) } label: {
                        HStack(spacing: 4) {
                            if isOn, choice.id != nil { PhoneIcon(name: "iconLock", size: 14) }
                            Text(choice.name).font(.callout.weight(.medium))
                        }
                        .foregroundStyle(isOn ? Color.white : PhonePalette.part("screen"))
                        .padding(.horizontal, 11)
                        .padding(.vertical, 5)
                        .background(isOn ? PhonePalette.fill("screen") : PhonePalette.part("screen").opacity(0.14), in: Capsule())
                        .contentShape(Capsule())
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("lockGroup-\(choice.name)")
                    .accessibilityAddTraits(isOn ? .isSelected : [])
                }
            }
        }
    }

    @ViewBuilder private var backToTop: some View {
        if tab == .guide && guideScroll.away {
            Button { guideScroll.go("guide-top") } label: {
                Label("Back to the top", systemImage: "arrow.up").font(.caption.weight(.semibold))
                    .foregroundStyle(.white).padding(.horizontal, 10).padding(.vertical, 6)
                    .background(PhonePalette.fill("settings"), in: Capsule())
            }
            .buttonStyle(.plain).padding(8)
            .accessibilityIdentifier("guide-back-to-top")
        }
    }

    // MARK: How it works and What's new

    private var guidePage: some View {
        GuideCourseView(parts: GuideCourse.phone, scroll: guideScroll)
    }

    private var newsPage: some View {
        VStack(alignment: .leading, spacing: 14) {
            ForEach(PhoneGuide.releases) { release in
                VStack(alignment: .leading, spacing: 5) {
                    HStack(alignment: .firstTextBaseline) {
                        Text("Version \(release.id)").font(.headline).foregroundStyle(PhonePalette.part("raycast"))
                        Text(release.date).font(.callout).foregroundStyle(.secondary)
                    }
                    group("New", release.new, PhonePalette.part("settings"))
                    group("Changed", release.changed, PhonePalette.part("screen"))
                    group("Fixed", release.fixed, PhonePalette.part("profiles"))
                }
            }
        }
    }

    @ViewBuilder
    private func group(_ title: String, _ lines: [String], _ colour: Color) -> some View {
        if !lines.isEmpty {
            Text(title).font(.subheadline.weight(.semibold)).foregroundStyle(colour).padding(.top, 2)
            ForEach(lines, id: \.self) { line in
                HStack(alignment: .firstTextBaseline, spacing: 6) {
                    Text("•").foregroundStyle(colour)
                    Text(line).fixedSize(horizontal: false, vertical: true)
                }
            }
        }
    }
}
