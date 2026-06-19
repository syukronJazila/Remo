//
//  SettingsView.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 18/06/26.
//

import SwiftUI

struct SettingsView: View {

    // MARK: - State
    @State private var enableNotifyBefore: Bool = true
    @State private var notifyBefore: Int = 15

    @State private var enableAlarm: Bool = true
    @State private var alarmSound: String = "Default"
    @State private var snoozeDuration: Int = 10

    @State private var enableOverdueNotify: Bool = true
    @State private var reminderInterval: Int = 15
    @State private var repeatUntilCompleted: Bool = false
    
    @State private var showNotifyPicker = false
    @State private var showSnoozePicker = false
    @State private var showReminderIntervalPicker = false
    @State private var showReminderFlow: Bool = false

    // MARK: - Options
    private let minuteOptions = [5, 10, 15, 20, 25, 30, 60]
    private let soundOptions = ["Default", "Chime", "Bell", "None"]

    // MARK: - Body
    var body: some View {
        NavigationStack {
            List {

                // MARK: Reminder Flow
                Section {
                    Button {
                        showReminderFlow = true
                    } label: {
                        HStack {
                            Text("Reminder Flow")
                                .foregroundColor(Color(.label))
                            
                            Spacer()
                            
                            Text("Detail")
                                .foregroundColor(Color(.secondaryLabel))
                                .padding(.trailing, 8)
                            
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundColor(Color(.tertiaryLabel))
                        }
                    }
                } header: {
                    Color.clear
                        .frame(height: 1)
                }
                .listRowBackground(
                    RoundedRectangle(cornerRadius: 26)
                        .fill(Color(.orange).opacity(0.25))
                        .overlay(
                            RoundedRectangle(cornerRadius: 26)
                                .stroke(Color(.orange).opacity(0.5), lineWidth: 1)
                        )
                        .padding(.vertical, 2)
                )

                // MARK: Before Due
                Section {
                    // Enable Notify Before
                    Toggle(isOn: $enableNotifyBefore) {
                        Text("Enable Notify Before")                    }
                    .tint(Color(.main))

                    // Notify Before
                    Button {
                            withAnimation {
                                showNotifyPicker.toggle()
                            }
                        } label: {
                            HStack {
                                Text("Notify Before")
                                    .foregroundColor(Color(.label))

                                Spacer()

                                Text("\(notifyBefore) min")
                                    .foregroundColor(.secondary)
                            }
                        }

                        if showNotifyPicker {
                            Picker("", selection: $notifyBefore) {
                                ForEach(1...60, id: \.self) { minute in
                                    Text("\(minute) min")
                                        .tag(minute)
                                }
                            }
                            .pickerStyle(.wheel)
                            .labelsHidden()
                            .frame(height: 120)
                            .clipped()
                        }
                    
                } header: {
                    sectionHeader("Before Due")
                }

                // MARK: Due Time
                Section {
                    // Enable Alarm
                    Toggle(isOn: $enableAlarm) {
                        Text("Enable Alarm")
                    }
                    .tint(Color(.main))

                    // Alarm Sound
                    Picker("Alarm Sound", selection: $alarmSound) {
                        ForEach(soundOptions, id: \.self) { sound in
                            Text(sound)
                                .tag(sound)
                        }
                    }
                    .foregroundColor(Color(.label))
                    .tint(Color(.secondaryLabel))
                    
                    
                    // Snooze Duration
                    Button {
                        withAnimation {
                            showSnoozePicker.toggle()
                        }
                    } label: {
                        HStack {
                            Text("Snooze Duration")
                                .foregroundColor(Color(.label))

                            Spacer()

                            Text("\(snoozeDuration) min")
                                .foregroundColor(.secondary)
                        }
                    }

                    if showSnoozePicker {
                        Picker("", selection: $snoozeDuration) {
                            ForEach(1...60, id: \.self) { minute in
                                Text("\(minute) min")
                                    .tag(minute)
                            }
                        }
                        .pickerStyle(.wheel)
                        .labelsHidden()
                        .frame(height: 120)
                        .clipped()
                    }
                } header: {
                    sectionHeader("Due Time")
                }

                // MARK: Overdue
                Section {
                    // Enable Overdue Notify
                    Toggle(isOn: $enableOverdueNotify) {
                        Text("Enable Overdue Notify")
                    }
                    .tint(Color(.main))

                    // Reminder Interval
                    Button {
                        withAnimation {
                            showReminderIntervalPicker.toggle()
                        }
                    } label: {
                        HStack {
                            Text("Reminder Interval")
                                .foregroundColor(Color(.label))

                            Spacer()

                            Text("\(reminderInterval) min")
                                .foregroundColor(.secondary)
                        }
                    }

                    if showReminderIntervalPicker {
                        Picker("", selection: $reminderInterval) {
                            ForEach(1...60, id: \.self) { minute in
                                Text("\(minute) min")
                                    .tag(minute)
                            }
                        }
                        .pickerStyle(.wheel)
                        .labelsHidden()
                        .frame(height: 120)
                        .clipped()
                    }

                    // Repeat Until Completed
                    Toggle(isOn: $repeatUntilCompleted) {
                        Text("Repeat Until Completed")
                    }
                    .tint(Color(.main))
                } header: {
                    sectionHeader("Overdue")
                }
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .background(Color(.systemGroupedBackground))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Settings")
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
            .sheet(isPresented: $showReminderFlow) {
                ReminderFlowSheetView()
                    .presentationDetents([.height(600), .large])
            }
        }
    }

    // MARK: - Section Header
    private func sectionHeader(_ title: String) -> some View {
        Text(title)
            .font(.body)
            .fontWeight(.semibold)
            .foregroundColor(Color(.secondaryLabel))
            .textCase(nil)
            .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
            .padding(.vertical, 10)
            .padding(.horizontal, 16)
    }
}

#Preview {
    SettingsView()
}
