//
//  HomeView.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 17/06/26.
//

import SwiftUI

struct HomeView: View {
    @State private var isOverdueExpanded: Bool = true
    @State private var overdueTasks: [TaskModel] = [
        TaskModel(name: "Pay Rent", dateTimeString: "Yesterday, 19:00", isOverdue: true, hasRepeat: false),
        TaskModel(name: "Send Money to Sister", dateTimeString: "Yesterday, 21:00", isOverdue: true, hasRepeat: false)
    ]
    @State private var todayTasks: [TaskModel] = [
        TaskModel(name: "Design Home Screen", dateTimeString: "Today, 10:00", isOverdue: false, hasRepeat: true),
        TaskModel(name: "Clean Room", dateTimeString: "Today, 14:00", isOverdue: false, hasRepeat: false),
        TaskModel(name: "Reply Internship Email", dateTimeString: "Today, 16:00", isOverdue: false, hasRepeat: false),
        TaskModel(name: "Review Presentation", dateTimeString: "Today, 17:00", isOverdue: false, hasRepeat: true),
        TaskModel(name: "Review Presentation", dateTimeString: "Today, 17:00", isOverdue: false, hasRepeat: true),
        TaskModel(name: "Review Presentation", dateTimeString: "Today, 17:00", isOverdue: false, hasRepeat: true),
        TaskModel(name: "Review Presentation", dateTimeString: "Today, 17:00", isOverdue: false, hasRepeat: true),
        TaskModel(name: "Review Presentation", dateTimeString: "Today, 17:00", isOverdue: false, hasRepeat: true)
    ]
    
    var body: some View {
        NavigationStack {
            List {
                if !overdueTasks.isEmpty {
                    // FIX: Hapus parameter (isExpanded:) dari inisialisasi Section
                    Section {
                        // Logika Dinamis: Konten kartu list hanya merendah jika status Expanded bernilai true
                        if isOverdueExpanded {
                            ForEach($overdueTasks) { $task in
                                TaskRowView(task: $task) {
                                    if let index = overdueTasks.firstIndex(of: task) {
                                        overdueTasks.remove(at: index)
                                    }
                                } onDuplicate: {
                                    let duplicatedTask = TaskModel(
                                        name: "\(task.name) Copy",
                                        dateTimeString: task.dateTimeString,
                                        isOverdue: task.isOverdue,
                                        hasRepeat: task.hasRepeat
                                    )
                                    overdueTasks.append(duplicatedTask)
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
                                    .foregroundColor(Color(.red))
                                    .font(.callout)
                                
                                Image(systemName: isOverdueExpanded ? "chevron.down" : "chevron.right")
                                    .font(.title3)
                                    .foregroundColor(Color(.label))
                            }
                            
                        }
                        .textCase(nil)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .onTapGesture {
                            // Animasi membuka dan menutup konten list di dalam seksi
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
                
                Section(header:
                    Text("Today")
                        .font(.headline)
                        .foregroundColor(Color(.label))
                        .textCase(nil)
                        .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                        .padding(.bottom, 12)
                ) {
                    ForEach($todayTasks) { $task in
                        TaskRowView(task: $task) {
                                // Logika Aksi Delete
                                if let index = todayTasks.firstIndex(of: task) {
                                    todayTasks.remove(at: index)
                                }
                            } onDuplicate: {
                                // Logika Aksi Duplicate (Membuat salinan tugas baru)
                                let duplicatedTask = TaskModel(
                                    name: "\(task.name) Copy",
                                    dateTimeString: task.dateTimeString,
                                    isOverdue: task.isOverdue,
                                    hasRepeat: task.hasRepeat
                                )
                                todayTasks.append(duplicatedTask)
                            }
                    }
                }
                
            }
            .padding(.top, 24)
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Priorities")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "ellipsis")
                            .foregroundColor(.primary)
                    }
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
