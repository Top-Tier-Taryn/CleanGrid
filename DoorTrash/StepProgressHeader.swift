//
//  StepProgressHeader.swift
//  DoorTrash
//
//  Created by Dwight Jackson  on 8/11/26.
//

import SwiftUI

struct StepProgressHeader: View {
    let step: Int   // 0...3

    private let steps = ["Details", "Location", "Photos", "Review"]

    var body: some View {
        HStack(spacing: 12) {
            ForEach(0..<steps.count, id: \.self) { i in
                VStack(spacing: 6) {
                    Text("\(i + 1)")
                        .font(.caption)
                        .foregroundStyle(i == step ? .green : .secondary)

                    Circle()
                        .fill(i <= step ? Color.green : Color.gray.opacity(0.25))
                        .frame(width: 28, height: 28)

                    Text(steps[i])
                        .font(.caption2)
                        .foregroundStyle(i == step ? .primary : .secondary)
                }

                if i < steps.count - 1 {
                    Rectangle()
                        .fill(i < step ? Color.green : Color.gray.opacity(0.25))
                        .frame(height: 3)
                        .padding(.horizontal, -4)
                }
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    StepProgressHeader(step:1)
}
