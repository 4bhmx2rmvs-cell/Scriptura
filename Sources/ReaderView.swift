import SwiftUI

struct ReaderView: View {
    @EnvironmentObject var store: BibleStore
    @Binding var activeBook: BibleBook
    @Binding var activeChapter: Int
    
    @State private var selectedVerseForAction: BibleVerse?
    @State private var showVerseExplanation = false
    @State private var showBookmarkToast = false
    
    var oldTestamentBooks: [BibleBook] {
        BibleCatalog.allBooks.filter { $0.testament == .old }
    }
    
    var newTestamentBooks: [BibleBook] {
        BibleCatalog.allBooks.filter { $0.testament == .new }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Top Glass Reader Toolbar
            HStack(spacing: 12) {
                Menu {
                    Section("Old Testament") {
                        ForEach(oldTestamentBooks.filter { !$0.isRemovedOrApocryphal }) { book in
                            Button(book.name) {
                                activeBook = book
                                activeChapter = 1
                                Task { await store.fetchChapter(book: book, chapter: 1) }
                            }
                        }
                    }
                    
                    Section("Old Testament — Removed & Apocrypha") {
                        ForEach(oldTestamentBooks.filter { $0.isRemovedOrApocryphal }) { book in
                            Button(book.name) {
                                activeBook = book
                                activeChapter = 1
                                Task { await store.fetchChapter(book: book, chapter: 1) }
                            }
                        }
                    }
                    
                    Section("New Testament") {
                        ForEach(newTestamentBooks.filter { !$0.isRemovedOrApocryphal }) { book in
                            Button(book.name) {
                                activeBook = book
                                activeChapter = 1
                                Task { await store.fetchChapter(book: book, chapter: 1) }
                            }
                        }
                    }
                    
                    Section("New Testament — Removed & Early Writings") {
                        ForEach(newTestamentBooks.filter { $0.isRemovedOrApocryphal }) { book in
                            Button(book.name) {
                                activeBook = book
                                activeChapter = 1
                                Task { await store.fetchChapter(book: book, chapter: 1) }
                            }
                        }
                    }
                } label: {
                    HStack(spacing: 6) {
                        Text(activeBook.name)
                            .font(.headline)
                        Image(systemName: "chevron.down")
                            .font(.caption.bold())
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(.ultraThinMaterial, in: Capsule())
                }
                
                Menu {
                    ForEach(1...activeBook.chapters, id: \.self) { chap in
                        Button("Chapter \(chap)") {
                            activeChapter = chap
                            Task { await store.fetchChapter(book: activeBook, chapter: chap) }
                        }
                    }
                } label: {
                    Text("Ch. \(activeChapter)")
                        .font(.subheadline.bold())
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(.ultraThinMaterial, in: Capsule())
                }
                
                Spacer()
                
                // Bookmark Current Page Button
                Button {
                    store.saveBookmark(book: activeBook.name, chapter: activeChapter)
                    withAnimation { showBookmarkToast = true }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                        withAnimation { showBookmarkToast = false }
                    }
                } label: {
                    Image(systemName: store.bookmarkBook == activeBook.name && store.bookmarkChapter == activeChapter ? "bookmark.fill" : "bookmark")
                        .font(.title3)
                        .foregroundStyle(.blue)
                        .padding(8)
                        .background(.ultraThinMaterial, in: Circle())
                }
            }
            .padding()
            
            if showBookmarkToast {
                Text("Bookmarked \(activeBook.name) \(activeChapter)")
                    .font(.caption.bold())
                    .padding(.horizontal, 14)
                    .padding(.vertical, 6)
                    .background(.blue.opacity(0.2), in: Capsule())
                    .padding(.bottom, 6)
            }
            
            // Verses List
            if store.isLoading {
                Spacer()
                ProgressView("Loading Scripture...")
                Spacer()
            } else {
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 14) {
                        if activeChapter == 1, let context = store.bookContexts[activeBook.name] {
                            BookContextBanner(bookName: activeBook.name, context: context)
                        }
                        
                        Text("Tap any verse to highlight or explain its meaning")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        
                        ForEach(store.currentVerses) { verse in
                            let highlight = store.highlights[verse.id]
                            
                            HStack(alignment: .top, spacing: 8) {
                                Text("\(verse.verse)")
                                    .font(.caption.bold())
                                    .foregroundStyle(.secondary)
                                    .padding(.top, 3)
                                
                                Text(verse.text)
                                    .font(.body)
                                    .lineSpacing(5)
                            }
                            .padding(10)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(highlight?.color ?? Color.clear)
                            )
                            .onTapGesture {
                                showVerseExplanation = false
                                selectedVerseForAction = verse
                            }
                        }
                    }
                    .padding()
                    .padding(.bottom, 100)
                }
            }
        }
        .task {
            if store.currentVerses.isEmpty {
                await store.fetchChapter(book: activeBook, chapter: activeChapter)
            }
        }
        // Multi-Color Highlight + Explain Verse Sheet
        .sheet(item: $selectedVerseForAction) { verse in
            VStack(spacing: 18) {
                Text("\(verse.book) \(verse.chapter):\(verse.verse)")
                    .font(.headline)
                
                HStack(spacing: 16) {
                    ForEach(HighlightColor.allCases, id: \.self) { hColor in
                        Button {
                            store.toggleHighlight(verse: verse, color: hColor)
                            selectedVerseForAction = nil
                        } label: {
                            Circle()
                                .fill(hColor.color.opacity(1.8))
                                .frame(width: 42, height: 42)
                                .overlay(Circle().stroke(.primary.opacity(0.2), lineWidth: 1))
                        }
                    }
                    
                    Button {
                        store.toggleHighlight(verse: verse, color: nil)
                        selectedVerseForAction = nil
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 36))
                            .foregroundStyle(.secondary)
                    }
                }
                
                Button {
                    withAnimation { showVerseExplanation.toggle() }
                } label: {
                    Label("Explain this verse", systemImage: "text.bubble.fill")
                        .font(.subheadline.bold())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
                }
                
                if showVerseExplanation {
                    Text(store.explainVerse(verse))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.leading)
                        .padding()
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
                }
                
                Spacer()
            }
            .padding(24)
            .presentationDetents([.medium])
        }
    }
}
