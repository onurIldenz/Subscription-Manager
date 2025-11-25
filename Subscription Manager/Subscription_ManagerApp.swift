import SwiftUI
import SwiftData

@main
struct AbonelikTakipApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Subscription.self) // BU SATIR ÇOK ÖNEMLİ
    }
}
