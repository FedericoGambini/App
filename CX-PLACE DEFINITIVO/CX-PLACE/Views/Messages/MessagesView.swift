//
//  MessagesView.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 20/06/25.
//

import SwiftUI

struct MessagesView: View {
    
    
    @State private var messages: [MessageModel] = [
        MessageModel(id: UUID(), title: "Benvenuto", content: "Grazie per esserti registrato!", isRead: false, isPersonal: true),
        MessageModel(id: UUID(), title: "Aggiornamento", content: "Abbiamo aggiornato i termini di servizio.", isRead: false, isPersonal: false),
        MessageModel(id: UUID(), title: "Promozione", content: "Scopri le nostre nuove offerte!", isRead: false, isPersonal: true),
        MessageModel(id: UUID(), title: "Notifica", content: "Hai un nuovo messaggio.", isRead: false, isPersonal: false)
    ]
    
    @State private var selectedTab: Int = 0

    
    init(){

        UISegmentedControl.appearance().selectedSegmentTintColor = UIColor(Color(hex:"#2D5650"))  // modifica il colore box Generali/Personali
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor.white], for: .selected)
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor.white], for: .normal)

    }


    var body: some View {
        NavigationView {
            ZStack {
                Color(red: 11/255, green: 26/255, blue: 24/255)
                Image("flusso")
                    .resizable()
                    .scaledToFit()
                    .offset(y: 168)

                LinearGradient(
                    gradient: Gradient(colors: [Color.clear, Color(red: 11/255, green: 26/255, blue: 24/255)]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 100)
                .offset(y: 268)
                VStack{
                    Picker("", selection: $selectedTab) {
                        Text("Generali").tag(0)
                        Text("Personali").tag(1)
                    }
                    .pickerStyle(SegmentedPickerStyle())
                    ScrollView {
                        VStack(spacing: 12) {
                            
                            let filteredMessages = messages.filter { message in
                                selectedTab == 1 ? message.isPersonal : !message.isPersonal // let filteredMessages è il nuovo array prodotto dal filtraggio dal nostro array di partenza (guarda tag(0) e tag(1))
                            }
                            
                            ForEach(filteredMessages.indices, id: \.self) { index in  // mettiamo direttamente filteredMessages che si tratta del nostro array filtrato
                                // id: \.self -> serve ad associare ad ogni elemento che stiamo creando, l'id di ogni singolo oggetto (se non lo mettessimo perderebbe l'id dell'oggetto(il singolo messaggio))
                                NavigationLink(destination: DetailMessageView(message: binding(for: filteredMessages[index]))) {
                                    MessageView(message: filteredMessages[index])
                                }
                                .navigationBarTitleDisplayMode(.inline)
                                .buttonStyle(.plain)
                            }
                        }
                        .padding()
                    }
                }
                .frame(maxWidth: 345)
            }
            
        }
        .padding(.top, 24)
        .modifier(BackgroundViewModifier())
    }
    
    
    func binding(for message: MessageModel) -> Binding<MessageModel> {
        guard let index = messages.firstIndex(where: { $0.id == message.id }) else {
            fatalError("Messaggio non trovato")
        }
        return $messages[index]
    }
}

#Preview {
    MessagesView()
}
