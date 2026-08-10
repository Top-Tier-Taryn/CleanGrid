//
//  ContentView.swift
//  DoorTrash
//
//  Created by admin on 7/29/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        HStack {
            Image("illegalDumping")
                .foregroundStyle(.tint)
            Text("NearbyCleanups")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
