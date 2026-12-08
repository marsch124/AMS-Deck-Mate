import SwiftUI
import AppKit
import DeckMateCore

/// 0.30: the numbered circle on a picture in How it works, and before its line. Black by day, white by night,
/// with a thin ring, so it shows on any colour.
struct GuideNumber: View {
    let n: Int
    var size: CGFloat = 17
    @Environment(\.colorScheme) private var scheme

    var body: some View {
        let dark = scheme == .dark
        Text(String(n))
            .font(.system(size: size * 0.62, weight: .bold, design: .rounded))
            .foregroundStyle(dark ? Color.black : Color.white)
            .frame(width: size, height: size)
            .background(Circle().fill(dark ? Color.white : Color(white: 0.12)))
            .overlay(Circle().stroke(dark ? Color.black.opacity(0.55) : Color.white, lineWidth: 1.5))
    }
}

/// A picture of the real screen (made by Tools/guide-pictures.py with invented values), day or night, with its circles.
struct GuidePicture: View {
    static let pixelsPerPoint: CGFloat = 2
    let name: String
    let marks: [GuideMark]
    var widest: CGFloat = 430
    var zoom: CGFloat = 1
    @Environment(\.colorScheme) private var scheme

    static func image(_ name: String, dark: Bool) -> NSImage? { NSImage(named: "guide-\(name)-\(dark ? "night" : "day")") }

    static func naturalSize(_ name: String) -> CGSize? {
        guard let rep = image(name, dark: false)?.representations.first, rep.pixelsWide > 0 else { return nil }
        return CGSize(width: CGFloat(rep.pixelsWide) / pixelsPerPoint, height: CGFloat(rep.pixelsHigh) / pixelsPerPoint)
    }

    var body: some View {
        if let image = Self.image(name, dark: scheme == .dark), let natural = Self.naturalSize(name) {
            let width = min(natural.width * zoom, widest)
            let scale = width / natural.width
            ZStack(alignment: .topLeading) {
                Image(nsImage: image).resizable().interpolation(.high).frame(width: width, height: natural.height * scale)
                ForEach(marks, id: \.n) { mark in
                    GuideNumber(n: mark.n, size: 17 * min(max(scale, 1), 1.3)).position(x: mark.x * scale, y: mark.y * scale)
                }
            }
            .frame(width: width, height: natural.height * scale)
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.secondary.opacity(0.35), lineWidth: 0.5))
        }
    }
}

/// A click on a picture opens it bigger, in a window of its own; Escape closes it.
final class GuideViewerWindow: NSWindow {
    override func cancelOperation(_ sender: Any?) { close() }
    nonisolated(unsafe) static var open: GuideViewerWindow?

    static func show(_ part: GuidePart) {
        guard let name = part.picture, let natural = GuidePicture.naturalSize(name) else { return }
        open?.close()
        let screen = NSScreen.main?.visibleFrame.size ?? CGSize(width: 1200, height: 800)
        let zoom: CGFloat = natural.width < 500 ? 1.5 : 1
        let content = GuideBigView(part: part, zoom: zoom)
        let window = GuideViewerWindow(contentRect: NSRect(x: 0, y: 0, width: min(natural.width * zoom + 40, screen.width - 60), height: min(natural.height * zoom + 90, screen.height - 60)),
                                       styleMask: [.titled, .closable, .resizable], backing: .buffered, defer: false)
        window.title = part.title
        window.isReleasedWhenClosed = false
        window.contentView = NSHostingView(rootView: content)
        window.center()
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
        open = window
    }
}

private struct GuideBigView: View {
    let part: GuidePart
    let zoom: CGFloat
    var body: some View {
        ScrollView([.horizontal, .vertical]) {
            if let name = part.picture {
                GuidePicture(name: name, marks: part.marks, widest: .infinity, zoom: zoom).padding(14)
            }
        }
    }
}

/// Where the reader is in the course: the scroll proxy, the part in view, and whether the contents list is out of sight.
final class GuideScrollState: ObservableObject {
    @Published var current = ""
    @Published var away = false
    var proxy: ScrollViewProxy?
    private var places: [String: CGFloat] = [:]

