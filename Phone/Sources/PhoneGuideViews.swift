import SwiftUI
import UIKit
import DeckMateCore

/// 0.38: the numbered circle on a picture in How it works, and before its line.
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

/// A picture of a real screen (invented values), day or night, with its circles. 2 pixels a point.
struct GuidePicture: View {
    static let pixelsPerPoint: CGFloat = 2
    let name: String
    let marks: [GuideMark]
    var widest: CGFloat
    var upscale = false
    @Environment(\.colorScheme) private var scheme

    static func image(_ name: String, dark: Bool) -> UIImage? { UIImage(named: "guide-\(name)-\(dark ? "night" : "day")") }

    static func naturalSize(_ name: String) -> CGSize? {
        guard let image = image(name, dark: false), let cg = image.cgImage else { return nil }
        return CGSize(width: CGFloat(cg.width) / pixelsPerPoint, height: CGFloat(cg.height) / pixelsPerPoint)
    }

    /// Tall phone pictures stay narrow, so a part is not a whole screen long.
    static func width(for name: String, available: CGFloat) -> CGFloat {
        guard let natural = naturalSize(name) else { return available }
        return min(available, natural.height > natural.width * 1.4 ? 240 : available)
    }

    var body: some View {
        if let image = Self.image(name, dark: scheme == .dark), let natural = Self.naturalSize(name) {
            let width = upscale ? widest : min(natural.width, widest)
            let scale = width / natural.width
            ZStack(alignment: .topLeading) {
                Image(uiImage: image).resizable().interpolation(.high).frame(width: width, height: natural.height * scale)
                ForEach(marks, id: \.n) { mark in
                    GuideNumber(n: mark.n, size: 17).position(x: mark.x * scale, y: mark.y * scale)
                }
            }
            .frame(width: width, height: natural.height * scale)
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.secondary.opacity(0.35), lineWidth: 0.5))
        }
    }
}

/// A tap on a picture shows it bigger: full width, and it can be pinched and scrolled.
private struct GuideBigView: View {
    let part: GuidePart
    @Environment(\.dismiss) private var dismiss
    @State private var zoom: CGFloat = 1

    var body: some View {
        NavigationStack {
            GeometryReader { box in
                ScrollView([.horizontal, .vertical]) {
                    if let name = part.picture, let natural = GuidePicture.naturalSize(name) {
                        let fit = min(box.size.width - 20, natural.width)
                        GuidePicture(name: name, marks: part.marks, widest: fit * zoom, upscale: true).padding(10)
                    }
                }
            }
            .navigationTitle(part.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) { Button("Smaller") { zoom = max(1, zoom - 0.5) }.disabled(zoom <= 1) }
                ToolbarItem(placement: .topBarTrailing) { Button("Done") { dismiss() } }
            }
            .safeAreaInset(edge: .bottom) {
                Button { zoom = min(3, zoom + 0.5) } label: { Text("Bigger").frame(maxWidth: .infinity) }
                    .buttonStyle(.borderedProminent).padding(10).disabled(zoom >= 3)
            }
        }
    }
}

/// The whole course for the iPhone and iPad.
struct GuideCourseView: View {
    let parts: [GuidePart]
    @State private var big: GuidePart?
    @Environment(\.colorScheme) private var scheme

    private func contents(_ proxy: ScrollViewProxy) -> some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 300), spacing: 10, alignment: .leading)], alignment: .leading, spacing: 4) {
            ForEach(Array(parts.enumerated()), id: \.element.id) { index, part in
                Button { withAnimation { proxy.scrollTo(part.id, anchor: .top) } } label: {
                    HStack(alignment: .firstTextBaseline, spacing: 4) {
                        Text("\(index + 1)").font(.caption.monospacedDigit()).foregroundStyle(.secondary).frame(minWidth: 16, alignment: .trailing)
                        Text(part.title).font(.subheadline).foregroundStyle(PhonePalette.part(part.part)).multilineTextAlignment(.leading)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("guide-contents-\(part.id)")
            }
        }
    }

    var body: some View {
        ScrollViewReader { proxy in
        VStack(alignment: .leading, spacing: 22) {
            Text("Tap a picture to see it bigger. Numbered circles on a picture match the numbered lines.")
                .font(.callout).foregroundStyle(.secondary)
            contents(proxy)
            ForEach(parts) { part in
                VStack(alignment: .leading, spacing: 7) {
                    Text(part.title).font(.title3.weight(.semibold)).foregroundStyle(PhonePalette.part(part.part))
                    if let name = part.picture, GuidePicture.naturalSize(name) != nil {
                        VStack(alignment: .trailing, spacing: 4) {
                            GuidePicture(name: name, marks: part.marks, widest: GuidePicture.width(for: name, available: 340))
                                .onTapGesture { big = part }
                            Text("Tap to see it bigger")
                                .font(.caption2.weight(.semibold))
                                .foregroundStyle(scheme == .dark ? Color.black : Color.white)
                                .padding(.horizontal, 7).padding(.vertical, 3)
                                .background(Capsule().fill(scheme == .dark ? Color.white : Color(white: 0.12)))
                                .onTapGesture { big = part }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    ForEach(Array(part.lines.enumerated()), id: \.offset) { index, line in
                        HStack(alignment: .firstTextBaseline, spacing: 7) {
                            if index < part.marks.count {
                                GuideNumber(n: index + 1, size: 16)
                            } else {
                                Circle().fill(PhonePalette.part(part.part)).frame(width: 5, height: 5).offset(y: -2).padding(.horizontal, 5.5)
                            }
                            Text(line).fixedSize(horizontal: false, vertical: true)
                        }
                    }
                    Button("Back to the top") { withAnimation { proxy.scrollTo("guide-top", anchor: .top) } }
                        .buttonStyle(.plain).font(.caption).foregroundStyle(.secondary)
                }
                .id(part.id)
                .accessibilityIdentifier("guide-part-\(part.id)")
            }
        }
        .id("guide-top")
        }
        .sheet(item: $big) { GuideBigView(part: $0) }
    }
}
