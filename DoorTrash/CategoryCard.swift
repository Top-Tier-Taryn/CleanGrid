import SwiftUI

struct CategoryCard: View {
    let title: String
    let systemImage: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: systemImage)
                .font(.system(size: 26, weight: .semibold))
                .foregroundStyle(.green)

            Text(title)
                .font(.subheadline)
                .foregroundStyle(.primary)

            Spacer()
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(uiColor: .systemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.green.opacity(0.25), lineWidth: 1.5)
        )
    }
}

#Preview {
    CategoryCard(title: "Litter / Trash", systemImage: "trash.circle")
}
