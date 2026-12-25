import UIKit
import XCTest
@testable import ScreenType

final class ScreenTypeTests: XCTestCase {
    /// Sizes from Apple's tech specs, kept apart from the library's own table so a typo there gets caught
    private struct Device {
        let name: String
        let points: CGSize
        let pixels: CGSize
        let scale: CGFloat
        let type: ScreenType
    }

    private static func device(_ name: String, _ width: CGFloat, _ height: CGFloat, _ pixelWidth: CGFloat,
                               _ pixelHeight: CGFloat, _ scale: CGFloat, _ type: ScreenType) -> Device {
        return Device(name: name, points: CGSize(width: width, height: height),
                      pixels: CGSize(width: pixelWidth, height: pixelHeight), scale: scale, type: type)
    }

    private let devices = [
        device("iPhone 4S", 320, 480, 640, 960, 2, .iPhone3_5),
        device("iPhone SE (1st generation)", 320, 568, 640, 1136, 2, .iPhone4_0),
        device("iPhone 8, SE (3rd generation)", 375, 667, 750, 1334, 2, .iPhone4_7),
        device("iPhone 13 mini", 375, 812, 1080, 2340, 3, .iPhone5_4),
        device("iPhone Duo, closed", 466, 678, 1398, 2034, 3, .iPhone5_4),
        device("iPhone 8 Plus", 414, 736, 1080, 1920, 3, .iPhone5_5),
        device("iPhone 8 Plus simulator", 414, 736, 1242, 2208, 3, .iPhone5_5),
        device("iPhone X, XS, 11 Pro", 375, 812, 1125, 2436, 3, .iPhone5_8),
        device("iPhone XR, 11", 414, 896, 828, 1792, 2, .iPhone6_1),
        device("iPhone 12, 13, 14", 390, 844, 1170, 2532, 3, .iPhone6_1),
        device("iPhone 14 Pro, 15, 16", 393, 852, 1179, 2556, 3, .iPhone6_1),
        device("iPhone 16 Pro, 17, 18 Pro", 402, 874, 1206, 2622, 3, .iPhone6_3),
        device("iPhone XS Max, 11 Pro Max", 414, 896, 1242, 2688, 3, .iPhone6_5),
        device("iPhone Air", 420, 912, 1260, 2736, 3, .iPhone6_5),
        device("iPhone 12 Pro Max, 14 Plus", 428, 926, 1284, 2778, 3, .iPhone6_7),
        device("iPhone 14 Pro Max, 16 Plus", 430, 932, 1290, 2796, 3, .iPhone6_7),
        device("iPhone 16 Pro Max, 18 Pro Max", 440, 956, 1320, 2868, 3, .iPhone6_9),
        device("iPhone Duo, open", 669, 951, 1878, 2670, 3, .iPhone7_6),
        device("iPhone Duo simulator, open", 669, 951, 2007, 2853, 3, .iPhone7_6),
        device("iPad mini (A17 Pro)", 744, 1133, 1488, 2266, 2, .iPad8_3),
        device("iPad mini (A20 Pro)", 756, 1158, 1512, 2316, 2, .iPad8_5),
        device("iPad 9.7, iPad mini 7.9", 768, 1024, 1536, 2048, 2, .iPad9_7),
        device("iPad (9th generation)", 810, 1080, 1620, 2160, 2, .iPad10_2),
        device("iPad Pro 10.5", 834, 1112, 1668, 2224, 2, .iPad10_5),
        device("iPad (A16), iPad Air 11", 820, 1180, 1640, 2360, 2, .iPad10_9),
        device("iPad Pro 11", 834, 1194, 1668, 2388, 2, .iPad11_0),
        device("iPad Pro 11 (M4)", 834, 1210, 1668, 2420, 2, .iPad11_0),
        device("iPad Pro 12.9, iPad Air 13", 1024, 1366, 2048, 2732, 2, .iPad12_9),
        device("iPad Pro 13 (M4)", 1032, 1376, 2064, 2752, 2, .iPad13_0)
    ]

    private func screenType(points: CGSize, pixels: CGSize, scale: CGFloat, isPhoneApp: Bool) -> ScreenType {
        return ScreenType.ofScreen(size: points, nativeSize: pixels, scale: scale, isPhoneApp: isPhoneApp)
    }

