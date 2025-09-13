//
//  TabBar2.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 05/05/25.
//


//BASE DI TUTTO (dopo la parte di onboarding)
import SwiftUI
enum TabSelection {
    case dashboard
    case central
    case profile
}

struct TabBarMenu: View {
    @State private var selectedTab: TabSelection = .central

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case .dashboard:
                    MessagesView()
                case .central:
                    ServicesView()
                case .profile:
                    ProfileView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            CustomTabBar(selectedTab: $selectedTab)
                .background(Color(hex: "#002A26"))
        }
        .ignoresSafeArea(edges: .bottom)
        .modifier(BackgroundViewModifier())
        
    }
}


// Struttura TabBar
struct CustomTabBar: View {
    @Binding var selectedTab: TabSelection
    
    var body: some View {
        HStack {
            // DASHBOARD
            Button {
                selectedTab = .dashboard
            } label: {
                Image(systemName: selectedTab == .dashboard ? "envelope.fill" : "envelope")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 26, height: 26)
                    .foregroundColor(Color(hex: "#58BBA2"))
            }
            .padding(.trailing, 50)
            .offset(y: -14)
            
            // CENTRAL
            Button {
                selectedTab = .central
            } label: {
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
            
            // PROFILE
            Button {
                selectedTab = .profile
            } label: {
                Image(systemName: selectedTab == .profile ? "person.fill" : "person")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 26, height: 26)
                    .foregroundColor(Color(hex: "#58BBA2"))
            }
            .padding(.leading, 50)
            .offset(y: -14)
        }
        .frame(width: 402, height: 102)
        .background(Color(hex: "#002A26"))
    }
}

#Preview {
    TabBarMenu()
        .environmentObject(UserViewModel())
        .environmentObject(AuthenticationViewModel())
}
