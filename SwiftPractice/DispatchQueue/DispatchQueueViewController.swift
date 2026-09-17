//
//  DispatchQueueViewController.swift
//  SwiftPractice
//
//  Created by kai on 2026/9/17.
//耗時工作 → Global Queue
//UI 更新 → Main Queue

import UIKit

class DispatchQueueViewController: UIViewController {

    @IBOutlet weak var resultLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    @IBAction func didTapRun(_ sender: Any) {

        
        //DispatchQueue.global() 背景工作例如：網路請求、很耗時間的計算、處理大量資料
        DispatchQueue.global().async {
            //模擬背景工作
            print("背景工作開始")
            
            sleep(2)
            
            print("背景工作完成")
            
            DispatchQueue.main.async {
                self.resultLabel.text = "完成"
            }
        }

    }


}
