//
//  ThemeTrait.swift
//  ThemeManager
//
//  Created by Danil Komarov on 23.10.2023.
//

import UIKit
import Foundation

// MARK: -

@available(iOS 17.0, *)
public struct ThemeTrait: UITraitDefinition {
    public typealias Value = Theme?
    public static let defaultValue: Theme? = nil
    public static let affectsColorAppearance: Bool = true
}
