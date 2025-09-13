//
//  IssuesForm.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 23/07/25.
//

import SwiftUI


struct IssuesForm: View {
    var currentPage: Binding<Int>? = nil
    @State private var selectedCucina: Set<ProblemTypeModel> = []
    @State private var selectedBagno: Set<ProblemTypeModel> = []
    @State private var selectedSalotto: Set<ProblemTypeModel> = []

    @State var showCucina = false
    @State var showBagno = false
    @State var showSalotto = false

    @State var cucina = [
        ProblemTypeModel(name: "Luce"),
        ProblemTypeModel(name: "Gas"),
        ProblemTypeModel(name: "Frigo")
    ]

    @State var bagno = [
        ProblemTypeModel(name: "Lavatrice"),
        ProblemTypeModel(name: "Acqua"),
        ProblemTypeModel(name: "Doccino"),
        ProblemTypeModel(name: "Lavandino"),
        ProblemTypeModel(name: "Water")
    ]

    @State var salotto = [
        ProblemTypeModel(name: "Eco"),
        ProblemTypeModel(name: "Climatizzatore"),
        ProblemTypeModel(name: "Risparmio")
    ]

    var body: some View {
        VStack {
            ScrollView {
                VStack(spacing: 20) {
                    Text("Seleziona le opzioni per categoria:")
                        .foregroundColor(.white)
                        .font(.headline)
                        .padding(.top)

                    Group {
                        ToggleGroupButton(
                            title: "Cucina",
                            isExpanded: $showCucina,
                            items: $cucina,
                            selectedItems: $selectedCucina
                        )

                        ToggleGroupButton(
                            title: "Bagno",
                            isExpanded: $showBagno,
                            items: $bagno,
                            selectedItems: $selectedBagno
                        )

                        ToggleGroupButton(
                            title: "Salotto",
                            isExpanded: $showSalotto,
                            items: $salotto,
                            selectedItems: $selectedSalotto
                        )
                        
                    }
                    
                    Button {
                        print("Cucina selezionati: \(selectedCucina.map(\.name))")
                        print("Bagno selezionati: \(selectedBagno.map(\.name))")
                        print("Salotto selezionati: \(selectedSalotto.map(\.name))")
                        currentPage?.wrappedValue += 1
                    } label: {
                        Text("Conferma")
                            .padding()
                            .frame( maxWidth: .infinity, maxHeight: 40)
                            .foregroundColor(.white)
                            .background(
                                LinearGradient(
                                    gradient: Gradient(colors: [Color(hex:"#1A332F"), Color(hex:"#2D5650")]),
                                    startPoint: .bottomTrailing,
                                    endPoint: .topLeading
                                )
                            )
                            .cornerRadius(30)
                            .fontWeight(.medium)  //testo in maiuscolo
                            .padding(.top, 20)
                            .padding(.bottom, 50)
                    }

                    // Removed the original button from here
                }
                .frame(maxWidth: 345)
                .padding(.bottom, 100) // Make room for the bottom button
                .padding(.top, 80)
                
            }

            // Bottom sticky button
            VStack {
                
                
            }
            
        }
        .modifier(BackgroundViewModifier())
        //.ignoresSafeArea(edges: .bottom) // Optional: let it stretch under the button area
    }

}


#Preview {
    IssuesForm()
}
