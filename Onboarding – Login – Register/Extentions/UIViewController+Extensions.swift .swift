//
//  UIViewController+Extensions.swift .swift
//  Onboarding – Login – Register
//
//  Created by Əzi Cəbrayılov on 18.12.25.
//

import UIKit

extension UIViewController {
    
    func hideKeyboardWhenTappedAround() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    
    func validateEmail(_ email: String) -> Bool {
        return !email.isEmpty && email.contains("@")
    }
    
    func validatePassword(_ password: String) -> Bool {
        return password.count >= 6
    }
    
    func showAlert(message: String) {
        let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
