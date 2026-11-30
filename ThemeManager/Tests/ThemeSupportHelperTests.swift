//
//  ThemeSupportHelperTests.swift
//  ThemeManager
//
//  Created by Danil Komarov on 28.11.2024.
//

import Foundation
import UIKit
import XCTest
@testable import ThemeManager

// MARK: -

@available(iOS, introduced: 13.0, deprecated: 17.0, message: "")
class ThemeSupportHelperTests: ThemeManagerTestCase {

    // MARK: Tests

    func test_themeSupportHelperWorksCorrectly() {
        let viewController: UIViewController = .init()
        let themeManager: ThemeManager = .init(traitUpdater: TraitUpdater())
        let result: UIViewController = ThemeSupportHelper.rootVCInLegacyWrapperIfNeeded(
            viewController: viewController,
            themeManager: themeManager
        )

        if #available(iOS 17.0, *) {
            XCTAssertTrue(result === viewController)
        } else {
            let correctResult: TraitOverridingContainerViewController? =
                result as? TraitOverridingContainerViewController
            XCTAssertNotNil(correctResult)
            XCTAssertTrue(correctResult?.themeManager as? ThemeManager === themeManager)
            XCTAssertTrue(correctResult?.contentViewController === viewController)
        }
    }
}

// MARK: -

@available(iOS, introduced: 13.0, deprecated: 17.0, message: "")
class TraitOverridingContainerViewControllerTests: ThemeManagerTestCase {

    // MARK: Properties

    private var themeManager: ThemeManagerMock!
    private var viewController: UIViewController!
    private var aSUT: TraitOverridingContainerViewController!

    // MARK: XCTest

    override func setUp() {
        super.setUp()
        themeManager = .init()
        viewController = .init()
        aSUT = .init(contentViewController: viewController, themeManager: themeManager)
    }

    override func tearDown() {
        aSUT = nil
        themeManager = nil
        viewController = nil
    }

    // MARK: Tests

    func test_initWorksCorrectly() {
        XCTAssertTrue(aSUT.themeManager as? ThemeManagerMock === themeManager)
        XCTAssertTrue(aSUT.contentViewController === viewController)
        XCTAssertTrue(aSUT.children.contains(viewController))
    }

    func test_loadViewWorksCorrectly() {
        let view: TraitOverridingContainerViewControllerView? = aSUT.view as? TraitOverridingContainerViewControllerView
        XCTAssertNotNil(view)
        XCTAssertTrue(view?.contentView === viewController.view)
    }

    func test_viewWillAppearWorksCorrectly() {
        aSUT.viewWillAppear(true)
        XCTAssertTrue(themeManager.addObserverCalledTimes == 1)
        aSUT.viewDidAppear(true)
        XCTAssertTrue(themeManager.addObserverCalledTimes == 1)
    }

    func test_viewDidDisappearWorksCorrectly() {
        aSUT.viewWillDisappear(true)
        XCTAssertTrue(themeManager.removeObserverCalledTimes == 0)
        aSUT.viewDidDisappear(true)
        XCTAssertTrue(themeManager.removeObserverCalledTimes == 1)
    }
}

// MARK: -

@available(iOS, introduced: 13.0, deprecated: 17.0, message: "")
class TraitOverridingContainerViewControllerViewTests: ThemeManagerTestCase {

    // MARK: Properties

    private var view: UIView!
    private var aSUT: TraitOverridingContainerViewControllerView!

    // MARK: XCTest

    override func setUp() {
        super.setUp()
        view = .init(frame: .zero)
        aSUT = .init(frame: .zero, contentView: view)
    }

    override func tearDown() {
        aSUT = nil
        view = nil
    }

    // MARK: Tests

    func test_initWorksCorrectly() {
        XCTAssertTrue(aSUT.contentView === view)
        XCTAssertTrue(aSUT.subviews.contains(view))
        XCTAssertEqual(aSUT.backgroundColor, .clear)
    }

    func test_layoutSubviewsWorksCorrectly() {
        XCTAssertEqual(view.frame, aSUT.bounds)
        aSUT.frame = .init(x: 10.0, y: 50.0, width: 200.0, height: 400.0)
        aSUT.setNeedsLayout()
        aSUT.layoutIfNeeded()
        XCTAssertEqual(view.frame, aSUT.bounds)
    }
}
