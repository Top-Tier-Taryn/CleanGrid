//
//  ReportIssueView.swift
//  Report an Issue flow — Step 1: Details
//
//  Drop this file into an Xcode project (iOS 16+, SwiftUI).
//  Wire ReportIssueView() up as the root of a NavigationStack
//  or push it from wherever "Report" is triggered.
//

import SwiftUI

// MARK: - Model

enum IssueCategory: String, CaseIterable, Identifiable {
    case litterTrash = "Litter / Trash"
    case overflowingBin = "Overflowing Bin"
    case illegalDumping = "Illegal Dumping"
    case missedPickup = "Missed Pickup"
    case brokenBin = "Broken Bin"
    case hazardousWaste = "Hazardous Waste"
    case graffiti = "Graffiti"
    case other = "Other"

    var id: String { rawValue }

    var systemImage: String {
        switch self {
        case .litterTrash: return "trash"
        case .overflowingBin: return "trash.circle"
        case .illegalDumping: return "chair"
        case .missedPickup: return "truck.box"
        case .brokenBin: return "bin.xmark"
        case .hazardousWaste: return "exclamationmark.triangle"
        case .graffiti: return "paintbrush"
        case .other: return "ellipsis.circle"
        }
    }
}

// MARK: - Root View

@available(iOS 17.0, *)
@available(iOS 17.0, *)
@available(iOS 17.0, *)
@available(iOS 17.0, *)
@available(iOS 17.0, *)
@available(iOS 17.0, *)
struct ReportIssueView: View {
    @State private var selectedCategory: IssueCategory = .litterTrash
    @State private var descriptionText: String = ""
    @State private var locationText: String = "Newark, NJ 07102"

    private let descriptionLimit = 200
    private let steps = ["Details", "Location", "Photos", "Review"]
    private let currentStep = 1 // 1-indexed, matches screenshot

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                StepProgressHeader(steps: steps, currentStep: currentStep)
                    .padding(.top, 8)
                    .padding(.bottom, 20)

                ScrollView {
                    VStack(alignment: .leading, spacing: 28) {
                        categorySection
                        descriptionSection
                        locationSection
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 12)
                }

