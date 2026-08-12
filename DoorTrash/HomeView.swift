import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("CleanGrid")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(.green)

            Text("Let's keep Essex County clean!")
                .fontWeight(.bold)
                .foregroundStyle(.green)

            Spacer()
        }
        .padding()
    }
}

#Preview {
    HomeView()
}
