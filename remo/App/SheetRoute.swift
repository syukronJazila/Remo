//
//  SheetRoute.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 17/06/26.
//

import Foundation

enum SheetRoute: Identifiable {
    case addTask

    var id: String {
        switch self {
        case .addTask:
            return "addTask"
        }
    }
}
