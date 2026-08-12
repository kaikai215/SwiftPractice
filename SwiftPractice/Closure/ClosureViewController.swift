//
//  ClosureViewController.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/11.
//

import UIKit

class ClosureViewController: UIViewController {

    @IBOutlet weak var resultLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    // 基本 closure
    @IBAction func didTapBasicClosure(_ sender: Any) {
        let add = { (a: Int, b: Int) -> Int in
            return a + b
        }
        let result = add(3, 5)

        resultLabel.text = "結果 \(result)"
    }

    // 按照指定的規則重新排列陣列
    @IBAction func didTapSorted(_ sender: Any) {
        let numbers = [3, 5, 1, 2, 4]

        let result = numbers.sorted { (a: Int, b: Int) -> Bool in
            return a > b
        }

        resultLabel.text = "結果 \(result)"
    }

    // 按照條件篩選，只留下符合條件的元素
    @IBAction func didTapFilter(_ sender: Any) {
        let numbers = [1, 2, 3, 4, 5, 6]

        let result = numbers.filter { (number: Int) -> Bool in
            return number % 2 == 0
        }

        resultLabel.text = "結果 \(result)"
    }

    // 將陣列中的每一個元素拿出來加工，產生新的陣列
    @IBAction func didTapMap(_ sender: Any) {
        let numbers = [1, 2, 3, 4]

        let result = numbers.map { (number: Int) -> Int in
            return number * 10
        }

        resultLabel.text = "結果 \(result)"
    }

    @IBAction func didTapCompletion(_ sender: Any) {
        resultLabel.text = "處理中..."

        doSomethingTwo { message in
            self.resultLabel.text = message
        }
    }

    // 建立一個 doSomething 函數，它會收到一個叫 completion 的 Closure，而且這個 Closure 可以晚一點才執行。
    // completion：完成後要做的事情；() -> Void：不需要輸入，也沒有回傳值；@escaping：可以晚一點才執行
    func doSomething(completion: @escaping () -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            completion()
        }
    }

    // Closure 需要一個 String，但不需要回傳東西。
    func doSomethingTwo(completion: @escaping (String) -> Void) {
        print("開始做事情")

        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            print("事情完成")
            completion("工作完成！")
        }
    }
}
