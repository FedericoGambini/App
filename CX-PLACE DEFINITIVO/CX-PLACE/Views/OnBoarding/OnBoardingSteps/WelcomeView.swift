//
//  WellcomeView.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 29/04/25.
//

import SwiftUI

struct WelcomeView: View {
    @EnvironmentObject var user: UserData
    @State private var rotation: Double = 0

    var body: some View {
        VStack {
            Text("Finalmente puoi iniziare la tua esperienza in CX-PLACE! ")
                .colorInvert()
                .frame(width: 300, height: 300)
                .background(Color(hex: "#112623"))
                .cornerRadius(20)
                .padding(100)

            Spacer()

            /*ZStack {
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
                /* NavigationLink(destination: TabBarMenu().navigationBarBackButtonHidden(true)) {
                    Image("CXLogo_Black_Green")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                }
                .simultaneousGesture(TapGesture().onEnded {
                    user.userData?.firstAccess = false
                }) */
            }
            .padding(.bottom, 100)*/

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: 200)
        .onAppear {
            rotation = 360
        }
    }
}

#Preview {
    NavigationStack {
        WelcomeView()
            .environmentObject(UserData())
    }
}
