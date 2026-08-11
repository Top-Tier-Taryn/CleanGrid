//
//  ReportIssueView.swift
//  DoorTrash
//
//  Created by Dwight Jackson  on 8/11/26.
//

import SwiftUI

struct ReportIssueView: View {
    
    @State private var step: Int = 0
    
    var body: some View {
        VStack(){
            StepProgressHeader(step: step)
            CategorySection()
            DescriptionSection()
            LocationSection()
        }
    }
}


#Preview {
    ReportIssueView()
}
