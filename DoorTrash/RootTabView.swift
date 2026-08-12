import SwiftUI

struct RootTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            NearbyView()
                .tabItem {
                    Label("Nearby", systemImage: "mappin.and.ellipse")
                }
                .tag(0)

            ReportIssueView()
                .tabItem {
                    Label("Report", systemImage: "plus.circle")
                }
                .tag(1)

            ActivityView()
                .tabItem {
                    Label("Activity", systemImage: "person.3")
                }
                .tag(2)

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.circle")
                }
                .tag(3)
        }
    }
}

#Preview {
    RootTabView()
}
