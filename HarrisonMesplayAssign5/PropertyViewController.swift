//
//  PropertyViewController.swift
//  HarrisonMesplayAssign5
//
//  Created by Mesplay, Harrison W. on 4/18/26.
//

import UIKit

class PropertyViewController: UIViewController {

    @IBOutlet weak var userInput: UITextField!
    
    var newItem: String?

    @IBAction func saveTapped(_ sender: UIBarButtonItem) {
        print("unwind")
        guard let text = userInput.text, !text.isEmpty else { return }
        newItem = userInput.text
        performSegue(withIdentifier: "unwindFromProperty", sender: self)
    }
    override func viewDidLoad() {
        super.viewDidLoad()

        
    }
}
