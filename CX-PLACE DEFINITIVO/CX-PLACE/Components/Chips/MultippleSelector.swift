//
//  MultippleSelector.swift
//  CX-PLACE
//
//  Created by Micaela Kate Iniego on 27/06/25.
//

import SwiftUI

struct MultippleSelector: View {
    @Binding var items: [ProblemTypeModel]
    @Binding var selectedItems: Set<ProblemTypeModel>

    var body: some View {
        List {
            ForEach(items, id: \.self) { item in
                HStack {
                    Text(item.name)
                    Spacer()
                    if selectedItems.contains(item) {
                        Image(systemName: "checkmark")
                    }
                }
                .contentShape(Rectangle())
                .onTapGesture {
                    if selectedItems.contains(item) {
                        selectedItems.remove(item)
                    } else {
                        selectedItems.insert(item)
                    }
                }
            }
        }
        .frame(height: CGFloat(items.count) * 44) // Optional: To keep size predictable
        .listStyle(.plain)
    }
}
