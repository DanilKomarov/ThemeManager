//
//  TraitUpdater.swift
//  ThemeManager
//
//  Created by Danil Komarov on 27.11.2024.
//

import Foundation
import UIKit

// MARK: -

public protocol TraitUpdatingProtocol {
    @available(iOS, introduced: 13.0, deprecated: 17.0)
    func traitCollectionWithUpdates(traitCustomizations: [TraitCustomizationProtocol]) -> UITraitCollection
    @available(iOS 17.0, *)
    func updateTraitOverrides(_ overrides: inout UITraitOverrides, with customizations: [TraitCustomizationProtocol])
    @available(iOS 17.0, *)
    func cleanupTraitOverrides(_ overrides: inout UITraitOverrides, from customizations: [TraitCustomizationProtocol])
}

// MARK: -

public class TraitUpdater: TraitUpdatingProtocol {

    public init() {
    }

    @available(iOS, introduced: 13.0, deprecated: 17.0)
    public func traitCollectionWithUpdates(traitCustomizations: [TraitCustomizationProtocol]) -> UITraitCollection {
        let customizations: [UITraitCollection] = traitCustomizations.compactMap({
            return $0.traitCollectionWithCustomization()
        })
        return UITraitCollection(traitsFrom: customizations)
    }

    @available(iOS 17.0, *)
    public func updateTraitOverrides(
        _ overrides: inout UITraitOverrides,
        with customizations: [TraitCustomizationProtocol]
    ) {
        for customization in customizations {
            customization.traitOverrideSetupBlock(&overrides)
        }
    }

    @available(iOS 17.0, *)
    public func cleanupTraitOverrides(
        _ overrides: inout UITraitOverrides,
        from customizations: [TraitCustomizationProtocol]
    ) {
        for customization in customizations {
            customization.traitOverrideCleanupBlock(&overrides)
        }
    }
}
