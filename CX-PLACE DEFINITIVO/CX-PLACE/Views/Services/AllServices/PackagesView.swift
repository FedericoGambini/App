//
//  PackagesView.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 13/05/25.
//

import SwiftUI

struct Package: Identifiable { // Ci serve per ragruppare i dati di form in un unico oggetto
    let id = UUID()
    let title: String
    let date: Date
}

struct PackagesView: View {
    @State private var showingPopover = false
    @State private var packageTitle: String = ""
    @State private var packagesList: [Package] = []
    @State private var selectedDate: Date? = nil

    var body: some View {
        VStack {
            VStack(spacing: 16) {
                HStack {
                    Text("Mittente")
                    Spacer()
                    Text("Arrivo")
                }
                ForEach(packagesList) { pkg in
                    HStack{
                        Text(pkg.title)
                        Spacer()
                        Text(pkg.date, style: .date)
                    }
                }
                .listStyle(.inset)
            }
            .padding()
            .frame(maxWidth: 345)
            .foregroundStyle(.white)
            .background(Color.white.opacity(0.05))
            .cornerRadius(20)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
            .padding(.horizontal)
            .padding(.top, 80)
           

            Button("Add package") {
                showingPopover = true
            }
            
            .frame( maxWidth: 345, maxHeight: 40)
            .foregroundColor(.white)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [Color(hex:"#1A332F"), Color(hex:"#2D5650")]),
                    startPoint: .bottomTrailing,
                    endPoint: .topLeading
                )
            )
            .cornerRadius(30)
            .fontWeight(.medium)//testo in maiuscolo
            .padding(.top, 20)
            Spacer()
            .popover(isPresented: $showingPopover) {
                VStack(alignment: .leading, spacing: 12) {
                    TextField("Titolo", text: $packageTitle)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                        

                    SingleDaySelectionView(selectedDate: $selectedDate)

                    HStack {
                        Spacer()
                        Button(action: {
                            if let date = selectedDate, !packageTitle.isEmpty {
                                let newPackage = Package(title: packageTitle, date: date)
                                packagesList.append(newPackage)
                                packageTitle = ""
                                selectedDate = nil
                                showingPopover = false
                            }
                        }) {
                            Text("Conferma")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 10)
                                .background(
                                    Capsule()
                                        .fill(Color.accentColor)
                                        .shadow(color: .black.opacity(0.15), radius: 4, x: 0, y: 2)
                                )
                        }
                    }
                    .presentationBackground(.ultraThinMaterial)
                }
                .padding()
                .frame(width: 300)
                
                
            }
        }
        .frame(maxWidth: .infinity)
        .navigationBarBackButtonHidden(true)
        .modifier(BackButtonModifier())
        .modifier(BackgroundViewModifier())
    }
}

#Preview {
    PackagesView()
}

