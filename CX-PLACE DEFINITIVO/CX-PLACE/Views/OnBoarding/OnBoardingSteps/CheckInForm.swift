//
//  Check-inForm.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 29/04/25.
//

import SwiftUI

struct CheckInForm: View {
    @Binding var currentPage: Int
    var body: some View {
        IssuesForm(currentPage: $currentPage)
    }
}
