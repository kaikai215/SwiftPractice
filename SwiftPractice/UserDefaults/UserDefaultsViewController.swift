//
//  UserDefaultsViewController.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/25.
//

import UIKit

class UserDefaultsViewController: UIViewController {
    
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var resultLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        let saveName = UserDefaults.standard.string(forKey: "userName")
        
        resultLabel.text = saveName
    }
    
    @IBAction func didTapSave(_ sender: Any) {
        
        let name = nameTextField.text
        
        //取得 App 的 UserDefaults .set我要儲存東西 我要儲存的內容 這筆資料的名字叫 username
        UserDefaults.standard.set(name, forKey: "userName")
        
        let savedName = UserDefaults.standard.string(forKey: "username")
                
        resultLabel.text = savedName
        
    }
    


}
