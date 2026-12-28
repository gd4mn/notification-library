import SwiftUI

/// Diagonal stripes of two colours, running from bottom left to top right,
/// as the Java library's CSS gradients draw them. Used behind the Banner, the
/// busy Notice and the TestingSign; an app may use it too.
public struct Stripes: View {
    let first: Color
    let second: Color
    let period: CGFloat

    /// Stripes of `first` and `second`, in equal widths. `period` is how far
    /// one pair of stripes repeats along a horizontal line, in points.
    public init(_ first: Color, _ second: Color, period: CGFloat) {
        self.first = first
        self.second = second
        self.period = period
    }

    public var body: some View {
        Canvas { context, size in
            // Keep the slanted bands inside the view: a Canvas may draw
            // past its edges otherwise.
            let bounds = Path(CGRect(origin: .zero, size: size))
            context.clip(to: bounds)
            context.fill(bounds, with: .color(first))
            context.fill(Self.secondBands(in: size, period: period), with: .color(second))
        }
        // Stripes are decoration: VoiceOver skips them.
        .accessibilityHidden(true)
    }

    /// The bands of the second colour that cover `size`: where x + y, modulo
    /// `period`, lies in the second half.
    nonisolated static func secondBands(in size: CGSize, period: CGFloat) -> Path {
        var path = Path()
        guard period > 0 else { return path }
        let height = size.height
        var start = period / 2
        while start - height < size.width {
            let end = start + period / 2
            // The band between the lines x + y = start and x + y = end.
            path.addLines([
                CGPoint(x: start, y: 0),
                CGPoint(x: end, y: 0),
                CGPoint(x: end - height, y: height),
                CGPoint(x: start - height, y: height),
            ])
            path.closeSubpath()
            start += period
        }
        return path
    }
}

/// The library's colours, the same as the Java library's stylesheet.
enum Palette {
    static let orange = Color(hex: 0xF08C00)
    static let black = Color(hex: 0x1C1C1C)
    static let pill = Color(hex: 0x141414).opacity(0.88)
    static let green = Color(hex: 0x2B8A3E)
    static let mustard = Color(hex: 0xD4AF37)
    static let red = Color(hex: 0xE0201B)
    static let darkRed = Color(hex: 0xA8120E)
}

extension Color {
    /// A colour from a hex number such as 0xF08C00.
    init(hex: UInt32) {
        self.init(red: Double(hex >> 16 & 0xFF) / 255,
                  green: Double(hex >> 8 & 0xFF) / 255,
                  blue: Double(hex & 0xFF) / 255)
    }
}
