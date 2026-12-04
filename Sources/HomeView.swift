import SwiftUI

struct HomeView: View {
    @EnvironmentObject var store: BibleStore
    @Binding var selectedTab: Int
    @Binding var activeBook: BibleBook
    @Binding var activeChapter: Int
    
    @State private var showExplanation = false
    @State private var pinConfirmation: String? = nil
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("SCRIPTURA")
                            .font(.caption.weight(.bold))
                            .tracking(2)
                            .foregroundStyle(.secondary)
                        Text("Daily Word")
                            .font(.largeTitle.bold())
                    }
                    Spacer()
                    Text("\(store.selectedVersion) • \(store.selectedLanguage)")
                        .font(.caption.bold())
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(.ultraThinMaterial, in: Capsule())
                }
                
                // Daily Verse Glass Card
                VStack(alignment: .leading, spacing: 16) {
                    Label("VERSE OF THE DAY", systemImage: "sparkles")
                        .font(.caption.bold())
                        .foregroundStyle(.orange)
                    
                    // Exact requested format: verse - book name : verse number
                    Text("\(store.dailyVerse.text) - \(store.dailyVerse.book) : \(store.dailyVerse.verse)")
                        .font(.title3.weight(.medium))
                        .lineSpacing(5)
                    
                    Divider()
                    
                    // Explain This Verse Button
                    Button {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                            showExplanation.toggle()
                        }
                    } label: {
                        HStack {
                            Image(systemName: "text.bubble.fill")
                            Text("Explain this verse")
                                .fontWeight(.semibold)
                            Spacer()
                            Image(systemName: showExplanation ? "chevron.up" : "chevron.down")
                        }
                        .foregroundStyle(.primary)
                    }
                    
                    if showExplanation {
                        Text(store.dailyVerseExplanation)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .padding(12)
                            .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 12))
                    }
                    
                    // Pin to Home Screen or Lock Screen
                    HStack(spacing: 12) {
                        Button {
                            store.pinVerseToWidgets(target: "Home Screen")
                            pinConfirmation = "Pinned to Home Screen Widget!"
                        } label: {
                            Label("Pin to Home Screen", systemImage: "apps.iphone")
                                .font(.caption.bold())
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
                        }
                        
                        Button {
                            store.pinVerseToWidgets(target: "Lock Screen")
                            pinConfirmation = "Pinned to Lock Screen Widget!"
                        } label: {
                            Label("Pin to Lock Screen", systemImage: "lock.iphone")
                                .font(.caption.bold())
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
                        }
                    }
                    
                    if let confirmation = pinConfirmation {
                        Text(confirmation)
                            .font(.caption)
                            .foregroundStyle(.green)
                    }
                }
                .padding(20)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 24))
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(.white.opacity(0.2), lineWidth: 1)
                )
                
                // Resume Bookmark Card
                Button {
                    if let book = BibleCatalog.allBooks.first(where: { $0.name == store.bookmarkBook }) {
                        activeBook = book
                        activeChapter = store.bookmarkChapter
                        selectedTab = 1
                    }
                } label: {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Label("CONTINUE READING", systemImage: "bookmark.fill")
                                .font(.caption.bold())
                                .foregroundStyle(.blue)
                            Text("\(store.bookmarkBook) Chapter \(store.bookmarkChapter)")
                                .font(.headline)
                                .foregroundStyle(.primary)
                        }
                        Spacer()
                        Image(systemName: "arrow.right.circle.fill")
                            .font(.title2)
                            .foregroundStyle(.blue)
                    }
                    .padding(18)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20))
                }
                
                // Quick Open Bible Reader
                Button {
                    selectedTab = 1
                } label: {
                    HStack {
                        Image(systemName: "book.closed.fill")
                        Text("Open Full Bible & Removed Books")
                            .fontWeight(.semibold)
                        Spacer()
                        Image(systemName: "chevron.right")
                    }
                    .padding(18)
                    .background(Color.blue.opacity(0.85), in: RoundedRectangle(cornerRadius: 20))
                    .foregroundStyle(.white)
                }
            }
            .padding()
            .padding(.bottom, 90)
        }
    }
}
