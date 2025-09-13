//
//  ProfileView.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 05/05/25.
//

import SwiftUI

struct UserProfile: Identifiable {
    let id = UUID()
    var name: String
    var surname: String
    var email: String
    var phoneNumber: String
    var birthday: String
    var matricola: String
    var checkInDate: String
    var profileImageURL: URL
}

struct ProfileView: View {
    let user = UserProfile(
        name: "Giuseppe",
        surname: "Stella",
        email: "giuseppe@email.com",
        phoneNumber: "+39 123 456 789",
        birthday: "01/01/2000",
        matricola: "12345678",
        checkInDate: "24/05/2025",
        profileImageURL: URL(string: "https://via.placeholder.com/120")! // Puoi sostituire con una vera URL
    )
    @EnvironmentObject var userVM: UserViewModel

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                
                // Immagine profilo
                VStack {
                    AsyncImage(url: user.profileImageURL) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    } placeholder: {
                        Color.gray.opacity(0.3)
                    }
                    .frame(width: 120, height: 120)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.white.opacity(0.5), lineWidth: 2))
                    .shadow(radius: 5)
                    
                    Text("\(userVM.firstName) \(userVM.lastName)")
                        .font(.title2)
                        .fontWeight(.medium)
                        .foregroundColor(.white)
                        .padding(.top, 8)
                }

                // Card dati utente
                VStack(spacing: 16) {
                    profileField(title: "E-mail", value: userVM.email)
                    profileField(title: "Telefono", value: user.phoneNumber)
                    profileField(title: "Data di nascita", value: user.birthday)
                    profileField(title: "Matricola", value: user.matricola)
                    profileField(title: "Check-in", value: user.checkInDate)
                }
                .padding()
                .background(Color.white.opacity(0.05))
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
                .padding(.horizontal)

                // Pulsante logout
                Button(action: {
                    // Azione logout
                }) {
                    Text("Log Out")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .padding(.horizontal)
                .padding(.top, 16)
            }
            .padding(.top, 40)
            .padding(.bottom, 60)
        }
        .modifier(BackgroundViewModifier())
    }

    func profileField(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
            Text(value)
                .font(.body)
                .foregroundColor(.white)
            Divider().background(Color.white.opacity(0.1))
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(UserViewModel())
}
