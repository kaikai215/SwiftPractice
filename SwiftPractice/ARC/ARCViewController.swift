//
//  ARCViewController.swift
//  SwiftPractice
//
//  Created by kai on 2026/8/6.
//

import UIKit

class ARCViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func didTapStrong(_ sender: Any) {
        print("\n========== Strong → Strong ==========")

        var alice: PersonStrong? = PersonStrong(name: "Alice")
        var room101: ApartmentStrong? = ApartmentStrong(unit: "101")

        alice?.apartment = room101
        room101?.tenant = alice

        print("準備設為 nil")

        alice = nil
        room101 = nil

        print("測試結束，沒有任何 deinit！")
    }

    @IBAction func didTapWeak(_ sender: Any) {
        print("\n========== Strong → Weak ==========")

        var bob: PersonWeak? = PersonWeak(name: "Bob")
        var room102: ApartmentWeak? = ApartmentWeak(unit: "102")

        bob?.apartment = room102
        room102?.tenant = bob

        print("準備設為 nil")

        bob = nil
        room102 = nil

        print("測試結束")
    }

    @IBAction func didTapUnowned(_ sender: Any) {
        print("\n========== Unowned ==========")

        var john: Customer? = Customer(name: "John")

        john?.card = CreditCard(number: 12345678, customer: john!)

        print("準備設為 nil")

        john = nil

        print("測試結束")
    }
}
