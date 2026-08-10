//
//  HomeView.swift
//  DoorTrash
//
//  Created by admin on 8/3/26.
//
import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack(spacing: 0) {
            VStack {
                Text("CleanGrid")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundStyle(.green)
                    .padding()

                Text("Let's keep Essex County clean!")
                    .fontWeight(.bold)
                    .foregroundStyle(.green)
                    .padding()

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

                    // Activity
                    Text("Activity")
                        .font(.largeTitle)
                        .tabItem {
                            Label("Activity", systemImage: "person.3")
                        }
                        .tag(2)

                    // Profile (use your real ProfileView here)
                    ProfileView()
                        .tabItem {
                            Label("Profile", systemImage: "person.circle")
                        }
                        .tag(3)
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
