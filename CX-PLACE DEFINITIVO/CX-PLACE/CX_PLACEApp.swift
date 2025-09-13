//
//  CX_PLACEApp.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 10/04/25.
//

import SwiftUI

@main
struct CX_PLACEApp: App {
    @StateObject var authentication = AuthenticationViewModel()
    @StateObject var authenticated = Authenticated()
    @StateObject var userVM: UserViewModel = UserViewModel()
    
    var body: some Scene {
        WindowGroup {
            /*if (authenticated.isAuthenticated) {
                if userVM.onBoarding {
                    OnBoardingView()
                        .environmentObject(authentication)
                        .environmentObject(userVM)
                } else {
                    TabBarMenu()
                        .environmentObject(authentication)
                        .environmentObject(userVM)
                }
            } else {
                LoginView()
                    .environmentObject(authentication)
                    .environmentObject(authenticated)
                    .environmentObject(userVM)
            }*/
            TabBarMenu()
        }
    }
}
