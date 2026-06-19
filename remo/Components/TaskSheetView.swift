//
//  TaskSheetView.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 18/06/26.
//

import SwiftUI

struct TaskSheetView: View {

    // MARK: - Environment
    @EnvironmentObject var taskStore: TaskStore
    @Environment(\.dismiss) private var dismiss

    // MARK: - Init
    let task: TaskModel

    // MARK: - State (editable copy)
    @State private var editedName: String = ""
    @State private var editedDate: Date = Date()
    @State private var editedTime: Date = Date()
    @State private var editedRepeat: RepeatOption = .none
    @State private var isCompleted: Bool = false
    
    enum RepeatOption: String, CaseIterable {
        case none
        case daily
        case weekly
        case monthly

        var label: String {
            switch self {
            case .none: return "None"
            case .daily: return "Daily"
            case .weekly: return "Weekly"
            case .monthly: return "Monthly"
            }
        }
    }

    // MARK: - UI State
    @State private var isDateExpanded: Bool = false
    @State private var isTimeExpanded: Bool = false
    @State private var showDiscardAlert: Bool = false
    @State private var showSaveAlert: Bool = false

    // MARK: - Computed
    private var hasChanges: Bool {
        editedName != task.name ||
        (editedRepeat != .none) != task.hasRepeat ||
        !Calendar.current.isDate(editedDate, inSameDayAs: originalDate) ||
        formattedTime(from: editedTime) != originalTimeString
    }

    private var originalDate: Date {
        // Parse tanggal dari dateTimeString task
        let calendar = Calendar.current
        let today = Date()
        if task.dateTimeString.hasPrefix("Today") {
            return today
        } else if task.dateTimeString.hasPrefix("Tomorrow") {
            return calendar.date(byAdding: .day, value: 1, to: today) ?? today
        } else if task.dateTimeString.hasPrefix("Yesterday") {
            return calendar.date(byAdding: .day, value: -1, to: today) ?? today
        }
        // Format "d MMM, HH:mm"
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM, HH:mm"
        return formatter.date(from: task.dateTimeString) ?? today
    }

