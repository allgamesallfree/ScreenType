//
//  ScreenType.swift
//  ScreenType
//
//  Created by Stein, Maxwell on 10/11/17.
//  Copyright © 2017 Maxwell Stein. All rights reserved.
//

import UIKit

/// The screen sizes for all available iPhone's and iPad's
///
/// - iPhone3_5: 3.5 inch iPhone (4, 4S)
/// - iPhone4_0: 4.0 inch iPhone (5, 5S, 5C, SE)
/// - iPhone4_7: 4.7 inch iPhone (6, 7, 8, SE 2nd and 3rd generation)
/// - iPhone5_4: 5.4 inch iPhone (12 mini, 13 mini, Duo outer display)
/// - iPhone5_5: 5.5 inch iPhone (6+, 7+, 8+)
/// - iPhone5_8: 5.8 inch iPhone (X, XS, 11 Pro)
/// - iPhone6_1: 6.1 inch iPhone (XR, 11, 12, 12 Pro, 13, 13 Pro, 14, 14 Pro, 15, 15 Pro, 16, 16e, 17e)
/// - iPhone6_3: 6.3 inch iPhone (16 Pro, 17, 17 Pro, 18 Pro)
/// - iPhone6_5: 6.5 inch iPhone (XS Max, 11 Pro Max, Air)
/// - iPhone6_7: 6.7 inch iPhone (12 Pro Max, 13 Pro Max, 14 Plus, 14 Pro Max, 15 Plus, 15 Pro Max, 16 Plus)
/// - iPhone6_9: 6.9 inch iPhone (16 Pro Max, 17 Pro Max, 18 Pro Max)
/// - iPhone7_6: 7.6 inch iPhone (Duo inner display)
/// - iPad8_3: 8.3 inch iPad mini (6th generation, A17 Pro)
/// - iPad8_5: 8.5 inch iPad mini (A20 Pro)
/// - iPad9_7: 9.7 inch iPad, and 7.9 inch iPad mini
/// - iPad10_2: 10.2 inch iPad (7th, 8th and 9th generation)
/// - iPad10_5: 10.5 inch iPad
/// - iPad10_9: 10.9 inch iPad (10th generation, A16) and iPad Air (4th generation and later), sold as 11 inch since 2024
/// - iPad11_0: 11 inch iPad Pro
/// - iPad12_9: 12.9 inch iPad Pro, and 13 inch iPad Air
/// - iPad13_0: 13 inch iPad Pro (M4, M5)
/// - unknown: Couldn't determine device
@objc public enum ScreenType: Int, Sendable {
    /// 3.5 inch iPhone (4, 4S)
    case iPhone3_5

    /// 4.0 inch iPhone (5, 5S, 5C, SE)
    case iPhone4_0

    /// 4.7 inch iPhone (6, 7, 8, SE 2nd and 3rd generation)
    case iPhone4_7

    /// 5.4 inch iPhone (12 mini, 13 mini, Duo outer display)
    case iPhone5_4

    /// 5.5 inch iPhone (6+, 7+, 8+)
    case iPhone5_5

    /// 5.8 inch iPhone (X, XS, 11 Pro)
    case iPhone5_8

    /// 6.1 inch iPhone (XR, 11, 12, 12 Pro, 13, 13 Pro, 14, 14 Pro, 15, 15 Pro, 16, 16e, 17e)
    case iPhone6_1

    /// 6.3 inch iPhone (16 Pro, 17, 17 Pro, 18 Pro)
    case iPhone6_3

    /// 6.5 inch iPhone (XS Max, 11 Pro Max, Air)
    case iPhone6_5

    /// 6.7 inch iPhone (12 Pro Max, 13 Pro Max, 14 Plus, 14 Pro Max, 15 Plus, 15 Pro Max, 16 Plus)
    case iPhone6_7

    /// 6.9 inch iPhone (16 Pro Max, 17 Pro Max, 18 Pro Max)
    case iPhone6_9

    /// 7.6 inch iPhone (Duo inner display)
    case iPhone7_6

    /// 8.3 inch iPad mini (6th generation, A17 Pro)
    case iPad8_3

    /// 8.5 inch iPad mini (A20 Pro)
    case iPad8_5

    /// 9.7 inch iPad, and 7.9 inch iPad mini
    case iPad9_7

    /// 10.2 inch iPad (7th, 8th and 9th generation)
    case iPad10_2

    /// 10.5 inch iPad
    case iPad10_5

    /// 10.9 inch iPad (10th generation, A16) and iPad Air (4th generation and later), sold as 11 inch since 2024
    case iPad10_9

    /// 11 inch iPad Pro
    case iPad11_0

    /// 12.9 inch iPad Pro, and 13 inch iPad Air
    case iPad12_9

    /// 13 inch iPad Pro (M4, M5)
    case iPad13_0

    /// Couldn't determine device
    case unknown
}

extension ScreenType: Comparable {
    public static func < (lhs: ScreenType, rhs: ScreenType) -> Bool {
        return lhs.rawValue < rhs.rawValue
    }
}

extension ScreenType {
    /// A screen Apple ships, measured in portrait
    struct KnownScreen {
        let type: ScreenType

        /// Size in points, without Display Zoom
        let width: CGFloat
        let height: CGFloat
        let scale: CGFloat

        /// Longest side in pixels. A few screens have two, because simulators can report the size that is drawn
        /// instead of the size of the panel
        let pixels: [CGFloat]
    }

