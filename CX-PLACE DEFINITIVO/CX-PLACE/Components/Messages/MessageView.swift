//
//  MessageView.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 20/06/25.
//

import SwiftUI

struct MessageView: View {
    let message: MessageModel //abbiamo chiamato MessageModel -> message
    var body: some View {
        VStack{
            HStack{
                Text(message.title)
                Spacer()
                Text("6/06/2025")
            }
            Text(message.content)
            
        }
        .padding(10)
        .frame(width: 345, height: 100)
        
        .background(message.isRead ? Color.red : Color.blue) // ? -> forma accorciata di if. Se il colore è letto è rosso, altrimenti è blu
        .cornerRadius(10)
    }
}

