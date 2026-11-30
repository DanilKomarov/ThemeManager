//
//  ThemeManager.swift
//  ThemeManager
//
//  Created by Danil Komarov on 22.10.2023.
//

import UIKit
import Foundation

// MARK: -

@available(iOS 13.0, *)
public protocol ThemeManagerProtocol {
    var currentTheme: Theme? { get }
    func updateTheme(_ theme: Theme?)
    func addObserver(_ observer: UIViewController)
    func removeObserver(_ observer: UIViewController) 
}

// MARK: -

@available(iOS 13.0, *)
public class ThemeManager: ThemeManagerProtocol {

    // MARK: Properties

    private var theme: Theme?
    private let themeApplyLogic: ThemeApplyLogicProtocol
    private var observers: NSHashTable<ThemeObserver>
    public var currentTheme: Theme? {
        return theme
    }

    // MARK: Init

    public init(traitUpdater: TraitUpdatingProtocol) {
        if #available(iOS 17.0, *) {
            themeApplyLogic = ThemeApplyLogic(traitUpdater: traitUpdater)
        } else {
            themeApplyLogic = LegacyThemeApplyLogic(traitUpdater: traitUpdater)
        }
        self.observers = .init(options: NSPointerFunctions.Options.weakMemory)
    }

    init(themeApplyLogic: ThemeApplyLogicProtocol) {
        self.themeApplyLogic = themeApplyLogic
        self.observers = .init(options: NSPointerFunctions.Options.weakMemory)
    }

    // MARK: Public methods

    public func updateTheme(_ theme: Theme?) {
        if self.theme !== theme {
            let previousTheme: Theme? = self.theme
            self.theme = theme
            notifyObservers(theme: self.theme, previousTheme: previousTheme)
        }
    }

    public func addObserver(_ observer: ThemeObserver) {
        guard !observers.contains(observer) else {
            return
        }

        observers.add(observer)
        if let theme {
            // We need this for pre-iOS 17.0 to force `userInterfaceStyle` update.
            if #available(iOS 17.0, *) {
                applyTheme(theme: theme, previousTheme: nil, to: observer)
            } else {
                applyTheme(theme: theme, previousTheme: theme, to: observer)
            }
        }
    }

    public func removeObserver(_ observer: ThemeObserver) {
        if observers.contains(observer) {
            observers.remove(observer)
            applyTheme(theme: nil, previousTheme: theme, to: observer)
        }
    }

    // MARK: Private methods

    private func notifyObservers(theme: Theme?, previousTheme: Theme?) {
        for observer in observers.allObjects {
            applyTheme(theme: theme, previousTheme: previousTheme, to: observer)
        }
    }

    private func applyTheme(theme: Theme?, previousTheme: Theme?, to observer: ThemeObserver) {
        themeApplyLogic.apply(theme: theme, previousTheme: previousTheme, to: observer)
    }
}
