//
//  TabBar.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 02/05/25.
//

import SwiftUI
/*enum TabSelection {
    case dashboard
    case central
    case profile
} */

struct TabBar: View {
    @State private var selectedTab: TabSelection = .central
    var body: some View {
        Spacer()
        HStack {
            // DASHBOARD BUTTON - cambia icona se selezionato
            Button(action: {
                selectedTab = .dashboard
            }) {
                Image(systemName: selectedTab == .dashboard ? "square.grid.2x2.fill" : "square.grid.2x2")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 26, height: 26)
                    .foregroundColor(Color(hex: "#58BBA2"))
            }
            .padding(.trailing, 50)
            
            // CENTRAL CX BUTTON
            Button(action: {
                selectedTab = .central
            }) {
                ZStack {
                    Circle()
                        .fill(selectedTab == .central ? Color(hex: "#58BBA2") : Color(hex: "#002A26"))
                        .frame(width: 100, height: 100)
                        .overlay(
                            Circle()
                                .stroke(selectedTab == .central ? Color(hex: "#002A26") : Color(hex: "#14544D"), lineWidth: 6)
                        )
                    
                    Image("CXLogo_White_Green")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 65, height: 65)
                        .colorMultiply(selectedTab == .central ? Color(hex: "#002A26") : .white)
                }
            }
            .offset(y: -20)
            
            // PROFILE BUTTON
            Button(action: {
                selectedTab = .profile
            }) {
                Image(systemName: selectedTab == .profile ? "person.fill" : "person")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 26, height: 26)
                    .foregroundColor(Color(hex: "#58BBA2"))
            }
            .padding(.leading, 50)
        }
        .frame(width: 402, height: 80)
        .background(Color(hex: "#002A26"))
    }
}

#Preview {
    TabBar()
}
