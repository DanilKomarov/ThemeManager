//
//  ThemeManagerTestCase.swift
//  ThemeManager
//
//  Created by Danil Komarov on 28.11.2024.
//

import XCTest

// MARK: -

class ThemeManagerTestCase: XCTestCase {
    override class var defaultTestSuite: XCTestSuite {
        let suite = XCTestSuite(forTestCaseClass: self)
        let newSuite = XCTestSuite(name: suite.name)
        for test in suite.tests {
            if #available(iOS 17.0, *) {
                newSuite.addTest(test)
            } else {
                if !test.name.hasSuffix("_iOS17Only]") {
                    newSuite.addTest(test)
                }
            }
        }

        return newSuite
    }
}
