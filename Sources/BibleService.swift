import SwiftUI
import WidgetKit

@MainActor
class BibleStore: ObservableObject {
    @AppStorage("selectedVersion") var selectedVersion: String = "KJV"
    @AppStorage("selectedLanguage") var selectedLanguage: String = "EN"
    @AppStorage("nightMode") var nightMode: Bool = true
    
    @AppStorage("bookmarkBook") var bookmarkBook: String = "Genesis"
    @AppStorage("bookmarkChapter") var bookmarkChapter: Int = 1
    
    @Published var highlights: [String: HighlightColor] = [:] {
        didSet { saveHighlights() }
    }
    
    @Published var currentVerses: [BibleVerse] = []
    @Published var isLoading = false
    @Published var bookContexts: [String: BookContext] = [:]
    
    private var bundledApocrypha: [String: [String: [String]]] = [:]
    
    @Published var dailyVerse = BibleVerse(
        id: "1 Enoch-1-9",
        book: "1 Enoch",
        chapter: 1,
        verse: 9,
        text: "And behold! He cometh with ten thousands of His holy ones to execute judgement upon all, and to destroy all the ungodly."
    )
    
    @Published var dailyVerseExplanation = "Quoted directly in Jude 1:14–15, this passage from 1 Enoch emphasizes divine justice, accountability, and the ultimate triumph of righteousness over corruption."
    
    init() {
        loadBundledApocrypha()
        loadBookContexts()
        loadHighlights()
        selectDailyVerse()
    }
    
