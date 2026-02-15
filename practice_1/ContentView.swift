//
//  ContentView.swift
//  practice_1
//
//  Created by Sarvad Shetty on 15/02/2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var viewModel = ConcurrencyViewModel()
    
    var body: some View {
        VStack(spacing: 20) {
            if viewModel.isLoading {
                ProgressView()
            }
            
            List(viewModel.items) { item in
                Text("Value: \(item.value)")
            }
            
            HStack {
                Button("Load Items") {
                    viewModel.loadItems()
                }
                
                Button("Cancel") {
                    viewModel.cancelLoading()
                }
                
                Button("Clear") {
                    Task {
                        await viewModel.clearCache()
                    }
                }
            }
        }.padding()
    }
}

#Preview {
    ContentView()
}
