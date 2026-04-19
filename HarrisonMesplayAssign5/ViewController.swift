//
//  ViewController.swift
//  HarrisonMesplayAssign5
//
//  Created by Mesplay, Harrison W. on 4/18/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate, AddtodoDelegate {

    var todoList: [String] = []
    
    @IBOutlet weak var tableView: UITableView!
    
    @IBAction func unwindFromProperty(_ segue: UIStoryboardSegue) {
        if let sourceVC = segue.source as? PropertyViewController, let item = sourceVC.newItem, !item.isEmpty {
            todoList.append(item)
            //debug
            print("Added: ", item)
            tableView.reloadData()
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToDelegateVC" {
            if let dest = segue.destination as? DelegateViewController {
                dest.delegate = self
            }
        }
    }
    
    func didAddtodo(_ item: String) {
        todoList.append(item)
        tableView.reloadData()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        tableView.delegate = self
        tableView.dataSource = self
        
        let center = NotificationCenter.default
        center.addObserver(forName: .toDoDidInsert, object: nil, queue: .main) { notification in
            if let todo = notification.userInfo?[Key.todo] as? String {
                self.todoList.append(todo)
                self.tableView.reloadData()
            }
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return todoList.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = todoList[indexPath.row]
        return cell
    }
}
