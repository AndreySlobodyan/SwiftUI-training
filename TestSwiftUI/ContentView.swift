//
//  ContentView.swift
//  TestSwiftUI
//
//  Created by Andrey on 29.03.2026.
//
import SwiftUI

struct Fruit: Identifiable {
    let id = UUID()
    let emoji: String
    let name: String
    let color: Color
}


struct MomentEntryView: View {
    @State private var editTaps: Int = 0
    @State private var shareTaps: Int = 0
    @State private var isLiked: Bool = false
    @State private var name = "Andrey"
    @State private var isPrivate: Bool = false
    
    var body: some View {
        ZStack {
            Color(.appBackground)
                .ignoresSafeArea()
            VStack(spacing: 20){
                HStack(spacing:12){
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 60))
                        .foregroundStyle(.white)
                    VStack(alignment: .leading, spacing: 4){                       
                        Text(name)
                            .font(.headline)
                            .foregroundStyle(.white)
                        Text("IOS developer (Junior) ")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.7))
                    }
                    Spacer()
                    Button {
                        withAnimation(.spring){
                            isLiked.toggle()
                        }
                    } label: {
                        Image(systemName: isLiked ? "heart.fill" : "heart")
                            .font(.title)
                            .foregroundStyle(isLiked ? .red : .white)
                            .scaleEffect(isLiked ? 1.5 : 1.1)
                    }
                }
                
                TextField("Введи имя", text: $name)
                    .padding(8)
                    .background(.white.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    .foregroundStyle(.white)
                
                Toggle("Приватный профиль", isOn: $isPrivate)
                    .tint(.purple)
                    .foregroundStyle(.white)
                
                Text(isPrivate
                     ? "🔒 Этот профиль приватный — доступ ограничен."
                     : "Здесь могло бы быть описание профиля или последнее сообщение.")
                .animation(.spring, value: isPrivate)
                
                .font(.body)
                .foregroundStyle(.white)
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)
                HStack {
                    Button {
                        editTaps += 1
                    } label: {
                        Text("Edit \(editTaps)")
                            .foregroundStyle(.white)
                    }
                    Spacer()
                    Button {
                        shareTaps += 1
                    } label: {
                        Text("Share \(shareTaps)")
                            .foregroundStyle(.white)
                    }
                }
            }
            .padding()
            .background(.white.opacity(0.15))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
    }
}

struct NotificationBadgeView: View {
    var body: some View {
        ZStack(alignment: .topLeading){
            Image(systemName: "bell.fill")
                .font(.system(size: 80))
            ZStack{
                Circle()
                    .fill(.red)
                    .frame(width: 24, height: 24)
                Text("1")
                    .font(.caption2).bold()
                    .foregroundStyle(.white)
            }
        }
    }
}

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
        NavigationStack{
            List {
                ForEach(filteredFruits){fruit in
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
            .refreshable(action: {
                try? await Task.sleep(for: .seconds(1.5))
                fruits.shuffle()
            })
            .listStyle(.inset)
            .searchable(text: $searchText, prompt: "Поиск фрукта")
            .navigationTitle("Фрукты")
        }
    }
}


#Preview {
    FruitListView()
}
