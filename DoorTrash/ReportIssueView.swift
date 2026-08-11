//
//  ReportIssueView.swift
//  DoorTrash
//
//  Created by Dwight Jackson  on 8/11/26.
//

import SwiftUI

struct ReportIssueView: View {
    var body: some View {
        VStack(){
            StepProgressHeader()
            CategorySection()
            DescriptionSection()
            LocationSection()
        }
    }
}


#Preview {
    ReportIssueView()
}
