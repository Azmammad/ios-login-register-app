//
//  RegisterViewModel.swift
//  Onboarding – Login – Register
//
//  Created by Əzi Cəbrayılov on 29.12.25.
//

import Foundation

class RegisterViewModel {
    
    var onRegisterSuccess: () -> Void = { }
    var onRegisterError: (String) -> Void = { _ in }
    
    func register(email: String?, password: String?, confirmPassword: String?) {
        guard let email = email, !email.isEmpty else {
            onRegisterError("Enter your email")
            return
        }
        
        guard email.contains("@") else {
            onRegisterError("Enter a valid email address")
            return
        }
        
        guard let password = password, !password.isEmpty else {
            onRegisterError("Enter your password")
            return
        }
        
        guard password.count >= 6 else {
            onRegisterError("Password must be at least 6 characters")
            return
        }
        
        guard let confirmPassword = confirmPassword, !confirmPassword.isEmpty else {
            onRegisterError("Confirm your password")
            return
        }
        
        guard password == confirmPassword else {
            onRegisterError("Passwords do not match")
            return
        }
        
        let success = AuthStorageManager.shared.registerUser(email: email, password: password)
        
        if success {
            onRegisterSuccess()
        } else {
            onRegisterError("An account with this email already exists")
        }
    }
}
