//
//  UserViewModel.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 05/06/25.
//

import Foundation
import Alamofire

struct User: Decodable {
    var username: String
    var first_name: String
    var last_name: String
    var email: String
    var isFirstAccess: Bool
}

class UserViewModel: ObservableObject {
    @Published var user: User? {
        didSet {
            self.updateOnBoardingFlag()
        }
    }
    
    private var headers: HTTPHeaders = [
        "Accept": "Application/json"
    ]
    
    private var userDetailURL = Environment.baseURL + "/api/get-current-user/"
    
    @Published var onBoarding: Bool = false
    
    func retrieveUserData(token: String, completion: @escaping(Bool) -> Void) {
        headers.add(name: "Authorization", value: "Bearer \(token)")
        
        AF.request(userDetailURL, method: .get, headers: self.headers)
            .responseDecodable(of: User.self) { response in
                print(response)
                guard let userData = response.value else {
                    completion(false)
                    return
                }
                print(userData)
                self.user = userData
                completion(true)
            }
    }
    
    func completeOnBoarding() {
        user?.isFirstAccess = false
        self.updateOnBoardingFlag()
    }
    
    private func updateOnBoardingFlag() {
        self.onBoarding = user?.isFirstAccess ?? false
    }
}

extension UserViewModel {
    // MARK: Accessors
    var firstName: String {
        return user?.first_name ?? ""
    }
    var lastName: String {
        return user?.last_name ?? ""
    }
    var email: String {
        return user?.email ?? ""
    }
}
