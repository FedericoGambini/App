//
//  ServicesView.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 17/04/25.
//

import SwiftUI

struct ServicesView: View {
    let services: [Service] = [
        Service(title: "Laundry", iconName: "bouble", link: URL(string: "https://www.nike.com")),
        Service(title: "Guests", iconName: "guest", destination: AnyView(GuestsView())),
        Service(title: "Packages", iconName: "box", destination: AnyView(PackagesView())),
        Service(title: "Electricity", iconName: "flash", destination: AnyView(ElectricityView())),
        Service(title: "Bar", iconName: "tea", link: URL(string: "https://www.adidas.com")),
        Service(title: "Issues", iconName: "tool", destination: AnyView(IssuesView()))
    ]
    
    let columns = [
        GridItem(.flexible(), spacing: 16),  //spaceing tra colonne 
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        
        NavigationView {
            ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {  //spaceing tra righe
                
                    ForEach(services) { service in
                        if service.title == "Laundry" || service.title == "Bar" {
                            if let link = service.link {
                                Link(destination: link) {
                                    VStack {
                                        Image(service.iconName)
                                            .resizable()
                                            .aspectRatio(nil, contentMode: .fit)
                                            .frame(height: 40)
                                    }
                                    .frame(maxWidth: .infinity, minHeight: 112)
                                    .background(
                                        LinearGradient(
                                            gradient: Gradient(colors: [Color(hex:"#1A332F"), Color(hex:"#2D5650")]),
                                            startPoint: .bottomTrailing,
                                            endPoint: .topLeading
                                        )
                                    )
                                    .cornerRadius(18)
                                }
                            } else {
                                // Se vuoi puoi mostrare una vista alternativa
                                EmptyView()
                            }
                        } else {
                            NavigationLink(destination: service.destination) {
                                VStack {
                                    Image(service.iconName)
                                        .resizable()
                                        .aspectRatio(nil, contentMode: .fit)
                                        .frame(height: 40)
                                }
                                .frame(maxWidth: .infinity, minHeight: 112)
                                .background(
                                    LinearGradient(
                                        gradient: Gradient(colors: [Color(hex:"#1A332F"), Color(hex:"#2D5650")]),
                                        startPoint: .bottomTrailing,
                                        endPoint: .topLeading
                                    )
                                )
                                .cornerRadius(18)
                            }
                        }
                    }
                }
                
            }
            .padding(.top, 64)
            .padding(.horizontal, 24)
            .modifier(BackgroundViewModifier())
        }
    }

}

    /*@ViewBuilder
    func destinationView(for type: ServiceType) -> some View {
        switch type {
        case .laundry:
            Text("Link laundry")
        case .guests:
            GuestsView()
        case .packages:
            PackagesView()
        case .electricity:
            ElectricityView()
        case .bar:
            Text("Link Bar")
        case .issues:
            IssuesView()
        }
    }*/



#Preview {
    ServicesView()
}


