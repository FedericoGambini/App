//
//  Service.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 13/05/25.
//


//Nella pagina di servizi abbiamo i divers bottoni con un'icona diversa e una pagina di destinazione ciascuno e questa struct ci aiuta a creare i bottoni in modo più ordinato e in modo tale da evitare problemi umani
import SwiftUI
import Foundation

struct Service: Identifiable {
    let id = UUID()
    let title: String
    var iconName: String 
    var destination: AnyView?
    var link: URL?
}
