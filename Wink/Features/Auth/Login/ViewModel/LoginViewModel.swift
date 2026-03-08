//
//  LoginViewModel.swift
//  Wink
//
//  Created by Mrityunjay on 04/03/26.
//

import SwiftUI
import Combine

@MainActor
class LoginViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isPasswordVisible: Bool = false
    @Published var isLoading: Bool = false
    @Published var showError: Bool = false
    @Published var errorMessage: String = ""
    
    var canSubmit: Bool {
        !email.isEmpty && !password.isEmpty && !isLoading
    }
    
    func triggerError(_ message: String) {
        errorMessage = message
        Theme.Haptics.error()
        withAnimation(Theme.Animation.spring) { showError = true }
    }
    
    func handleLogin() {
            Theme.Haptics.selection()
            withAnimation(Theme.Animation.quick) { showError = false }

            guard isValidEmail(email) else {
                triggerError("Please enter a valid email address.")
                return
            }
            guard password.count >= 8 else {
                triggerError("Password must be at least 6 characters.")
                return
            }

            isLoading = true
            // Replace with your real auth service call
            Task {
                try? await Task.sleep(nanoseconds: 1_800_000_000)
                isLoading = false
                Theme.Haptics.success()
                // TODO: trigger navigation
            }
        }

}
