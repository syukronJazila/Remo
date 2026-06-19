//
//  AddTaskSheetView.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 18/06/26.
//

import SwiftUI

struct AddTaskSheetView: View {

    // MARK: - Environment
    @EnvironmentObject var taskStore: TaskStore
    @Environment(\.dismiss) private var dismiss

    // MARK: - State
    @State private var taskName: String = ""
    @State private var selectedDate: Date = Date()
    @State private var selectedTime: Date = Date()
    @State private var repeatOption: RepeatOption = .none
    @State private var isDateExpanded: Bool = false
    @State private var isTimeExpanded: Bool = false
    @State private var showDiscardAlert: Bool = false
    @State private var currentMonth: Date = Date()
    @State private var isCollapsed: Bool = false
    @FocusState private var isTitleFocused: Bool
    
    // MARK: - Computed
    private var hasInput: Bool {
        !taskName.trimmingCharacters(in: .whitespaces).isEmpty
    }

    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM yyyy"
        return formatter.string(from: selectedDate)
    }

    private var formattedTime: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: selectedTime)
    }

    // MARK: - Body
    var body: some View {
        VStack(spacing: 0) {

            // MARK: Header
            ZStack {
                Text("New Task")
                    .font(.headline)
                    .fontWeight(.semibold)

                HStack {
                    // Tombol X
                    Button {
                        if hasInput {
                            showDiscardAlert = true
                        } else {
                            dismiss()
                        }
                    } label: {
                        ZStack {
                            Circle()
                                .fill(Color(.systemGray5))
                                .frame(width: 44, height: 44)
                            Image(systemName: "xmark")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(Color(.label))
                        }
                    }

                    Spacer()

                    // Tombol Simpan
                    Button {
                        saveTask()
                    } label: {
                        ZStack {
                            Circle()
                                .fill(Color(.main))
                                .frame(width: 44, height: 44)
                            Image(systemName: "checkmark")
                                .font(.system(size: 17, weight: .bold))
                                .foregroundColor(.white)
                        }
                    }
                    .disabled(!hasInput)
                    .opacity(hasInput ? 1.0 : 0.4)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 24)

            // MARK: Form
            VStack(spacing: 0) {

                // Task Name
                TextField("Task Name...", text: $taskName)
                    .font(.body)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 16)
                    .accentColor(Color(.main))
                    .focused($isTitleFocused)

                Divider()
                    .padding(.horizontal, 16)
                    .padding(.bottom, 8)

                // Date Row
                VStack(spacing: 0) {
                    Button {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            isDateExpanded.toggle()
                            if isDateExpanded { isTimeExpanded = false }
                        }
                    } label: {
                        HStack {
                            Image(systemName: "calendar")
                                .font(.system(size: 17))
                                .foregroundColor(Color(.label))
                                .frame(width: 20)
                            Text("Date")
                                .font(.body)
                                .foregroundColor(Color(.label))

                            Spacer()

                            Text(formattedDate)
                                .font(.subheadline)
                                .foregroundColor(Color(.label))
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(Color(.systemGray5))
                                .clipShape(Capsule())
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                    }
                    .buttonStyle(.plain)

                    if isDateExpanded {
                        DatePicker(
                          "",
                          selection: $selectedDate,
                          displayedComponents: .date
                        )
                        .datePickerStyle(.graphical)
                        .tint(Color(.main))
                        .padding(.horizontal, 8)
                        .font(.caption2)
                        .transition(
                            .asymmetric(
                                insertion: .opacity.combined(with: .scale(scale: 0.98, anchor: .top)),
                                removal: .opacity
                            )
                        )
                        
                        Button("Remove Date") {
//                            selectedDate = nil
                        }
                        .foregroundColor(.red)
                        .font(.callout)
                        .padding(.bottom, 4)
                    }
                }
                .animation(
                    .spring(
                        response: 0.4,
                        dampingFraction: 0.85
                    ),
                    value: isDateExpanded
                )

                // Time Row
                VStack(spacing: 0) {
                    Button {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            isTimeExpanded.toggle()
                            if isTimeExpanded { isDateExpanded = false }
                        }
                    } label: {
                        HStack {
                            Image(systemName: "clock")
                                .font(.system(size: 17))
                                .foregroundColor(Color(.label))
                                .frame(width: 20)
                            Text("Time")
                                .foregroundColor(Color(.label))
                                .font(.body)

                            Spacer()

                            Text(formattedTime)
                                .font(.subheadline)
                                .foregroundColor(Color(.label))
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(Color(.systemGray5))
                                .clipShape(Capsule())
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                    }
                    .buttonStyle(.plain)

                    if isTimeExpanded {
                        DatePicker(
                            "",
                            selection: $selectedTime,
                            displayedComponents: .hourAndMinute
                        )
                        .datePickerStyle(.wheel)
                        .tint(Color(.main))
                        .labelsHidden()
                        .frame(maxWidth: .infinity)
                        .transition(
                            .asymmetric(
                                insertion: .opacity.combined(with: .scale(scale: 0.98, anchor: .top)),
                                removal: .opacity
                            )
                        )
                    }
                }

                // Repeat Row
                HStack {
                    Image(systemName: "repeat")
                        .font(.system(size: 17))
                        .foregroundColor(Color(.label))
                        .frame(width: 20)
                    Text("Repeat")
                        .foregroundColor(Color(.label))
                        .font(.body)

                    Spacer()

                    Picker("", selection: $repeatOption) {
                        ForEach(RepeatOption.allCases) { option in
                            Text(option.label).tag(option)
                        }
                    }
                    .tint(Color(.secondaryLabel))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
            }
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 26))
            .padding(.horizontal, 16)
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    isTitleFocused = true
                }
            }

            Spacer()
        }
        .background(Color(.systemGroupedBackground))
        .alert("Discard Task?", isPresented: $showDiscardAlert) {
            Button("Discard", role: .destructive) { dismiss() }
            Button("Keep Editing", role: .cancel) {}
        } message: {
            Text("You have unsaved changes. Are you sure you want to discard them?")
        }
    }

    // MARK: - Save
    private func saveTask() {
        guard hasInput else { return }

        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "HH:mm"
        let timeStr = dateFormatter.string(from: selectedTime)

        let calendar = Calendar.current
        let today = Date()

        let dateString: String
        if calendar.isDateInToday(selectedDate) {
            dateString = "Today, \(timeStr)"
        } else if calendar.isDateInTomorrow(selectedDate) {
            dateString = "Tomorrow, \(timeStr)"
        } else if calendar.isDateInYesterday(selectedDate) {
            dateString = "Yesterday, \(timeStr)"
        } else {
            dateFormatter.dateFormat = "d MMM, HH:mm"
            dateString = dateFormatter.string(from: selectedDate)
        }

        let newTask = TaskModel(
            name: taskName.trimmingCharacters(in: .whitespaces),
            dateTimeString: dateString,
            isOverdue: selectedDate < today && !calendar.isDateInToday(selectedDate),
            hasRepeat: repeatOption != .none
        )

        taskStore.addTask(newTask)
        dismiss()
    }
}

// MARK: - Repeat Option
enum RepeatOption: String, CaseIterable, Identifiable {
    case none, daily, weekly, monthly

    var id: String { rawValue }

    var label: String {
        switch self {
        case .none:    return "None"
        case .daily:   return "Daily"
        case .weekly:  return "Weekly"
        case .monthly: return "Monthly"
        }
    }
}

#Preview {
    AddTaskSheetView()
        .environmentObject(TaskStore())
}


//                        CalendarView(
//                            selectedDate: $selectedDate,
//                            currentMonth: $currentMonth,
//                            isCollapsed: $isCollapsed
//                        )
//                        .padding(.top, 16)
//                        .padding(.horizontal, 16)
