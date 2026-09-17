//
//  FruitDetailViewController.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/25.
//

import UIKit

class FruitDetailViewController: UIViewController {
    
    @IBOutlet weak var fruitLabel: UILabel!
    
    var fruitName: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        fruitLabel.text = fruitName
    }


}
