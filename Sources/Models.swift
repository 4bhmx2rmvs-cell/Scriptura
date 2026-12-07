import SwiftUI

enum Testament: String, CaseIterable {
    case old = "Old Testament"
    case new = "New Testament"
}

struct BibleBook: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let chapters: Int
    let testament: Testament
    let isRemovedOrApocryphal: Bool
}

struct BibleVerse: Identifiable, Codable, Hashable {
    let id: String
    let book: String
    let chapter: Int
    let verse: Int
    let text: String
}

enum HighlightColor: String, CaseIterable, Codable {
    case yellow = "Yellow"
    case green = "Green"
    case blue = "Blue"
    case pink = "Pink"
    case purple = "Purple"
    
    var color: Color {
        switch self {
        case .yellow: return .yellow.opacity(0.45)
        case .green: return .green.opacity(0.4)
        case .blue: return .cyan.opacity(0.4)
        case .pink: return .pink.opacity(0.4)
        case .purple: return .purple.opacity(0.4)
        }
    }
}

struct BibleVersion: Identifiable, Hashable {
    let id: String
    let code: String
    let name: String
}

struct AppLanguage: Identifiable, Hashable {
    let id: String
    let code: String
    let name: String
}

struct BibleCatalog {
    static let versions: [BibleVersion] = [
        BibleVersion(id: "kjv", code: "KJV", name: "King James Version"),
        BibleVersion(id: "web", code: "WEB", name: "World English Bible"),
        BibleVersion(id: "asv", code: "ASV", name: "American Standard Version"),
        BibleVersion(id: "bbe", code: "BBE", name: "Bible in Basic English"),
        BibleVersion(id: "niv", code: "NIV", name: "New International Version"),
        BibleVersion(id: "esv", code: "ESV", name: "English Standard Version"),
        BibleVersion(id: "nkjv", code: "NKJV", name: "New King James Version"),
        BibleVersion(id: "nlt", code: "NLT", name: "New Living Translation"),
        BibleVersion(id: "amp", code: "AMP", name: "Amplified Bible"),
        BibleVersion(id: "eth", code: "ETH", name: "Ethiopian Orthodox Canon")
    ]
    
    static let languages: [AppLanguage] = [
        AppLanguage(id: "en", code: "EN", name: "English"),
        AppLanguage(id: "es", code: "ES", name: "Español (Spanish)"),
        AppLanguage(id: "fr", code: "FR", name: "Français (French)"),
        AppLanguage(id: "de", code: "DE", name: "Deutsch (German)"),
        AppLanguage(id: "pt", code: "PT", name: "Português (Portuguese)"),
        AppLanguage(id: "it", code: "IT", name: "Italiano (Italian)"),
        AppLanguage(id: "ru", code: "RU", name: "Русский (Russian)"),
        AppLanguage(id: "ar", code: "AR", name: "العربية (Arabic)"),
        AppLanguage(id: "zh", code: "ZH", name: "中文 (Chinese)"),
        AppLanguage(id: "ko", code: "KO", name: "한국어 (Korean)"),
        AppLanguage(id: "ja", code: "JA", name: "日本語 (Japanese)"),
        AppLanguage(id: "he", code: "HE", name: "עברית (Hebrew)"),
        AppLanguage(id: "el", code: "EL", name: "Ελληνικά (Greek)"),
        AppLanguage(id: "am", code: "AM", name: "አማርኛ (Amharic - Ge'ez)")
    ]
    
