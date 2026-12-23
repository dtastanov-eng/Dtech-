import SwiftUI

struct iOSHomeView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            StoreDashboardView()
                .tabItem { Label("Магазин", systemImage: "square.grid.2x2.fill") }
                .tag(0)

            SourceStoreView()
                .tabItem { Label("Источники", systemImage: "shippingbox") }
                .tag(1)

            DeviceDashboardView()
                .tabItem { Label("Устройство", systemImage: "iphone") }
                .tag(2)

            SettingsDashboardView()
                .tabItem { Label("Настройки", systemImage: "gearshape") }
                .tag(3)
        }
        .tint(DTechBrand.accent)
        .preferredColorScheme(.dark)
    }
}

private struct StoreDashboardView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                DTechBrand.background.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("DTECH").font(.caption.bold()).tracking(4).foregroundStyle(DTechBrand.accent)
                            Text("Sideload").font(.system(size: 34, weight: .bold, design: .rounded)).foregroundStyle(.white)
                            Text("Твои приложения. Под твоим контролем.")
                                .foregroundStyle(DTechBrand.secondaryText)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(20)
                        .background(DTechBrand.surface, in: RoundedRectangle(cornerRadius: 22))

                        HStack(spacing: 12) {
                            dashboardTile("Каталог", value: "Открыть", icon: "square.grid.2x2")
                            dashboardTile("Устройство", value: "Не подключено", icon: "iphone")
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Label("Быстрый старт", systemImage: "sparkles")
                                .font(.headline).foregroundStyle(.white)
                            Text("Добавь совместимый источник во вкладке «Источники». Для установки приложений потребуется Mac-компаньон и действующая подпись.")
                                .font(.subheadline).foregroundStyle(DTechBrand.secondaryText)
                        }
                        .padding(18)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(DTechBrand.surface, in: RoundedRectangle(cornerRadius: 18))
                    }
                    .padding(18)
                }
            }
            .navigationBarHidden(true)
        }
    }

    private func dashboardTile(_ title: String, value: String, icon: String) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: icon).font(.title2).foregroundStyle(DTechBrand.accent)
            Text(title).font(.headline).foregroundStyle(.white)
            Text(value).font(.caption).foregroundStyle(DTechBrand.secondaryText)
        }
        .frame(maxWidth: .infinity, minHeight: 105, alignment: .leading)
        .padding(16)
        .background(DTechBrand.surface, in: RoundedRectangle(cornerRadius: 18))
    }
}

private struct DeviceDashboardView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                DTechBrand.background.ignoresSafeArea()
                VStack(spacing: 16) {
                    Image(systemName: "iphone.gen3").font(.system(size: 48)).foregroundStyle(DTechBrand.accent)
                    Text("Подключение iPhone").font(.title2.bold()).foregroundStyle(.white)
                    Text("Mac-компаньон пока не подключён. Первоначальная настройка выполняется через Mac и USB; беспроводное обновление будет доступно после настройки.")
                        .multilineTextAlignment(.center).foregroundStyle(DTechBrand.secondaryText)
                    Label("Ожидание подключения", systemImage: "circle.dashed")
                        .font(.footnote.weight(.semibold)).foregroundStyle(DTechBrand.accent)
                        .padding(12).background(DTechBrand.surface, in: Capsule())
                }
                .padding(28)
            }
            .navigationTitle("Устройство")
        }
    }
}

private struct SettingsDashboardView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                DTechBrand.background.ignoresSafeArea()
                List {
                    Section("Приложение") {
                        LabeledContent("Версия", value: DTechBrand.version)
                        LabeledContent("Разработчик", value: "DTech")
                    }
                    Section("Информация") {
                        Text("Для установки IPA требуется совместимая подпись и поддерживаемый Apple способ установки. Бесплатная подпись ограничена правилами Apple.")
                            .font(.footnote)
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Настройки")
        }
    }
}
