//
//  CodableViewController.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/25.
//

import UIKit

class CodableViewController: UIViewController {
    
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var ageLabel: UILabel!
   
    @IBOutlet weak var resultLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    @IBAction func didTapDecode(_ sender: Any) {
        
        //如果找到 User.json，就把它的位置放進 url；找不到就直接結束
        guard let url = Bundle.main.url(forResource: "User", withExtension: "json") else {
            return
        }
        
        //去這個 URL 指定的位置，把檔案內容讀進來
        let data = try! Data(contentsOf: url)
        
        //幫我把這份 JSON 翻譯成我指定的 Swift Struct
        let decoder = JSONDecoder()
        
        //把 data 裡的 JSON 解碼成 User，成功後存到 user
        let user = try! decoder.decode(User.self, from: data)
        
        nameLabel.text = "Name: \(user.name)"
        ageLabel.text = "Age: \(user.age)"
        
        
        
    }
    
    @IBAction func didTapEncode(_ sender: Any) {
        
        let user = User(name: "Kai", age: 25)

        //把 Swift 物件翻譯成 JSON 的翻譯員
        let encoder = JSONEncoder()
        
        let data = try! encoder.encode(user)
        
        let jsonString = String(data: data, encoding: .utf8)
        
        print(jsonString)
        
        
    }
    
    @IBAction func didTapDecodeUsers(_ sender: Any) {
        guard let url = Bundle.main.url(forResource: "Users", withExtension: "json") else {
            return
        }
        
        let data = try! Data(contentsOf: url)
        
        let decoder = JSONDecoder()
        
        //幫我把 JSON 變成很多個 User 的陣列
        let users = try! decoder.decode([User].self, from: data)
        
        var result = ""
        
        for user in users {
            result += "Name: \(user.name), Age: \(user.age)\n"
        }
        
        resultLabel.text = result
    }
    
    
}
