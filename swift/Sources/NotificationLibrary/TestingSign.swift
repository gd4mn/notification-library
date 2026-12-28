import SwiftUI

/// The sign Claude's own test runs show, so the person at the computer knows
/// Claude is driving that window and keeps their hands off: red and darker
/// red stripes, a white siren at each end, and the words between. It asks for
/// little width and stretches to fill what it is given (a toolbar's empty
/// middle, say).
///
/// Show it when ``isRequested(defaultsKey:)`` says so:
///
/// ```swift
/// if TestingSign.isRequested(defaultsKey: "EditMarkTesting") { TestingSign() }
/// ```
public struct TestingSign: View {

    /// The launch argument that asks for the sign:
    /// `open MyApp.app --args --claudette`.
    nonisolated public static let argument = "--claudette"

    let words: String
    let tip: String?

    /// The sign saying `words`, with `tip` as its tooltip (none if nil).
    public init(_ words: String = "Claudette testing",
                tip: String? = "Claudette is testing this: hands off until this is gone") {
        self.words = words
        self.tip = tip
    }

    public var body: some View {
        HStack(spacing: 4) {
            Siren()
            Spacer(minLength: 0)
            Text(words)
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(.white)
                .shadow(color: .black.opacity(0.6), radius: 1.5, y: 1)
                .lineLimit(1)
                .fixedSize()
            Spacer(minLength: 0)
            Siren()
        }
        .padding(.vertical, 3)
        .padding(.horizontal, 6)
        .frame(minWidth: 150, maxWidth: .infinity)
        .background { Stripes(Palette.red, Palette.darkRed, period: 28) }
        .clipShape(.rect(cornerRadius: 5))
        .help(tip ?? "")
        .accessibilityElement(children: .combine)
    }

    /// Whether the sign was asked for: `--claudette` among the launch
    /// arguments, or the app's own `defaultsKey` set to true, for example
    /// `open MyApp.app --args -EditMarkTesting YES`. (A `-Key value` launch
    /// argument sets that key in `UserDefaults` for that run only.)
    public static func isRequested(defaultsKey: String? = nil) -> Bool {
        isRequested(arguments: CommandLine.arguments,
                    defaultsValue: defaultsKey.map { UserDefaults.standard.bool(forKey: $0) } ?? false)
    }

    /// The decision itself, apart from where its inputs come from.
    nonisolated static func isRequested(arguments: [String], defaultsValue: Bool) -> Bool {
        defaultsValue || arguments.contains(argument)
    }
}

/// Lucide's white siren (https://lucide.dev, ISC License), drawn on a 24-point
/// grid and scaled to `size`.
struct Siren: View {
    var size: CGFloat = 18

    var body: some View {
        Self.outline
            .applying(CGAffineTransform(scaleX: size / 24, y: size / 24))
            .stroke(.white, style: StrokeStyle(lineWidth: 2 * size / 24, lineCap: .round, lineJoin: .round))
            .frame(width: size, height: size)
            .accessibilityHidden(true)
    }

    /// The siren's lines, in Lucide's 24 × 24 grid.
    static let outline: Path = {
        var path = Path()
        // The dome: up from (7, 18), over a half circle, down to (17, 18).
        path.move(to: CGPoint(x: 7, y: 18))
        path.addLine(to: CGPoint(x: 7, y: 12))
        path.addArc(center: CGPoint(x: 12, y: 12), radius: 5,
                    startAngle: .degrees(180), endAngle: .degrees(360), clockwise: false)
        path.addLine(to: CGPoint(x: 17, y: 18))
        // The base: square at the top, rounded more at the bottom.
        path.addPath(UnevenRoundedRectangle(
            topLeadingRadius: 2, bottomLeadingRadius: 1,
            bottomTrailingRadius: 1, topTrailingRadius: 2, style: .circular
        ).path(in: CGRect(x: 5, y: 18, width: 14, height: 4)))
        // The light inside, and the rays around it.
        for (from, to) in [((12, 12), (12, 18)), ((21, 12), (22, 12)), ((18.5, 4.5), (18, 5)),
                           ((2, 12), (3, 12)), ((12, 2), (12, 3)), ((4.929, 4.929), (5.636, 5.636))] {
            path.move(to: CGPoint(x: from.0, y: from.1))
            path.addLine(to: CGPoint(x: to.0, y: to.1))
        }
        return path
    }()
}
