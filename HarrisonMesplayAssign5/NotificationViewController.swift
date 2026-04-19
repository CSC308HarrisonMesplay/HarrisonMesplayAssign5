//
//  NotificationViewController.swift
//  HarrisonMesplayAssign5
//
//  Created by Mesplay, Harrison W. on 4/18/26.
//

import UIKit

class NotificationViewController: UIViewController {
    
    @IBOutlet weak var userInput: UITextField!
    
    @IBAction func saveTapped(_ sender: UIBarButtonItem) {
        guard let text = userInput.text, !text.isEmpty else { return }
        
        let center = NotificationCenter.default
        center.post(
            name: .toDoDidInsert,
            object: nil,
            userInfo: [Key.todo: text])
        navigationController?.popViewController(animated: true)
    }
    override func viewDidLoad() {
            super.viewDidLoad()
            // Do any additional setup after loading the view.
            
    }
}
