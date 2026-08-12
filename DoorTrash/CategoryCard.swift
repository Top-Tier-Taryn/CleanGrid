import SwiftUI

struct CategoryCard: View {
    let title: String
    let systemImage: String
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                Image(systemName: systemImage)
                    .font(.system(size: 26, weight: .semibold))
                    .foregroundStyle(isSelected ? .green : .gray)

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
                    .stroke(isSelected ? Color.green.opacity(0.9) : Color.green.opacity(0.25), lineWidth: isSelected ? 2 : 1.5)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    CategoryCard(title: "Litter / Trash", systemImage: "trash.circle", isSelected: true) {}
}
