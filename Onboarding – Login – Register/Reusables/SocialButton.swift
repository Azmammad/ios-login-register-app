//
//  SocialButton.swift
//  Onboarding – Login – Register
//
//  Created by Əzi Cəbrayılov on 18.12.25.
//

import UIKit

final class SocialButton: UIButton {

    init(imageName: String) {
        super.init(frame: .zero)
        setupUI(imageName: imageName)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI(imageName: String) {
        if let image = UIImage(named: imageName) {
            setImage(image, for: .normal)
        } else {
            setImage(UIImage(systemName: imageName), for: .normal)
        }
        
        tintColor = .label
        backgroundColor = .systemGray5
        layer.cornerRadius = 10
        imageView?.contentMode = .scaleAspectFit
    }
}
