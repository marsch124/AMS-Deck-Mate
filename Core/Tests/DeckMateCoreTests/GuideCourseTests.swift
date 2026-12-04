import XCTest
@testable import DeckMateCore

final class GuideCourseTests: XCTestCase {
    /// The guide must stay readable in a minute: few short lines per part, and a circle for every numbered line.
    func testEveryPartIsShortAndItsCirclesMatchItsLines() {
        for part in GuideCourse.mac + GuideCourse.phone {
            if !GuideCourse.referenceParts.contains(part.id) {
                XCTAssertLessThanOrEqual(part.lines.count, GuideCourse.mostLines, "\(part.id) has too many lines")
            }
            XCTAssertLessThanOrEqual(part.marks.count, part.lines.count, "\(part.id) has more circles than lines")
            XCTAssertEqual(part.marks.map(\.n), Array(1...max(part.marks.count, 1)).prefix(part.marks.count).map { $0 }, "\(part.id) circles are not 1, 2, 3 …")
            for line in part.lines { XCTAssertLessThanOrEqual(line.count, GuideCourse.longestLine, "\(part.id): \(line)") }
        }
        let ids = (GuideCourse.mac + GuideCourse.phone).map(\.id)
        XCTAssertEqual(Set(GuideCourse.mac.map(\.id)).count, GuideCourse.mac.count)
        XCTAssertFalse(ids.isEmpty)
    }

    /// He asked for it by name: how to change a key comes early, and the signs are there.
    func testTheBasicsAreInTheCourse() {
        let ids = GuideCourse.mac.map(\.id)
        XCTAssertLessThan(ids.firstIndex(of: "change") ?? 99, 4)
        XCTAssertTrue(ids.contains("signs"))
    }

    func testEveryPartHasAUniqueIdForTheContentsList() {
        for parts in [GuideCourse.mac, GuideCourse.phone] {
            let ids = parts.map(\.id)
            XCTAssertFalse(ids.contains(""))
            XCTAssertEqual(Set(ids).count, ids.count)
        }
    }
}
