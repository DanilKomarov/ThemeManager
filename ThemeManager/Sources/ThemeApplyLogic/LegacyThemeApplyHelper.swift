//
//  LegacyThemeApplyHelper.swift
//  ThemeManager
//
//  Created by Danil Komarov on 28.11.2024.
//

import Foundation
import UIKit

// MARK: -

@available(iOS, introduced: 13.0, deprecated: 17.0, message: "Use `ThemeApplyLogic` instead.")
enum LegacyThemeApplyHelper {
    static func window() -> UIWindow? {
        var window: UIWindow?
        let windowScene: UIWindowScene? = UIApplication.shared.connectedScenes.first(where: {
            $0.activationState == .foregroundActive
        }) as? UIWindowScene
        if #available(iOS 15.0, *) {
            window = windowScene?.keyWindow
        } else {
            window = windowScene?.windows.first
        }
        return window
    }

    static func visibleInterfaceStyle(interfaceStyle: UIUserInterfaceStyle, window: UIWindow?) -> UIUserInterfaceStyle {
        var visibleInterfaceStyle = interfaceStyle
        if visibleInterfaceStyle == .unspecified {
            visibleInterfaceStyle = window?.traitCollection.userInterfaceStyle ?? .light
        }
        return visibleInterfaceStyle
    }

    static func negativeUserInterfaceStyle(previousInterfaceStyle: UIUserInterfaceStyle) -> UIUserInterfaceStyle {
        return previousInterfaceStyle == .light ? .dark : .light
    }
}
