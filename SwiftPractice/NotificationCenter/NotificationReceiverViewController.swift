//
//  NotificationReceiverViewController.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/25.
//

import UIKit

class NotificationReceiverViewController: UIViewController {

    @IBOutlet weak var messageLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()

        // 開始監聽 didSendMessage；收到後執行 receiveNotification
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(receiveNotification),
            name: .didSendMessage,
            object: nil
        )
    }

    deinit {
        // 頁面釋放時取消監聽，避免殘留
        NotificationCenter.default.removeObserver(self)
    }

    @objc func receiveNotification() {
        messageLabel.text = "收到通知！"
    }
}
