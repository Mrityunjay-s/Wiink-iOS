//
//  ThemedInputField.swift
//  Wink
//
//  Created by Mrityunjay on 04/03/26.
//

import SwiftUI

struct ThemedInputField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    @Binding var isFocused: Bool
    var keyboardType: UIKeyboardType = .default
    var textContentType: UITextContentType? = nil
    var autocapitalization: TextInputAutocapitalization = .sentences
    var tintColor: Color? = Theme.Colors.accentDeep

    var body: some View {
        HStack(spacing: Theme.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: Theme.IconSize.sm, weight: .medium))
                .foregroundColor(isFocused ? Theme.Colors.accent : Theme.Colors.labelTertiary)
                .frame(width: 20)
                .animation(Theme.Animation.quick, value: isFocused)

            TextField(placeholder, text: $text, onEditingChanged: { focused in
                withAnimation(Theme.Animation.quick) {
                    isFocused = focused
                }
            })
            .font(Theme.Typography.bodyMedium)
            .foregroundColor(Theme.Colors.labelPrimary)
            .keyboardType(keyboardType)
            .textContentType(textContentType)
            .textInputAutocapitalization(autocapitalization)
            .autocorrectionDisabled()
            .tint(tintColor)

            if !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 16))
                        .foregroundColor(Theme.Colors.labelTertiary)
                }
                .transition(.scale.combined(with: .opacity))
            }
        }
        .padding(.horizontal, Theme.Spacing.base)
        .padding(.vertical, Theme.Spacing.md + 2)
        .background(Theme.Colors.surfaceInput)
        .cornerRadius(Theme.Radius.inputField)
        .overlay(
            RoundedRectangle(cornerRadius: Theme.Radius.inputField)
                .stroke(
                    isFocused ? Theme.Colors.accent.opacity(0.7) : Color.clear,
                    lineWidth: 1.5
                )
                .animation(Theme.Animation.quick, value: isFocused)
        )
    }
}
