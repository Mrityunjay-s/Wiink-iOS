//
//  SignUpViewModel.swift
//  Wink
//
//  Created by Mriyunjay on 04/03/26.
//

import SwiftUI
import Combine

enum SignupStep {
    case nameEmail
    case password
}

class SignUpViewModel: ObservableObject {
    
    @Published var name: String = "" {
        didSet { userName = name.lowercased().replacingOccurrences(of: " ", with: "") }
    }
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var userName: String = ""
    @Published var confirmPassword: String = ""
    @Published var isPasswordVisible: Bool = false
    @Published var isLoading: Bool = false
    @Published var showError: Bool = false
    @Published var showSuccess: Bool = false
    @Published var errorMessage: String = ""
    @Published var successMessage: String = ""
    @Published var acceptTerms: Bool = true
    @Published var currentStep: SignupStep = .nameEmail
    @Published var isSignedUp: Bool = false
    
    func goTo(_ step: SignupStep) {
        currentStep = step
    }
    
    func reset() {
        name = ""
        email = ""
        password = ""
        userName = ""
        confirmPassword = ""
        isPasswordVisible = false
        isLoading = false
        showError = false
        showSuccess = false
        successMessage = ""
        errorMessage = ""
        isSignedUp = false
        currentStep = .nameEmail
        acceptTerms = false
    }
    
    func checkEmail(onSuccess: () -> Void) {
        guard isValidEmail(email) else {
            triggerError("Please enter a valid email address.")
            return
        }
        errorMessage=""
        onSuccess()
    }
    
    func checkPassword() {
        let isEmpty: Bool = !password.isEmpty || !confirmPassword.isEmpty
        let isSame: Bool = password == confirmPassword
        
        if isEmpty {
            triggerError("Password should not be empty.")
            return
        }
        
        if !isSame {
            triggerError("Password doesn't match.")
            return
        }
    }
    
    func triggerError(_ message: String) {
        errorMessage = message
        Theme.Haptics.error()
        withAnimation(Theme.Animation.spring) { showError = true }
    }
    
    func triggerSuccess(_ message: String) {
        successMessage = message
        Theme.Haptics.success()
        withAnimation(Theme.Animation.spring) { showSuccess = true }
    }
    
    func signUp() async {
        guard validateBeforeSubmit() else { return }
        
        await MainActor.run { isLoading = true }
        defer { Task { await MainActor.run { isLoading = false } } }
        
        do {
            let _: RegisterResponse = try await APIClient.shared.request(
                AuthEndpoint.register(email: email, password: password, confirmPassword: confirmPassword, name: name, username: userName)
            )
            
            await MainActor.run {
                isSignedUp = true
                triggerSuccess("Account created successfully!")
//                reset()
                
            }
            
        } catch {
            await MainActor.run { triggerError(error.localizedDescription) }
        }
    }
    
    private func validateBeforeSubmit() -> Bool {
            guard !name.isEmpty else {
                triggerError("Please enter your name.")
                return false
            }
            guard isValidEmail(email) else {
                triggerError("Please enter a valid email address.")
                return false
            }
            guard !password.isEmpty else {
                triggerError("Password should not be empty.")
                return false
            }
            guard password == confirmPassword else {
                triggerError("Passwords don't match.")
                return false
            }
            guard acceptTerms else {
                triggerError("Please accept the terms and conditions.")
                return false
            }
            return true
        }
    
    
}

