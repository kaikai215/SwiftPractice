//
//  UserModels.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/6.
//

import Foundation

class UserClass {
    var name: String // 屬性

    init(name: String) {
        self.name = name // 參數
        // 屬性 = 傳進來的參數
    }
}

struct UserStruct {
    var name: String
}
