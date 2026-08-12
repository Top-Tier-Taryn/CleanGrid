import SwiftUI

struct ReportIssueView: View {
    @State private var step: Int = 0

    var body: some View {
        VStack(spacing: 0) {
            StepProgressHeader(step: step)
                .padding(.vertical, 12)
                .background(.background)

            Divider()

            ScrollView {
                VStack(spacing: 24) {
                    CategorySection()

                    DescriptionSection()
                        .padding(.horizontal)

                    LocationSection()
                        .padding(.horizontal)
                }
                .padding(.vertical, 20)
            }
        }
    }
}

#Preview {
    ReportIssueView()
}
