import SwiftUI

struct RootTabView: View {
    @State private var selectedTab = 1

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)

            NearbyView()
                .tabItem {
                    Label("Nearby", systemImage: "mappin.and.ellipse")
                }
                .tag(1)

            ReportIssueView()
                .tabItem {
                    Label("Report", systemImage: "plus.circle")
                }
                .tag(2)

            ActivityView()
                .tabItem {
                    Label("Activity", systemImage: "person.3")
                }
                .tag(3)

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.circle")
                }
                .tag(4)
        }
    }
}

#Preview {
    RootTabView()
}
