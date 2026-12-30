
import SwiftUI

struct ToolsView: View {
    var body: some View {
        ZStack {
            VeyraBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Advanced tools")
                        .font(.largeTitle.bold())

                    Text("Explore your device and available customization options.")
                        .foregroundStyle(.secondary)

                    ToolCard(
                        title: "Advanced Tweaks",
                        description: "Explore supported iOS customization options.",
                        icon: "slider.horizontal.3"
                    )

                    ToolCard(
                        title: "Status Bar",
                        description: "Explore status bar appearance and configuration options.",
                        icon: "menubar.rectangle"
                    )

                    ToolCard(
                        title: "System Information",
                        description: "View information exposed by iOS.",
                        icon: "info.circle"
                    )

                    GlassCard {
                        Label("More tools coming soon", systemImage: "sparkles")
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(.purple)
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Advanced Tools")
        .toolbarColorScheme(.dark, for: .navigationBar)
    }
}

struct ToolCard: View {
    let title: String
    let description: String
    let icon: String

    var body: some View {
        GlassCard {
            HStack(spacing: 14) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(.purple)

                VStack(alignment: .leading, spacing: 5) {
                    Text(title)
                        .font(.headline)

                    Text(description)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .foregroundStyle(.secondary)
            }
        }
    }
}
