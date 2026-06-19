//
//  TaskStore.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 18/06/26.
//

import SwiftUI
import Combine

class TaskStore: ObservableObject {
    @Published var tasks: [TaskModel] = [
        // Overdue
        TaskModel(name: "Pay Rent", dateTimeString: "Yesterday, 19:00", isOverdue: true, hasRepeat: false),
        TaskModel(name: "Send Money to Sister", dateTimeString: "Yesterday, 21:00", isOverdue: true, hasRepeat: false),
        TaskModel(name: "Buy Groceries", dateTimeString: "Yesterday, 09:00", isOverdue: true, hasRepeat: false),
        // No Schedule
        TaskModel(name: "Read Swift Book", dateTimeString: "No Schedule", isOverdue: false, hasRepeat: false),
        // Today
        TaskModel(name: "Buy Groceries", dateTimeString: "Today, 10:00", isOverdue: false, hasRepeat: false),
        TaskModel(name: "Pay Internet Bill", dateTimeString: "Today, 12:30", isOverdue: false, hasRepeat: true),
        // Tomorrow
        TaskModel(name: "Team Meeting", dateTimeString: "Tomorrow, 09:00", isOverdue: false, hasRepeat: true),
        TaskModel(name: "Gym Session", dateTimeString: "Tomorrow, 17:00", isOverdue: false, hasRepeat: false),
    ]

    func addTask(_ task: TaskModel) {
        tasks.append(task)
    }

    func delete(_ task: TaskModel) {
        tasks.removeAll { $0.id == task.id }
    }

    func duplicate(_ task: TaskModel) {
        let copy = TaskModel(
            name: "\(task.name) Copy",
            dateTimeString: task.dateTimeString,
            isOverdue: task.isOverdue,
            hasRepeat: task.hasRepeat
        )
        tasks.append(copy)
    }

    func update(_ task: TaskModel) {
        if let i = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[i] = task
        }
    }
}
