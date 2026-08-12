//
//  ProtocolModels.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/12.
//

import Foundation

// 只要說自己是 Animal，就一定要有這些東西。
protocol Animal {
    var name: String { get }

    func makeSound()
}

// Dog 遵守 Animal 這份規則。
class Dog: Animal {
    let name: String

    init(name: String) {
        self.name = name
    }

    func makeSound() {
        print("\(name): 汪！")
    }
}

class Cat: Animal {
    let name: String

    init(name: String) {
        self.name = name
    }

    func makeSound() {
        print("\(name): 喵！")
    }
}

struct Robot: Animal {
    let name: String
    
    func makeSound() {
        print("\(name): 嗶！")
    }
}


protocol MessageDelegate: AnyObject {
    func didReceiveMessage(_ message: String)
}
