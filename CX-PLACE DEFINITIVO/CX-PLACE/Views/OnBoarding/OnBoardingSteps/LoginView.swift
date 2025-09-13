//
//  ContentView.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 10/04/25.
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authentication: AuthenticationViewModel
    @EnvironmentObject var authenticated: Authenticated
    @EnvironmentObject var userVM: UserViewModel
    
    @State var email: String = ""
    @State private var showPassword: Bool = true   //questa è la variabile per lo showPassword booleana perchè se è vera fa vedere la pw se è falsa no
    
    var body: some View {
            
        VStack(spacing: 64) {
            Image("CXLogo_White_Green")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 200)
            
            
            VStack {
                TextField("Username", text: $authentication.credentials.username)
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
                    .padding(.bottom, 16)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(Color.gray.opacity(0.5)),
                        alignment: .bottom)
                   // .modifier(TextFieldModifier(roundedCorner: 12))
                
                    .padding(.bottom, 24)
                    .colorInvert()
                
                ZStack(alignment: .trailing) {
                    Group {
                        if showPassword {
                            SecureField("Password", text: $authentication.credentials.password)  //questo if/else gestisce la questione della variabile showPassword
                                .autocapitalization(.none)
                                .disableAutocorrection(true)
                        } else {
                            TextField("Password", text: $authentication.credentials.password)
                                .autocapitalization(.none)
                                .disableAutocorrection(true)
                        }
                    }
                    .padding(.bottom, 16)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(Color.gray.opacity(0.5)),
                        alignment: .bottom)
                    .colorInvert()

                    Button(action: {
                        showPassword.toggle()  //questo bottone richiama la vriabile showPassword e il .toggle() dice che al cliccare, cambia true e false della variabile booleana
                    }) {
                        Image(showPassword ? "Hide" : "Show")  // immagini del bottone che rappresenta la variabile showPassword
                            .foregroundColor(.gray)
                    }
                    .padding(.bottom, 16)
                }// .modifier(TextFieldModifier(roundedCorner: 12))
            }
            .padding(.bottom, 24)
            
            Button(action: {
                authentication.login { isAuth in
                    if (isAuth) {
                        guard let token = authentication.authData?.access else { return }
                        userVM.retrieveUserData(token: token) {
                            success in
                            if (success) {
                                authenticated.isAuthenticated = isAuth
                            }
                        }
                    }
                }
            }, label:{ Text("LOGIN")})
            .buttonStyle(PrimaryButton())/*label: {
                Text("LOGIN")
                    .frame( maxWidth: .infinity, maxHeight: 40)
                    .foregroundColor(.white)
                    .background(Color(hex:"#58BBA2"))
                    .cornerRadius(30)
                    .fontWeight(.medium)
                    
            })*/
        }
        //.padding(.horizontal, 40)
        .frame(maxWidth: 263, maxHeight: .infinity)  // questa parte viene richiamata da "LoginView()" per replicarla in questa schermata
        .modifier(BackgroundOnBoarding()) // il modifier va a modificare lo stile di una vista già esistente
            
        
    }
}

#Preview {
    LoginView()
        .environmentObject(AuthenticationViewModel())
        .environmentObject(UserData())
}
