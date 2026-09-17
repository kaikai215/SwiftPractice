//
//  NetworkViewController.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/25.
//

import UIKit

class NetworkViewController: UIViewController {
    
    private let networkService = NetworkService()

    @IBOutlet weak var resultLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func didTapGetUsers(_ sender: Any) {
                
        networkService.fetchUsers { users in
            
            //回到主執行緒，然後更新 UI
            DispatchQueue.main.async {
                let user = users[0]
                
                self.resultLabel.text = """
                    Name: \(user.name)
                    Username: \(user.username)
                    Email: \(user.email)
                    """
            }
        }
    }
    


}
