//
//  ThemeApplyLogicProtocol.swift
//  ThemeManager
//
//  Created by Danil Komarov on 27.11.2024.
//

import Foundation
import UIKit

// MARK: -

protocol ThemeApplyLogicProtocol {
    func apply(theme: Theme?, previousTheme: Theme?, to observer: ThemeObserver)
}
