//
//  ProtocolViewController.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/12.
//

import UIKit

class ProtocolViewController: UIViewController,MessageDelegate {

    @IBOutlet weak var resultLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func didTapDog(_ sender: Any) {
        let dog = Dog(name: "小黑")

        playAnimal(animal: dog)
        
        resultLabel.text = "小黑：旺旺"
    }
    @IBAction func didTapRobot(_ sender: Any) {
        let robot = Robot(name: "R2")
        robot.makeSound()
        
        resultLabel.text = "R2：嗶嗶"
    }
    
    func playAnimal(animal: Animal) {
        animal.makeSound()
    }
    
    func didReceiveMessage(_ message: String) {
        resultLabel.text = message
    }
    
    //UIViewController 原本就有一個叫 prepare 的方法，我現在重新寫它，讓我在 Storyboard 跳頁之前，可以先準備我要做的事情。
    //我要跳去下一頁之前，先看看我要去的是不是 SecondViewController。如果是，就告訴第二頁：你的 delegate 是我。
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let secondVC = segue.destination as? SecondViewController {
            secondVC.delegate = self
        }
    }
}
