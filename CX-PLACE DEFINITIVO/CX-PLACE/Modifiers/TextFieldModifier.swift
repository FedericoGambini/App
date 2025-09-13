//
//  TextFieldModifier.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 10/04/25.
//

import SwiftUI

struct TextFieldModifier: ViewModifier {
    var roundedCorner: CGFloat
    
    func body(content: Content) -> some View {
        content
            .padding()
            .cornerRadius(roundedCorner)
            .overlay(RoundedRectangle(cornerRadius: roundedCorner).stroke(.gray).opacity(0.5))
            .frame(maxWidth: .infinity)
    }
}
