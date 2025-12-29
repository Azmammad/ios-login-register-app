//
//  PrimaryButton.swift
//  Onboarding – Login – Register
//
//  Created by Əzi Cəbrayılov on 18.12.25.
//

import UIKit

final class PrimaryButton: UIButton {

    init(title: String) {
        super.init(frame: .zero)
        setTitle(title, for: .normal)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        setTitleColor(.white, for: .normal)
        backgroundColor = .appBlue
        titleLabel?.font = .systemFont(ofSize: 20, weight: .semibold)
        layer.cornerRadius = 10
    }
    
}
