import SwiftUI

struct RootView: View {
    @State private var selectedTab: Tab = .home
    
    enum Tab {
        case home, explore, ai, profile
    }
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(Tab.home)
            
            ExploreView()
                .tabItem {
                    Label("Explore", systemImage: "globe")
                }
                .tag(Tab.explore)
            
            AIAssistView()
                .tabItem {
                    Label("AI", systemImage: "sparkles")
                }
                .tag(Tab.ai)
            
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
                .tag(Tab.profile)
        }
    }
}
