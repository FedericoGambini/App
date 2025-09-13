//
//  ToggleGroupButton.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 09/05/25.
//

import SwiftUI

struct ToggleGroupButton: View {
    let title: String
    @Binding var isExpanded: Bool
    @Binding var items: [ProblemTypeModel]
    @Binding var selectedItems: Set<ProblemTypeModel>

    var body: some View {
        VStack(spacing: 0) {
            Button(action: {
                isExpanded.toggle()
            }) {
                HStack {
                    Text(title)
                        .foregroundColor(.white)
                        .fontWeight(.bold)
                    Spacer()
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .foregroundColor(.white)
                }
                .padding()
                .background(Color.white.opacity(0.1))
                .cornerRadius(10)
            }

            if isExpanded {
                MultippleSelector(items: $items, selectedItems: $selectedItems)
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut, value: isExpanded)
    }
}