    private func rotated(_ size: CGSize) -> CGSize {
        return CGSize(width: size.height, height: size.width)
    }

    // MARK: Whole screens

    func testEveryDeviceInPortraitAndLandscape() {
        for device in devices {
            let isPhone = device.type < .iPad8_3
            XCTAssertEqual(screenType(points: device.points, pixels: device.pixels, scale: device.scale,
                                      isPhoneApp: isPhone), device.type, device.name)
            XCTAssertEqual(screenType(points: rotated(device.points), pixels: device.pixels, scale: device.scale,
                                      isPhoneApp: isPhone), device.type, "\(device.name) in landscape")
        }
    }

    func testEveryScreenTypeHasADevice() {
        for rawValue in 0..<ScreenType.unknown.rawValue {
            let type = ScreenType(rawValue: rawValue)
            XCTAssertTrue(devices.contains { $0.type == type }, "No device for \(rawValue)")
        }
    }

    /// Every device version 1.1.0 knew has to keep its answer
    func testDevicesFromVersion1_1_0KeepTheirType() {
        func version1_1_0(_ longestSide: CGFloat, scale: CGFloat) -> ScreenType {
            switch longestSide {
            case 480: return .iPhone3_5
            case 568: return .iPhone4_0
            case 667: return .iPhone4_7
            case 736: return .iPhone5_5
            case 812: return .iPhone5_8
            case 896: return scale == 3 ? .iPhone6_5 : .iPhone6_1
            case 1024: return .iPad9_7
            case 1112: return .iPad10_5
            case 1366: return .iPad12_9
            default: return .unknown
            }
        }

        var compared = 0
        // The 13 mini is the one deliberate change: 1.1.0 couldn't tell it from an iPhone X
        for device in devices where device.name != "iPhone 13 mini" {
            let before = version1_1_0(device.points.height, scale: device.scale)
            guard before != .unknown else { continue }
            XCTAssertEqual(screenType(points: device.points, pixels: device.pixels, scale: device.scale,
                                      isPhoneApp: device.type < .iPad8_3), before, device.name)
            compared += 1
        }
        XCTAssertEqual(compared, 11)
    }

    func testDisplayZoomKeepsTheDevice() {
        let zoomed: [(String, CGSize, CGSize, CGFloat, ScreenType)] = [
            ("iPhone 8", CGSize(width: 320, height: 568), CGSize(width: 750, height: 1334), 2, .iPhone4_7),
            ("iPhone 8 Plus", CGSize(width: 375, height: 667), CGSize(width: 1080, height: 1920), 3, .iPhone5_5),
            ("iPhone 11", CGSize(width: 375, height: 812), CGSize(width: 828, height: 1792), 2, .iPhone6_1),
            ("iPhone 12 Pro Max", CGSize(width: 375, height: 812), CGSize(width: 1284, height: 2778), 3, .iPhone6_7),
            ("iPhone 14", CGSize(width: 320, height: 693), CGSize(width: 1170, height: 2532), 3, .iPhone6_1),
            ("iPad Pro 12.9", CGSize(width: 768, height: 1024), CGSize(width: 2048, height: 2732), 2, .iPad12_9)
        ]
        for (name, points, pixels, scale, type) in zoomed {
            XCTAssertEqual(screenType(points: points, pixels: pixels, scale: scale, isPhoneApp: type < .iPad8_3),
                           type, name)
        }
    }

    /// The zoomed point sizes aren't published, so this only relies on them being different from the usual ones
    func testZoomedDuoKeepsTheDevice() {
        let zoomedSize = CGSize(width: 400, height: 582)
        XCTAssertEqual(screenType(points: zoomedSize, pixels: CGSize(width: 1398, height: 2034), scale: 3,
                                  isPhoneApp: true), .iPhone5_4)
        XCTAssertEqual(screenType(points: zoomedSize, pixels: CGSize(width: 1878, height: 2670), scale: 3,
                                  isPhoneApp: true), .iPhone7_6)
    }

    func testIPhoneAppOnIPadKeepsItsIPhoneSize() {
        XCTAssertEqual(screenType(points: CGSize(width: 375, height: 667), pixels: CGSize(width: 1640, height: 2360),
                                  scale: 2, isPhoneApp: true), .iPhone4_7)
    }

