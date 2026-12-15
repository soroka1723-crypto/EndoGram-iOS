import SwiftUI

/// Короткий изогнутый хвост сообщения в стиле Telegram iOS.
///
/// Это чисто визуальная Shape: она не знает о сообщениях, аккаунтах
/// или сети и может использоваться любым экраном переписки.
struct TelegramBubbleTail: Shape {
    var outgoing: Bool

    func path(in rect: CGRect) -> Path {
        let w = rect.width
        let h = rect.height
        var path = Path()

        if outgoing {
            path.move(to: CGPoint(x: 0, y: 0))
            path.addCurve(
                to: CGPoint(x: w, y: h),
                control1: CGPoint(x: w * 0.62, y: h * 0.04),
                control2: CGPoint(x: w * 0.98, y: h * 0.38)
            )
            path.addCurve(
                to: CGPoint(x: w * 0.18, y: h * 0.78),
                control1: CGPoint(x: w * 0.82, y: h * 0.94),
                control2: CGPoint(x: w * 0.38, y: h * 0.84)
            )
        } else {
            path.move(to: CGPoint(x: w, y: 0))
            path.addCurve(
                to: CGPoint(x: 0, y: h),
                control1: CGPoint(x: w * 0.38, y: h * 0.04),
                control2: CGPoint(x: w * 0.02, y: h * 0.38)
            )
            path.addCurve(
                to: CGPoint(x: w * 0.82, y: h * 0.78),
                control1: CGPoint(x: w * 0.18, y: h * 0.94),
                control2: CGPoint(x: w * 0.62, y: h * 0.84)
            )
        }

        path.closeSubpath()
        return path
    }
}
