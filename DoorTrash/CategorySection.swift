import SwiftUI

struct CategorySection: View {
    enum Category: String, CaseIterable {
        case litter = "Litter / Trash"
        case overflowing = "Overflowing Bin"
        case illegal = "Illegal Dumping"
        case missedPickup = "Missed Pickup"
        case broken = "Broken Bin"
        case hazardous = "Hazardous Waste"
        case graffiti = "Graffiti"
        case other = "Other"
    }

    @State private var selected: Category? = nil

    private func icon(for category: Category) -> String {
        switch category {
        case .litter: return "trash.circle"
        case .overflowing: return "trash.fill"
        case .illegal: return "figure.walk"
        case .missedPickup: return "box.truck"
        case .broken: return "trash.slash"
        case .hazardous: return "exclamationmark.triangle"
        case .graffiti: return "paintpalette"
        case .other: return "ellipsis"
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("1. What do you need to report?")
                .font(.headline)

            VStack(spacing: 12) {
                ForEach(Category.allCases, id: \.self) { category in
                    CategoryCard(
                        title: category.rawValue,
                        systemImage: icon(for: category),
                        isSelected: selected == category
                    ) {
                        selected = category
                        // Hook this up to saving to your model if you want:
                        // e.g. viewModel.selectedCategory = category.rawValue
                    }
                }
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    CategorySection()
}
