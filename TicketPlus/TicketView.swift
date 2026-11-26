import SwiftUI

struct TicketView: View {
    let startDate: Date
    let endDate: Date

    var dateString: String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "de_DE")
        f.dateFormat = "dd.MM.yyyy, HH:mm 'Uhr'"
        return "\(f.string(from: startDate)) -\n\(f.string(from: endDate))"
    }

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {

                    // sliding logo banner
                    ZStack(alignment: .trailing) {
                        Color(white: 0.88)
                            .frame(height: 56)

                        SlidingLogoView()
                            .frame(height: 56)

                        Text("90")
                            .font(.system(size: 17, weight: .bold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color(red: 0.33, green: 0.47, blue: 0.78))
                            .cornerRadius(6)
                            .padding(.trailing, 12)
                    }

                    VStack(alignment: .leading, spacing: 14) {
                        Text("ID: 2121645106")
                            .font(.system(size: 17, weight: .regular))
                            .padding(.top, 20)

                        Text(dateString)
                            .font(.system(size: 22, weight: .bold))
                            .lineSpacing(4)

                        Text("Deutschland")
                            .font(.system(size: 17, weight: .regular))

                        QRPlaceholderView()
                            .frame(width: 220, height: 220)
                            .padding(.top, 8)
                            .padding(.bottom, 8)
                            .frame(maxWidth: .infinity, alignment: .center)

                        Divider()

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Identifikation mit:")
                                .font(.system(size: 16, weight: .semibold))
                            Text("Amtlicher Lichtbildausweis")
                                .font(.system(size: 16))
                            Text("Leon Rhein")
                                .font(.system(size: 16))
                            Text("01.08.2009")
                                .font(.system(size: 16))
                        }
                        .padding(.bottom, 32)
                    }
                    .padding(.horizontal, 20)
                }
            }
            .background(Color.white)
            .navigationTitle("TicketPlus+")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(leading: Button(action: {}) {
                Image(systemName: "chevron.left")
                    .foregroundColor(.white)
            })
            .toolbarBackground(Color.black, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}