    private var originalTimeString: String {
        // Ambil bagian waktu dari dateTimeString
        let components = task.dateTimeString.components(separatedBy: ", ")
        return components.count > 1 ? components[1] : "00:00"
    }

    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM yyyy"
        return formatter.string(from: editedDate)
    }

    private func formattedTime(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: date)
    }

    // MARK: - Body
    var body: some View {
        VStack(spacing: 0) {

            // MARK: Header
            ZStack {
                HStack {
                    // Tombol X
                    Button {
                        if hasChanges {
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

                    // Tombol kanan: ellipsis atau checkmark (kalau ada perubahan)
                    Button {
                        if hasChanges {
                            showSaveAlert = true
                        }
                    } label: {
                        ZStack {
                            Circle()
                                .fill(hasChanges ? Color(.main) : Color(.systemGray5))
                                .frame(width: 44, height: 44)
                                .animation(.easeInOut(duration: 0.2), value: hasChanges)

                            Image(systemName: hasChanges ? "checkmark" : "ellipsis")
                                .font(.system(size: 17, weight: hasChanges ? .bold : .regular))
                                .foregroundColor(hasChanges ? .white : Color(.label))
                                .animation(.easeInOut(duration: 0.2), value: hasChanges)
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 24)

            // MARK: Form
            VStack(spacing: 0) {

                // Task Name + Checklist
                HStack(spacing: 12) {
                    // Checklist Button
                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            isCompleted.toggle()
                            // Update langsung ke store
                            var updated = task
                            updated.isCompleted = isCompleted
                            taskStore.update(updated)
                        }
                    } label: {
                        ZStack {
                            if isCompleted {
                                Image(systemName: "checkmark.circle.fill")
                                    .resizable()
                                    .frame(width: 22, height: 22)
                                    .foregroundColor(.green)
                            } else {
                                Circle()
                                    .stroke(Color(.separator), lineWidth: 1.5)
                                    .frame(width: 22, height: 22)
                            }
                        }
                    }
                    .buttonStyle(.plain)

                    // Task Name Field
                    TextField("Task Name...", text: $editedName)
                        .font(.body)
                        .accentColor(Color(.main))
                        .strikethrough(isCompleted, color: Color(.secondaryLabel))
                        .foregroundColor(isCompleted ? Color(.secondaryLabel) : Color(.label))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 16)

                Divider()
                    .padding(.horizontal, 16)
                    .padding(.bottom, 8)

                // Date Row
                VStack(spacing: 0) {
                    Button {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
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
                        DatePicker("", selection: $editedDate, displayedComponents: .date)
                            .datePickerStyle(.graphical)
                            .tint(Color(.main))
                            .padding(.horizontal, 8)
                            .transition(.asymmetric(
                                insertion: .opacity.combined(with: .scale(scale: 0.98, anchor: .top)),
                                removal: .opacity
                            ))
                    }
                }
                .animation(.spring(response: 0.4, dampingFraction: 0.85), value: isDateExpanded)

                // Time Row
                VStack(spacing: 0) {
                    Button {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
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
                                .font(.body)
                                .foregroundColor(Color(.label))

                            Spacer()

                            Text(formattedTime(from: editedTime))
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
                        DatePicker("", selection: $editedTime, displayedComponents: .hourAndMinute)
                            .datePickerStyle(.wheel)
                            .tint(Color(.main))
                            .labelsHidden()
                            .frame(maxWidth: .infinity)
                            .transition(.asymmetric(
                                insertion: .opacity.combined(with: .scale(scale: 0.98, anchor: .top)),
                                removal: .opacity
                            ))
                    }
                }
                .animation(.spring(response: 0.4, dampingFraction: 0.85), value: isTimeExpanded)

                // Repeat Row
                HStack {
                    Image(systemName: "repeat")
                        .font(.system(size: 17))
                        .foregroundColor(Color(.label))
                        .frame(width: 20)
                    Text("Repeat")
                        .font(.body)
                        .foregroundColor(Color(.label))

                    Spacer()

                    Picker("", selection: $editedRepeat) {
                        ForEach(RepeatOption.allCases, id: \.self) { option in
                            Text(option.label)
                                .tag(option)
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

            Spacer()
        }
        .background(Color(.systemGroupedBackground))
        .presentationDetents(hasChanges ? [.height(680)] : [.height(360)])
        .animation(.easeInOut(duration: 0.3), value: hasChanges)

        // MARK: - Alert: Discard Changes
        .alert("Discard Changes?", isPresented: $showDiscardAlert) {
            Button("Discard", role: .destructive) { dismiss() }
            Button("Keep Editing", role: .cancel) {}
        } message: {
            Text("You have unsaved changes. Are you sure you want to discard them?")
        }

        // MARK: - Alert: Confirm Save
        .alert("Save Changes?", isPresented: $showSaveAlert) {
            Button("Save") { saveChanges() }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Do you want to save the changes to this task?")
        }

        // MARK: - onAppear: populate state dari task
        .onAppear {
            editedName = task.name
            editedDate = originalDate
            isCompleted = task.isCompleted

            // Parse waktu dari dateTimeString
            let timeStr = originalTimeString
            let formatter = DateFormatter()
            formatter.dateFormat = "HH:mm"
            if let parsedTime = formatter.date(from: timeStr) {
                editedTime = parsedTime
            }

            // Parse repeat
            editedRepeat = task.hasRepeat ? .daily : .none
        }
    }

    // MARK: - Save Changes
    private func saveChanges() {
        let calendar = Calendar.current
        let today = Date()

        let timeStr = formattedTime(from: editedTime)
        let dateString: String

        if calendar.isDateInToday(editedDate) {
            dateString = "Today, \(timeStr)"
        } else if calendar.isDateInTomorrow(editedDate) {
            dateString = "Tomorrow, \(timeStr)"
        } else if calendar.isDateInYesterday(editedDate) {
            dateString = "Yesterday, \(timeStr)"
        } else {
            let formatter = DateFormatter()
            formatter.dateFormat = "d MMM, HH:mm"
            dateString = formatter.string(from: editedDate)
        }

        var updated = task
        updated.name = editedName
        updated.dateTimeString = dateString
        updated.hasRepeat = editedRepeat != .none
        updated.isOverdue = editedDate < today && !calendar.isDateInToday(editedDate)
        updated.isCompleted = isCompleted

        taskStore.update(updated)
        // Sheet tetap terbuka, tidak dismiss
    }
}

#Preview {
    TaskSheetView(task: TaskModel(
        name: "Laundry",
        dateTimeString: "Today, 19:51",
        isOverdue: false,
        hasRepeat: false
    ))
    .environmentObject(TaskStore())
}
