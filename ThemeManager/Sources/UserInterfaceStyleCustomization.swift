//
//  UserInterfaceStyleCustomization.swift
//  ThemeManager
//
//  Created by Danil Komarov on 27.11.2024.
//

import Foundation
import UIKit

// MARK: -

public struct UserInterfaceStyleCustomization: TraitCustomizationProtocol {

    // MARK: Properties

    public let value: UIUserInterfaceStyle

    // MARK: Init

    public init(userInterfaceStyle: UIUserInterfaceStyle) {
        self.value = userInterfaceStyle
    }

    @available(iOS, introduced: 13.0, deprecated: 17.0, message: "")
    public func traitCollectionWithCustomization() -> UITraitCollection {
        return UITraitCollection(userInterfaceStyle: value)
    }

    @available(iOS 17.0, *)
    public var traitOverrideSetupBlock: (inout UITraitOverrides) -> Void {
        return { traitOverrides in
            if value != .unspecified {
                traitOverrides.userInterfaceStyle = value
            } else {
                traitOverrides.remove(UITraitUserInterfaceStyle.self)
            }
        }
    }

    @available(iOS 17.0, *)
    public var traitOverrideCleanupBlock: (inout UITraitOverrides) -> Void {
        return { traitOverrides in
            traitOverrides.remove(UITraitUserInterfaceStyle.self)
        }
    }
}
