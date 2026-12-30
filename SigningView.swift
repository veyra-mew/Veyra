
import SwiftUI
import UniformTypeIdentifiers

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

                    GlassCard {
                        VStack(alignment: .leading, spacing: 8) {
                            Label("Signing information", systemImage: "info.circle")
                                .font(.headline)

                            Text("This version supports IPA file selection. Actual signing requires a compatible signing service and valid signing credentials.")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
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
