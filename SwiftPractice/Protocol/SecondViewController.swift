//
//  SecondViewController.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/12.
//

import UIKit

class SecondViewController: UIViewController {

    weak var delegate: MessageDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    @IBAction func didTapSend(_ sender: Any) {
        
        //我的 delegate，我現在要傳訊息給你
        delegate?.didReceiveMessage("來自第二頁的訊息")
        
    }
    

}
