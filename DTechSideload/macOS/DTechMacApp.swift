import SwiftUI

@main
struct DTechMacApp: App {
    var body: some Scene {
        WindowGroup {
            MacHomeView()
                .preferredColorScheme(.dark)
        }
        .windowStyle(.hiddenTitleBar)
    }
}
