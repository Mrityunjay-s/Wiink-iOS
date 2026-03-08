//
//  ThemedPrimaryButton.swift
//  Wink
//
//  Created by Mrityunjay on 04/03/26.
//

import SwiftUI
struct ThemedPrimaryButton: View {
    let title: String
    var isLoading: Bool = false
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: {
            guard !isLoading else { return }
            Theme.Haptics.messageSent()
            action()
        }) {
            ZStack {
                if isLoading {
                    ProgressView()
                        .tint(.white)
                        .scaleEffect(0.9)
                } else {
                    Text(title)
                        .font(Theme.Typography.buttonLarge)
                        .foregroundColor(.white)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 54)
            .background(
                LinearGradient(
                    colors: [Color(hex: "#6C63FF"), Color(hex: "#8B5CF6")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .opacity(isLoading ? 0.7 : 1.0)
            )
            .cornerRadius(Theme.Radius.pill)
            .shadow(
                color: Color(hex: "#6C63FF").opacity(isPressed ? 0.15 : 0.35),
                radius: isPressed ? 4 : 14,
                x: 0, y: isPressed ? 2 : 6
            )
            .scaleEffect(isPressed ? 0.97 : 1.0)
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
