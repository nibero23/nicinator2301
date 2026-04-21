import SwiftUI

struct MainTabView: View {
    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(Color(red: 0.07, green: 0.09, blue: 0.13))
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some View {
        TabView {
            PotDetailView()
                .tabItem { Label("Töpfe", systemImage: "house") }
            
            PremiumSubscriptionView()
                .tabItem { Label("Premium", systemImage: "crown") }
            
            SupportView()
                .tabItem { Label("Support", systemImage: "lifepreserver") }
        }
        .accentColor(Color(red: 0.0, green: 0.7, blue: 0.4))
    }
}