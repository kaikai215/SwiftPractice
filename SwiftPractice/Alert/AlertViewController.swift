//
//  AlertViewController.swift
//  SwiftPractice
//
//  Created by kai on 2026/9/17.
//

import UIKit

class AlertViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    @IBAction func didTapAlert(_ sender: Any) {
        
        // preferredStyle: .alert顯示的是一般的 Alert 視窗。
        let alert = UIAlertController(title: "提示", message: "這是一個Alert", preferredStyle: .alert)
        
        let okAction = UIAlertAction(title: "確定", style: .destructive) { _ in
            print("使用者按了確認")
        }
        
        let cancelAction = UIAlertAction(title: "取消", style: .cancel) { _ in
            print("使用者按了取消")
        }
        
        alert.addAction(okAction)
        alert.addAction(cancelAction)
        
        present(alert, animated: true) //把這個 Alert 顯示到畫面上
    }
    

}
