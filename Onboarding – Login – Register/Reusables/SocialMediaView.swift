//
//  SocialMediaView.swift
//  Onboarding – Login – Register
//
//  Created by Əzi Cəbrayılov on 18.12.25.
//

import UIKit

final class SocialMediaView: UIView {

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Or continue with"
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.textColor = .appBlue
        label.textAlignment = .center
        return label
    }()

    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.spacing = 20
        stackView.distribution = .fillEqually
        return stackView
    }()
    
    let googleButton = SocialButton(imageName: "google")
    let facebookButton = SocialButton(imageName: "facebook")
    let appleButton = SocialButton(imageName: "apple.logo")
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupActionsSocial()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI(){
        addSubviews()
        setupConstraints()
    }
    
    private func addSubviews(){
        [googleButton, facebookButton, appleButton].forEach(stackView.addArrangedSubview)
        
        [titleLabel, stackView].forEach(addSubview)
    }
    
    private func setupConstraints(){
        titleLabel.snp.makeConstraints { make in
            make.bottom.equalTo(stackView.snp.top).offset(-20)
            make.centerX.equalToSuperview()
        }
        
        stackView.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(20)
            make.centerX.equalToSuperview()
            make.width.equalTo(200)
            make.height.equalTo(50)
            make.bottom.equalToSuperview()
        }
    }
    
    private func setupActionsSocial() {
        googleButton.addTarget(self, action: #selector(googleButtonTapped), for: .touchUpInside)
        facebookButton.addTarget(self, action: #selector(facebookButtonTapped), for: .touchUpInside)
        appleButton.addTarget(self, action: #selector(appleButtonTapped), for: .touchUpInside)
    }
    
    @objc private func googleButtonTapped() {
        print("Sign in with Google")
    }
    
    @objc private func facebookButtonTapped() {
        print("Sign in with Facebook")
    }
    
    @objc private func appleButtonTapped() {
        print("Sign in with Apple")
    }
}