    static let knownScreens = [
        KnownScreen(type: .iPhone3_5, width: 320, height: 480, scale: 2, pixels: [960]),
        KnownScreen(type: .iPhone4_0, width: 320, height: 568, scale: 2, pixels: [1136]),
        KnownScreen(type: .iPhone4_7, width: 375, height: 667, scale: 2, pixels: [1334]),
        KnownScreen(type: .iPhone5_5, width: 414, height: 736, scale: 3, pixels: [1920, 2208]),
        KnownScreen(type: .iPhone5_8, width: 375, height: 812, scale: 3, pixels: [2436]),
        KnownScreen(type: .iPhone5_4, width: 375, height: 812, scale: 3, pixels: [2340]),
        KnownScreen(type: .iPhone5_4, width: 466, height: 678, scale: 3, pixels: [2034]),
        KnownScreen(type: .iPhone6_1, width: 414, height: 896, scale: 2, pixels: [1792]),
        KnownScreen(type: .iPhone6_1, width: 390, height: 844, scale: 3, pixels: [2532]),
        KnownScreen(type: .iPhone6_1, width: 393, height: 852, scale: 3, pixels: [2556]),
        KnownScreen(type: .iPhone6_3, width: 402, height: 874, scale: 3, pixels: [2622]),
        KnownScreen(type: .iPhone6_5, width: 414, height: 896, scale: 3, pixels: [2688]),
        KnownScreen(type: .iPhone6_5, width: 420, height: 912, scale: 3, pixels: [2736]),
        KnownScreen(type: .iPhone6_7, width: 428, height: 926, scale: 3, pixels: [2778]),
        KnownScreen(type: .iPhone6_7, width: 430, height: 932, scale: 3, pixels: [2796]),
        KnownScreen(type: .iPhone6_9, width: 440, height: 956, scale: 3, pixels: [2868]),
        KnownScreen(type: .iPhone7_6, width: 669, height: 951, scale: 3, pixels: [2670, 2853]),
        KnownScreen(type: .iPad8_3, width: 744, height: 1133, scale: 2, pixels: [2266]),
        KnownScreen(type: .iPad8_5, width: 756, height: 1158, scale: 2, pixels: [2316]),
        KnownScreen(type: .iPad9_7, width: 768, height: 1024, scale: 2, pixels: [2048]),
        KnownScreen(type: .iPad10_2, width: 810, height: 1080, scale: 2, pixels: [2160]),
        KnownScreen(type: .iPad10_5, width: 834, height: 1112, scale: 2, pixels: [2224]),
        KnownScreen(type: .iPad10_9, width: 820, height: 1180, scale: 2, pixels: [2360]),
        KnownScreen(type: .iPad11_0, width: 834, height: 1194, scale: 2, pixels: [2388]),
        KnownScreen(type: .iPad11_0, width: 834, height: 1210, scale: 2, pixels: [2420]),
        KnownScreen(type: .iPad12_9, width: 1024, height: 1366, scale: 2, pixels: [2732]),
        KnownScreen(type: .iPad13_0, width: 1032, height: 1376, scale: 2, pixels: [2752])
    ]

    /// Finds the screen type of a whole screen
    ///
    /// Pixels come first because Display Zoom and More Space change the size in points, sometimes to the size of a
    /// smaller device.
    static func ofScreen(size: CGSize, nativeSize: CGSize, scale: CGFloat, isPhoneApp: Bool) -> ScreenType {
        let longestSide = max(size.width, size.height)
        let longestSideInPixels = max(nativeSize.width, nativeSize.height)

        let match = knownScreens.first { $0.scale == scale && $0.pixels.contains(longestSideInPixels) }
        // Older versions of iOS give an iPhone app on an iPad an iPhone sized screen, so go by its size in points
        if let type = match?.type, !(isPhoneApp && type >= .iPad8_3) {
            return type
        }

        let sameSize = knownScreens.filter { $0.height == longestSide }
        return (sameSize.first { $0.scale == scale } ?? sameSize.first)?.type ?? .unknown
    }

    /// Finds the screen type a window has room for
    static func ofWindow(size: CGSize, on screenType: ScreenType) -> ScreenType {
        let shortestSide = min(size.width, size.height)
        let longestSide = max(size.width, size.height)

        let fillsScreen = knownScreens.contains {
            $0.type == screenType && $0.width == shortestSide && $0.height == longestSide
        }
        if fillsScreen {
            return screenType
        }

        let fitting = knownScreens.filter { $0.width <= shortestSide && $0.height <= longestSide }
        return fitting.map { $0.type }.max() ?? .iPhone3_5
    }
}

extension UIScreen {
    /// Gets the iPhone / iPad screen type for the currently running device
    ///
    /// On iPhone Duo this keeps describing the outer display while the phone is open, because `UIScreen.main` does.
    /// Use `screenType` on your window scene's screen to follow the display your app is on.
    @objc public static var current: ScreenType {
        return main.screenType
    }

    /// Gets the iPhone / iPad screen type for this screen
    ///
    /// This is always the whole screen, even when your app only has part of it. Use `screenType` on your window for
    /// Split View and other resizable windows.
    @objc public var screenType: ScreenType {
        return ScreenType.ofScreen(size: bounds.size,
                                   nativeSize: nativeBounds.size,
                                   scale: scale,
                                   isPhoneApp: UIDevice.current.userInterfaceIdiom == .phone)
    }
}

extension UIWindow {
    /// Gets the largest iPhone / iPad screen type that fits inside this window
    ///
    /// Use this in Split View, Slide Over and resizable windows, where your app only has part of the screen. When the
    /// window fills the screen this is the same as the screen's type, unless Display Zoom leaves less room. A window
    /// smaller than every screen gives `iPhone3_5`.
    @objc public var screenType: ScreenType {
        return ScreenType.ofWindow(size: bounds.size, on: windowScene?.screen.screenType ?? .unknown)
    }
}
