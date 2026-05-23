//
//  Fruit.swift
//  TestSwiftUI
//

import SwiftUI

struct Fruit: Identifiable {
    let id = UUID()
    let emoji: String
    let name: String
    let color: Color
}
