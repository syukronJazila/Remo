//
//  TaskModel.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 18/06/26.
//

import SwiftUI

struct TaskModel: Identifiable, Equatable {
    let id = UUID()
    var name: String
    var dateTimeString: String
    var isOverdue: Bool
    var hasRepeat: Bool
    var isCompleted: Bool = false
}
