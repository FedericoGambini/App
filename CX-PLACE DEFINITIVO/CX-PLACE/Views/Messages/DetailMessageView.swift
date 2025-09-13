//
//  DetailmessageView.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 20/06/25.
//

import SwiftUI

struct DetailMessageView: View {
    @Binding var message: MessageModel // @Binding vuol dire che io poso cambiare la variabile a cui è associato di un'altra view (i cambiamenti che faccio qui, si vedono anche dall'altra parte)
    var body: some View {
        VStack {
            VStack {
                HStack {
                    Text(message.title)
                        .font(.headline)
                    Spacer()
                    Text("6/06/2025")
                }
                Text(message.content)
                    .font(.body)
            }
            .frame(maxWidth: 345)
            .foregroundColor(.white)
            .onAppear { // .onAppear significa che quando appare la view fai questo dentro alle graffe
                if !message.isRead {
                    message.isRead = true
                }
            }
        }
        .ignoresSafeArea(edges: .all)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .navigationBarBackButtonHidden(true)
        .modifier(BackgroundViewModifier())
        .modifier(BackButtonModifier())
        .padding(.bottom, 24)
    }
        
}

struct StatefulPreviewWrapper<Value, Content: View>: View {
    @State private var value: Value
    private var content: (Binding<Value>) -> Content

    init(_ initialValue: Value, content: @escaping (Binding<Value>) -> Content) {
        self._value = State(initialValue: initialValue)
        self.content = content
    }

    var body: some View {
        content($value)
    }
}

#Preview{
    StatefulPreviewWrapper(MessageModel(
            id: UUID(),
            title: "Aggiornamento",
            content: "Abbiamo aggiornato i termini di servizio.",
            isRead: false,
            isPersonal: false
        )) { binding in
            DetailMessageView(message: binding)
        }
}

