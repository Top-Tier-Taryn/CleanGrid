//
//  RootTabView.swift
//  DoorTrash
//
//  Created by admin on 8/7/26.
//

import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            NavigationStack { HomeView() }
                .tabItem { Label("Home", systemImage: "house.fill") }
                .tag(0)

            NavigationStack { NearbyView() }
                .tabItem { Label("Nearby", systemImage: "mappin.and.ellipse") }
                .tag(1)

            NavigationStack { ActivityView() }
                .tabItem { Label("Activity", systemImage: "person.3") }
                .tag(2)

            NavigationStack { ProfileView() }
                .tabItem { Label("Profile", systemImage: "person.circle") }
                .tag(3)
        }
    }
}
#Preview {
    RootTabView()
}
