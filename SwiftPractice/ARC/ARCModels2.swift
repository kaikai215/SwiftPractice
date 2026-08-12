//
//  ARCModels2.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/6.
//

// Strong → Weak
import Foundation

class PersonWeak {

    let name: String
    var apartment: ApartmentWeak?

    init(name: String) {
        self.name = name
        print("✅ PersonWeak \(name) 初始化")
    }

    deinit {
        print("❌ PersonWeak \(name) 釋放")
    }
}

class ApartmentWeak {

    let unit: String

    weak var tenant: PersonWeak?

    init(unit: String) {
        self.unit = unit
        print("✅ ApartmentWeak \(unit) 初始化")
    }

    deinit {
        print("❌ ApartmentWeak \(unit) 釋放")
    }
}
