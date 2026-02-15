//
//  ConcurrencyViewModel.swift
//  practice_1
//
//  Created by Sarvad Shetty on 15/02/2026.
//

import SwiftUI

@MainActor
@Observable
final class ConcurrencyViewModel {
    var items: [Item] = []
    var isLoading = false
    
    private let service = DataService()
    private var currentTask: Task<Void, Never>?
    
    func loadItems() {
        isLoading = true
        items.removeAll()
        
        currentTask = Task {
            do {
                try await withThrowingTaskGroup(of: Item.self) { group in
                    // add task and let it resolve in group tasks
                    for i in 1...5 {
                        //background
                        group.addTask {
                            try await self.service.fetchItem(value: i)
                        }
                    }
                    
                    // get resolved values
                    // performace issues, due to constant context switching to main actor during items.append
//                    for try await item in group {
//                        items.append(item)
//                    }
                    
                    let results = try await group.reduce(into: [Item]()) { partial, item in
                        partial.append(item)
                    }
                    
                    await MainActor.run {
                        items = results
                    }
                }
            } catch (let e) {
                print("Error: \(e.localizedDescription)")
            }
            
            isLoading = false
        }
    }
    
    func cancelLoading() {
        currentTask?.cancel()
        isLoading = false
    }
    
    func clearCache() async {
        await self.service.clear()
        items = []
    }
}
