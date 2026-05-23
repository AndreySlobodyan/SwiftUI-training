//
//  NotificationBadgeView.swift
//  TestSwiftUI
//

import SwiftUI

struct NotificationBadgeView: View {
    var body: some View {
        ZStack(alignment: .topLeading) {
            Image(systemName: "bell.fill")
                .font(.system(size: 80))
            ZStack {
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

#Preview {
    NotificationBadgeView()
}
