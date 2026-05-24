//
//  FruitDetailView.swift
//  TestSwiftUI
//

import SwiftUI

struct FruitDetailView: View {
    let fruit: Fruit
    
    var body: some View {
        VStack(spacing: 20) {
            Text(fruit.emoji)
                .font(.system(size: 150))
            
            Text(fruit.name)
                .font(.largeTitle)
                .bold()
                .foregroundStyle(fruit.color)
            
            Text("Это \(fruit.name.lowercased()). Очень вкусный фрукт.")
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Spacer()
        }
        .padding(.top, 40)
        .navigationTitle(fruit.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        FruitDetailView(fruit: Fruit(emoji: "🍎", name: "Apple", color: .red))
    }
}