    private func loadBundledApocrypha() {
        guard let url = Bundle.main.url(forResource: "apocrypha", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([String: [String: [String]]].self, from: data) else {
            return
        }
        bundledApocrypha = decoded
    }
    
    private func loadBookContexts() {
        guard let url = Bundle.main.url(forResource: "book_context", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([String: BookContext].self, from: data) else {
            return
        }
        bookContexts = decoded
    }
    
    func selectDailyVerse() {
        let pool: [(BibleVerse, String)] = [
            (BibleVerse(id: "John-1-5", book: "John", chapter: 1, verse: 5, text: "And the light shineth in darkness; and the darkness comprehended it not."),
             "Light represents divine truth and life. Even in the deepest spiritual or personal darkness, truth cannot be overcome or extinguished."),
            (BibleVerse(id: "1 Enoch-1-9", book: "1 Enoch", chapter: 1, verse: 9, text: "And behold! He cometh with ten thousands of His holy ones to execute judgement upon all, and to destroy all the ungodly."),
             "Quoted in the New Testament book of Jude, this prophecy assures believers that God will ultimately restore order and justice to creation."),
            (BibleVerse(id: "Wisdom of Solomon-3-1", book: "Wisdom of Solomon", chapter: 3, verse: 1, text: "But the souls of the righteous are in the hand of God, and there shall no torment touch them."),
             "Written to comfort the faithful facing hardship, this verse affirms eternal peace and protection for those who walk uprightly."),
            (BibleVerse(id: "Psalms-46-10", book: "Psalms", chapter: 46, verse: 10, text: "Be still, and know that I am God: I will be exalted among the heathen, I will be exalted in the earth."),
             "A call to surrender anxiety and trust in God's sovereignty when circumstances feel chaotic.")
        ]
        
        let dayOfYear = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 1
        let item = pool[dayOfYear % pool.count]
        dailyVerse = item.0
        dailyVerseExplanation = item.1
    }
    
    func explainVerse(_ verse: BibleVerse) -> String {
        if verse.id == dailyVerse.id {
            return dailyVerseExplanation
        }
        if verse.book == "1 Enoch" {
            return "From the Book of 1 Enoch (preserved in the Ethiopian Orthodox canon and Dead Sea Scrolls), \(verse.book) \(verse.chapter):\(verse.verse) reveals apocalyptic wisdom concerning heavenly order, righteousness, and divine judgment."
        }
        if verse.book == "Jubilees" || verse.book == "Book of Jasher" {
            return "An ancient historical commentary parallel to Genesis and Exodus, \(verse.book) \(verse.chapter):\(verse.verse) highlights covenant faithfulness and the sacred chronology of creation."
        }
        return "In \(verse.book) \(verse.chapter):\(verse.verse) (\(selectedVersion)), this passage emphasizes God's covenant, spiritual discernment, and guidance for faithful living within the context of \(verse.book)."
    }
    
    func fetchChapter(book: BibleBook, chapter: Int) async {
        isLoading = true
        defer { isLoading = false }
        
        // 1. Check bundled offline Apocrypha / Removed Books JSON first
        if let bookData = bundledApocrypha[book.name],
           let versesArray = bookData["\(chapter)"] {
            self.currentVerses = versesArray.enumerated().map { index, text in
                BibleVerse(
                    id: "\(book.name)-\(chapter)-\(index + 1)",
                    book: book.name,
                    chapter: chapter,
                    verse: index + 1,
                    text: text
                )
            }
            return
        }
        
        if book.isRemovedOrApocryphal {
            self.currentVerses = [
                BibleVerse(id: "\(book.name)-\(chapter)-1", book: book.name, chapter: chapter, verse: 1, text: "[\(selectedVersion) • \(selectedLanguage)] \(book.name) Chapter \(chapter), Verse 1 — Offline scroll loaded. Add additional chapter JSON entries in Resources/apocrypha.json to expand.")
            ]
            return
        }
        
        // 2. Fetch canonical books from live Bible API
        let query = "\(book.name) \(chapter)".addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? "Genesis%201"
        let translationParam = ["kjv", "web", "asv", "bbe"].contains(selectedVersion.lowercased()) ? selectedVersion.lowercased() : "kjv"
        
        guard let url = URL(string: "https://bible-api.com") else { return }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            if let decoded = try? JSONDecoder().decode(BibleAPIResponse.self, from: data) {
                self.currentVerses = decoded.verses.map {
                    BibleVerse(
                        id: "\(book.name)-\(chapter)-\($0.verse)",
                        book: book.name,
                        chapter: chapter,
                        verse: $0.verse,
                        text: $0.text.trimmingCharacters(in: .whitespacesAndNewlines)
                    )
                }
            }
        } catch {
            self.currentVerses = [
                BibleVerse(id: "\(book.name)-\(chapter)-1", book: book.name, chapter: chapter, verse: 1, text: "Unable to load network text. Check connection or read offline books like 1 Enoch and Jubilees.")
            ]
        }
    }
    
    func toggleHighlight(verse: BibleVerse, color: HighlightColor?) {
        if let color = color {
            highlights[verse.id] = color
        } else {
            highlights.removeValue(forKey: verse.id)
        }
    }
    
    func saveBookmark(book: String, chapter: Int) {
        bookmarkBook = book
        bookmarkChapter = chapter
    }
    
    func pinVerseToWidgets(target: String) {
        let defaults = UserDefaults(suiteName: "group.com.custom.scriptura") ?? UserDefaults.standard
        let formatted = "\(dailyVerse.text) - \(dailyVerse.book) : \(dailyVerse.verse)"
        defaults.set(formatted, forKey: "pinnedDailyVerse")
        defaults.set(target, forKey: "pinnedTarget")
        WidgetCenter.shared.reloadAllTimelines()
    }
    
    private func saveHighlights() {
        let raw = highlights.mapValues { $0.rawValue }
        UserDefaults.standard.set(raw, forKey: "savedHighlights")
    }
    
    private func loadHighlights() {
        if let raw = UserDefaults.standard.dictionary(forKey: "savedHighlights") as? [String: String] {
            var loaded: [String: HighlightColor] = [:]
            for (k, v) in raw {
                if let c = HighlightColor(rawValue: v) { loaded[k] = c }
            }
            highlights = loaded
        }
    }
}

struct BibleAPIResponse: Codable {
    struct APIVerse: Codable {
        let verse: Int
        let text: String
    }
    let verses: [APIVerse]
}
