# ThemeManager
<p>
    <img src="https://img.shields.io/badge/License-AGPLv3-red.svg" />
    <a href="https://github.com/apple/swift-package-manager">
      <img src="https://img.shields.io/badge/SPM-compatible-brightgreen.svg?style=flat" />
    </a>
    <a href="https://github.com/danilkomarov">
        <img src="https://img.shields.io/badge/Contact-@danilkomarov-lightgrey.svg?style=flat" alt="GitHub: @danilkomarov" />
    </a>
</p>

This is a very basic theme manager for iOS applications, illustrating how it is possible to implement “theming” features for iOS 13.0+.

## Installation

### Xcode Projects

Select `File` -> `Swift Packages` -> `Add Package Dependency` and enter `https://github.com/danilkomarov/ThemeManager`.

### Swift Package Manager Projects

You can add `ThemeManager` as a package dependency in your `Package.swift` file:
```swift
let package = Package(
    //...
    dependencies: [
        .package(
            url: "https://github.com/danilkomarov/ThemeManager",
            from: "1.0.0"
        ),
    ],
    //...
)
```

From there, refer to `ThemeManager` as a "target dependency" in any of _your_ package's targets that need it.
```swift
targets: [
    .target(
        name: "YourLibrary",
        dependencies: [
          "ThemeManager",
        ],
        ...
    ),
    ...
]
```

Then simply `import ThemeManager` wherever you like to use it.

## Usage

First of all, you will need an instance of `ThemeManager` itself, and it is convenient to create an extension for that:
```swift
import ThemeManager

// MARK: -

extension ThemeManager {
    static let shared: ThemeManager = .init(traitUpdater: TraitUpdater())
    // Yes, you can have more than one theme manager in case you need different appearance for some screens in your app:
    static let darkOnly: ThemeManager = .init(traitUpdater: TraitUpdater()) 
}
```

Next, you will need your own themes. Here is an example of defining them in a "hardcoded" way, but you also can use a more dynamic approach: parse JSON, load themes from your backend, etc.
```swift
extension Theme {

    enum ThemeColorKeys: String, CaseIterable {
        case textColor
    }

    public static var defaultTheme: Theme = .init(
        name: "default",
        userInterfaceStyle: .init(userInterfaceStyle: .light),
        customizedTraits: [],
        userValues: [ThemeColorKeys.textColor.rawValue: UIColor.systemBlue]
    )
    public static var defaultDark: Theme = .init(
        name: "default-dark",
        userInterfaceStyle: .init(userInterfaceStyle: .dark),
        customizedTraits: [],
        userValues: [ThemeColorKeys.textColor.rawValue: UIColor.systemBrown]
    )
}
```

After all of that, you can easily link your theme with colors you use, like this:
```swift
extension UIColor {
    static let appTextColor: UIColor = {
        return .init(dynamicProvider: { traitCollection in
            let themeData: [String: Any]?
            if #available(iOS 17.0, *) {
                themeData = traitCollection.theme?.userValues
            } else {
                themeData = ThemeManager.shared.currentTheme?.userValues
            }
            return themeData?[Theme.ThemeColorKeys.textColor.rawValue] as? UIColor ?? .label
        })
    }()
}
```

The only thing left is to add `observer` to `ThemeManager`. Here is an example of how you can do it with your root view controller.
```swift
// MARK: UIWindowSceneDelegate

func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
) {
    guard let windowScene = scene as? UIWindowScene else { return }

    self.window = UIWindow(windowScene: windowScene)
    window?.rootViewController = self.rootViewController
    ThemeManager.shared.addObserver(rootViewController)
    window?.makeKeyAndVisible()
}
```

That's pretty much it. Everything else will be managed by Apple's `UITraitCollection` update logic when you set the theme you want (e.g. `themeManager.updateTheme(.defaultTheme)`). 

**You should take into account that trait collection changes are being propagated only inside "parent → child" relationships as per Apple's decision, and that means you will need to add every modally presented view controller as an observer separately, and manage *correct* "parent — child" relationships in your custom container view controllers by yourself.**

## Roadmap

- Add support for other observer types like `UIView`, etc.

## Developing

### Requirements

- Xcode 26.0+
- Tested on iOS 16.0+, but theoretically supports iOS 13.0+

`ThemeManager` is available under the GNU Affero General Public License version 3. See the [LICENSE file](./LICENSE.md) for more info.
