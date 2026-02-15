//
//  Item.swift
//  practice_1
//
//  Created by Sarvad Shetty on 15/02/2026.
//

import Foundation

struct Item: Identifiable, Sendable {
    let id = UUID()
    let value: Int
}
