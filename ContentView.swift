
import SwiftUI

// MARK: - Main Navigation

enum VeyraTab: Hashable {
    case home
    case themes
    case device
    case tools
    case signing
}

struct ContentView: View {
    @State private var selectedTab: VeyraTab = .home

    var body: some View {
        TabView(selection: $selectedTab) {

            NavigationStack {
                HomeView(selectedTab: $selectedTab)
            }
            .tabItem {
                Label("Home", systemImage: "square.grid.2x2")
            }
            .tag(VeyraTab.home)

            NavigationStack {
                ThemesView()
            }
            .tabItem {
                Label("Themes", systemImage: "paintpalette")
            }
            .tag(VeyraTab.themes)

            NavigationStack {
                DeviceView()
            }
            .tabItem {
                Label("Device", systemImage: "iphone")
            }
            .tag(VeyraTab.device)

            NavigationStack {
                ToolsView()
            }
            .tabItem {
                Label("Tools", systemImage: "slider.horizontal.3")
            }
            .tag(VeyraTab.tools)

            NavigationStack {
                SigningView()
            }
            .tabItem {
                Label("Signing", systemImage: "signature")
            }
            .tag(VeyraTab.signing)
        }
        .tint(Color(red: 0.72, green: 0.72, blue: 1.0))
    }
}

// MARK: - Background

struct VeyraBackground: View {
    var body: some View {
        ZStack {
            Color(red: 0.045, green: 0.05, blue: 0.075)

            LinearGradient(
                colors: [
                    Color(red: 0.20, green: 0.17, blue: 0.34)
                        .opacity(0.55),
                    .clear,
                    Color.blue.opacity(0.12)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
        .ignoresSafeArea()
    }
}

// MARK: - Glass Card

struct GlassCard<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(16)
            .background {
                RoundedRectangle(cornerRadius: 22)
                    .fill(.ultraThinMaterial)
                    .environment(\.colorScheme, .dark)
                    .overlay {
                        RoundedRectangle(cornerRadius: 22)
                            .stroke(
                                Color.white.opacity(0.10),
                                lineWidth: 1
                            )
                    }
            }
    }
}
