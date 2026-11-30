//
//  TraitCustomization.swift
//  ThemeManager
//
//  Created by Danil Komarov on 27.11.2024.
//

import UIKit
import Foundation

// MARK: -

public protocol TraitCustomizationProtocol {
    @available(iOS, introduced: 13.0, deprecated: 17.0, message: "")
    func traitCollectionWithCustomization() -> UITraitCollection

    @available(iOS 17.0, *)
    var traitOverrideSetupBlock: (inout UITraitOverrides) -> Void { get }

    @available(iOS 17.0, *)
    var traitOverrideCleanupBlock: (inout UITraitOverrides) -> Void { get }
}
