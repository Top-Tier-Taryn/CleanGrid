import SwiftUI

struct LocationSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("3. Location")
                .font(.subheadline)

            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(Color.green.opacity(0.18))
                    Image(systemName: "location.fill")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(.green)
                }
                .frame(width: 34, height: 34)

                VStack(alignment: .leading, spacing: 2) {
                    Text("Current Location")
                        .font(.headline)
                    Text("Newark, NJ 07102")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Button("Change") {
                    // stub
                }
                .font(.subheadline)
                .foregroundStyle(.green)
            }
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.gray.opacity(0.06))
            )
        }
    }
}

#Preview {
    LocationSection()
}
