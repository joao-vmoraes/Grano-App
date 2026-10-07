import SwiftData
import SwiftUI
import TipKit

@main
struct GranoApp: App {
    
    @AppStorage("hasSeenOnboarding")
    private var hasSeenOnboarding = false
    
    var body: some Scene {
        WindowGroup {
            
            if hasSeenOnboarding {
                TabBar()
                    .task {
                        try? Tips.configure()
                    }
            } else {
                OnboardingView(
                    hasSeenOnboarding: $hasSeenOnboarding
                )
            }
        }
        .modelContainer(for: [
            Bean.self,
            Brew.self,
            Coffee.self
        ])
    }
}
