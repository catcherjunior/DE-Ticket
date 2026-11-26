import SwiftUI

struct SetupView: View {
    @State private var startDate: Date = {
        var c = DateComponents()
        c.day = 1; c.month = 10; c.year = 2026; c.hour = 0; c.minute = 0
        return Calendar.current.date(from: c) ?? Date()
    }()

    @State private var endDate: Date = {
        var c = DateComponents()
        c.day = 1; c.month = 11; c.year = 2026; c.hour = 3; c.minute = 0
        return Calendar.current.date(from: c) ?? Date()
    }()

    @State private var launched = false

    var body: some View {
        if launched {
            TicketView(startDate: startDate, endDate: endDate)
        } else {
            NavigationView {
                Form {
                    Section(header: Text("Startdatum")) {
                        DatePicker("", selection: $startDate, displayedComponents: [.date, .hourAndMinute])
                            .datePickerStyle(.graphical)
                            .environment(\.locale, Locale(identifier: "de_DE"))
                    }
                    Section(header: Text("Enddatum")) {
                        DatePicker("", selection: $endDate, displayedComponents: [.date, .hourAndMinute])
                            .datePickerStyle(.graphical)
                            .environment(\.locale, Locale(identifier: "de_DE"))
                    }
                    Section {
                        Button("Ticket öffnen") {
                            launched = true
                        }
                        .frame(maxWidth: .infinity, alignment: .center)
                        .foregroundColor(.white)
                        .listRowBackground(Color.black)
                    }
                }
                .navigationTitle("TicketPlus+")
            }
        }
    }
}
