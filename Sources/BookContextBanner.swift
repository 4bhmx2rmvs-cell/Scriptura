import SwiftUI

struct BookContext: Codable {
    let isRemovedBook: Bool
    let authorAndPOV: String
    let timePeriod: String
    let whatWasHappening: String
    let keyThemes: [String]
}

struct BookContextBanner: View {
    let bookName: String
    let context: BookContext
    @State private var isExpanded: Bool = true
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Button {
                withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                    isExpanded.toggle()
                }
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "scroll.fill")
                        .foregroundStyle(.blue)
                    
                    Text("BOOK OVERVIEW & POV")
                        .font(.caption.weight(.bold))
                        .tracking(1.0)
                        .foregroundStyle(.secondary)
                    
                    if context.isRemovedBook {
                        Text("REMOVED / APOCRYPHA")
                            .font(.system(size: 9, weight: .bold))
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(.blue.opacity(0.2), in: Capsule())
                    }
                    
                    Spacer()
                    
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.caption.bold())
                        .foregroundStyle(.secondary)
                }
            }
            .buttonStyle(.plain)
            
            if isExpanded {
                Divider()
                    .opacity(0.4)
                
                // Who is writing / Biblical figure's POV
                VStack(alignment: .leading, spacing: 3) {
                    Label("Author & Perspective (POV)", systemImage: "person.fill")
                        .font(.caption.bold())
                        .foregroundStyle(.secondary)
                    Text(context.authorAndPOV)
                        .font(.subheadline.weight(.medium))
                }
                
                // When
                VStack(alignment: .leading, spacing: 3) {
                    Label("When It Happened & Was Written", systemImage: "clock.fill")
                        .font(.caption.bold())
                        .foregroundStyle(.secondary)
                    Text(context.timePeriod)
                        .font(.subheadline)
                }
                
                // Everything that was happening
                VStack(alignment: .leading, spacing: 3) {
                    Label("What Was Happening", systemImage: "globe.americas.fill")
                        .font(.caption.bold())
                        .foregroundStyle(.secondary)
                    Text(context.whatWasHappening)
                        .font(.footnote)
                        .foregroundStyle(.primary.opacity(0.9))
                        .lineSpacing(3)
                        .fixedSize(horizontal: false, vertical: true)
                }
                
                // Key Themes
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 6) {
                        ForEach(context.keyThemes, id: \.self) { theme in
                            Text(theme)
                                .font(.caption2.weight(.medium))
                                .padding(.horizontal, 10)
                                .padding(.vertical, 4)
                                .background(.thinMaterial, in: Capsule())
                        }
                    }
                }
            }
        }
        .padding(14)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(.white.opacity(0.15), lineWidth: 1)
        )
    }
}
