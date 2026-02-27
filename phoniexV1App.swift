import SwiftUI

@main
struct phoniexV1App: App {

    @StateObject private var disciplineManager = DisciplineManager()
    
    var body: some Scene {
        WindowGroup {
            if #available(iOS 17.0, *) {
                SplashScreenView()
                    .preferredColorScheme(.dark)
                  
                    .environmentObject(disciplineManager)
            } else {
                Text("Requires iOS 17.0+")
            }
        }
    }
}
