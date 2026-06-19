//
//  NavigationViewModel.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 17/06/26.
//

import SwiftUI
import Combine

/// Representasi rute navigasi halaman utama pada aplikasi remo.
enum Route: Hashable {
    case priorities
    case tasks
    case settings
}

/// Manajer navigasi terpusat untuk mengendalikan alur tumpukan halaman (Stack Navigation).
final class NavigationViewModel: ObservableObject {
    @Published var path = NavigationPath()
    @Published var presentedSheet: SheetRoute?

    func presentAddTask() {
        presentedSheet = .addTask
    }
    
    func dismissSheet() {
        presentedSheet = nil
    }
    
    /// Navigasi menuju halaman utama Priorities
    func navigateToPriorities() {
        path.append(Route.priorities)
    }
    
    /// Navigasi menuju halaman kalender harian Tasks
    func navigateToTasks() {
        path.append(Route.tasks)
    }
    
    /// Navigasi menuju halaman konfigurasi pengingat Settings
    func navigateToSettings() {
        path.append(Route.settings)
    }
    
    /// Mundur satu halaman ke belakang
    func navigateBack() {
        if !path.isEmpty {
            path.removeLast()
        }
    }
    
    /// Mereset semua tumpukan halaman kembali ke halaman root awal
    func navigateToRoot() {
        path = NavigationPath()
    }
}
