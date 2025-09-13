//
//  GuestsView.swift
//  CX-PLACE
//
//  Created by Federico Gambini on 13/05/25.
//

import SwiftUI

enum CalendarMode: Identifiable {
    case single, multiple

    var id: Int {
        switch self {
        case .single: return 1
        case .multiple: return 2
        }
    }
}

struct GuestsView: View {
    @State private var name: String = ""
    @State private var surname: String = ""
    @State private var email: String = ""
    @State private var selectedDate: Date? = nil
    @State private var selectedRangeStart: Date?
    @State private var selectedRangeEnd: Date?
    @State private var activeSelection: CalendarMode? = nil
    @State private var previousSelection: CalendarMode? = nil
    @State private var openPopover: Bool = false

    var body: some View {
        VStack {
            VStack{
                
                TextField("Nome", text: $name)
                    .padding(.bottom, 16)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(Color.gray.opacity(0.5)),
                        alignment: .bottom)
                    .padding(.bottom, 24)
                    .colorInvert()
                TextField("Cognome", text: $surname)
                    .padding(.bottom, 16)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(Color.gray.opacity(0.5)),
                        alignment: .bottom)
                    .padding(.bottom, 24)
                    .colorInvert()
                TextField("Email", text: $email)
                    .padding(.bottom, 16)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(Color.gray.opacity(0.5)),
                        alignment: .bottom)
                    .padding(.bottom, 24)
                    .colorInvert()
                
                
                if let date = selectedDate,
                   selectedRangeStart == nil,
                   selectedRangeEnd == nil {
                    Text("Selected date: \(date.formatted(date: .long, time: .omitted))")
                        .font(.headline)
                        .foregroundColor(.white)
                    Button("Modifica data") {
                        selectedDate = nil
                    }
                } else if let rangeStart = selectedRangeStart,
                          let rangeEnd = selectedRangeEnd {
                    Text("Selected range: from \(rangeStart.formatted(date: .long, time: .omitted)) to \(rangeEnd.formatted(date: .long, time: .omitted))")
                        .font(.headline)
                        .foregroundColor(.white)
                    Button("Modifica data") {
                        selectedRangeStart = nil
                        selectedRangeEnd = nil
                    }
                } else {
                    Button("Seleziona un solo giorno") {
                        previousSelection = activeSelection
                        activeSelection = .single
                    }
                    
                    Button("Seleziona un intervallo") {
                        previousSelection = activeSelection
                        activeSelection = .multiple
                    }
                }
                
                Button("Conferma") {
                }
                .frame(maxWidth: 345, maxHeight: 40)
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
                Spacer()
                
            }
            .frame(maxWidth: 345)
            .padding(.top, 80)
        }
        .frame(maxWidth: .infinity)
        .navigationBarBackButtonHidden(true)
        .modifier(BackButtonModifier())
        .modifier(BackgroundViewModifier())
        .popover(item: $activeSelection) { mode in
            Group {
                switch mode {
                case .single:
                    SingleDaySelectionView(selectedDate: $selectedDate)
                        .onDisappear {
                            handlePopoverDismiss()
                        }
                case .multiple:
                    MultipleDaySelectionView(selectedRangeStart: $selectedRangeStart, selectedRangeEnd: $selectedRangeEnd)
                        .onDisappear {
                            handlePopoverDismiss()
                        }
                }
            }
        }
    }

    private func handlePopoverDismiss() {
        guard let active = activeSelection else { return }

        switch active {
        case .single:
            // If mode changed to single, clear range
            if previousSelection != .single {
                selectedRangeStart = nil
                selectedRangeEnd = nil
            }
        case .multiple:
            // If mode changed to multiple, clear single date
            if previousSelection != .multiple {
                selectedDate = nil
            }
        }

        previousSelection = nil
    }
}


#Preview {
    GuestsView()
}
