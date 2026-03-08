//
//  LogoSection.swift
//  Wink
//
//  Created by Mrityunjay on 04/03/26.
//

import Foundation
import SwiftUI

struct LogoSection: View {
    let logoScale: CGFloat

    var body: some View {
        VStack(spacing: Theme.Spacing.md) {
            ZStack {
                Circle()
                    .fill(Color(hex: "#6C63FF").opacity(0.15))
                    .frame(width: 88, height: 88)

                Circle()
                    .fill(LinearGradient(
                        colors: [Color(hex: "#6C63FF"), Color(hex: "#8B5CF6")],
                        startPoint: .topLeading, endPoint: .bottomTrailing
                    ))
                    .frame(width: 72, height: 72)
                    .shadow(color: Color(hex: "#6C63FF").opacity(0.40),
                            radius: 16, x: 0, y: 6)

                Image(systemName: "bubble.left.and.bubble.right.fill")
                    .font(.system(size: 28, weight: .medium))
                    .foregroundColor(.white)
            }
            .scaleEffect(logoScale)

            Text(L10n.Login.appName)
                .font(Theme.Typography.displayLarge)
                .foregroundColor(Theme.Colors.labelPrimary)
                .tracking(-0.5)

            Text(L10n.Login.tagline)
                .font(Theme.Typography.bodySmall)
                .foregroundColor(Theme.Colors.labelSecondary)
        }
    }
}
