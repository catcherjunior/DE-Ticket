import SwiftUI

struct QRPlaceholderView: View {
    let grid = 20
    @State private var cells: [[Bool]] = []

    var body: some View {
        Canvas { ctx, size in
            let cell = size.width / CGFloat(grid)
            for r in 0..<grid {
                for c in 0..<grid {
                    guard cells.count > r, cells[r].count > c else { continue }
                    if cells[r][c] {
                        let rect = CGRect(x: CGFloat(c)*cell, y: CGFloat(r)*cell,
                                         width: cell, height: cell)
                        ctx.fill(Path(rect), with: .color(.black))
                    }
                }
            }
            drawFinder(ctx: ctx, size: size, cell: cell, row: 0, col: 0)
            drawFinder(ctx: ctx, size: size, cell: cell, row: 0, col: grid-7)
            drawFinder(ctx: ctx, size: size, cell: cell, row: grid-7, col: 0)
        }
        .onAppear {
            var g = [[Bool]]()
            for _ in 0..<grid {
                g.append((0..<grid).map { _ in Bool.random() })
            }
            cells = g
        }
        .background(Color.white)
        .border(Color.black, width: 1)
    }

    func drawFinder(ctx: GraphicsContext, size: CGSize, cell: CGFloat, row: Int, col: Int) {
        var c = ctx
        let x = CGFloat(col) * cell
        let y = CGFloat(row) * cell
        c.fill(Path(CGRect(x: x, y: y, width: cell*7, height: cell*7)), with: .color(.black))
        c.fill(Path(CGRect(x: x+cell, y: y+cell, width: cell*5, height: cell*5)), with: .color(.white))
        c.fill(Path(CGRect(x: x+cell*2, y: y+cell*2, width: cell*3, height: cell*3)), with: .color(.black))
    }
}
