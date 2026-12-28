import SwiftUI
import Testing
@testable import NotificationLibrary

struct TestingSignTests {

    @Test("--claudette among the arguments asks for the sign")
    func argument() {
        #expect(TestingSign.isRequested(arguments: ["/App", "--claudette"], defaultsValue: false))
    }

    @Test("The app's own defaults key asks for the sign")
    func defaultsKey() {
        #expect(TestingSign.isRequested(arguments: ["/App"], defaultsValue: true))
    }

    @Test("Without either, no sign")
    func neither() {
        #expect(!TestingSign.isRequested(arguments: ["/App", "--claudettes", "claudette"], defaultsValue: false))
    }
}

struct StripesTests {

    @Test("The second colour's bands repeat every period, starting half a period in")
    func bands() {
        let path = Stripes.secondBands(in: CGSize(width: 100, height: 10), period: 20)
        // Along the top edge: first colour from 0 to 10, second from 10 to 20.
        #expect(!path.contains(CGPoint(x: 5, y: 0.5)))
        #expect(path.contains(CGPoint(x: 15, y: 0.5)))
        #expect(!path.contains(CGPoint(x: 25, y: 0.5)))
        #expect(path.contains(CGPoint(x: 95, y: 0.5)))
        // One row down the stripes shift left: x + y stays the same.
        #expect(path.contains(CGPoint(x: 6.5, y: 8.5)))
    }

    @Test("A zero period draws no bands, rather than looping forever")
    func zeroPeriod() {
        #expect(Stripes.secondBands(in: CGSize(width: 10, height: 10), period: 0).isEmpty)
    }
}
