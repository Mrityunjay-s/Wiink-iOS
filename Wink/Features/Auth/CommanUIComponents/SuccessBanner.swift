//
//  SuccessBanner.swift
//  Wink
//
//  Created by Yokogawa on 06/03/26.
//

import SwiftUI

struct SuccessBanner: View {
    let message: String
    
    var body: some View {
        HStack(spacing: Theme.Spacing.sm) {
            Image(systemName: "checkmark.circle")
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(Color(.systemGreen))

            Text(message)
                .font(Theme.Typography.labelSmall)
                .foregroundColor(Color(.systemGreen))
                .multilineTextAlignment(.leading)

            Spacer()
        }
        .padding(.horizontal, Theme.Spacing.md)
        .padding(.vertical, Theme.Spacing.sm + 2)
        .background(Color(.systemGreen).opacity(0.08))
        .cornerRadius(Theme.Radius.sm)
        .overlay(
            RoundedRectangle(cornerRadius: Theme.Radius.sm)
                .stroke(Color(.systemGreen).opacity(0.20), lineWidth: 1)
        )
    }
}
