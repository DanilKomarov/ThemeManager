//
//  Theme.swift
//  ThemeManager
//
//  Created by Danil Komarov on 23.10.2023.
//

import UIKit
import Foundation

// MARK: -

@available(iOS 13.0, *)
public class Theme {

    // MARK: Properties

    public let name: String
    public let userInterfaceStyle: UserInterfaceStyleCustomization
    public let customizedTraits: [TraitCustomizationProtocol]
    public let userValues: [String: Any]

    // MARK: Init

    public init(
        name: String,
        userInterfaceStyle: UserInterfaceStyleCustomization,
        customizedTraits: [TraitCustomizationProtocol],
        userValues: [String: Any]
    ) {
        self.name = name
        self.userInterfaceStyle = userInterfaceStyle
        self.customizedTraits = customizedTraits
        self.userValues = userValues
    }
}
