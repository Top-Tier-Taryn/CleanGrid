import SwiftUI

struct CategorySection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("1. What do you need to report?")
                .font(.headline)

            VStack(spacing: 12) {
                CategoryCard(title: "Litter / Trash", systemImage: "trash.circle")
                CategoryCard(title: "Overflowing Bin", systemImage: "trash.fill")
                CategoryCard(title: "Illegal Dumping", systemImage: "figure.walk")
                CategoryCard(title: "Missed Pickup", systemImage: "box.truck")
                CategoryCard(title: "Broken Bin", systemImage: "trash.slash")
                CategoryCard(title: "Hazardous Waste", systemImage: "exclamationmark.triangle")
                CategoryCard(title: "Graffiti", systemImage: "paintpalette")
                CategoryCard(title: "Other", systemImage: "ellipsis")
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    CategorySection()
}
