//
//  OnBoardingView.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 05/05/25.
//

import SwiftUI

// Il primo step dell'OnBoarding prevede all'avanzamento ai prossimi step solamente se l'utente è loggato


struct OnBoardingView: View {
    @EnvironmentObject var authVM: AuthenticationViewModel
    @EnvironmentObject var userVM: UserViewModel
    
    @ObservedObject var counterFormModel = CounterFormModel() // serve per indicare quelle variabili di cui dobbiamo osservare le modifiche
    @State private var currentPage = 1  // andiamo a indicare in quale pagina si trova l'utente
    @State private var rotation: Double = 0
    @State private var electricityList: [ElectricityModel] = []
    
    var body: some View {
        VStack {
            TabView(selection: $currentPage) {
                //CounterIntroduction().tag(1)
                CounterView(currentPage: $currentPage).tag(1)
                CheckInForm(currentPage: $currentPage).tag(2)
                WelcomeView().tag(3)  // `WelcomeView` riceve l'EnvironmentObject
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            
            if currentPage==3{
                ZStack {
                    // Semicerchi animati
                    Circle()
                        .trim(from: 0, to: 0.5)
                        .stroke(Color(hex: "#58BBA2"), lineWidth: 4)
                        .frame(width: 140, height: 140)
                        .rotationEffect(.degrees(rotation))
                        .animation(Animation.linear(duration: 4).repeatForever(autoreverses: false), value: rotation)
                    
                    Circle()
                        .trim(from: 0, to: 0.5)
                        .stroke(Color(hex: "#002A26"), lineWidth: 4)
                        .frame(width: 110, height: 110)
                        .rotationEffect(.degrees(-rotation))
                        .animation(Animation.linear(duration: 6).repeatForever(autoreverses: false), value: rotation)
                    
                    // NavigationLink con modifica a firstAccess
                    Button {
                        // TODO: API CALL TO SET IS FIRST ACCESS A FALSE
                        userVM.completeOnBoarding()
                    } label: {
                        Image("CXLogo_Black_Green")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 80)
                    }
                    
                }
                .padding(.bottom, 100)
                .onAppear{rotation = 360}
            }
        }
    }
}

#Preview {
    OnBoardingView()
}

//sistema il flusso di OnBoarding collegando tutti i bottoni

