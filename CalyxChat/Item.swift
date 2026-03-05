//
//  Item.swift
//  CalyxChat
//
//  Created by Ilker Ugur Kaya on 5.03.2026.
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
