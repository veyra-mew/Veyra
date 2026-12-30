
import SwiftUI

struct ThemesView: View {
    @State private var selectedTheme = "Midnight"
    
    private let themes: [Theme] = [
        Theme(
            name: "Midnight",
            description: "Deep black and subtle purple",
            icon: "moon.stars.fill",
            color: .purple
        ),
        Theme(
            name: "Crystal",
            description: "Clean silver and frosted glass",
            icon: "diamond.fill",
            color: .cyan
        ),
        Theme(
            name: "Aurora",
            description: "Soft colourful gradients",
            icon: "sparkles",
            color: .mint
        ),
        Theme(
            name: "Obsidian",
            description: "Minimal dark aesthetic",
            icon: "circle.hexagongrid.fill",
            color: .gray
        )
    ]

    var body: some View {
        ZStack {
            VeyraBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: 22) {

                    VStack(alignment: .leading, spacing: 7) {
                        Text("Make it yours.")
                            .font(.largeTitle.bold())

                        Text("Explore your personal aesthetic.")
                            .foregroundStyle(.secondary)
                    }

                    Text("AVAILABLE THEMES")
                        .font(.caption.bold())
                        .tracking(2)
                        .foregroundStyle(.secondary)

                    ForEach(themes) { theme in
                        Button {
                            selectedTheme = theme.name
                        } label: {
                            GlassCard {
                                HStack(spacing: 15) {
                                    ZStack {
                                        RoundedRectangle(
                                            cornerRadius: 16
                                        )
                                        .fill(theme.color.opacity(0.18))
                                        .frame(width: 55, height: 55)

                                        Image(systemName: theme.icon)
                                            .font(.title2)
                                            .foregroundStyle(theme.color)
                                    }

                                    VStack(alignment: .leading, spacing: 5) {
                                        Text(theme.name)
                                            .font(.headline)
                                            .foregroundStyle(.white)

                                        Text(theme.description)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }

                                    Spacer()

                                    if selectedTheme == theme.name {
                                        Image(systemName: "checkmark.circle.fill")
                                            .foregroundStyle(.purple)
                                            .font(.title2)
                                    }
                                }
                            }
                        }
                        .buttonStyle(.plain)
                    }

                    GlassCard {
                        VStack(alignment: .leading, spacing: 12) {
                            Label(
                                "Custom icon library",
                                systemImage: "square.grid.2x2"
                            )
                            .font(.headline)

                            Text("Your own icon collections will live here.")
                                .font(.caption)
                                .foregroundStyle(.secondary)

                            Text("COMING SOON")
                                .font(.caption2.bold())
                                .tracking(1)
                                .foregroundStyle(.purple)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Themes")
        .toolbarColorScheme(.dark, for: .navigationBar)
    }
}

struct Theme: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let icon: String
    let color: Color
}
