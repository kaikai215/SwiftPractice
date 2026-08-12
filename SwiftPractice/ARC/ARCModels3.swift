//
//  ARCModels3.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/6.
//

import Foundation

class Customer {

    let name: String
    var card: CreditCard?

    init(name: String) {
        self.name = name
        print("✅ Customer \(name) 初始化")
    }

    deinit {
        print("❌ Customer \(name) 釋放")
    }
}

class CreditCard {

    let number: Int

    unowned let customer: Customer

    init(number: Int, customer: Customer) {
        self.number = number
        self.customer = customer
        print("✅ CreditCard \(number) 初始化")
    }

    deinit {
        print("❌ CreditCard \(number) 釋放")
    }
}
