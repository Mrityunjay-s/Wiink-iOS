//
//  FormSection.swift
//  Wink
//
//  Created by Mrityunjay on 04/03/26.
//

import Foundation
import SwiftUI

struct LoginFormSection: View {
    @ObservedObject var vm: LoginViewModel

    @State private var emailFocused = false
    @State private var passwordFocused = false

    var body: some View {
        VStack(spacing: Theme.Spacing.md) {
            ThemedInputField(
                icon: "envelope",
                placeholder: L10n.Login.email,
                text: $vm.email,
                isFocused: $emailFocused,
                keyboardType: .emailAddress,
                textContentType: .emailAddress,
                autocapitalization: .never
            )

            ThemedSecureField(
                icon: "lock",
                placeholder: L10n.Login.password,
                text: $vm.password,
                isFocused: $passwordFocused,
                isVisible: $vm.isPasswordVisible
            )

            HStack {
                Spacer()
                Button(L10n.Login.forgot) {
                    Theme.Haptics.selection()
                }
                .font(Theme.Typography.labelSmall)
                .foregroundColor(Theme.Colors.accent)
            }
            .padding(.top, Theme.Spacing.xxs)

            if vm.showError {
                ErrorBanner(message: vm.errorMessage)
                    .transition(.move(edge: .top).combined(with: .opacity))
            }

            Spacer().frame(height: Theme.Spacing.xs)

            ThemedPrimaryButton(title: "Sign In", isLoading: vm.isLoading) {
                vm.handleLogin()
            }
            .disabled(!vm.canSubmit)
        }
        .padding(Theme.Spacing.xl)
        .cornerRadius(Theme.Radius.xl)
        .themeShadow(Theme.Shadow.xs)
    }
}