    /// iOS 27 gives an iPhone app on an iPad the whole iPad screen and a narrower window
    func testIPhoneAppOnIPadWithTheWholeScreen() {
        XCTAssertEqual(screenType(points: CGSize(width: 834, height: 1210), pixels: CGSize(width: 1668, height: 2420),
                                  scale: 2, isPhoneApp: true), .iPad11_0)
        XCTAssertEqual(ScreenType.ofWindow(size: CGSize(width: 417, height: 1210), on: .iPad11_0), .iPhone6_5)
        XCTAssertEqual(ScreenType.ofWindow(size: CGSize(width: 410, height: 1180), on: .iPad10_9), .iPhone6_3)
    }

    func testUnknownScreens() {
        XCTAssertEqual(screenType(points: CGSize(width: 1000, height: 2000), pixels: CGSize(width: 3000, height: 6000),
                                  scale: 3, isPhoneApp: true), .unknown)
        // A 1080p TV has as many pixels as an iPhone 8 Plus
        XCTAssertEqual(screenType(points: CGSize(width: 1920, height: 1080), pixels: CGSize(width: 1920, height: 1080),
                                  scale: 1, isPhoneApp: true), .unknown)
    }

    // MARK: Windows

    func testWindowThatFillsTheScreen() {
        for device in devices {
            XCTAssertEqual(ScreenType.ofWindow(size: device.points, on: device.type), device.type, device.name)
            XCTAssertEqual(ScreenType.ofWindow(size: rotated(device.points), on: device.type), device.type, device.name)
        }
    }

    func testWindowWithPartOfTheScreen() {
        let windows: [(String, CGFloat, CGFloat, ScreenType, ScreenType)] = [
            ("Third of an iPad Pro 11", 375, 834, .iPad11_0, .iPhone5_8),
            ("Slide Over on an iPad Pro 12.9", 375, 1024, .iPad12_9, .iPhone5_8),
            ("Half of an iPad Pro 12.9", 678, 1024, .iPad12_9, .iPhone7_6),
            ("Two thirds of an iPad Pro 12.9", 981, 1024, .iPad12_9, .iPad9_7),
            ("Wide, short window", 1000, 400, .iPad13_0, .iPhone6_1),
            ("Half of an open iPhone Duo", 469, 669, .iPhone7_6, .iPhone4_7),
            ("Tiny window", 200, 200, .iPad13_0, .iPhone3_5)
        ]
        for (name, width, height, screen, expected) in windows {
            XCTAssertEqual(ScreenType.ofWindow(size: CGSize(width: width, height: height), on: screen), expected, name)
        }
    }

    func testWindowOnAnUnknownScreenStillGetsAType() {
        XCTAssertEqual(ScreenType.ofWindow(size: CGSize(width: 450, height: 980), on: .unknown), .iPhone6_9)
    }

    // MARK: Public API

    func testComparisons() {
        XCTAssertTrue(ScreenType.iPhone4_0 < .iPhone4_7)
        XCTAssertTrue(ScreenType.iPhone7_6 < .iPad8_3)
        XCTAssertTrue(ScreenType.iPad13_0 >= .iPad10_5)
        XCTAssertTrue(ScreenType.unknown > .iPad13_0)
    }

    @MainActor
    func testCurrentScreenIsRecognized() {
        XCTAssertNotEqual(UIScreen.current, .unknown)
        XCTAssertEqual(UIScreen.current, UIScreen.main.screenType)
    }

    @MainActor
    func testWindowScreenType() {
        let window = UIWindow(frame: CGRect(x: 0, y: 0, width: 375, height: 1024))
        XCTAssertEqual(window.screenType, .iPhone5_8)
    }

    @MainActor
    func testObjectiveCAccess() {
        XCTAssertTrue(UIScreen.responds(to: NSSelectorFromString("current")))
        XCTAssertTrue(UIScreen.main.responds(to: NSSelectorFromString("screenType")))
        XCTAssertTrue(UIWindow().responds(to: NSSelectorFromString("screenType")))
    }

    /// Fails to compile in Swift 6 if `ScreenType` can't be handed to other tasks
    @MainActor
    func testScreenTypeCanCrossTasks() async {
        let type = UIScreen.current
        let sameType = await Task.detached { type }.value
        XCTAssertEqual(type, sameType)
    }
}
