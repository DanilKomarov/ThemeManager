//
//  ThemeApplyLogic.swift
//  ThemeManager
//
//  Created by Danil Komarov on 27.11.2024.
//

import Foundation
import UIKit

// MARK: -

@available(iOS 17.0, *)
class ThemeApplyLogic: ThemeApplyLogicProtocol {

    // MARK: Properties

    let traitUpdater: TraitUpdatingProtocol

    // MARK: Init

    init(traitUpdater: TraitUpdatingProtocol) {
        self.traitUpdater = traitUpdater
    }

    // MARK: ThemeApplyLogicProtocol

    func apply(theme: Theme?, previousTheme: Theme?, to observer: ThemeObserver) {
        if let previousTheme {
            // Unfortunately, we need explicitly remove all previous overrides, because `traitOverrides` treats
            // every value exactly as a mandatody override.

            var traitCustomizations: [TraitCustomizationProtocol] = previousTheme.customizedTraits
            traitCustomizations.append(previousTheme.userInterfaceStyle)
            traitUpdater.cleanupTraitOverrides(&observer.traitOverrides, from: traitCustomizations)
            observer.traitOverrides.remove(ThemeTrait.self)
            if let presentationController = observer.presentationController {
                traitUpdater.cleanupTraitOverrides(&presentationController.traitOverrides, from: traitCustomizations)
                presentationController.traitOverrides.remove(ThemeTrait.self)
            }
        }

        if let theme {
            var traitCustomizations: [TraitCustomizationProtocol] = theme.customizedTraits
            traitCustomizations.append(theme.userInterfaceStyle)
            traitUpdater.updateTraitOverrides(&observer.traitOverrides, with: traitCustomizations)
            observer.traitOverrides.theme = theme
            if let presentationController = observer.presentationController {
                traitUpdater.updateTraitOverrides(&presentationController.traitOverrides, with: traitCustomizations)
                presentationController.traitOverrides.theme = theme
            }
        } else {
            observer.traitOverrides.remove(ThemeTrait.self)
            observer.traitOverrides.remove(UITraitUserInterfaceStyle.self)
            if let presentationController = observer.presentationController {
                presentationController.traitOverrides.remove(UITraitUserInterfaceStyle.self)
                presentationController.traitOverrides.remove(ThemeTrait.self)
            }
        }

        observer.updateTraitsIfNeeded()
    }
}
