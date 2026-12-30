
import SwiftUI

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
                                .font(.system(size: 29, weight: .bold, design: .rounded))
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
