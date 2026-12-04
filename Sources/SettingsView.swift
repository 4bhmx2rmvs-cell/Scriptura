import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var store: BibleStore
    @Binding var activeBook: BibleBook
    @Binding var activeChapter: Int
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("TRANSLATION")) {
                    Picker("Language", selection: $store.selectedLanguage) {
                        ForEach(BibleCatalog.languages) { lang in
                            Text(lang.name).tag(lang.code)
                        }
                    }
                    .pickerStyle(.navigationLink)
                }
                
                Section(header: Text("BIBLE VERSION")) {
                    Picker("Version", selection: $store.selectedVersion) {
                        ForEach(BibleCatalog.versions) { version in
                            Text("\(version.code) — \(version.name)").tag(version.code)
                        }
                    }
                    .pickerStyle(.navigationLink)
                    .onChange(of: store.selectedVersion) { _ in
                        Task {
                            await store.fetchChapter(book: activeBook, chapter: activeChapter)
                        }
                    }
                }
                
                Section(header: Text("NIGHT MODE")) {
                    Toggle("Night Mode", isOn: $store.nightMode)
                }
            }
            .navigationTitle("Settings")
        }
    }
}
