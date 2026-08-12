import SwiftUI
import Foundation

struct ClaimPickupView: View {
    let report: TrashReport

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Color.clear
                    .frame(maxWidth: .infinity)
                    .frame(height: 280)
                    .overlay {
                        Image(report.imageFilename)
                            .resizable()
                            .scaledToFill()
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .overlay(alignment: .topLeading) {
                        Text(report.priority.rawValue.capitalized)
                            .font(.subheadline.bold())
                            .foregroundStyle(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 7)
                            .background(report.priority.color)
                            .clipShape(Capsule())
                            .padding(12)
                    }

                Text(report.title)
                    .font(.title2.bold())

                Label(reportedTime, systemImage: "clock")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text(report.description)
                    .foregroundStyle(.secondary)

                Button("Confirm Claim") {
                    dismiss()
                }
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 15)
                .background(.green)
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .padding(.top, 8)
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 24)
            .padding(.vertical, 20)
        }
        .navigationTitle("Claim Pickup")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.visible, for: .navigationBar)
    }

    private var reportedTime: String {
        guard let date = ISO8601DateFormatter().date(from: report.timeReported) else {
            return report.timeReported
        }

        return "Reported " + date.formatted(date: .abbreviated, time: .shortened)
    }
}

#Preview {
    NavigationStack {
        ClaimPickupView(
            report: TrashReportLoader.load(filename: "NearbyTrash1").first!
        )
    }
}
