import UIKit

import SwiftUI
import UniformTypeIdentifiers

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

// MARK: - Home

struct HomeView: View {
    @Binding var selectedTab: VeyraTab

    var body: some View {
        ZStack {
            VeyraBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    HStack {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("VEYRA")
                                .font(.system(
                                    size: 29,
                                    weight: .bold,
                                    design: .rounded
                                ))
                                .tracking(3)

                            Text("YOUR DEVICE. YOUR STYLE.")
                                .font(.system(size: 10, weight: .medium))
                                .tracking(2)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        Image(systemName: "aperture")
                            .font(.system(size: 29))
                            .foregroundStyle(.white.opacity(0.9))
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Make iOS yours.")
                            .font(.system(size: 31, weight: .bold))

                        Text("Explore your iPhone with Veyra.")
                            .foregroundStyle(.secondary)

                        HStack(spacing: 7) {
                            Circle()
                                .fill(.green)
                                .frame(width: 7, height: 7)

                            Text("VEYRA VERSION 0.1.0")
                                .font(.system(size: 10, weight: .semibold))
                                .tracking(1)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 10)

                    Text("EXPLORE")
                        .font(.system(size: 11, weight: .bold))
                        .tracking(2)
                        .foregroundStyle(.secondary)

                    LazyVGrid(
                        columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ],
                        spacing: 13
                    ) {
                        HomeFeature(
                            title: "Themes",
                            subtitle: "Icons & appearance",
                            icon: "paintpalette",
                            tab: .themes,
                            selection: $selectedTab
                        )

                        HomeFeature(
                            title: "Device",
                            subtitle: "Device information",
                            icon: "iphone",
                            tab: .device,
                            selection: $selectedTab
                        )

                        HomeFeature(
                            title: "Advanced",
                            subtitle: "iOS tools",
                            icon: "slider.horizontal.3",
                            tab: .tools,
                            selection: $selectedTab
                        )

                        HomeFeature(
                            title: "IPA Signing",
                            subtitle: "Manage IPA files",
                            icon: "signature",
                            tab: .signing,
                            selection: $selectedTab
                        )
                    }

                    GlassCard {
                        HStack(spacing: 12) {
                            Image(systemName: "sparkles")
                                .font(.title2)
                                .foregroundStyle(.purple)

                            VStack(alignment: .leading, spacing: 4) {
                                Text("Welcome to Veyra")
                                    .font(.headline)

                                Text("Your customization journey starts here.")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
                .padding(20)
            }
        }
        .navigationBarHidden(true)
    }
}

struct HomeFeature: View {
    let title: String
    let subtitle: String
    let icon: String
    let tab: VeyraTab

    @Binding var selection: VeyraTab

    var body: some View {
        Button {
            selection = tab
        } label: {
            GlassCard {
                VStack(alignment: .leading, spacing: 12) {
                    Image(systemName: icon)
                        .font(.system(size: 25))
                        .foregroundStyle(
                            Color(red: 0.75, green: 0.75, blue: 1)
                        )

                    Text(title)
                        .font(.headline)
                        .foregroundStyle(.white)

                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .buttonStyle(.plain)
    }
}

// MARK: - IPA Signing

struct SigningView: View {
    @State private var showImporter = false
    @State private var selectedIPA: String?
    @State private var importMessage: String?

    var body: some View {
        ZStack {
            VeyraBackground()

            ScrollView {
                VStack(spacing: 18) {
                    GlassCard {
                        VStack(spacing: 14) {
                            Image(systemName: "signature")
                                .font(.system(size: 42))
                                .foregroundStyle(.purple)

                            Text("IPA Signing")
                                .font(.title2.bold())

                            Text("Import and organise your IPA files.")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                            Button {
                                showImporter = true
                            } label: {
                                Label("Import IPA", systemImage: "folder")
                                    .fontWeight(.semibold)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(
                                        Color.purple.opacity(0.35),
                                        in: RoundedRectangle(cornerRadius: 14)
                                    )
                            }
                        }
                        .frame(maxWidth: .infinity)
                    }

                    if let selectedIPA {
                        GlassCard {
                            VStack(alignment: .leading, spacing: 8) {
                                Label("Selected file", systemImage: "doc")
                                    .font(.headline)

                                Text(selectedIPA)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .textSelection(.enabled)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }

                    if let importMessage {
                        Text(importMessage)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    Text("File importing is available in this version. App signing and installation require a separate supported signing method.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .padding(.horizontal, 8)
                }
                .padding()
            }
        }
        .navigationTitle("IPA Signing")
        .toolbarColorScheme(.dark, for: .navigationBar)
        .fileImporter(
            isPresented: $showImporter,
            allowedContentTypes: [
                UTType(filenameExtension: "ipa") ?? .data
            ]
        ) { result in
            switch result {
            case .success(let url):
                selectedIPA = url.lastPathComponent
                importMessage = "IPA file selected successfully."

            case .failure(let error):
                importMessage = "Import failed: \(error.localizedDescription)"
            }
        }
    }
}
