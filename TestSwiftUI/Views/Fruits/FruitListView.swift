//
//  FruitListView.swift
//  TestSwiftUI
//

import SwiftUI

struct FruitListView: View {
    @State private var selectedFruitId: UUID? = nil
    @State private var searchText: String = ""
    @State private var fruits: [Fruit] = [
        Fruit(emoji: "🍎", name: "Apple", color: .red),
        Fruit(emoji: "🍌", name: "Banana", color: .yellow),
        Fruit(emoji: "🍇", name: "Grapes", color: .purple),
        Fruit(emoji: "🍓", name: "Strawberry", color: .pink),
        Fruit(emoji: "🥝", name: "Kiwi", color: .green)
    ]
    
    var filteredFruits: [Fruit] {
        if searchText.isEmpty {
            return fruits
        } else {
            return fruits.filter { fruit in
                fruit.name.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(filteredFruits) { fruit in
                    HStack {
                        Text(fruit.emoji)
                            .font(.title)
                        Text(fruit.name)
                            .foregroundStyle(fruit.color)
                            .bold()
                    }
                    .padding(.vertical, 4)
                    .background(selectedFruitId == fruit.id ? Color.yellow.opacity(0.3) : Color.clear)
                    .animation(.easeInOut(duration: 0.2), value: selectedFruitId)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        selectedFruitId = fruit.id
                        print("Тапнули по \(fruit.name)")
                    }
                    .swipeActions(edge: .trailing) {
                        Button(role: .destructive) {
                            fruits.removeAll { $0.id == fruit.id }
                        } label: {
                            Label("Удалить", systemImage: "trash")
                        }
                        Button {
                            print("Лайк для \(fruit.name)")
                        } label: {
                            Label("Лайк", systemImage: "heart")
                        }
                        .tint(.pink)
                    }
                    .swipeActions(edge: .leading) {
                        Button {
                            print("Архив для \(fruit.name)")
                        } label: {
                            Label("Архив", systemImage: "archivebox")
                        }
                        .tint(.orange)
                    }
                }
            }
            .refreshable {
                try? await Task.sleep(for: .seconds(1.5))
                fruits.shuffle()
            }
            .listStyle(.inset)
            .searchable(text: $searchText, prompt: "Поиск фрукта")
            .navigationTitle("Фрукты")
        }
    }
}

#Preview {
    FruitListView()
}
