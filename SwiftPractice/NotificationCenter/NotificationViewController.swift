//
//  NotificationViewController.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/25.
//

import UIKit

class NotificationViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func didTapSend(_ sender: Any) {
        // 發出名為 didSendMessage 的通知
        // 此時「接收頁」還在導覽堆疊底下，所以聽得到
        NotificationCenter.default.post(name: .didSendMessage, object: nil)
    }
}

// 幫這個通知取一個名字，叫 didSendMessage
extension Notification.Name {
    static let didSendMessage = Notification.Name("didSendMessage")
}
