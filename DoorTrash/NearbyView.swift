import SwiftUI

struct NearbyView: View {
    private let reports = TrashReportLoader.load(filename: "NearbyTrash1")

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                MapView(reports: reports)
                    .frame(height: 400)

                NearbyListView(reports: reports)
            }
            .ignoresSafeArea(edges: .top)
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}

#Preview {
    NearbyView()
}
