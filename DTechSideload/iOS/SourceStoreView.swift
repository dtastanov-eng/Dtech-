import SwiftUI

struct DTechSource: Codable {
    let name: String
    let identifier: String?
    let apps: [DTechCatalogApp]
}

struct DTechCatalogApp: Codable, Identifiable {
    var id: String { bundleIdentifier }
    let name: String
    let bundleIdentifier: String
    let developerName: String?
    let subtitle: String?
    let localizedDescription: String?
    let iconURL: URL?
    let tintColor: String?
    let versions: [DTechAppVersion]

    var latestVersion: DTechAppVersion? { versions.first }
}

struct DTechAppVersion: Codable {
    let version: String
    let date: String?
    let downloadURL: URL
    let size: Int?
    let minOSVersion: String?
}

@MainActor
final class DTechSourceStore: ObservableObject {
    @Published private(set) var source: DTechSource?
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?

    func load(from rawURL: String) async {
        guard let url = URL(string: rawURL), url.scheme == "https" else {
            errorMessage = "Enter a valid HTTPS source URL."
            return
        }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            var request = URLRequest(url: url)
            request.timeoutInterval = 20
            request.setValue("application/json", forHTTPHeaderField: "Accept")
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse,
                  (200...299).contains(http.statusCode) else {
                throw URLError(.badServerResponse)
            }
            source = try JSONDecoder().decode(DTechSource.self, from: data)
        } catch {
            source = nil
            errorMessage = "Could not load this source. Check the URL and source format."
        }
    }
}

@available(iOS 17.0, *)
struct SourceStoreView: View {
    @Environment(\.openURL) private var openURL
    @StateObject private var store = DTechSourceStore()
    @State private var sourceURL = "https://raw.githubusercontent.com/dtastanov-eng/Dtech-/dtech-sideload-foundation/DTechSideload/Source/dtech-source.json"
    
    var body: some View {
        NavigationStack {
            ZStack {
                DTechBrand.background.ignoresSafeArea()
                VStack(spacing: 16) {
                    HStack(spacing: 10) {
                        TextField("HTTPS source URL", text: $sourceURL)
                            .textInputAutocapitalization(.never)
                            .keyboardType(.URL)
                            .autocorrectionDisabled()
                            .padding(13)
                            .background(DTechBrand.surface, in: RoundedRectangle(cornerRadius: 12))
                        Button {
                            Task { await store.load(from: sourceURL) }
                        } label: {
                            Image(systemName: "arrow.down.circle.fill")
                                .font(.title2)
                                .foregroundStyle(.white)
                        }
                        .disabled(store.isLoading)
                    }
                    .padding(.horizontal)

                    if store.isLoading {
                        ProgressView("Loading source…")
                            .tint(DTechBrand.accent)
                            .foregroundStyle(.white)
                    } else if let message = store.errorMessage {
                        ContentUnavailableView("Source unavailable", systemImage: "exclamationmark.triangle", description: Text(message))
                            .foregroundStyle(.white)
                    } else if let source = store.source {
                        List {
                            Section {
                                ForEach(source.apps) { app in
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(app.name).font(.headline)
                                        if let subtitle = app.subtitle, !subtitle.isEmpty {
                                            Text(subtitle).font(.subheadline).foregroundStyle(.secondary)
                                        }
                                        Text(app.developerName ?? app.bundleIdentifier)
                                            .font(.caption).foregroundStyle(.secondary)
                                        if let version = app.latestVersion {
                                            HStack {
                                                Text("Version \(version.version)")
                                                Spacer()
                                                Button {
                                                    var components = URLComponents()
                                                    components.scheme = "altstore"
                                                    components.host = "install"
                                                    components.queryItems = [
                                                        URLQueryItem(name: "url", value: version.downloadURL.absoluteString)
                                                    ]
                                                    if let installURL = components.url {
                                                        openURL(installURL)
                                                    }
                                                } label: {
                                                    Label("Установить", systemImage: "arrow.down.to.line")
                                                        .font(.caption.weight(.semibold))
                                                }
                                                .buttonStyle(.borderedProminent)
                                                .tint(DTechBrand.accent)
                                            }
                                            .font(.caption)
                                            Text("Передаёт IPA в DTech Sideload (движок AltStore). Для подписи и установки должен быть запущен AltServer на Mac.")
                                                .font(.caption2)
                                                .foregroundStyle(.secondary)
                                        }
                                    }
                                    .padding(.vertical, 5)
                                    .listRowBackground(DTechBrand.surface)
                                }
                            } header: {
                                Text(source.name)
                            }
                        }
                        .scrollContentBackground(.hidden)
                    } else {
                        ContentUnavailableView("Add an app source", systemImage: "square.stack.3d.up", description: Text("Paste a compatible AltStore source URL above to browse apps."))
                            .foregroundStyle(.white)
                    }
                    Spacer(minLength: 0)
                }
                .padding(.top, 16)
            }
            .navigationTitle("DTech Store")
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
        .preferredColorScheme(.dark)
        .task {
            if store.source == nil && !store.isLoading {
                await store.load(from: sourceURL)
            }
        }
    }
}
