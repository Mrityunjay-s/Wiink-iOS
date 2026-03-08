//
//  ErrorBanner.swift
//  Wink
//
//  Created by Mrityunjay on 04/03/26.
//

import SwiftUI

struct ErrorBanner: View {
    let message: String

    var body: some View {
        HStack(spacing: Theme.Spacing.sm) {
            Image(systemName: "exclamationmark.circle.fill")
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(Color(.systemRed))

            Text(message)
                .font(Theme.Typography.labelSmall)
                .foregroundColor(Color(.systemRed))
                .multilineTextAlignment(.leading)

            Spacer()
        }
        .padding(.horizontal, Theme.Spacing.md)
        .padding(.vertical, Theme.Spacing.sm + 2)
        .background(Color(.systemRed).opacity(0.08))
        .cornerRadius(Theme.Radius.sm)
        .overlay(
            RoundedRectangle(cornerRadius: Theme.Radius.sm)
                .stroke(Color(.systemRed).opacity(0.20), lineWidth: 1)
        )
    }
}
