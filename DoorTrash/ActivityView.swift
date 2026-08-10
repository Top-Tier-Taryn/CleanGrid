//
//  ActivityView.swift
//  DoorTrash
//
//  Created by admin on 8/7/26.
//

import SwiftUI

struct ActivityView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 14) {

                    Text("Activity")
                        .font(.largeTitle.bold())
                        .padding(.horizontal)

                    // Impact card
                    VStack(spacing: 12) {
                        Text("Your Impact This Month")
                            .font(.headline)

                        HStack(spacing: 14) {
                            ImpactMetric(icon: "trash.fill", value: "12", label: "Cleanups")
                            ImpactMetric(icon: "bolt.fill", value: "15", label: "Reports")
                            ImpactMetric(icon: "star.fill", value: "640", label: "Points")
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .padding(.horizontal)

                    // Recent reports header
                    HStack {
                        Text("Recent Reports").font(.headline)
                        Spacer()
                        Button("View All") { }
                            .font(.subheadline.weight(.semibold))
                    }
                    .padding(.horizontal)

                    // Recent list
                    VStack(spacing: 10) {
                        ReportRow(icon: "exclamationmark.triangle.fill", title: "Needs Attention", status: "Pending") { }
                        ReportRow(icon: "hand.raised.fill", title: "Claimed Cleanup", status: "In Progress") { }
                        ReportRow(icon: "checkmark.circle.fill", title: "Completed", status: "Done") { }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                }
            }
        }
    }
}

private struct ImpactMetric: View {
    let icon: String
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(.green)
            Text(value).font(.title2.bold())
            Text(label).font(.caption).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

private struct ReportRow: View {
    let icon: String
    let title: String
    let status: String
    let action: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(.green)

            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.headline)
                Text(status).font(.subheadline).foregroundStyle(.secondary)
            }

            Spacer()

            Button(action: action) {
                Image(systemName: "chevron.right")
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}
#Preview {
    ActivityView()
}
