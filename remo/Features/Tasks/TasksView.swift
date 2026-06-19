//
//  TasksView.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 17/06/26.
//

import SwiftUI

struct TasksView: View {
    // MARK: - State
    @State private var selectedDate: Date = Date()
    @State private var currentMonth: Date = Date()
    @State private var isOverdueExpanded: Bool = false
    @State private var isNoScheduleExpanded: Bool = false
    @State private var isCalendarCollapsed = false

    // MARK: - Dummy Data
    @State private var allTasks: [TaskModel] = {
        let calendar = Calendar.current
        let today = Date()

        return [
            TaskModel(name: "Pay Rent", dateTimeString: "Yesterday, 19:00", isOverdue: true, hasRepeat: false),
            TaskModel(name: "Send Money to Sister", dateTimeString: "Yesterday, 21:00", isOverdue: true, hasRepeat: false),
            TaskModel(name: "Buy Groceries", dateTimeString: "Yesterday, 09:00", isOverdue: true, hasRepeat: false),
            TaskModel(name: "Read Swift Book", dateTimeString: "No Schedule", isOverdue: false, hasRepeat: false),
            TaskModel(name: "Buy Groceries", dateTimeString: "Today, 10:00", isOverdue: false, hasRepeat: false),
            TaskModel(name: "Pay Internet Bill", dateTimeString: "Today, 12:30", isOverdue: false, hasRepeat: true),
            TaskModel(name: "Pay Internet Bill", dateTimeString: "Today, 12:30", isOverdue: false, hasRepeat: true),
            TaskModel(name: "Pay Internet Bill", dateTimeString: "Today, 12:30", isOverdue: false, hasRepeat: true),
            TaskModel(name: "Pay Internet Bill", dateTimeString: "Today, 12:30", isOverdue: false, hasRepeat: true),
            TaskModel(name: "Pay Internet Bill", dateTimeString: "Today, 12:30", isOverdue: false, hasRepeat: true),
            TaskModel(name: "Pay Internet Bill", dateTimeString: "Today, 12:30", isOverdue: false, hasRepeat: true),
            TaskModel(name: "Pay Internet Bill", dateTimeString: "Today, 12:30", isOverdue: false, hasRepeat: true),
            TaskModel(name: "Pay Internet Bill", dateTimeString: "Today, 12:30", isOverdue: false, hasRepeat: true),
            TaskModel(name: "Team Meeting", dateTimeString: "Tomorrow, 09:00", isOverdue: false, hasRepeat: true),
            TaskModel(name: "Gym Session", dateTimeString: "Tomorrow, 17:00", isOverdue: false, hasRepeat: false),
        ]
    }()

    // MARK: - Computed
    private var overdueTasks: [TaskModel] {
        allTasks.filter { $0.isOverdue }
    }

    private var noScheduleTasks: [TaskModel] {
        allTasks.filter { $0.dateTimeString == "No Schedule" && !$0.isOverdue }
    }

    private var tasksForSelectedDate: [TaskModel] {
        let calendar = Calendar.current
        let today = Date()

        return allTasks.filter { task in
            guard !task.isOverdue, task.dateTimeString != "No Schedule" else { return false }

            if task.dateTimeString.hasPrefix("Today") {
                return calendar.isDate(selectedDate, inSameDayAs: today)
            } else if task.dateTimeString.hasPrefix("Tomorrow") {
                let tomorrow = calendar.date(byAdding: .day, value: 1, to: today)!
                return calendar.isDate(selectedDate, inSameDayAs: tomorrow)
            }
            return false
        }
    }

