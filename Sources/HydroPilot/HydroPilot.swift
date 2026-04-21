import SwiftUI

struct MainTabView: View {
    // Globale App-Farben
    let bgColor = Color(red: 0.07, green: 0.09, blue: 0.13)
    
    init() {
        // TabBar Styling für den Dark Mode
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(bgColor)
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some View {
        TabView {
            // Hier würde deine TopfDetailsView (Dashboard) reinkommen
            Text("Dashboard (Topf Details)") // Platzhalter für den vorherigen Code
                .tabItem {
                    Label("Töpfe", systemImage: "house")
                }
            
            PremiumView()
                .tabItem {
                    Label("Premium", systemImage: "crown")
                }
            
            SupportSettingsView()
                .tabItem {
                    Label("Einstellungen", systemImage: "gearshape")
                }
        }
        .accentColor(Color(red: 0.0, green: 0.7, blue: 0.4)) // Accent Green
    }
}