//
//  CustomTextField.swift
//  Onboarding – Login – Register
//
//  Created by Əzi Cəbrayılov on 18.12.25.
//

import UIKit

final class CustomTextField: UITextField {
    
    init(placeholer: String, isSecure: Bool = false){
        super.init(frame: .zero)
        self.placeholder = placeholer
        self.isSecureTextEntry = isSecure
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        font = .systemFont(ofSize: 16)
        backgroundColor = .textfield
        layer.cornerRadius = 10
        layer.borderWidth = 1
        borderStyle = .none
        layer.borderColor = UIColor.clear.cgColor
        autocapitalizationType = .none
        
        if let placeholder = placeholder, placeholder.lowercased().contains("email") {
            keyboardType = .emailAddress
        }
        
        leftView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 0))
        leftViewMode = .always
        rightView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 0))
        rightViewMode = .always
    }
    
    override func becomeFirstResponder() -> Bool {
        let result = super.becomeFirstResponder()
        layer.borderColor = UIColor.appBlue.cgColor
        return result
    }
    
    override func resignFirstResponder() -> Bool {
        let result = super.resignFirstResponder()
        layer.borderColor = UIColor.clear.cgColor
        return result
    }
}
