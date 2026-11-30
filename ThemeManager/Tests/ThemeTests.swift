//
//  ThemeTests.swift
//  ThemeManager
//
//  Created by Danil Komarov on 27.11.2024.
//

import Foundation
import UIKit
import XCTest
@testable import ThemeManager

// MARK: -

class ThemeTests: ThemeManagerTestCase {
    // MARK: Tests

    func test_initWorksAsExpected() {
        let aSUT: Theme = .init(
            name: "test_name",
            userInterfaceStyle: .init(userInterfaceStyle: .dark),
            customizedTraits: [UserInterfaceStyleCustomization(userInterfaceStyle: .light)],
            userValues: ["test_value": "test"]
        )

        XCTAssertEqual(aSUT.name, "test_name", "Name must be correct.")
        XCTAssertEqual(aSUT.userInterfaceStyle.value, .dark, "User interface style must be correct.")
        XCTAssertEqual(aSUT.customizedTraits.count, 1, "Customized traits count must be correct.")
        XCTAssertEqual(aSUT.userValues.count, 1, "User values count must be correct.")
        XCTAssertEqual(aSUT.userValues["test_value"] as? String, "test", "User value must be correct.")
    }
}
