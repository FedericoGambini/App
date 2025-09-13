//
//  BackButton.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 25/07/25.
//

import SwiftUI

struct BackButtonModifier: ViewModifier {
    @SwiftUI.Environment(\.dismiss) private var dismiss
    func body(content: Content) -> some View {
        content
            .overlay(
                VStack {
                    HStack {
                        Button(action: {
                            dismiss()
                        }) {
                            HStack(spacing: 4) {
                                Image(systemName: "chevron.left")
                                Text("Back")
                                    
                            }
                            .foregroundColor(Color(hex:"#2D5650"))
                            .padding(.leading, 20)
                            .padding(.top, 16)
                            .bold()
                        }
                        Spacer()
                    }
                    Spacer()
                },
                alignment: .topLeading
            )
    }
}
