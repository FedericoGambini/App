//
//  IssuesView.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 13/05/25.
//

import SwiftUI

struct IssuesView: View {
    var body: some View {
        IssuesForm()
            .navigationBarBackButtonHidden(true)
            .modifier(BackButtonModifier())
        
        
    }
    
}

#Preview {
    IssuesView()
}
