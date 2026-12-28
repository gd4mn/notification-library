import SwiftUI

/// A notice for a status bar, aligned right so that a longer one grows to the
/// left, and coloured by its ``Kind``. Bold, so it can be read at a glance.
///
/// It fills the width it is given (a third of the status bar, say), and the
/// colour fills that width.
public struct Notice: View {

    /// How a notice looks.
    public enum Kind: CaseIterable, Sendable {
        /// Just the words, as the status bar's other text.
        case plain
        /// Orange, in black: something to mind, not an error.
        case caution
        /// Green, in white: all is well.
        case good
        /// Black and mustard caution tape, in white: work is going on that
        /// must not be interrupted.
        case busy
    }

    let text: String
    let kind: Kind

    /// A notice saying `text`, looking as `kind` says. An empty text with
    /// `.plain` shows nothing.
    public init(_ text: String, kind: Kind = .plain) {
        self.text = text
        self.kind = kind
    }

    public var body: some View {
        Text(text)
            .bold()
            .foregroundStyle(foreground)
            // Readable on the mustard, as in the Java library.
            .shadow(color: kind == .busy ? .black : .clear, radius: 1.5)
            .lineLimit(1)
            .padding(.horizontal, kind == .plain ? 0 : 8)
            .padding(.vertical, kind == .plain ? 0 : 2)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .trailing)
            .background { background }
    }

    private var foreground: Color {
        switch kind {
        case .plain: .primary
        case .caution: .black
        case .good, .busy: .white
        }
    }

    @ViewBuilder private var background: some View {
        switch kind {
        case .plain: Color.clear
        case .caution: Palette.orange
        case .good: Palette.green
        case .busy: Stripes(Palette.mustard, Palette.black, period: 28)
        }
    }
}
