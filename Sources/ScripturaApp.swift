import SwiftUI

@main
struct ScripturaApp: App {
    @StateObject private var store = BibleStore()
    @State private var selectedTab: Int = 0
    @State private var activeBook: BibleBook = BibleCatalog.allBooks[0]
    @State private var activeChapter: Int = 1
    
    var body: some Scene {
        WindowGroup {
            ZStack(alignment: .bottom) {
                Group {
                    switch selectedTab {
                    case 0:
                        HomeView(selectedTab: $selectedTab, activeBook: $activeBook, activeChapter: $activeChapter)
                    case 1:
                        ReaderView(activeBook: $activeBook, activeChapter: $activeChapter)
                    default:
                        SettingsView(activeBook: $activeBook, activeChapter: $activeChapter)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                // Apple Glass UI Floating Bottom Navigation Pill
                HStack(spacing: 36) {
                    Button {
                        withAnimation(.spring()) { selectedTab = 0 }
                    } label: {
                        VStack(spacing: 4) {
                            Image(systemName: "house.fill")
                                .font(.title3)
                            Text("Home")
                                .font(.caption2.bold())
                        }
                        .foregroundStyle(selectedTab == 0 ? .blue : .secondary)
                    }
                    
                    Button {
                        withAnimation(.spring()) { selectedTab = 1 }
                    } label: {
                        VStack(spacing: 4) {
                            Image(systemName: "book.fill")
                                .font(.title3)
                            Text("Bible")
                                .font(.caption2.bold())
                        }
                        .foregroundStyle(selectedTab == 1 ? .blue : .secondary)
                    }
                    
                    Button {
                        withAnimation(.spring()) { selectedTab = 2 }
                    } label: {
                        VStack(spacing: 4) {
                            Image(systemName: "gearshape.fill")
                                .font(.title3)
                            Text("Settings")
                                .font(.caption2.bold())
                        }
                        .foregroundStyle(selectedTab == 2 ? .blue : .secondary)
                    }
                }
                .padding(.horizontal, 32)
                .padding(.vertical, 12)
                .background(.ultraThinMaterial, in: Capsule())
                .overlay(
                    Capsule()
                        .stroke(.white.opacity(0.25), lineWidth: 1)
                )
                .shadow(color: .black.opacity(0.15), radius: 12, y: 6)
                .padding(.bottom, 10)
            }
            .environmentObject(store)
            .preferredColorScheme(store.nightMode ? .dark : .light)
        }
    }
}
