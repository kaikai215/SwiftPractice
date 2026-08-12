//
//  ARCModels1.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/6.
//

// Strong → Strong（Memory Leak）
import Foundation

class PersonStrong {

    let name: String
    var apartment: ApartmentStrong?

    init(name: String) {
        self.name = name
        print("✅ PersonStrong \(name) 初始化")
    }

    deinit {
        print("❌ PersonStrong \(name) 釋放")
    }
}

class ApartmentStrong {

    let unit: String

    // Strong Reference
    var tenant: PersonStrong?

    init(unit: String) {
        self.unit = unit
        print("✅ ApartmentStrong \(unit) 初始化")
    }

    deinit {
        print("❌ ApartmentStrong \(unit) 釋放")
    }
}