                nextButton
                    .padding(.horizontal, 20)
                    .padding(.vertical, 16)
            }
            .navigationTitle("Report an Issue")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Tips") { }
                        .foregroundStyle(Color.green)
                }
            }
        }
    }

    // MARK: Sections

    private var categorySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("1. What do you need to report?")
                .font(.headline)

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 3), spacing: 12) {
                ForEach(IssueCategory.allCases) { category in
                    CategoryCard(
                        category: category,
                        isSelected: selectedCategory == category
                    )
                    .onTapGesture {
                        selectedCategory = category
                    }
                }
            }
        }
    }

    @available(iOS 17.0, *)
    @available(iOS 17.0, *)
    @available(iOS 17.0, *)
    @available(iOS 17.0, *)
    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 4) {
                Text("2. Add a description")
                    .font(.headline)
                Text("(optional)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            ZStack(alignment: .topLeading) {
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color(.systemGray4), lineWidth: 1)
                    .frame(height: 100)

                if descriptionText.isEmpty {
                    Text("Tell us more about the issue...")
                        .foregroundStyle(.secondary)
                        .padding(.top, 12)
                        .padding(.leading, 12)
                }

                if #available(iOS 17.0, *) {
                    TextEditor(text: $descriptionText)
                        .scrollContentBackground(.hidden)
                        .padding(8)
                        .frame(height: 100)
                        .onChange(of: descriptionText) { _, newValue in
                            if newValue.count > descriptionLimit {
                                descriptionText = String(newValue.prefix(descriptionLimit))
                            }
                        }
                } else {
                    // Fallback on earlier versions
                };if #available(iOS 17.0, *) {
                    TextEditor(text: $descriptionText)
                        .scrollContentBackground(.hidden)
                        .padding(8)
                        .frame(height: 100)
                        .onChange(of: descriptionText) { _, newValue in
                            if newValue.count > descriptionLimit {
                                descriptionText = String(newValue.prefix(descriptionLimit))
                            }
                        }
                } else {
                    // Fallback on earlier versions
                };if #available(iOS 17.0, *) {
                    TextEditor(text: $descriptionText)
                        .scrollContentBackground(.hidden)
                        .padding(8)
                        .frame(height: 100)
                        .onChange(of: descriptionText) { _, newValue in
                            if newValue.count > descriptionLimit {
                                descriptionText = String(newValue.prefix(descriptionLimit))
                            }
                        }
                } else {
                    // Fallback on earlier versions
                };if #available(iOS 17.0, *) {
                    TextEditor(text: $descriptionText)
                        .scrollContentBackground(.hidden)
                        .padding(8)
                        .frame(height: 100)
                        .onChange(of: descriptionText) { _, newValue in
                            if newValue.count > descriptionLimit {
                                descriptionText = String(newValue.prefix(descriptionLimit))
                            }
                        }
                } else {
                    // Fallback on earlier versions
                };if #available(iOS 17.0, *) {
                    TextEditor(text: $descriptionText)
                        .scrollContentBackground(.hidden)
                        .padding(8)
                        .frame(height: 100)
                        .onChange(of: descriptionText) { _, newValue in
                            if newValue.count > descriptionLimit {
                                descriptionText = String(newValue.prefix(descriptionLimit))
                            }
                        }
                } else {
                    // Fallback on earlier versions
                }
            }

            Text("\(descriptionText.count)/\(descriptionLimit)")
                .font(.caption)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
    }

    private var locationSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("3. Location")
                .font(.headline)

            HStack {
                Image(systemName: "mappin.circle.fill")
                    .foregroundStyle(Color.green)
                    .font(.title3)

                VStack(alignment: .leading, spacing: 2) {
                    Text("Current Location")
                        .font(.subheadline.weight(.semibold))
                    Text(locationText)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Button("Change") { }
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(Color.green)
            }
            .padding(14)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color(.systemGray4), lineWidth: 1)
            )
        }
    }

    private var nextButton: some View {
        Button {
            // advance to Location step
        } label: {
            HStack {
                Text("Next: Add Photos")
                    .font(.body.weight(.semibold))
                Image(systemName: "arrow.right")
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .foregroundStyle(.white)
            .background(Color.green)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

// MARK: - Step Progress Header

struct StepProgressHeader: View {
    let steps: [String]
    let currentStep: Int // 1-indexed

    var body: some View {
        HStack(spacing: 0) {
            ForEach(steps.indices, id: \.self) { i in
                let stepNumber = i + 1

                VStack(spacing: 6) {
                    ZStack {
                        Circle()
                            .fill(stepNumber == currentStep ? Color.green : Color(.systemGray5))
                            .frame(width: 28, height: 28)
                        Text("\(stepNumber)")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(stepNumber == currentStep ? .white : .secondary)
                    }
                    Text(steps[i])
                        .font(.caption)
                        .foregroundStyle(stepNumber == currentStep ? .primary : .secondary)
                }
                .frame(maxWidth: .infinity)

                if i < steps.count - 1 {
                    Rectangle()
                        .fill(Color(.systemGray5))
                        .frame(height: 2)
                        .offset(y: -14)
                }
            }
        }
        .padding(.horizontal, 20)
    }
}

// MARK: - Category Card

struct CategoryCard: View {
    let category: IssueCategory
    let isSelected: Bool
    
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: category.systemImage)
                .font(.system(size: 26))
                .foregroundStyle(isSelected ? Color.green : .primary)
                .frame(height: 30)
            
            Text(category.rawValue)
                .font(.caption.weight(.medium))
                .multilineTextAlignment(.center)
                .foregroundStyle(isSelected ? Color.green : .primary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(isSelected ? Color.green.opacity(0.08) : Color(.systemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(isSelected ? Color.green : Color(.systemGray4), lineWidth: isSelected ? 1.5 : 1)
        )
    }
}

// MARK: - Preview

#Preview {
    if #available(iOS 17.0, *) {
        ReportIssueView()
    } else {
        // Fallback on earlier versions
    }
}
