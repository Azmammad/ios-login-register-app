//
//  LoginViewController.swift
//  Onboarding – Login – Register
//
//  Created by Əzi Cəbrayılov on 18.12.25.
//

import UIKit

class LoginViewController: UIViewController {
    
    private let viewModel: LoginViewModel
    private let backgroundView = AuthBackgroundView()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Login here"
        label.font = .systemFont(ofSize: 30, weight: .bold)
        label.textColor = .appBlue
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Welcome back you've been missed!"
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textColor = .label
        label.textAlignment = .center
        label.numberOfLines = 2
        return label
    }()
    
    private let emailTextField = CustomTextField(placeholer: "Email")
    private let passwordTextField = CustomTextField(placeholer: "Password", isSecure: true)
    
    private let forgotPasswordButton = SecondaryButton(title: "Forgot your password?", titleColor: .appBlue)
    private let signInButton = PrimaryButton(title: "Sign in")
    private let createAccountButton = SecondaryButton(title: "Create new account", titleColor: .secondaryLabel)
    
    private let socialMediaView = SocialMediaView()
    
    init(viewModel: LoginViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        
        viewModel.onLoginSuccess = { [weak self] in
            self?.showAlert(message: "Login successful!")
        }
        
        viewModel.onLoginError = { [weak self] error in
            self?.showAlert(message: error)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.hidesBackButton = true
        setupUI()
        hideKeyboardWhenTappedAround()
        setupActions()
    }
    
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        
        view.addSubview(backgroundView)
        backgroundView.frame = view.bounds
        view.sendSubviewToBack(backgroundView)
        addSubviews()
        setupConstraints()
        
    }
    
    private func addSubviews() {
        [titleLabel, subtitleLabel, emailTextField, passwordTextField, forgotPasswordButton, signInButton, createAccountButton, socialMediaView].forEach(view.addSubview)
    }
    
    private func setupConstraints() {
        titleLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(80)
            make.horizontalEdges.equalToSuperview().inset(20)
        }
        
        subtitleLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(12)
            make.horizontalEdges.equalToSuperview().inset(20)
        }
        
        emailTextField.snp.makeConstraints { make in
            make.top.equalTo(subtitleLabel.snp.bottom).offset(40)
            make.horizontalEdges.equalToSuperview().inset(20)
            make.height.equalTo(64)
        }
        
        passwordTextField.snp.makeConstraints { make in
            make.top.equalTo(emailTextField.snp.bottom).offset(30)
            make.horizontalEdges.height.equalTo(emailTextField)
        }
        
        forgotPasswordButton.snp.makeConstraints { make in
            make.top.equalTo(passwordTextField.snp.bottom).offset(20)
            make.trailing.equalTo(passwordTextField)
        }
        
        signInButton.snp.makeConstraints { make in
            make.top.equalTo(forgotPasswordButton.snp.bottom).offset(30)
            make.horizontalEdges.equalTo(emailTextField)
            make.height.equalTo(60)
        }
        
        createAccountButton.snp.makeConstraints { make in
            make.top.equalTo(signInButton.snp.bottom).offset(30)
            make.centerX.equalToSuperview()
        }

        socialMediaView.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(20)
            make.bottom.equalToSuperview().offset(-40)
        }
    }
    
    private func setupActions() {
        forgotPasswordButton.addTarget(self, action: #selector(forgotPasswordTapped), for: .touchUpInside)
        createAccountButton.addTarget(self, action: #selector(createAccountTapped), for: .touchUpInside)
        signInButton.addTarget(self, action: #selector(signInTapped), for: .touchUpInside)
    }
    
    @objc private func forgotPasswordTapped() {
        showAlert(message: "Password reset functionality coming soon")    }
    
    @objc private func createAccountTapped() {
        let registerVC = RegisterBuilder().build()
        navigationController?.pushViewController(registerVC, animated: true)
    }
    
    @objc private func signInTapped() {
        viewModel.login(email: emailTextField.text, password: passwordTextField.text)
    }


}
