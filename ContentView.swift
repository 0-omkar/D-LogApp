import SwiftUI

@available(iOS 17.0, *)
struct ContentView: View {

    @EnvironmentObject private var disciplineManager: DisciplineManager
    
    @State private var selectedTab: Int = 0
    
    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor.black
        
        appearance.stackedLayoutAppearance.normal.iconColor = UIColor.gray
        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.gray]
        
        appearance.stackedLayoutAppearance.selected.iconColor = UIColor.orange
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor.orange]
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView(selectedTab: $selectedTab)
                .tabItem { Label("Home", systemImage: "house.fill") }
                .tag(0)

            ChecklistView()
                .tabItem { Label("Checklist", systemImage: "checklist") }
                .tag(1)

            TransformationView()
                .tabItem { Label("Transformation", systemImage: "chart.line.uptrend.xyaxis") }
                .tag(2)
        }

        .accentColor(.orange)
    }
}

@available(iOS 17.0, *)
#Preview {
    ContentView()
        
        .environmentObject(DisciplineManager())
}
