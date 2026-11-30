//
//  UIMutableTraits+ThemeTrait.swift
//  ThemeManager
//
//  Created by Danil Komarov on 23.10.2023.
//

import UIKit
import Foundation

// MARK: -

@available(iOS 17.0, *)
public extension UIMutableTraits {
    var theme: Theme? {
        get { self[ThemeTrait.self] }
        set { self[ThemeTrait.self] = newValue }
    }
}
