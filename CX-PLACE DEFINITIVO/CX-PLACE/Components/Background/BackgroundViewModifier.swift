//
//  OnBoardingBackgroundViewModifier.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 08/05/25.
//

import SwiftUI

struct BackgroundViewModifier: ViewModifier {
    func body(content: Content) -> some View {
        ZStack {
            Color(red: 11/255, green: 26/255, blue: 24/255)
                .ignoresSafeArea()
            ZStack {
                Image("flusso")
                    .resizable()
                    .scaledToFit()
                    .offset(y: 180)

                LinearGradient(
                    gradient: Gradient(colors: [Color.clear, Color(red: 11/255, green: 26/255, blue: 24/255)]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 100)
                .offset(y: 280)
            }
            content
        }
    }
}
