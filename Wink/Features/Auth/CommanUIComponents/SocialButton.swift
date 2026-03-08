//
//  SocialButton.swift
//  Wink
//
//  Created by Yokogawa on 04/03/26.
//

import SwiftUI

struct SocialButton: View {
    let label: String
    let icon: String
    var isSFSymbol: Bool = true
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            VStack(spacing: Theme.Spacing.xs) {
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(Theme.Colors.labelPrimary)
                Text(label)
                    .font(Theme.Typography.labelXSmall)
                    .foregroundColor(Theme.Colors.labelSecondary)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 64)
            .background(Theme.Colors.surfaceInput)
            .cornerRadius(Theme.Radius.md)
            .overlay(
                RoundedRectangle(cornerRadius: Theme.Radius.md)
                    .stroke(Theme.Colors.separator, lineWidth: 1)
            )
            .scaleEffect(isPressed ? 0.95 : 1.0)
            .animation(Theme.Animation.spring, value: isPressed)
        }
        .buttonStyle(.plain)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true }
                .onEnded   { _ in isPressed = false }
        )
    }
}
