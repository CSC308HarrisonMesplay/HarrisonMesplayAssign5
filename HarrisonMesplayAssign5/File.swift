//
//  File.swift
//  HarrisonMesplayAssign5
//
//  Created by Mesplay, Harrison W. on 4/18/26.
//

import Foundation

extension Notification.Name {
    static let toDoDidInsert = Notification.Name("toDoDidInsert")
}
enum Key{
    static let todo = "todo"
}

protocol AddtodoDelegate: AnyObject {
    func didAddtodo(_ item: String)
}
