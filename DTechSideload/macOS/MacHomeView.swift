import SwiftUI
import UniformTypeIdentifiers

struct MacHomeView: View {
    @State private var selectedIPA: URL?
    @State private var showImporter = false
    @State private var deviceStatus = "Ожидание подключения"
    @State private var importedFiles: [URL] = []

    var body: some View {
        ZStack {
            DTechBrand.background.ignoresSafeArea()
            VStack(alignment: .leading, spacing: 22) {
                HStack {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("DTECH").font(.caption.bold()).tracking(4).foregroundStyle(DTechBrand.accent)
                        Text("Sideload").font(.system(size: 34, weight: .bold, design: .rounded)).foregroundStyle(.white)
                        Text("Mac companion").foregroundStyle(DTechBrand.secondaryText)
                    }
                    Spacer()
                    Text(DTechBrand.version).font(.caption.monospaced()).foregroundStyle(DTechBrand.secondaryText)
                }

                HStack(spacing: 14) {
                    Image(systemName: "iphone.gen3").font(.system(size: 30)).foregroundStyle(DTechBrand.accent)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Подключение iPhone").font(.headline).foregroundStyle(.white)
                        Text(deviceStatus).font(.subheadline).foregroundStyle(DTechBrand.secondaryText)
                        Text("Передача и установка будут выполняться через подключённый AltServer engine после интеграции.")
                            .font(.caption).foregroundStyle(DTechBrand.secondaryText)
                    }
                    Spacer()
                }
                .padding(18).background(DTechBrand.surface, in: RoundedRectangle(cornerRadius: 18))

                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Библиотека IPA").font(.headline).foregroundStyle(.white)
                        Spacer()
                        Button { showImporter = true } label: {
                            Label("Добавить IPA", systemImage: "plus")
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(DTechBrand.accent)
                    }
                    if importedFiles.isEmpty {
                        ContentUnavailableView("Пока пусто", systemImage: "square.and.arrow.down",
                            description: Text("Добавь IPA-файл, чтобы подготовить его к дальнейшей установке."))
                            .frame(maxWidth: .infinity, minHeight: 170)
                    } else {
                        List(importedFiles, id: \.absoluteString) { file in
                            Label(file.lastPathComponent, systemImage: "app")
                                .foregroundStyle(.white)
                        }
                        .frame(minHeight: 140)
                    }
                    Text("Импорт IPA сохраняет файл в список. Подпись и установка ещё требуют подключения настоящего AltServer pipeline.")
                        .font(.caption).foregroundStyle(DTechBrand.secondaryText)
                }
                .padding(18).background(DTechBrand.surface, in: RoundedRectangle(cornerRadius: 18))
                Spacer()
            }
            .padding(26)
            .frame(minWidth: 680, minHeight: 520)
        }
        .fileImporter(isPresented: $showImporter, allowedContentTypes: [UTType(filenameExtension: "ipa") ?? .data], allowsMultipleSelection: true) { result in
            if case .success(let urls) = result {
                importedFiles.append(contentsOf: urls)
            }
        }
        .preferredColorScheme(.dark)
    }
}
