//
//  TraitUpdaterTests.swift
//  ThemeManager
//
//  Created by Danil Komarov on 27.11.2024.
//

import Foundation
import UIKit
import XCTest
@testable import ThemeManager

// MARK: -

class TraitUpdaterTests: ThemeManagerTestCase {
    private var aSUT: TraitUpdater!

    override func setUp() {
        super.setUp()

        aSUT = .init()
    }

    override func tearDown() {
        aSUT = nil
    }

    // MARK: Tests

    @available(iOS, introduced: 13.0, deprecated: 17.0)
    func test_legacyTraitCollectionContainsAllTraitsNeeded() {
        let customizations: [TraitCustomizationProtocol] = [UserInterfaceStyleCustomization(userInterfaceStyle: .dark)]
        let legacyTraitCollection = aSUT.traitCollectionWithUpdates(traitCustomizations: customizations)
        XCTAssertTrue(legacyTraitCollection.containsTraits(in: .init(userInterfaceStyle: .dark)))
    }

    @available(iOS 17.0, *)
    func test_correctlyCallsSetupBlocksOfAllCustomizations_iOS17Only() {
        let customizations: [TraitCustomizationMock] = [TraitCustomizationMock(), TraitCustomizationMock()]
        let viewController: UIViewController = .init()
        aSUT.updateTraitOverrides(&viewController.traitOverrides, with: customizations)
        for customization in customizations {
            XCTAssertTrue(customization.setupBlockCalled)
            XCTAssertFalse(customization.cleanupBlockCalled)
        }
    }

    @available(iOS 17.0, *)
    func test_correctlyCallsCleanupBlocksOfAllCustomizations_iOS17Only() {
        let customizations: [TraitCustomizationMock] = [TraitCustomizationMock(), TraitCustomizationMock()]
        let viewController: UIViewController = .init()
        aSUT.cleanupTraitOverrides(&viewController.traitOverrides, from: customizations)
        for customization in customizations {
            XCTAssertFalse(customization.setupBlockCalled)
            XCTAssertTrue(customization.cleanupBlockCalled)
        }
    }
}
