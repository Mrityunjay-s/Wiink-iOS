//
//  SignupFormSection.swift
//  Wink
//
//  Created by Mrityunjay on 04/03/26.
//

import SwiftUI

enum TransitionDirection { case forward, backward }

struct SignupFormSection: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var vm: SignUpViewModel

    @State private var slideOffset: CGFloat = 0
    @State private var opacity: Double = 1

    var body: some View {
        ZStack {
            switch vm.currentStep {
            case .nameEmail: nameEmailStep
            case .password: passwordStep
            }
        }
        .offset(x: slideOffset)
        .opacity(opacity)
//        .onChange(of: vm.isSignedUp) { success in
//            if success {
//                DispatchQueue.main.asyncAfter(deadline: .now() + 10) {
//                    dismiss()
//                }
//            }
//        }
    }

    private var nameEmailStep: some View {
        VStack(spacing: Theme.Spacing.md) {
            stepIndicator(current: 0, total: 2)

            ThemedInputField(
                icon: "person.crop.circle",
                placeholder: "Name",
                text: $vm.name,
                isFocused: .constant(false),
                keyboardType: .default,
                textContentType: .name,
                autocapitalization: .words
            )

            ThemedInputField(
                icon: "envelope",
                placeholder: L10n.Login.email,
                text: $vm.email,
                isFocused: .constant(false),
                keyboardType: .emailAddress,
                autocapitalization: .never
            )

            ThemedPrimaryButton(title: "Next", isLoading: vm.isLoading) {
                vm.checkEmail {
                    transition(to: .password)
                }
            }.disabled(vm.name.isEmpty || vm.email.isEmpty)

            if vm.errorMessage.isEmpty == false {
                errorBanner
            }
        }.padding(.horizontal, Theme.Spacing.md + 2)
    }

    private var passwordStep: some View {
        VStack(spacing: Theme.Spacing.md) {
            stepIndicator(current: 1, total: 2)

            ThemedInputField(
                icon: "at",
                placeholder: "Username",
                text: $vm.userName,
                isFocused: .constant(false),
                keyboardType: .default,
                autocapitalization: .never
            )

            ThemedSecureField(
                icon: "lock",
                placeholder: "Password",
                text: $vm.password,
                isFocused: .constant(false),
                isVisible: $vm.isPasswordVisible
            )

            ThemedSecureField(
                icon: "lock.shield",
                placeholder: "Confirm Password",
                text: $vm.confirmPassword,
                isFocused: .constant(false),
                isVisible: $vm.isPasswordVisible
            )

            ThemedPrimaryButton(title: "Create Account", isLoading: vm.isLoading) {
                Task{ await vm.signUp() }
            }

            backButton(to: .nameEmail)
            if vm.errorMessage.isEmpty == false {
                errorBanner
            }
            
            if vm.successMessage.isEmpty == false {
                successBanner
            }
        }
        .padding(.horizontal, Theme.Spacing.md + 2)
//        .onChange(of: vm.isSignedUp) { success in
//            if success {
//                DispatchQueue.main.asyncAfter(deadline: .now() + 10) {
//                    dismiss()
//                }
//            }
//        }
    }

    @ViewBuilder
    private var errorBanner: some View {
        if vm.showError {
            ErrorBanner(message: vm.errorMessage)
                .transition(.move(edge: .top).combined(with: .opacity))
        }
    }
    
    @ViewBuilder
    private var successBanner: some View {
        if vm.showSuccess {
            SuccessBanner(message: vm.successMessage)
                .transition(.move(edge: .top).combined(with: .opacity))
        }
    }

    private func backButton(to step: SignupStep) -> some View {
        Button {
            transition(to: step, direction: .backward)
        } label: {
            HStack(spacing: 4) {
                Image(systemName: "chevron.left")
                    .font(.caption.weight(.semibold))
                Text("Back")
                    .font(.subheadline)
            }
            .foregroundColor(Theme.Colors.labelSecondary)
        }
    }

    private func stepIndicator(current: Int, total: Int) -> some View {
        HStack(spacing: 6) {
            ForEach(0..<total, id: \.self) { i in
                Capsule()
                    .fill(i == current
                          ? Theme.Colors.accentDeep
                          : Theme.Colors.labelPrimary.opacity(0.25))
                    .frame(width: i == current ? 24 : 8, height: 6)
                    .animation(.spring(response: 0.4), value: current)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.bottom, 4)
    }

    private func transition(to step: SignupStep, direction: TransitionDirection = .forward) {
        let outOffset: CGFloat = direction == .forward ? -40 : 40
        let inOffset:  CGFloat = direction == .forward ?  40 : -40

        withAnimation(.easeIn(duration: 0.18)) {
            slideOffset = outOffset
            opacity = 0
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.18) {
            vm.goTo(step)
            slideOffset = inOffset
            withAnimation(.spring(response: 0.38, dampingFraction: 0.82)) {
                slideOffset = 0
                opacity = 1
            }
        }
    }
}
