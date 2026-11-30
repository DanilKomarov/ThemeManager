//
//  UserInterfaceStyleCustomizationTests.swift
//  ThemeManager
//
//  Created by Danil Komarov on 27.11.2024.
//

import Foundation
import UIKit
import XCTest
@testable import ThemeManager

// MARK: -

class UserInterfaceStyleCustomizationTests: ThemeManagerTestCase {
    private var aSUT: UserInterfaceStyleCustomization!

    override func tearDown() {
        aSUT = nil
    }

    // MARK: Tests

    func test_initWorksCorrectly() {
        aSUT = .init(userInterfaceStyle: .dark)
        XCTAssertEqual(aSUT.value, .dark)
    }

    @available(iOS, introduced: 13.0, deprecated: 17.0)
    func test_legacyTraitCollectionContainsCorrectTrait() {
        aSUT = .init(userInterfaceStyle: .dark)

        let legacyTraitCollection = aSUT.traitCollectionWithCustomization()
        XCTAssertEqual(legacyTraitCollection.userInterfaceStyle, .dark)
        XCTAssertTrue(legacyTraitCollection.containsTraits(in: .init(userInterfaceStyle: .dark)))
    }

    @available(iOS 17.0, *)
    func test_correctlySetsTraitOverrideWhenTraitIsNotUnspecified_iOS17Only() {
        aSUT = .init(userInterfaceStyle: .light)
        let viewController: UIViewController = .init()
        viewController.traitOverrides.remove(UITraitUserInterfaceStyle.self)
        aSUT.traitOverrideSetupBlock(&viewController.traitOverrides)
        XCTAssertTrue(viewController.traitOverrides.contains(UITraitUserInterfaceStyle.self))
        XCTAssertEqual(viewController.traitOverrides.userInterfaceStyle, .light)
    }

    @available(iOS 17.0, *)
    func test_correctlyRemovesTraitOverrideWhenTraitIsUnspecified_iOS17Only() {
        aSUT = .init(userInterfaceStyle: .unspecified)
        let viewController: UIViewController = .init()
        viewController.traitOverrides.userInterfaceStyle = .light
        aSUT.traitOverrideSetupBlock(&viewController.traitOverrides)
        XCTAssertFalse(viewController.traitOverrides.contains(UITraitUserInterfaceStyle.self))
    }

    @available(iOS 17.0, *)
    func test_correctlyCleansUpTrait_iOS17Only() {
        aSUT = .init(userInterfaceStyle: .dark)
        let viewController: UIViewController = .init()
        viewController.traitOverrides.userInterfaceStyle = .light
        aSUT.traitOverrideCleanupBlock(&viewController.traitOverrides)
        XCTAssertFalse(viewController.traitOverrides.contains(UITraitUserInterfaceStyle.self))
    }
}
