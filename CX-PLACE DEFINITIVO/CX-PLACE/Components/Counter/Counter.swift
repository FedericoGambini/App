//
//  Counter.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 23/07/25.
//

import SwiftUI
import MijickCamera


struct Counter: View {
    @ObservedObject var counterFormModel = CounterFormModel()
    @State var isCameraPresented = false
    @State var counterNumber : String = ""
    @State var counterValue : String = ""
    //@State var counterNote : String = ""
    @State private var capturedImage: UIImage?  // serve per recuperare l'immagine di camera view
    @State private var showCounterNumberAlert: Bool = false
    @State private var showValueNumberAlert: Bool = false
    //@Binding var ElectricityList: [ElectricityModel]
    var ElectricityList: Binding<[ElectricityModel]>? = nil
    var currentPage: Binding<Int>? = nil
    
    var body: some View {
        
        VStack{
            if let capturedImage = capturedImage {
                Image(uiImage: capturedImage)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 200)
                    .cornerRadius(20)
                
            } else {
                ZStack{
                    Rectangle()
                        .fill(Color.yellow)
                        .frame(width: 300, height: 200)
                        .cornerRadius(20)
                        .padding()
                    Image(systemName: "photo.fill")
                        .foregroundStyle(Color.blue)
                }
               
            }
                
            
            
            
            Button {  // bottone per aprire la camera
                isCameraPresented = true
            } label: {
                Text("Apri Camera")
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
            
            VStack{
                
                
                TextField("Numero Contatore", text: $counterNumber)
                    .padding(.bottom, 16)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(Color.black),
                        alignment: .bottom)
                    .padding()
                
                if showCounterNumberAlert {
                   Text ("Numero Contatore Obbligatorio")
                }
                
                TextField("Valore", text: $counterValue)
                    .padding(.bottom, 16)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(Color.black),
                        alignment: .bottom)
                    .padding()
                
                if showValueNumberAlert{
                    Text("Valore Obbligatorio")
                }
                
                
                
                /*TextField("Note", text: $counterNote)
                    .padding(.bottom, 16)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(Color.black),
                        alignment: .bottom)
                    .padding()*/
                
                
            }
            
            Button {
                
                if counterNumber.isEmpty && counterValue.isEmpty{
                    showCounterNumberAlert = true
                    showValueNumberAlert = true
                    
                }else if counterNumber.isEmpty{
                    showCounterNumberAlert = true
                    
                }else if counterValue.isEmpty{
                    showValueNumberAlert = true
                    
                }else{
                    print(counterNumber, counterValue)  //quello che il bottone fa effettivamente
                    let electricity = ElectricityModel(Contatore: counterNumber, Consumo: counterValue) //con questa riga creiamo una nuova istanza di Electricity e la data viene presa automaticamente
                     
                    ElectricityList?.wrappedValue.append(electricity) //Questo lo fa vedere in ElectricityView
                    //Quì richiameremo la funzione che invia al database la lettura electricity
                    
                    currentPage?.wrappedValue += 1
                    
                }
                
            } label: {
                Text("Concludi lettura")
                    .frame( maxWidth: .infinity, maxHeight: 40)
                    .foregroundColor(.white)
                    .background(Color(hex:"#58BBA2"))
                    .cornerRadius(30)
                    .fontWeight(.medium)  //testo in maiuscolo
            }
            .padding(40)
            Spacer()
            
            
        }
        .fullScreenCover(isPresented: $isCameraPresented) {
            CameraView(capturedImage: $capturedImage, isPresented: $isCameraPresented)  // viene scritto qui in fondo perchè è come un elemento che quando clicco il bottone sale coprendo tutta la pagina  //fa si che la foto scatata poi vada nel rettangolo giallo
        }
    }
}


