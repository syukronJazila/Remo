//
//  remoApp.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 17/06/26.
//

import SwiftUI
import SwiftData

@main
struct remoApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    @StateObject private var taskStore = TaskStore()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(taskStore)
        }
        .modelContainer(sharedModelContainer)
    }
}

#Preview {
    MainTabView()
}
