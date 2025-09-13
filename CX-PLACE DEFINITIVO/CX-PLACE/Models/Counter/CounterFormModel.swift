//
//  CounterFormModel.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 05/05/25.
//

// ci serve per convertire i dati che riceviamo dal form che viene compilato in dati che invieremo con le api

import Foundation
class CounterFormModel: ObservableObject {
    @Published var value: Float = 0
    @Published var numeroContatore: Int = 0
    @Published var notes: String = ""
    @Published var logged: Bool = false
    
    
    
}
