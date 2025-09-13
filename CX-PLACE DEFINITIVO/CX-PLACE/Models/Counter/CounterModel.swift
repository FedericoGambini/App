//
//  CounterModel.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 05/05/25.
//

//Questo ci serve per costruire la struttura di dati che manderemo al database

import Foundation
struct CounterModel: Codable {
    var value: Float
    var counterNumber: Int
    var notes : String?  //Le variabili con Il punto di domanda sono chiamate optional e vuol dire che è facoltativo
    var logged: Bool
}
