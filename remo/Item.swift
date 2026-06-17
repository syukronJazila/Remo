//
//  Item.swift
//  remo
//
//  Created by Muhammad Syukron Jazila on 17/06/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
