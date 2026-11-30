//
//  ThemeManagerTests.swift
//  ThemeManager
//
//  Created by Danil Komarov on 27.11.2024.
//

import Foundation
import UIKit
import XCTest
@testable import ThemeManager

// MARK: -

class ThemeManagerTests: ThemeManagerTestCase {

    // MARK: Properties

    private var themeApplyLogic: ThemeApplyLogicMock!
    private var aSUT: ThemeManager!

    // MARK: XCTest

    override func setUp() {
        super.setUp()
        themeApplyLogic = .init()
        aSUT = .init(themeApplyLogic: themeApplyLogic)
    }

    override func tearDown() {
        aSUT = nil
        themeApplyLogic = nil
    }

    // MARK: Tests

    func test_init_shouldWorkCorrectly() {
        aSUT.updateTheme(.mockThemeOne)
        XCTAssertTrue(aSUT.currentTheme === Theme.mockThemeOne, "Theme must equal to `mockThemeOne`.")
    }

    func test_init() {
        aSUT = .init(traitUpdater: MockTraitUpdater())
        aSUT.updateTheme(.mockThemeOne)
        XCTAssertTrue(aSUT.currentTheme === Theme.mockThemeOne, "Theme must equal to `mockThemeOne`.")
    }

    func test_addingSameObserverMultipleTimes_worksCorrectly() {
        aSUT.updateTheme(.mockThemeOne)
        let observer: MockObserver = .init()
        aSUT.addObserver(observer)
        aSUT.addObserver(observer)

        XCTAssertTrue(themeApplyLogic.callResults.count == 1)

        let callResult = themeApplyLogic.callResults.first!
        XCTAssertTrue(callResult.theme === Theme.mockThemeOne)
        XCTAssertTrue(callResult.observer === observer)
        if #available(iOS 17.0, *) {
            XCTAssertNil(callResult.previousTheme)
        } else {
            XCTAssertTrue(callResult.previousTheme === Theme.mockThemeOne)
        }
    }

    func test_addingTwoObserversWithExistingTheme_worksCorrectly() {
        aSUT.updateTheme(.mockThemeOne)
        let observer1: MockObserver = .init()
        let observer2: MockObserver = .init()
        aSUT.addObserver(observer1)
        aSUT.addObserver(observer2)

        XCTAssertTrue(themeApplyLogic.callResults.count == 2)
    }

    func test_addingObserversWithoutExistingTheme_worksCorrectly() {
        let observer1: MockObserver = .init()
        let observer2: MockObserver = .init()
        aSUT.addObserver(observer1)
        aSUT.addObserver(observer2)

        XCTAssertTrue(themeApplyLogic.callResults.isEmpty)

        aSUT.updateTheme(.mockThemeOne)

        XCTAssertTrue(themeApplyLogic.callResults.count == 2)
    }

    func test_removeObserver_worksCorrectly() {
        aSUT.updateTheme(.mockThemeOne)
        let observer: MockObserver = .init()
        aSUT.addObserver(observer)

        themeApplyLogic.callResults.removeAll()

        aSUT.removeObserver(observer)
        
        XCTAssertTrue(themeApplyLogic.callResults.count == 1)
        let callResult = themeApplyLogic.callResults.first!
        XCTAssertNil(callResult.theme)
        XCTAssertTrue(callResult.observer === observer)
        XCTAssertTrue(callResult.previousTheme === Theme.mockThemeOne)
    }

    func test_removeSameObserverMultipleTimes_worksCorrectly() {
        aSUT.updateTheme(.mockThemeOne)
        let observer: MockObserver = .init()
        aSUT.addObserver(observer)

        themeApplyLogic.callResults.removeAll()

        aSUT.removeObserver(observer)
        aSUT.removeObserver(observer)
        aSUT.removeObserver(observer)

        XCTAssertTrue(themeApplyLogic.callResults.count == 1)
        let callResult = themeApplyLogic.callResults.first!
        XCTAssertNil(callResult.theme)
        XCTAssertTrue(callResult.observer === observer)
        XCTAssertTrue(callResult.previousTheme === Theme.mockThemeOne)
    }
}
