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
            // Home
            Text("Home")
                .font(.largeTitle)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)
            
            // Nearby
            Text("Nearby")
                .font(.largeTitle)
                .tabItem {
                    Label("Nearby", systemImage: "mappin.and.ellipse")
                }
                .tag(1)
            
            // Report
            Text("Report")
                .font(.largeTitle)
                .foregroundColor(.black)
                .tabItem {
                    Label("Report", systemImage: "plus.circle")
                }
                .tag(2)
            
            // Activity
            Text("Activity")
                .font(.largeTitle)
                .tabItem {
                    Label("Activity", systemImage: "person.3")
                }
                .tag(3)
        }
    }
}
#Preview {
    RootTabView()
}
