//
//  LegacyApplyThemeHelpersTests.swift
//  ThemeManager
//
//  Created by Danil Komarov on 28.11.2024.
//

import Foundation
import UIKit
import XCTest
@testable import ThemeManager

// MARK: -

@available(iOS, introduced: 8.0, deprecated: 17.0, message: "")
class LegacyApplyThemeHelpersTests: ThemeManagerTestCase {

    // MARK: Tests

    func test_negativeUserInterfaceStyleHelperWorksCorrectly() {
        var userInterfaceStyle: UIUserInterfaceStyle = .dark
        XCTAssertEqual(
            LegacyThemeApplyHelper.negativeUserInterfaceStyle(previousInterfaceStyle: userInterfaceStyle),
            .light
        )

        userInterfaceStyle = .light
        XCTAssertEqual(
            LegacyThemeApplyHelper.negativeUserInterfaceStyle(previousInterfaceStyle: userInterfaceStyle),
            .dark
        )

        userInterfaceStyle = .unspecified
        XCTAssertEqual(
            LegacyThemeApplyHelper.negativeUserInterfaceStyle(previousInterfaceStyle: userInterfaceStyle),
            .light
        )
    }

    func test_visibleInterfaceStyleHelperWorksCorrectly() {
        let window: UIWindow? = UIWindow()
        window?.overrideUserInterfaceStyle = .dark
        var style: UIUserInterfaceStyle = .light
        XCTAssertEqual(LegacyThemeApplyHelper.visibleInterfaceStyle(interfaceStyle: style, window: window), .light)

        style = .dark
        XCTAssertEqual(LegacyThemeApplyHelper.visibleInterfaceStyle(interfaceStyle: style, window: window), .dark)

        style = .unspecified
        XCTAssertEqual(LegacyThemeApplyHelper.visibleInterfaceStyle(interfaceStyle: style, window: window), .dark)

        window?.overrideUserInterfaceStyle = .light
        XCTAssertEqual(
            LegacyThemeApplyHelper.visibleInterfaceStyle(interfaceStyle: style, window: window),
            window?.traitCollection.userInterfaceStyle
        )

        window?.overrideUserInterfaceStyle = .unspecified
        XCTAssertEqual(
            LegacyThemeApplyHelper.visibleInterfaceStyle(interfaceStyle: style, window: window),
            window?.traitCollection.userInterfaceStyle
        )

        XCTAssertEqual(LegacyThemeApplyHelper.visibleInterfaceStyle(interfaceStyle: style, window: nil), .light)
    }
}
