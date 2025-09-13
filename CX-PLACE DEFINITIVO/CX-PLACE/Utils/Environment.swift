//
//  Environment.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 15/05/25.
//

import SwiftUI

struct Environment {
    static var baseURL: String {
        guard
            let proto = Bundle.main.object(forInfoDictionaryKey: "API_PROTOCOL") as? String,
            let host = Bundle.main.object(forInfoDictionaryKey: "API_BASE_URL") as? String
        else {
            fatalError("Missing API_PROTOCOL and API_BASE_URL in configuration file ")
        }
        print("Base URL: \(proto)://\(host)")
        return "\(proto)://\(host)"
    }
}
