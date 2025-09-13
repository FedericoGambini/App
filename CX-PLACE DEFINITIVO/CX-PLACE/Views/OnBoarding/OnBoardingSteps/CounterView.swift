//
//  Counter.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 29/04/25.
//

import SwiftUI
struct CounterView: View {
    @State private var electricityList: [ElectricityModel] = []
    @Binding var currentPage: Int
    var body: some View {
        Counter(currentPage: $currentPage)
    }
}
