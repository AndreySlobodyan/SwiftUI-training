//
//  ContentView.swift
//  TestSwiftUI
//
//  Created by Andrey on 29.03.2026.
//
import SwiftUI
//Color(.black)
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
//                    Circle()
//                        .fill(.white)
//                        .frame(width: 60, height: 60)
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 60))
                        .foregroundStyle(.white)
                    VStack(alignment: .leading, spacing: 4){                        Text(name)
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
//        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
//        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
//        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        // и т д - где угодно на экране
    }
}

#Preview {
    MomentEntryView()
}
