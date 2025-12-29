//
//  LoginViewModel.swift
//  Onboarding – Login – Register
//
//  Created by Əzi Cəbrayılov on 29.12.25.
//
import Foundation

class LoginViewModel {
    
    var onLoginSuccess: () -> Void = { }
    var onLoginError: (String) -> Void = { _ in }
    
    func login(email: String?, password: String?) {
        guard let email = email, !email.isEmpty else {
            onLoginError("Please enter your email")
            return
        }
        
        guard email.contains("@") else {
            onLoginError("Please enter a valid email address")
            return
        }
        
        guard let password = password, !password.isEmpty else {
            onLoginError("Please enter your password")
            return
        }
        
        guard password.count >= 6 else {
            onLoginError("Password must be at least 6 characters")
            return
        }
        
        let success = AuthStorageManager.shared.loginUser(email: email, password: password)
        
        if success {
            onLoginSuccess()
        } else {
            onLoginError("Invalid email or password")
        }
    }
}
