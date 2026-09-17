//
//  TimerViewController.swift
//  SwiftPractice
//
//  Created by kai on 2026/9/17.
//

import UIKit
import Foundation

class TimerViewController: UIViewController {

    @IBOutlet weak var timerLabel: UILabel!
    
    var timer: Timer? //把計時器存起來
    var count = 0 //記錄目前數到幾秒
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    


    @IBAction func didTapStart(_ sender: Any) {
        timer?.invalidate()
        
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
            self.count += 1
            self.timerLabel.text = "\(self.count)"
        }
        
    }
    
    @IBAction func didTapStop(_ sender: Any) {
        timer?.invalidate() //停止 Timer
        
        timer = nil //把 Timer 變數清空
        
        
        count = 0
        timerLabel.text = "0"

    }
    
    
}
