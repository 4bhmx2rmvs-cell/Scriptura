import WidgetKit
import SwiftUI

struct VerseEntry: TimelineEntry {
    let date: Date
    let verseText: String
}

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> VerseEntry {
        VerseEntry(date: Date(), verseText: "And the light shineth in darkness - John : 5")
    }
    
    func getSnapshot(in context: Context, completion: @escaping (VerseEntry) -> Void) {
        completion(loadEntry())
    }
    
    func getTimeline(in context: Context, completion: @escaping (Timeline<VerseEntry>) -> Void) {
        let entry = loadEntry()
        let nextUpdate = Calendar.current.date(byAdding: .hour, value: 6, to: Date()) ?? Date().addingTimeInterval(21600)
        completion(Timeline(entries: [entry], policy: .after(nextUpdate)))
    }
    
    private func loadEntry() -> VerseEntry {
        let defaults = UserDefaults(suiteName: "group.com.custom.scriptura") ?? UserDefaults.standard
        let saved = defaults.string(forKey: "pinnedDailyVerse") ?? "And behold! He cometh with ten thousands of His holy ones - 1 Enoch : 9"
        return VerseEntry(date: Date(), verseText: saved)
    }
}

struct DailyVerseWidgetView: View {
    var entry: Provider.Entry
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("DAILY VERSE")
                .font(.caption2.bold())
                .foregroundStyle(.secondary)
            Text(entry.verseText)
                .font(.footnote.weight(.medium))
                .minimumScaleFactor(0.75)
        }
        .padding()
        .containerBackground(.ultraThinMaterial, for: .widget)
    }
}

@main
struct DailyVerseWidget: Widget {
    let kind: String = "DailyVerseWidget"
    
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            DailyVerseWidgetView(entry: entry)
        }
        .configurationDisplayName("Daily Bible Verse")
        .description("Pin your daily verse to your Home Screen or Lock Screen.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryRectangular])
    }
}
