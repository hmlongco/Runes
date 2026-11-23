import SwiftUI
import Testing
@testable import Runes

struct SceneGeometryLayoutIdiomTests {
    private func idiom(
        _ idiom: UIUserInterfaceIdiom,
        _ horizontal: UserInterfaceSizeClass?,
        _ vertical: UserInterfaceSizeClass?,
        divided: Bool = false
    ) -> UIUserInterfaceIdiom {
        SceneGeometry.layoutIdiom(for: idiom, horizontalSizeClass: horizontal, verticalSizeClass: vertical, isDivided: divided)
    }

    @Test func closedDuoIsPhone() {
        #expect(idiom(.phone, .compact, .regular) == .phone)
    }

    @Test func duoInOneHalfIsPhone() {
        #expect(idiom(.phone, .compact, .regular) == .phone)
    }

    @Test func openedDuoIsPad() {
        #expect(idiom(.phone, .regular, .regular) == .pad)
    }

    @Test func dividedDuoIsPad() {
        #expect(idiom(.phone, .regular, .regular, divided: true) == .pad)
        #expect(idiom(.phone, .compact, .regular, divided: true) == .pad)
    }

    @Test func largePhoneInLandscapeIsPhone() {
        #expect(idiom(.phone, .regular, .compact) == .phone)
    }

    @Test func fullScreenPadIsPad() {
        #expect(idiom(.pad, .regular, .regular) == .pad)
    }

    @Test func narrowPadSceneIsPhone() {
        #expect(idiom(.pad, .compact, .regular) == .phone)
    }

    @Test func unknownSizeClassesReturnTheDeviceIdiom() {
        #expect(idiom(.phone, nil, nil) == .phone)
        #expect(idiom(.pad, nil, nil) == .pad)
        #expect(idiom(.pad, .regular, nil) == .pad)
    }

    @Test func otherIdiomsAreReturnedAsIs() {
        for other: UIUserInterfaceIdiom in [.unspecified, .tv, .carPlay, .mac, .vision] {
            #expect(idiom(other, .regular, .regular) == other)
            #expect(idiom(other, .compact, .compact, divided: true) == other)
        }
    }

    @Test func layoutIdiomFollowsTheGeometry() {
        let geometry = SceneGeometry()
        geometry.idiom = .phone
        geometry.horizontalSizeClass = .compact
        geometry.verticalSizeClass = .regular
        #expect(geometry.layoutIdiom == .phone)

        geometry.horizontalSizeClass = .regular
        #expect(geometry.layoutIdiom == .pad)

        geometry.horizontalSizeClass = .compact
        geometry.sizes = [CGSize(width: 380, height: 600), CGSize(width: 380, height: 600)]
        #expect(geometry.layoutIdiom == .pad)
    }

    @Test func idiomsDescribeThemselves() {
        #expect(UIUserInterfaceIdiom.unspecified.debugDescription == "unspecified")
        #expect(UIUserInterfaceIdiom.phone.debugDescription == "phone")
        #expect(UIUserInterfaceIdiom.pad.debugDescription == "pad")
        #expect(UIUserInterfaceIdiom.tv.debugDescription == "tv")
        #expect(UIUserInterfaceIdiom.carPlay.debugDescription == "carPlay")
        #expect(UIUserInterfaceIdiom.mac.debugDescription == "mac")
        #expect(UIUserInterfaceIdiom.vision.debugDescription == "vision")
        #expect(String(reflecting: UIUserInterfaceIdiom.pad) == "pad")
    }
}
