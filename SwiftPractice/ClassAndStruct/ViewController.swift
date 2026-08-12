//
//  ViewController.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/6.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var classStatusLabel: UILabel!
    @IBOutlet weak var structStatusLabel: UILabel!

    private var classA = UserClass(name: "kai")
    private var classB: UserClass?

    private var structA = UserStruct(name: "Abby")
    private var structB: UserStruct?

    override func viewDidLoad() {
        super.viewDidLoad()
        updateDisplay()
    }

    /// 點擊「測試 Class」按鈕
    @IBAction func didTapTestClass(_ sender: Any) {
        // 傳參考：classB 和 classA 指向同一塊記憶體
        classB = classA

        // 修改 B，A 也會跟著變（因為是同一隻小狗）
        classB?.name = "Bob(被B修改了)"

        updateDisplay()
    }

    @IBAction func didTapTestStruct(_ sender: Any) {
        // 傳值：structB 拿到一份完整的獨立複製
        structB = structA

        // 修改 B，A 完全不受影響（因為是兩盒獨立的積木）
        structB?.name = "David(被B修改了)"

        updateDisplay()
    }

    @IBAction func didTapReset(_ sender: Any) {
        classA = UserClass(name: "kai")
        classB = nil

        structA = UserStruct(name: "Abby")
        structB = nil

        updateDisplay()
    }

    private func updateDisplay() {
        let classBText = classB?.name ?? "nil(未指派)"
        classStatusLabel.text = """
            [Class - 傳參考(Reference)]
            · A的名字：\(classA.name)
            · B的名字：\(classBText)
            """

        let structBText = structB?.name ?? "nil (未指派)"
        structStatusLabel.text = """
            [Struct - 傳值 (Value)]
            · A的名字：\(structA.name)
            · B的名字：\(structBText)
            """
    }
}
