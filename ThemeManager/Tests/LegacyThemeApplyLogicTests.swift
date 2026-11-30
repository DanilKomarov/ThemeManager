//
//  LegacyThemeApplyLogicTests.swift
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
class LegacyThemeApplyLogicTests: ThemeManagerTestCase {

    // MARK: Properties

    private var traitUpdater: MockTraitUpdater!
    private var aSUT: LegacyThemeApplyLogic!

    // MARK: XCTest

    override func setUp() {
        super.setUp()

        traitUpdater = .init()
        aSUT = .init(traitUpdater: traitUpdater)
    }

    override func tearDown() {
        aSUT = nil
    }

    // MARK: Tests

    func test_initWorksCorrectly() {
        XCTAssertNotNil(aSUT.traitUpdater)
    }

    func test_applyFirstThemeWorksCorrectly() {
        let theme: Theme = .mockThemeOne
        let observer: MockObserver = .init()

        aSUT.apply(theme: theme, previousTheme: nil, to: observer)

        XCTAssertEqual(traitUpdater.numberOfLegacyCalls, 1)
        XCTAssertEqual(observer.numberOfSetOverrideTraitCollectionCalls, 1)
        XCTAssertEqual(observer.overrideUserInterfaceStyle, theme.userInterfaceStyle.value)
    }

    func test_applySecondThemeWithDifferentInterfaceStyleWorksCorrectly() {
        let theme1: Theme = .mockThemeOne
        let theme2: Theme = .mockThemeThree
        let observer: MockObserver = .init()

        aSUT.apply(theme: theme1, previousTheme: nil, to: observer)

        XCTAssertEqual(traitUpdater.numberOfLegacyCalls, 1)
        XCTAssertEqual(observer.numberOfSetOverrideTraitCollectionCalls, 1)
        XCTAssertEqual(observer.overrideUserInterfaceStyle, theme1.userInterfaceStyle.value)

        aSUT.apply(theme: theme2, previousTheme: theme1, to: observer)

        XCTAssertEqual(traitUpdater.numberOfLegacyCalls, 2)
        XCTAssertEqual(observer.numberOfSetOverrideTraitCollectionCalls, 2)
        XCTAssertEqual(observer.overrideUserInterfaceStyle, theme2.userInterfaceStyle.value)
    }

    func test_applySecondThemeWithSameInterfaceStyleWorksCorrectly() {
        let theme1: Theme = .mockThemeOne
        let theme2: Theme = .mockThemeTwo
        let observer: MockObserver = .init()

        aSUT.apply(theme: theme1, previousTheme: nil, to: observer)

        XCTAssertEqual(traitUpdater.numberOfLegacyCalls, 1)
        XCTAssertEqual(observer.numberOfSetOverrideTraitCollectionCalls, 1)
        XCTAssertEqual(observer.overrideUserInterfaceStyle, theme1.userInterfaceStyle.value)

        traitUpdater.numberOfLegacyCalls = 0
        observer.numberOfSetOverrideTraitCollectionCalls = 0

        let expectation: XCTestExpectation = .init()
        aSUT.apply(theme: theme2, previousTheme: theme1, to: observer)

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
            expectation.fulfill()
        }

        wait(for: [expectation])

        XCTAssertEqual(traitUpdater.numberOfLegacyCalls, 3)
        XCTAssertEqual(observer.numberOfSetOverrideTraitCollectionCalls, 2)
        XCTAssertEqual(observer.overrideUserInterfaceStyle, theme2.userInterfaceStyle.value)
    }

    func test_applyUpdatesChildren() {
        let theme: Theme = .mockThemeOne
        let observer: MockObserver = .init()
        let observer2: MockObserver = .init()
        observer.addChild(observer2)

        aSUT.apply(theme: theme, previousTheme: nil, to: observer)

        XCTAssertEqual(traitUpdater.numberOfLegacyCalls, 1)
        XCTAssertEqual(observer.numberOfSetOverrideTraitCollectionCalls, 2)
        XCTAssertEqual(observer.overrideUserInterfaceStyle, theme.userInterfaceStyle.value)
    }

    func test_applyNilThemeWorksCorrectly() {
        let theme: Theme = .mockThemeOne
        let observer: MockObserver = .init()

        aSUT.apply(theme: theme, previousTheme: nil, to: observer)
        aSUT.apply(theme: nil, previousTheme: theme, to: observer)

        XCTAssertEqual(traitUpdater.numberOfLegacyCalls, 1)
        XCTAssertEqual(observer.numberOfSetOverrideTraitCollectionCalls, 2)
        XCTAssertEqual(observer.overrideUserInterfaceStyle, .unspecified)
    }
}
