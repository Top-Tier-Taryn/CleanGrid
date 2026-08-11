import SwiftUI

/// A starter list for building out the nearby-report UI.
struct NearbyListView: View {
    let reports: [TrashReport]

    var body: some View {
        List(reports) { report in
            Text(report.description)
        }
        .listStyle(.plain)
    }
}

#Preview {
    NearbyListView(reports: TrashReportLoader.load(filename: "NearbyTrash1"))
}
