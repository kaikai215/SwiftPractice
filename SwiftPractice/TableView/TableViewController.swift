//
//  TableViewController.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/25.
//
//DataSource → 資料、畫什麼
//Delegate → 使用者怎麼操作、點了什麼

import UIKit

class TableViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    

    let fruits = ["Apple", "Banana", "Orange", "Grape"]
    
    @IBOutlet weak var tableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.dataSource = self
        tableView.delegate = self

    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return fruits.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "FruitCell", for: indexPath)
        
        cell.textLabel?.text = fruits [indexPath.row]
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let fruit = fruits[indexPath.row]
            
        print("你點了 \(fruit)")
        
        tableView.deselectRow(at: indexPath, animated: true)
        
        performSegue(withIdentifier: "FruitDetail", sender: fruit)
        
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard let destination = segue.destination as? FruitDetailViewController else {
            return
        }
        
        guard let fruit = sender as? String else {
            return
        }
        
        destination.fruitName = fruit
    }


}
