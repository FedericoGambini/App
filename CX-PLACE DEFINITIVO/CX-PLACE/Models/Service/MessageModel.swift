//
//  MessageModel.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 20/06/25.
//

import Foundation

struct MessageModel: Identifiable {  // Identifiable perchè quando clicchiamo sul messaggio, recuperiamo l'id del messaggio così sappiamo se l'utente
    let id: UUID // UUID  andiamo a definire qui noi l'id del messaggio
    let title: String
    let content: String
    var isRead: Bool // let = variabile che non cambia  var = variabile che cambia
    let isPersonal: Bool
}
