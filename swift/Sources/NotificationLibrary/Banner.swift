import SwiftUI

/// A wide band across a window, in orange and black caution stripes, its
/// words on a dark pill in the middle: something is going on that the user
/// must know before they act (another program is working on the same file,
/// say).
///
/// Put it under a window's toolbar, in an `if`, so it takes no room while
/// there is nothing to say:
///
/// ```swift
/// if let warning { Banner(warning) }
/// ```
public struct Banner: View {
    let text: String

    /// A banner saying `text`; a line break starts a second line.
    public init(_ text: String) {
        self.text = text
    }

    public var body: some View {
        Text(text)
            .font(.system(size: 17, weight: .bold))
            .foregroundStyle(.white)
            .multilineTextAlignment(.center)
            .padding(.vertical, 8)
            .padding(.horizontal, 22)
            .background(Palette.pill, in: .rect(cornerRadius: 10))
            .overlay {
                RoundedRectangle(cornerRadius: 10).strokeBorder(Palette.orange, lineWidth: 2)
            }
            .padding(.vertical, 14)
            .padding(.horizontal, 16)
            .frame(maxWidth: .infinity)
            .background { Stripes(Palette.orange, Palette.black, period: 44) }
    }
}
