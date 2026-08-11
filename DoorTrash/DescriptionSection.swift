import SwiftUI

struct DescriptionSection: View {
    @State private var text = ""
    private let limit = 200

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("2. Add a description (optional)")
                .font(.subheadline)

            ZStack(alignment: .bottomTrailing) {
                TextField("Tell us more about the issue...", text: $text, axis: .vertical)
                    .lineLimit(3...6)
                    .padding(12)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray.opacity(0.25), lineWidth: 1)
                    )

                Text("\(min(text.count, limit))/\(limit)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(.trailing, 14)
                    .padding(.bottom, 10)
            }
        }
        .onChange(of: text) { newValue in
            if newValue.count > limit {
                text = String(newValue.prefix(limit))
            }
        }
    }
}

#Preview {
    DescriptionSection()
}
