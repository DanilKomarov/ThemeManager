//
//  Mocks.swift
//  ThemeManager
//
//  Created by Danil Komarov on 28.11.2024.
//

import Foundation
import UIKit
@testable import ThemeManager

// MARK: -

extension Theme {
    static var mockThemeOne: Theme = .init(
        name: "mock_theme_one",
        userInterfaceStyle: .init(userInterfaceStyle: .light),
        customizedTraits: [],
        userValues: ["user_value": "mock_value_one"]
    )

    static var mockThemeTwo: Theme = .init(
        name: "mock_theme_two",
        userInterfaceStyle: .init(userInterfaceStyle: .light),
        customizedTraits: [],
        userValues: ["user_value": "mock_value_two"]
    )

    static var mockThemeThree: Theme = .init(
        name: "mock_theme_three",
        userInterfaceStyle: .init(userInterfaceStyle: .dark),
        customizedTraits: [],
        userValues: ["user_value": "mock_value_three"]
    )
}

// MARK: -

class MockObserver: UIViewController {
    var numberOfUpdateTraitsIfNeededCalls: Int = 0
    var numberOfSetOverrideTraitCollectionCalls: Int = 0

    @available(iOS 17.0, *)
    override func updateTraitsIfNeeded() {
        numberOfUpdateTraitsIfNeededCalls += 1
        super.updateTraitsIfNeeded()
    }

    @available(iOS, introduced: 8.0, deprecated: 17.0, message: "")
    override func setOverrideTraitCollection(
        _ collection: UITraitCollection?,
        forChild childViewController: UIViewController
    ) {
        numberOfSetOverrideTraitCollectionCalls += 1
        super.setOverrideTraitCollection(collection, forChild: childViewController)
    }
}

// MARK: -

class MockTraitUpdater: TraitUpdatingProtocol {

    var numberOfLegacyCalls: Int = 0
    var numberOfUpdateCalls: Int = 0
    var numberOfCleanupCalls: Int = 0

    @available(iOS, introduced: 13.0, deprecated: 17.0)
    public func traitCollectionWithUpdates(traitCustomizations: [TraitCustomizationProtocol]) -> UITraitCollection {
        numberOfLegacyCalls += 1
        let customizations: [UITraitCollection] = traitCustomizations.compactMap({
            return $0.traitCollectionWithCustomization()
        })
        return UITraitCollection(traitsFrom: customizations)
    }

    @available(iOS 17.0, *)
    func updateTraitOverrides(_ overrides: inout UITraitOverrides, with customizations: [TraitCustomizationProtocol]) {
        numberOfUpdateCalls += 1
        for customization in customizations {
            customization.traitOverrideSetupBlock(&overrides)
        }
    }

    @available(iOS 17.0, *)
    func cleanupTraitOverrides(_ overrides: inout UITraitOverrides, from customizations: [TraitCustomizationProtocol]) {
        numberOfCleanupCalls += 1
        for customization in customizations {
            customization.traitOverrideCleanupBlock(&overrides)
        }
    }
}

// MARK: -

class TraitCustomizationMock: TraitCustomizationProtocol {
    // MARK: Properties

    public var setupBlockCalled: Bool = false
    public var cleanupBlockCalled: Bool = false

    // MARK: TraitCustomizationProtocol

    @available(iOS, introduced: 13.0, deprecated: 17.0, message: "")
    public func traitCollectionWithCustomization() -> UITraitCollection {
        return UITraitCollection(userInterfaceStyle: .dark)
    }

    @available(iOS 17.0, *)
    public var traitOverrideSetupBlock: (inout UITraitOverrides) -> Void {
        return { _ in
            self.setupBlockCalled = true
        }
    }

    @available(iOS 17.0, *)
    public var traitOverrideCleanupBlock: (inout UITraitOverrides) -> Void {
        return { _ in
            self.cleanupBlockCalled = true
        }
    }
}

// MARK: -

class ThemeManagerMock: ThemeManagerProtocol {
    var currentTheme: Theme?
    var addObserverCalledTimes: Int = 0
    var removeObserverCalledTimes: Int = 0

    func updateTheme(_ theme: Theme?) {
        currentTheme = theme
    }
    
    func addObserver(_ observer: UIViewController) {
        addObserverCalledTimes += 1
    }
    
    func removeObserver(_ observer: UIViewController) {
        removeObserverCalledTimes += 1
    }
}

// MARK: -

class ThemeApplyLogicMock: ThemeApplyLogicProtocol {

    // MARK: Nested types

    struct CallResult {
        let theme: Theme?
        let previousTheme: Theme?
        let observer: ThemeObserver

        init(theme: Theme?, previousTheme: Theme?, observer: ThemeObserver) {
            self.theme = theme
            self.previousTheme = previousTheme
            self.observer = observer
        }
    }

    // MARK: Properties

    var callResults: [CallResult] = []

    // MARK: ThemeApplyLogicProtocol

    func apply(theme: Theme?, previousTheme: Theme?, to observer: ThemeObserver) {
        callResults.append(CallResult(theme: theme, previousTheme: previousTheme, observer: observer))
    }
}
