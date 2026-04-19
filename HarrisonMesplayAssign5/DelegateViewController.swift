//
//  DelegateViewController.swift
//  HarrisonMesplayAssign5
//
//  Created by Mesplay, Harrison W. on 4/18/26.
//

import UIKit

class DelegateViewController: UIViewController {
    
    @IBOutlet weak var userInput: UITextField!
    
    weak var delegate: AddtodoDelegate?
    
    @IBAction func saveTapped(_ sender: UIBarButtonItem) {
        guard let text = userInput.text, !text.isEmpty else { return }
        delegate?.didAddtodo(text)
        navigationController?.popViewController(animated: true)
    }
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
}
