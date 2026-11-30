//
//  LegacyThemeApplyLogic.swift
//  ThemeManager
//
//  Created by Danil Komarov on 27.11.2024.
//

import Foundation
import UIKit

// MARK: -

@available(iOS, introduced: 13.0, deprecated: 17.0, message: "Use `ThemeApplyLogic` instead.")
class LegacyThemeApplyLogic: ThemeApplyLogicProtocol {

    // MARK: Properties

    let traitUpdater: TraitUpdatingProtocol

    // MARK: Init

    init(traitUpdater: TraitUpdatingProtocol) {
        self.traitUpdater = traitUpdater
    }

    // MARK: ThemeApplyLogicProtocol

    func apply(theme: Theme?, previousTheme: Theme?, to observer: ThemeObserver) {
        if let theme {
            var traitCustomizations: [TraitCustomizationProtocol] = theme.customizedTraits
            traitCustomizations.append(theme.userInterfaceStyle)
            let updatedCollection: UITraitCollection = traitUpdater.traitCollectionWithUpdates(
                traitCustomizations: traitCustomizations
            )

            if let previousTheme {
                if previousTheme.userInterfaceStyle.value == theme.userInterfaceStyle.value
                    && previousTheme.name != theme.name {
                    let window: UIWindow? = LegacyThemeApplyHelper.window()
                    var trigger: UIUserInterfaceStyle = previousTheme.userInterfaceStyle.value
                    trigger = LegacyThemeApplyHelper.visibleInterfaceStyle(interfaceStyle: trigger, window: window)
                    trigger = LegacyThemeApplyHelper.negativeUserInterfaceStyle(previousInterfaceStyle: trigger)

                    let previousThemeButNegative: Theme = .init(
                        name: previousTheme.name,
                        userInterfaceStyle: .init(userInterfaceStyle: trigger),
                        customizedTraits: previousTheme.customizedTraits,
                        userValues: previousTheme.userValues
                    )
                    apply(theme: previousThemeButNegative, previousTheme: previousTheme, to: observer)

                    let animation = CATransition()
                    animation.duration = 0.05
                    animation.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
                    animation.type = .fade
                    window?.layer.add(animation, forKey: nil)

                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.01, execute: {
                        self.apply(theme: theme, previousTheme: previousThemeButNegative, to: observer)
                    })

                    return
                }
            }

            legacyUpdateTraitCollection(
                observer: observer,
                traitCollection: updatedCollection,
                userInterfaceStyle: theme.userInterfaceStyle.value
            )
        } else {
            legacyUpdateTraitCollection(observer: observer, traitCollection: nil, userInterfaceStyle: nil)
        }
    }

    // MARK: Private methods

    private func legacyUpdateTraitCollection(
        observer: ThemeObserver,
        traitCollection: UITraitCollection?,
        userInterfaceStyle: UIUserInterfaceStyle?
    ) {
        observer.setOverrideTraitCollection(traitCollection, forChild: observer)
        observer.overrideUserInterfaceStyle = userInterfaceStyle ?? .unspecified
        observer.children.forEach {
            observer.setOverrideTraitCollection(traitCollection, forChild: $0)
        }
        if let presentationController = observer.presentationController {
            presentationController.overrideTraitCollection = traitCollection
        }
    }
}
