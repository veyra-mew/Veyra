
import SwiftUI
import PhotosUI
import UIKit

struct ThemesView: View {
    @State private var selectedTheme = "Midnight"
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var importedIcon: UIImage?

    private let themes = [
        "Midnight",
        "Crystal",
        "Aurora",
        "Obsidian"
    ]

    var body: some View {
        ZStack {
            VeyraBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Make it yours.")
                        .font(.largeTitle.bold())

                    Text("Choose a visual style for your Veyra experience.")
                        .foregroundStyle(.secondary)

                    ForEach(themes, id: \.self) { theme in
                        Button {
                            selectedTheme = theme
                        } label: {
                            GlassCard {
                                HStack {
                                    Image(systemName: "paintpalette.fill")
                                        .font(.title2)
                                        .foregroundStyle(.purple)

                                    Text(theme)
                                        .font(.headline)
                                        .foregroundStyle(.white)

                                    Spacer()

                                    if selectedTheme == theme {
                                        Image(systemName: "checkmark.circle.fill")
                                            .foregroundStyle(.purple)
                                    }
                                }
                            }
                        }
                        .buttonStyle(.plain)
                    }

                    GlassCard {
                        VStack(alignment: .leading, spacing: 14) {
                            Label("Custom icon", systemImage: "photo")
                                .font(.headline)

                            if let importedIcon {
                                Image(uiImage: importedIcon)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 100, height: 100)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                            } else {
                                Image(systemName: "app.dashed")
                                    .font(.system(size: 55))
                                    .foregroundStyle(.secondary)
                            }

                            PhotosPicker(
                                selection: $selectedPhoto,
                                matching: .images
                            ) {
                                Label("Choose from Photos", systemImage: "plus")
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
                }
                .padding()
            }
        }
        .navigationTitle("Themes")
        .toolbarColorScheme(.dark, for: .navigationBar)
        .onChange(of: selectedPhoto) { newItem in
            Task {
                guard let data = try? await newItem?.loadTransferable(type: Data.self),
                      let image = UIImage(data: data) else {
                    return
                }

                importedIcon = image
            }
        }
    }
}
