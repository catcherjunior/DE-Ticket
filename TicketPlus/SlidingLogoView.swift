import SwiftUI

struct SlidingLogoView: View {
    @State private var offset: CGFloat = -180

    var body: some View {
        GeometryReader { geo in
            LogoView()
                .offset(x: offset)
                .onAppear {
                    let total = geo.size.width + 180
                    withAnimation(
                        .linear(duration: 4.0)
                        .repeatForever(autoreverses: false)
                    ) {
                        offset = total
                    }
                }
        }
        .clipped()
    }
}

struct LogoView: View {
    var body: some View {
        HStack(spacing: 8) {
            ZStack {
                Triangle()
                    .fill(Color(red: 0.93, green: 0.44, blue: 0.13))
                    .frame(width: 28, height: 28)
                    .rotationEffect(.degrees(180))
                    .offset(x: -5, y: 3)

                Triangle()
                    .fill(Color(red: 0.75, green: 0.13, blue: 0.13))
                    .frame(width: 22, height: 22)
                    .offset(x: 4, y: -2)
            }
            .frame(width: 36, height: 36)

            VStack(alignment: .leading, spacing: 1) {
                Text("STADTWERKE")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(.black)
                Text("Greifswald")
                    .font(.system(size: 11, weight: .regular))
                    .foregroundColor(.gray)
            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(Color(white: 0.88))
    }
}

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: rect.midX, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
            p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
            p.closeSubpath()
        }
    }
}
