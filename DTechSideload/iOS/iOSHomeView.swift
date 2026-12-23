import SwiftUI

struct iOSHomeView: View {
    var body: some View {
        TabView {
            SourceStoreView()
                .tabItem {
                    Label("Store", systemImage: "square.grid.2x2")
                }

            VStack(spacing: 14) {
                Image(systemName: "iphone.gen3")
                    .font(.system(size: 42))
                    .foregroundStyle(DTechBrand.accent)
                Text("Device connection")
                    .font(.title2.bold())
                Text("Connect to the DTech Mac companion to enable signing and installation. Device pairing is not implemented in this build.")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(DTechBrand.secondaryText)
                    .padding(.horizontal, 28)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(DTechBrand.background)
            .tabItem {
                Label("Device", systemImage: "iphone")
            }
        }
        .tint(DTechBrand.accent)
        .preferredColorScheme(.dark)
    }
}