    static let allBooks: [BibleBook] = [
        // MARK: - OLD TESTAMENT (CANONICAL - 39 BOOKS)
        BibleBook(name: "Genesis", chapters: 50, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Exodus", chapters: 40, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Leviticus", chapters: 27, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Numbers", chapters: 36, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Deuteronomy", chapters: 34, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Joshua", chapters: 24, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Judges", chapters: 21, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Ruth", chapters: 4, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "1 Samuel", chapters: 31, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "2 Samuel", chapters: 24, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "1 Kings", chapters: 22, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "2 Kings", chapters: 25, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "1 Chronicles", chapters: 29, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "2 Chronicles", chapters: 36, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Ezra", chapters: 10, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Nehemiah", chapters: 13, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Esther", chapters: 10, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Job", chapters: 42, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Psalms", chapters: 150, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Proverbs", chapters: 31, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Ecclesiastes", chapters: 12, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Song of Solomon", chapters: 8, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Isaiah", chapters: 66, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Jeremiah", chapters: 52, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Lamentations", chapters: 5, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Ezekiel", chapters: 48, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Daniel", chapters: 12, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Hosea", chapters: 14, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Joel", chapters: 3, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Amos", chapters: 9, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Obadiah", chapters: 1, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Jonah", chapters: 4, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Micah", chapters: 7, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Nahum", chapters: 3, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Habakkuk", chapters: 3, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Zephaniah", chapters: 3, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Haggai", chapters: 2, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Zechariah", chapters: 14, testament: .old, isRemovedOrApocryphal: false),
        BibleBook(name: "Malachi", chapters: 4, testament: .old, isRemovedOrApocryphal: false),

        // MARK: - OLD TESTAMENT (REMOVED / APOCRYPHA / PSEUDEPIGRAPHA - 29 BOOKS)
        BibleBook(name: "1 Enoch", chapters: 108, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "2 Enoch (Secrets of Enoch)", chapters: 68, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "3 Enoch", chapters: 48, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Jubilees", chapters: 50, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Book of Jasher", chapters: 91, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Book of Giants", chapters: 12, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Testaments of the Twelve Patriarchs", chapters: 12, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Life of Adam and Eve", chapters: 51, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Ascension of Isaiah", chapters: 11, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "2 Baruch (Syriac Apocalypse)", chapters: 87, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "3 Baruch (Greek Apocalypse)", chapters: 17, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Tobit", chapters: 14, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Judith", chapters: 16, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Additions to Esther", chapters: 6, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Wisdom of Solomon", chapters: 19, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Sirach (Ecclesiasticus)", chapters: 51, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Baruch", chapters: 5, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Letter of Jeremiah", chapters: 1, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Susanna", chapters: 1, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Bel and the Dragon", chapters: 1, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "1 Esdras", chapters: 9, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "2 Esdras", chapters: 16, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "1 Maccabees", chapters: 16, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "2 Maccabees", chapters: 15, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "3 Maccabees", chapters: 7, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "4 Maccabees", chapters: 18, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Prayer of Manasseh", chapters: 1, testament: .old, isRemovedOrApocryphal: true),
        BibleBook(name: "Psalm 151", chapters: 1, testament: .old, isRemovedOrApocryphal: true),
BibleBook(name: "Psalms of Solomon", chapters: 18, testament: .old, isRemovedOrApocryphal: true),
// MARK: - NEW TESTAMENT (CANONICAL - 27 BOOKS)
BibleBook(name: "Matthew", chapters: 28, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "Mark", chapters: 16, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "Luke", chapters: 24, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "John", chapters: 21, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "Acts", chapters: 28, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "Romans", chapters: 16, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "1 Corinthians", chapters: 16, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "2 Corinthians", chapters: 13, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "Galatians", chapters: 6, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "Ephesians", chapters: 6, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "Philippians", chapters: 4, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "Colossians", chapters: 4, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "1 Thessalonians", chapters: 5, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "2 Thessalonians", chapters: 3, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "1 Timothy", chapters: 6, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "2 Timothy", chapters: 4, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "Titus", chapters: 3, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "Philemon", chapters: 1, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "Hebrews", chapters: 13, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "James", chapters: 5, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "1 Peter", chapters: 5, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "2 Peter", chapters: 3, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "1 John", chapters: 5, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "2 John", chapters: 1, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "3 John", chapters: 1, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "Jude", chapters: 1, testament: .new, isRemovedOrApocryphal: false),
BibleBook(name: "Revelation", chapters: 22, testament: .new, isRemovedOrApocryphal: false),
// MARK: - NEW TESTAMENT (REMOVED / EARLY CHURCH WRITINGS - 10 BOOKS)
BibleBook(name: "Didache", chapters: 16, testament: .new, isRemovedOrApocryphal: true),
BibleBook(name: "1 Clement", chapters: 65, testament: .new, isRemovedOrApocryphal: true),
BibleBook(name: "2 Clement", chapters: 20, testament: .new, isRemovedOrApocryphal: true),
BibleBook(name: "Shepherd of Hermas", chapters: 114, testament: .new, isRemovedOrApocryphal: true),
BibleBook(name: "Epistle of Barnabas", chapters: 21, testament: .new, isRemovedOrApocryphal: true),
BibleBook(name: "Protoevangelium of James", chapters: 25, testament: .new, isRemovedOrApocryphal: true),
BibleBook(name: "Gospel of Nicodemus (Acts of Pilate)", chapters: 27, testament: .new, isRemovedOrApocryphal: true),
BibleBook(name: "Epistle to the Laodiceans", chapters: 1, testament: .new, isRemovedOrApocryphal: true),
BibleBook(name: "Apocalypse of Peter", chapters: 17, testament: .new, isRemovedOrApocryphal: true),
BibleBook(name: "Epistles of Ignatius", chapters: 20, testament: .new, isRemovedOrApocryphal: true)
]
}
