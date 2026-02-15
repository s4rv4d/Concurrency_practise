//
//  DataService.swift
//  practice_1
//
//  Created by Sarvad Shetty on 15/02/2026.
//

import Foundation

actor DataService {
    private var cache: [Item] = []
    
    func fetchItem(value: Int) async throws -> Item {
        try await Task.sleep(for: .seconds(0.5))
        let item = Item(value: value)
        cache.append(item)
        return item
    }
    
    func getCachedItems() -> [Item] {
        return cache
    }
    
    func clear() {
        cache.removeAll()
    }
}
