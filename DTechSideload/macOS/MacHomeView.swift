import SwiftUI

struct MacHomeView: View {
    @State private var deviceStatus = "Not connected"

    var body: some View {
        ZStack {
            DTechBrand.background.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 24) {
                HStack {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("DTECH")
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .tracking(3)
                            .foregroundStyle(DTechBrand.accent)
                        Text("Sideload")
                            .font(.system(size: 34, weight: .bold, design: .rounded))
                    }
                    Spacer()
                    Text(DTechBrand.version)
                        .font(.caption.monospaced())
                        .foregroundStyle(DTechBrand.secondaryText)
                }

                VStack(alignment: .leading, spacing: 12) {
                    Label("iPhone connection", systemImage: "iphone")
                        .font(.headline)
                    Text(deviceStatus)
                        .foregroundStyle(DTechBrand.secondaryText)
                    Text("Device discovery and pairing will be connected in a later milestone.")
                        .font(.footnote)
                        .foregroundStyle(DTechBrand.secondaryText)
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(DTechBrand.surface, in: RoundedRectangle(cornerRadius: 18))

                VStack(alignment: .leading, spacing: 10) {
                    Text("IPA Library").font(.headline)
                    Text("No IPA files imported")
                        .foregroundStyle(DTechBrand.secondaryText)
                    Text("Import, signing and installation are not implemented yet.")
                        .font(.footnote)
                        .foregroundStyle(DTechBrand.secondaryText)
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(DTechBrand.surface, in: RoundedRectangle(cornerRadius: 18))

                Spacer()
                Text("A development foundation — not an installer yet.")
                    .font(.caption)
                    .foregroundStyle(DTechBrand.secondaryText)
            }
            .padding(28)
            .frame(minWidth: 620, minHeight: 480)
        }
    }
}
