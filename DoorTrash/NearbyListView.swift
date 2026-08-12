import SwiftUI
import Foundation

struct NearbyListView: View {
    let reports: [TrashReport]

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 12) {
                Text("Nearby Issues")
                    .font(.title2.bold())

                ForEach(reports) { report in
                    NearbyReportCard(report: report)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
    }
}

private struct NearbyReportCard: View {
    let report: TrashReport

    var body: some View {
        HStack(spacing: 14) {
            Image(report.imageFilename)
                .resizable()
                .scaledToFill()
                .frame(width: 110, height: 120)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(alignment: .topLeading) {
                    Text(report.priority.rawValue.capitalized)
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 9)
                        .padding(.vertical, 5)
                        .background(report.priority.color)
                        .clipShape(Capsule())
                        .padding(7)
                }

            VStack(alignment: .leading, spacing: 10) {
                Text(report.title)
                    .font(.headline)
                    .lineLimit(2)

                Label(reportedTime, systemImage: "clock")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                NavigationLink {
                    ClaimPickupView(report: report)
                } label: {
                    Text("Claim Pickup")
                        .font(.subheadline.bold())
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 9)
                        .background(.green)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .buttonStyle(.plain)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(10)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.secondary.opacity(0.2), lineWidth: 1)
        }
        .shadow(color: .black.opacity(0.06), radius: 5, y: 2)
    }

    private var reportedTime: String {
        guard let date = ISO8601DateFormatter().date(from: report.timeReported) else {
            return report.timeReported
        }

        return "Reported " + date.formatted(date: .abbreviated, time: .shortened)
    }
}

#Preview {
    NearbyListView(reports: TrashReportLoader.load(filename: "NearbyTrash1"))
}