    private var selectedDateLabel: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM yyyy"
        return formatter.string(from: selectedDate)
    }

    // MARK: - Body
    var body: some View {
        NavigationStack {
            VStack(spacing: 0){
                // MARK: Kalender
                CalendarView(
                    selectedDate: $selectedDate,
                    currentMonth: $currentMonth,
                    isCollapsed: $isCalendarCollapsed
                )
                .padding(.top, 16)
                .padding(.horizontal, 16)
                .background(Color(.systemGroupedBackground))
                
                List {
                    // MARK: Overdue Section
                    if !overdueTasks.isEmpty {
                        Section {
                            if isOverdueExpanded {
                                ForEach($allTasks) { $task in
                                    if task.isOverdue {
                                        TaskRowView(task: $task) {
                                            allTasks.removeAll { $0.id == task.id }
                                        } onDuplicate: {
                                            let copy = TaskModel(
                                                name: "\(task.name) Copy",
                                                dateTimeString: task.dateTimeString,
                                                isOverdue: task.isOverdue,
                                                hasRepeat: task.hasRepeat
                                            )
                                            allTasks.append(copy)
                                        }
                                    }
                                }
                            }
                        } header: {
                            HStack {
                                Text("Overdue")
                                    .font(.headline)
                                    .foregroundColor(Color(.label))

                                Spacer()

                                HStack(spacing: 14) {
                                    Text("\(overdueTasks.count) task")
                                        .foregroundColor(.red)
                                        .font(.callout)

                                    Image(systemName: isOverdueExpanded ? "chevron.down" : "chevron.right")
                                        .font(.title3)
                                        .foregroundColor(Color(.label))
                                }
                            }
                            .textCase(nil)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .onTapGesture {
                                withAnimation(.easeInOut(duration: 0.25)) {
                                    isOverdueExpanded.toggle()
                                }
                            }
                            .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                            .padding(.bottom, 12)
                        } footer: {
                            Spacer()
                                .frame(height: 28)
                                .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                        }
                    }

                    // MARK: No Schedule Section
                    if !noScheduleTasks.isEmpty {
                        Section {
                            if isNoScheduleExpanded {
                                ForEach($allTasks) { $task in
                                    if task.dateTimeString == "No Schedule" && !task.isOverdue {
                                        TaskRowView(task: $task) {
                                            allTasks.removeAll { $0.id == task.id }
                                        } onDuplicate: {
                                            let copy = TaskModel(
                                                name: "\(task.name) Copy",
                                                dateTimeString: task.dateTimeString,
                                                isOverdue: task.isOverdue,
                                                hasRepeat: task.hasRepeat
                                            )
                                            allTasks.append(copy)
                                        }
                                    }
                                }
                            }
                        } header: {
                            HStack {
                                Text("No Schedule")
                                    .font(.headline)
                                    .foregroundColor(Color(.label))

                                Spacer()

                                HStack(spacing: 14) {
                                    Text("\(noScheduleTasks.count) task")
                                        .foregroundColor(Color(.label))
                                        .font(.callout)

                                    Image(systemName: isNoScheduleExpanded ? "chevron.down" : "chevron.right")
                                        .font(.title3)
                                        .foregroundColor(Color(.label))
                                }
                            }
                            .textCase(nil)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .onTapGesture {
                                withAnimation(.easeInOut(duration: 0.25)) {
                                    isNoScheduleExpanded.toggle()
                                }
                            }
                            .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                            .padding(.bottom, 12)
                        } footer: {
                            Spacer()
                                .frame(height: 28)
                                .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                        }
                    }

                    // MARK: Selected Date Section
                    Section {
                        if tasksForSelectedDate.isEmpty {
                            Text("No tasks for this date")
                                .font(.subheadline)
                                .foregroundColor(Color(.secondaryLabel))
                                .frame(maxWidth: .infinity, alignment: .center)
                                .listRowBackground(Color.clear)
                                .listRowSeparator(.hidden)
                                .padding(.vertical, 12)
                        } else {
                            ForEach($allTasks) { $task in
                                let isForDate: Bool = {
                                    guard !task.isOverdue, task.dateTimeString != "No Schedule" else { return false }
                                    let calendar = Calendar.current
                                    let today = Date()
                                    if task.dateTimeString.hasPrefix("Today") {
                                        return calendar.isDate(selectedDate, inSameDayAs: today)
                                    } else if task.dateTimeString.hasPrefix("Tomorrow") {
                                        let tomorrow = calendar.date(byAdding: .day, value: 1, to: today)!
                                        return calendar.isDate(selectedDate, inSameDayAs: tomorrow)
                                    }
                                    return false
                                }()

                                if isForDate {
                                    TaskRowView(task: $task) {
                                        allTasks.removeAll { $0.id == task.id }
                                    } onDuplicate: {
                                        let copy = TaskModel(
                                            name: "\(task.name) Copy",
                                            dateTimeString: task.dateTimeString,
                                            isOverdue: task.isOverdue,
                                            hasRepeat: task.hasRepeat
                                        )
                                        allTasks.append(copy)
                                    }
                                }
                            }
                        }
                    } header: {
                        Text("Today - \(selectedDateLabel)")
                            .font(.headline)
                            .foregroundColor(Color(.label))
                            .textCase(nil)
                            .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                            .padding(.bottom, 12)
                    } footer: {
                        Spacer()
                            .frame(height: 28)
                            .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                    }
                }
                .padding(.top, 32)
                .coordinateSpace(name: "scroll")
//                .onPreferenceChange(ScrollOffsetKey.self) { offset in
//                    withAnimation(.easeInOut(duration: 0.25)) {
//                        isCalendarCollapsed = offset < -50
//                    }
//                }
                .onPreferenceChange(ScrollOffsetKey.self) { offset in
                    print("woi OFFSET =", offset)

                    withAnimation(.easeInOut(duration: 0.25)) {
                        isCalendarCollapsed = offset < -50
                    }
                }
                .listStyle(.insetGrouped)
                .scrollContentBackground(.hidden)
                .background(Color(.systemGroupedBackground))
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        Text("Tasks")
                            .font(.title2)
                            .fontWeight(.semibold)
                    }

                    ToolbarItem(placement: .topBarTrailing) {
                        Button(action: {}) {
                            Image(systemName: "ellipsis")
                                .foregroundColor(.primary)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    TasksView()
}
