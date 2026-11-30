//
//  UITraitCollectionMiscTests.swift
//  ThemeManager
//
//  Created by Danil Komarov on 28.11.2024.
//

import Foundation
import UIKit
import XCTest
@testable import ThemeManager

// MARK: -

@available(iOS 17.0, *)
class UITraitCollectionMiscTests: ThemeManagerTestCase {

    // MARK: Properties

    private var viewController: UIViewController!

    // MARK: XCTest

    override func setUp() {
        super.setUp()
        viewController = .init()
    }

    override func tearDown() {
        viewController = nil
    }

    // MARK: Tests

    func test_themeTraitWorksCorrectly_iOS17Only() {
        viewController.traitOverrides.theme = .mockThemeThree

        XCTAssertTrue(viewController.traitCollection.theme === Theme.mockThemeThree)
        XCTAssertTrue(viewController.traitOverrides.theme === Theme.mockThemeThree)
    }
}
