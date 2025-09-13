//
//  UserDataModel.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 08/05/25.
//

import Foundation // lo uso quando tratto i dati
import Alamofire

struct UserDataModel: Decodable {
    var token: String
    var isFirstAccess: Bool
}


class UserData: ObservableObject {
    var userData: UserDataModel?
    
    var logged: Bool {
        return userData != nil ? true : false
    }
    
    func isFirstAccess() -> Bool {
        guard let userData = userData else {
            return false
        }
        
        return userData.isFirstAccess
    }
}


//quando devo andare a creare un file riguardante i dati uso "ObservableObject" quando lo creo e "EnviromentObject" quado lo richiamo
