//
//  MainTabView.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 17/06/26.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    @State private var previousTab = 0
    @StateObject private var navVM = NavigationViewModel()

    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Priorities", systemImage: "checklist", value: 0) {
                NavigationStack {  
                    HomeView()
                }
            }
            Tab("Tasks", systemImage: "calendar", value: 1) {
                NavigationStack {
                    TasksView()
                }
            }
            Tab("Settings", systemImage: "gearshape", value: 2) {
                NavigationStack {
                    SettingsView()
                }
            }
            Tab("Add Task", systemImage: "plus", value: 3, role: .search) {
                Color.clear
            }
        
        }
        .tint(Color(.main))
        .onChange(of: selectedTab) { _, newValue in
            if newValue == 3 {
                selectedTab = previousTab
                navVM.presentAddTask()
            } else {
                previousTab = newValue
            }
        }
        .environmentObject(navVM)
        .sheet(item: $navVM.presentedSheet) { route in
            switch route {
            case .addTask:
                AddTaskSheetView()
                    .presentationDetents([.height(620)])
                    .presentationDragIndicator(.visible)
            }
        }
    }
}