    func go(_ id: String) { withAnimation { proxy?.scrollTo(id, anchor: .top) } }

    func report(_ id: String, _ y: CGFloat, order: [String]) {
        places[id] = y
        let here = order.last { (places[$0] ?? .infinity) <= 60 } ?? order.first ?? ""
        if here != current { current = here }
        let gone = (places[order.first ?? ""] ?? 0) < -40
        if gone != away { away = gone }
    }
}

/// The whole course: heading, picture (click = bigger), then the lines, the first ones with their circle.
struct GuideCourseView: View {
    let parts: [GuidePart]
    @ObservedObject var scroll: GuideScrollState
    @Environment(\.colorScheme) private var scheme

    init(parts: [GuidePart], scroll: GuideScrollState = GuideScrollState()) { self.parts = parts; self.scroll = scroll }

    private var contents: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 210), spacing: 10, alignment: .leading)], alignment: .leading, spacing: 4) {
            ForEach(Array(parts.enumerated()), id: \.element.id) { index, part in
                Button { scroll.go(part.id) } label: {
                    HStack(alignment: .firstTextBaseline, spacing: 4) {
                        Text("\(index + 1)").font(.caption.monospacedDigit()).foregroundStyle(.secondary).frame(minWidth: 16, alignment: .trailing)
                        Text(part.title).font(.callout.weight(scroll.current == part.id ? .bold : .regular)).foregroundStyle(Palette.part(part.part, scheme)).multilineTextAlignment(.leading)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, 2).padding(.horizontal, 4)
                    .background(scroll.current == part.id ? Palette.part(part.part, scheme).opacity(0.14) : Color.clear, in: RoundedRectangle(cornerRadius: 6))
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("guide-contents-\(part.id)")
            }
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            if let course = URL(string: "https://claude.ai/artifact/RFvQk8n2gQ8UVPhzxoERP4") {
                Link("Course: learn it with a practice screen", destination: course)
                    .font(.callout.weight(.semibold)).foregroundStyle(parts.first.map { Palette.part($0.part, scheme) } ?? Color.accentColor)
                    .accessibilityIdentifier("guide-course")
            }
            Text("Press a part’s picture to see it bigger. Numbered circles on a picture match the numbered lines.")
                .font(.callout).foregroundStyle(.secondary)
            contents
            ForEach(parts) { part in
                VStack(alignment: .leading, spacing: 7) {
                    Text(part.title).font(.title3.weight(.semibold)).foregroundStyle(Palette.part(part.part, scheme))
                    if let name = part.picture, GuidePicture.naturalSize(name) != nil {
                        VStack(alignment: .trailing, spacing: 4) {
                            GuidePicture(name: name, marks: part.marks).onTapGesture { GuideViewerWindow.show(part) }
                            Text("Click to see it bigger")
                                .font(.caption2.weight(.semibold))
                                .foregroundStyle(scheme == .dark ? Color.black : Color.white)
                                .padding(.horizontal, 7).padding(.vertical, 3)
                                .background(Capsule().fill(scheme == .dark ? Color.white : Color(white: 0.12)))
                                .onTapGesture { GuideViewerWindow.show(part) }
                        }
                        .frame(maxWidth: 430, alignment: .leading)
                    }
                    ForEach(Array(part.lines.enumerated()), id: \.offset) { index, line in
                        HStack(alignment: .firstTextBaseline, spacing: 7) {
                            if index < part.marks.count {
                                GuideNumber(n: index + 1, size: 16)
                            } else {
                                Circle().fill(Palette.part(part.part, scheme)).frame(width: 5, height: 5).offset(y: -2).padding(.horizontal, 5.5)
                            }
                            Text(line).fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .id(part.id)
                .onGeometryChange(for: CGFloat.self) { $0.frame(in: .scrollView).minY } action: { scroll.report(part.id, $0, order: parts.map(\.id)) }
                .accessibilityIdentifier("guide-part-\(part.id)")
            }
        }
        .id("guide-top")
    }
}
