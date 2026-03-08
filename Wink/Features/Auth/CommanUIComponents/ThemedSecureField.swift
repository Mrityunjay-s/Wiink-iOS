//
//  ThemedSecureField.swift
//  Wink
//
//  Created by Mrityunjay on 04/03/26.
//

import SwiftUI

struct ThemedSecureField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    @Binding var isFocused: Bool
    @Binding var isVisible: Bool
    
    var body: some View {
        HStack(spacing: Theme.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: Theme.IconSize.sm, weight: .medium))
                .foregroundColor(isFocused ? Theme.Colors.accent : Theme.Colors.labelTertiary)
                .frame(width: 20)
                .animation(Theme.Animation.quick, value: isFocused)

            ZStack(alignment: .leading) {
                if isVisible {
                    TextField(placeholder, text: $text, onEditingChanged: { focused in
                        withAnimation(Theme.Animation.quick) { isFocused = focused }
                    })
                    .font(Theme.Typography.bodyMedium)
                    .foregroundColor(Theme.Colors.labelPrimary)
                    .textContentType(.password)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                } else {
                    SecureField(placeholder, text: $text)
                        .font(Theme.Typography.bodyMedium)
                        .foregroundColor(Theme.Colors.labelPrimary)
                        .textContentType(.password)
                        .onTapGesture {
                            withAnimation(Theme.Animation.quick) { isFocused = true }
                        }
                }
            }

            Button {
                withAnimation(Theme.Animation.quick) {
                    isVisible.toggle()
                }
                Theme.Haptics.selection()
            } label: {
                Image(systemName: isVisible ? "eye.slash" : "eye")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(Theme.Colors.labelSecondary)
            }
        }
        .padding(.horizontal, Theme.Spacing.base)
        .padding(.vertical, Theme.Spacing.md + 2)
        .background(Theme.Colors.surfaceInput)
        .cornerRadius(Theme.Radius.pill)
        .overlay(
            RoundedRectangle(cornerRadius: Theme.Radius.inputField)
                .stroke(
                    isFocused ? Theme.Colors.accent.opacity(1) : Color.clear,
                    lineWidth: 1.5
                )
                .animation(Theme.Animation.quick, value: isFocused)
        )
    }
}
