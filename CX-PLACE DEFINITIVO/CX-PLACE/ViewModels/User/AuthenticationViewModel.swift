//
//  Authentication.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 10/04/25.
//

import Foundation
import Alamofire

struct Credentials: Codable {
    var username: String = ""
    var password: String = ""
}

struct AuthData: Decodable {
    var refresh: String
    var access: String
}

class AuthenticationViewModel: ObservableObject {
    @Published var credentials = Credentials()
    @Published var authData: AuthData?
    
    private var headers: HTTPHeaders = [
        "Accept": "Application/json"
    ]
    
    private var loginURL = Environment.baseURL + "/api/login"
    
    // è una variabile codizionale e cambia in base alla condizione
    var loginDisabled: Bool {
        credentials.username.isEmpty || credentials.password.isEmpty
    }
    
    // Login con @escaping, butta fuori un valore da gestire nella vista in questo caso true o false
    func login(completion: @escaping (Bool) -> Void) {
        /**
         Chiamata API per LOGIN
         */
        AF.request(loginURL, method: .post, parameters: credentials, headers: self.headers)
            .responseDecodable(of: AuthData.self) { response in
                guard let authData = response.value else {
                    completion(false)
                    return
                }
                self.authData = authData
                completion(true)
            }
    }
}
