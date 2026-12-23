import SwiftUI

struct iOSHomeView: View {
    var body: some View {
        ZStack {
            DTechBrand.background.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 22) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("DTECH")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .tracking(3)
                        .foregroundStyle(DTechBrand.accent)
                    Text("My Apps")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                }

                HStack(spacing: 12) {
                    Image(systemName: "square.stack.3d.up")
                        .font(.title2)
                        .foregroundStyle(DTechBrand.accent)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Your app library")
                            .font(.headline)
                        Text("Your managed apps will appear here.")
                            .font(.subheadline)
                            .foregroundStyle(DTechBrand.secondaryText)
                    }
                    Spacer()
                }
                .padding(18)
                .background(DTechBrand.surface, in: RoundedRectangle(cornerRadius: 18))

                Text("IPA installation and wireless updates require the Mac companion and Apple-supported signing. These features are not implemented yet.")
                    .font(.footnote)
                    .foregroundStyle(DTechBrand.secondaryText)

                Spacer()
                Text(DTechBrand.version)
                    .font(.caption.monospaced())
                    .foregroundStyle(DTechBrand.secondaryText)
            }
            .padding(22)
        }
    }
}
