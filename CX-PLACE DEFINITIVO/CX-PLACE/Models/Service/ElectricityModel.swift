//
//  ElectricityModel.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 23/07/25.
//

import Foundation

struct ElectricityModel : Identifiable {
    let id = UUID() //Qui creiamo per ogni istanza un id univoco
    let Contatore: String
    let Consumo: String
    let date = Date() //Questo è un metodo che ci restituisce la data corrente
}
