//
//  ThemeSupportHelper.swift
//  ThemeManager
//
//  Created by Danil Komarov on 23.10.2023.
//

import UIKit

// MARK: -

@available(
    iOS,
    introduced: 13.0,
    deprecated: 17.0,
    message: "It is not needed any more, as since iOS 17.0 `UITraitCollection`'s changes work well."
)
public enum ThemeSupportHelper {
    public static func rootVCInLegacyWrapperIfNeeded(
        viewController: UIViewController,
        themeManager: ThemeManagerProtocol?
    ) -> UIViewController {
        let theVC: UIViewController = viewController
        if #available(iOS 17.0, *) {
            return viewController
        } else {
            return TraitOverridingContainerViewController(contentViewController: theVC,themeManager: themeManager)
        }
    }
}

// MARK: -

@available(
    iOS,
    introduced: 13.0,
    deprecated: 17.0,
    message: "It is not needed any more, as since iOS 17.0 `UITraitCollection`'s changes work well."
)
class TraitOverridingContainerViewController: UIViewController {

    // MARK: Properties

    let themeManager: ThemeManagerProtocol?
    let contentViewController: UIViewController

    // MARK: Init

    init(contentViewController: UIViewController, themeManager: ThemeManagerProtocol?) {
        self.contentViewController = contentViewController
        self.themeManager = themeManager
        super.init(nibName: nil, bundle: nil)
        self.addChild(contentViewController)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: UIViewController

    override func loadView() {
        let customView: TraitOverridingContainerViewControllerView = .init(
            frame: .zero,
            contentView: contentViewController.view
        )
        self.view = customView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        contentViewController.didMove(toParent: self)
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        themeManager?.addObserver(self)
    }

    override func viewDidDisappear(_ animated: Bool) {
        themeManager?.removeObserver(self)
        super.viewDidDisappear(animated)
    }
}

// MARK: -

@available(
    iOS,
    introduced: 13.0,
    deprecated: 17.0,
    message: "It is not needed any more, as since iOS 17.0 `UITraitCollection`'s changes work well."
)
class TraitOverridingContainerViewControllerView: UIView {

    // MARK: Properties

    let contentView: UIView

    // MARK: Init

    init(frame: CGRect, contentView: UIView) {
        self.contentView = contentView
        super.init(frame: frame)
        addSubview(contentView)
        backgroundColor = .clear
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: UIView

    override func layoutSubviews() {
        super.layoutSubviews()
        contentView.frame = bounds
    }
}
