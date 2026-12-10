import SwiftUI
import XCTest
@testable import ITMOWidgets

@MainActor
final class WeekDotSizePreviewTests: XCTestCase {
    func testDotSizes() {
        let view = VStack(spacing: 0) {
            row("4 pt · 8 px", dotSize: 4)
            row("4,5 pt · 9 px", dotSize: 4.5)
            row("5 pt · 10 px", dotSize: 5)
            row("5,5 pt · 11 px", dotSize: 5.5)
            row("6 pt · 12 px", dotSize: 6)
        }
        assertAppearances(of: view, named: "dot-sizes", appearances: [.light, .dark])
    }

    private func row(_ label: String, dotSize: CGFloat) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(verbatim: label)
                .font(.headline)
                .padding(.leading, ItmoSpacing.related)
                .padding(.top, ItmoSpacing.related)
            ItmoWeekStrip(days: days, dotSize: dotSize) { _ in }
                .padding(.horizontal, ItmoSpacing.related)
                .frame(height: 80)
            Divider()
        }
    }

    private var days: [ItmoWeekDay] {
        let weekdays = ["пн", "вт", "ср", "чт", "пт", "сб", "вс"]
        let types: [[ItmoLessonType]] = [
            [.lecture, .practice, .practice, .sport],
            [.lab, .lab],
            [.lecture, .practice],
            [.lecture, .lab, .lab],
            [.lecture, .practice, .practice],
            [.lab, .lab, .sport],
            [.lecture, .practice, .sport],
        ]
        return weekdays.indices.map { index in
            ItmoWeekDay(
                id: "day-\(index)",
                weekday: weekdays[index],
                number: "\(index + 7)",
                today: index == 0,
                selected: index == 0,
                label: "\(weekdays[index]) \(index + 7)",
                lessonTypes: types[index]
            )
        }
    }
}
