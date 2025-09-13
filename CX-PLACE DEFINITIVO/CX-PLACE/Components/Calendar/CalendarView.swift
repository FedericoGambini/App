/*import SwiftUI

enum CalendarMode: Identifiable {
    case single, multiple

    var id: Int {
        switch self {
        case .single: return 1
        case .multiple: return 2
        }
    }
}

struct CalendarSheetView: View {
    let mode: CalendarMode
    @State var selectedDate: Date? = nil //recuperiamo la data che abbiamo selezionato in SingleDaySelectionView, nel caso in cui l'utente non ha segnato nessuna data, gli assegnamo un valore nullo

    var body: some View {
        VStack {
            switch mode {
            case .single:
                SingleDaySelectionView(selectedDate: $selectedDate)
            case .multiple:
                MultipleDaySelectionView()
            }
        }
        .padding(.top, 32)
    }
}


struct CalendarView: View {
    @State private var selectedMode: CalendarMode?

    var body: some View {
        VStack(spacing: 20) {
            Button("Seleziona un solo giorno") {
                selectedMode = .single
            }

            Button("Seleziona un intervallo") {
                selectedMode = .multiple
            }
        }
        .padding()
        .sheet(item: $selectedMode) { mode in
            CalendarSheetView(mode: mode)
                .presentationDetents([.large]) // Half screen behavior
                .presentationDragIndicator(.visible)
        }
    }
}

#Preview {
    CalendarView()
}*/

