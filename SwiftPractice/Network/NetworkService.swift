//
//  NetworkService.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/25.
//

import Foundation

class NetworkService {
    
    func fetchUsers(completion: @escaping ([NetworkUser]) -> Void) {
        
        //去這個網址拿資料
        let url = URL(string: "https://jsonplaceholder.typicode.com/users")!
        
        
        // URLSession.shared : 使用 Swift 的網路工具
        // dataTask(with: url) : 去這個 URL 拿資料
        // 後面的 { } 等網路請求完成之後，回來執行這裡的程式
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            guard error == nil else {
                print("發生錯誤：\(error!)")
                return
            }
            
            guard let data = data else {
                return
            }
            let decoder = JSONDecoder()
            let users = try! decoder.decode([NetworkUser].self, from: data)
            
            completion(users)
            
        }
        //開始執行這個網路任務
        task.resume()
    }
}
