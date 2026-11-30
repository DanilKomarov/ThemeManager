//
//  ThemeApplyLogicTests.swift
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
class ThemeApplyLogicTests: ThemeManagerTestCase {
    
    // MARK: Properties
    
    private var traitUpdater: MockTraitUpdater!
    private var observer: MockObserver!
    private var aSUT: ThemeApplyLogic!
    
    // MARK: XCTest
    
    override func setUp() {
        super.setUp()
        
        traitUpdater = .init()
        observer = .init()
        aSUT = .init(traitUpdater: traitUpdater)
    }
    
    override func tearDown() {
        aSUT = nil
        traitUpdater = nil
        observer = nil
    }
    
    // MARK: Tests

    func test_applyTheme_worksCorrectly_iOS17Only() {
        let theme: Theme = .mockThemeOne
        aSUT.apply(theme: theme, previousTheme: nil, to: observer)
        var expectedNumberOfTraitUpdaterCallPerTheme: Int = 1

        XCTAssertTrue(observer.traitOverrides.theme === theme)
        XCTAssertEqual(observer.traitOverrides.userInterfaceStyle, theme.userInterfaceStyle.value)

        if let presentationController = observer.presentationController {
            expectedNumberOfTraitUpdaterCallPerTheme += 1
            XCTAssertTrue(presentationController.traitOverrides.theme === theme)
            XCTAssertEqual(presentationController.traitOverrides.userInterfaceStyle, theme.userInterfaceStyle.value)
        }

        XCTAssertEqual(traitUpdater.numberOfUpdateCalls, expectedNumberOfTraitUpdaterCallPerTheme)
        XCTAssertEqual(observer.numberOfUpdateTraitsIfNeededCalls, 1)
    }

    func test_applyThemeAndThenAnother_worksCorrectly_iOS17Only() {
        let theme: Theme = .mockThemeOne
        let secondTheme: Theme = .mockThemeTwo
        aSUT.apply(theme: theme, previousTheme: nil, to: observer)
        var expectedNumberOfTraitUpdaterCallPerTheme: Int = 1

        XCTAssertTrue(observer.traitOverrides.theme === theme)
        XCTAssertEqual(observer.traitOverrides.userInterfaceStyle, theme.userInterfaceStyle.value)

        if let presentationController = observer.presentationController {
            expectedNumberOfTraitUpdaterCallPerTheme += 1
            XCTAssertTrue(presentationController.traitOverrides.theme === theme)
            XCTAssertEqual(presentationController.traitOverrides.userInterfaceStyle, theme.userInterfaceStyle.value)
        }

        aSUT.apply(theme: secondTheme, previousTheme: theme, to: observer)

        XCTAssertTrue(observer.traitOverrides.theme === secondTheme)
        XCTAssertEqual(observer.traitOverrides.userInterfaceStyle, secondTheme.userInterfaceStyle.value)

        if let presentationController = observer.presentationController {
            XCTAssertTrue(presentationController.traitOverrides.theme === secondTheme)
            XCTAssertEqual(presentationController.traitOverrides.userInterfaceStyle, secondTheme.userInterfaceStyle.value)
        }

        XCTAssertEqual(traitUpdater.numberOfUpdateCalls, expectedNumberOfTraitUpdaterCallPerTheme * 2)
        XCTAssertEqual(traitUpdater.numberOfCleanupCalls, expectedNumberOfTraitUpdaterCallPerTheme)
        XCTAssertEqual(observer.numberOfUpdateTraitsIfNeededCalls, 2)
    }

    func test_applyThemeAndRemove_worksCorrectly_iOS17Only() {
        let theme: Theme = .mockThemeOne
        aSUT.apply(theme: theme, previousTheme: nil, to: observer)
        var expectedNumberOfTraitUpdaterCallPerTheme: Int = 1

        XCTAssertTrue(observer.traitOverrides.theme === theme)
        XCTAssertEqual(observer.traitOverrides.userInterfaceStyle, theme.userInterfaceStyle.value)

        if let presentationController = observer.presentationController {
            expectedNumberOfTraitUpdaterCallPerTheme += 1
            XCTAssertTrue(presentationController.traitOverrides.theme === theme)
            XCTAssertEqual(presentationController.traitOverrides.userInterfaceStyle, theme.userInterfaceStyle.value)
        }

        aSUT.apply(theme: nil, previousTheme: theme, to: observer)

        XCTAssertFalse(observer.traitOverrides.contains(ThemeTrait.self))
        XCTAssertFalse(observer.traitOverrides.contains(UITraitUserInterfaceStyle.self))

        if let presentationController = observer.presentationController {
            XCTAssertFalse(presentationController.traitOverrides.contains(ThemeTrait.self))
            XCTAssertFalse(presentationController.traitOverrides.contains(UITraitUserInterfaceStyle.self))
        }

        XCTAssertEqual(traitUpdater.numberOfUpdateCalls, expectedNumberOfTraitUpdaterCallPerTheme)
        XCTAssertEqual(traitUpdater.numberOfCleanupCalls, expectedNumberOfTraitUpdaterCallPerTheme)
        XCTAssertEqual(observer.numberOfUpdateTraitsIfNeededCalls, 2)
    }

    func test_applyNilAndNil_worksCorrectly_iOS17Only() {
        observer.traitOverrides.userInterfaceStyle = .dark
        observer.traitOverrides.theme = .mockThemeOne
        observer.presentationController?.traitOverrides.userInterfaceStyle = .dark
        observer.presentationController?.traitOverrides.theme = .mockThemeOne

        aSUT.apply(theme: nil, previousTheme: nil, to: observer)

        XCTAssertFalse(observer.traitOverrides.contains(ThemeTrait.self))
        XCTAssertFalse(observer.traitOverrides.contains(UITraitUserInterfaceStyle.self))

        if let presentationController = observer.presentationController {
            XCTAssertFalse(presentationController.traitOverrides.contains(ThemeTrait.self))
            XCTAssertFalse(presentationController.traitOverrides.contains(UITraitUserInterfaceStyle.self))
        }

        XCTAssertEqual(traitUpdater.numberOfUpdateCalls, 0)
        XCTAssertEqual(traitUpdater.numberOfCleanupCalls, 0)
        XCTAssertEqual(observer.numberOfUpdateTraitsIfNeededCalls, 1)
    }
}
