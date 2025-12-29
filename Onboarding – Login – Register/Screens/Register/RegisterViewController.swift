//
//  RegisterViewController.swift
//  Onboarding – Login – Register
//
//  Created by Əzi Cəbrayılov on 18.12.25.
//

import UIKit

class RegisterViewController: UIViewController {
    private let viewModel: RegisterViewModel

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Create Account"
        label.font = .systemFont(ofSize: 30, weight: .bold)
        label.textColor = .appBlue
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Create an account so you can explore all the existing jobs"
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textColor = .label
        label.textAlignment = .center
        label.numberOfLines = 2
        return label
    }()
    
    private let emailTextField = CustomTextField(placeholer: "Email")
    private let passwordTextField = CustomTextField(placeholer: "Password", isSecure: true)
    private let confrimPasswordTextField = CustomTextField(placeholer: "Confirm Password", isSecure: true)
    
    
    private let signUpButton = PrimaryButton(title: "Sign up")
    private let createAccountButton = SecondaryButton(title: "Already have an account", titleColor: .secondaryLabel)
    
    private let socialMediaView = SocialMediaView()
    
    init(viewModel: RegisterViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        
        viewModel.onRegisterSuccess = { [weak self] in
            guard let self else {return}
            self.navigationController?.popViewController(animated: true)
        }
        
        viewModel.onRegisterError = { [weak self] errorMessage in
            self?.showAlert(message: errorMessage)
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
    
    private let backgroundView = AuthBackgroundView()

    private func setupUI() {
        view.backgroundColor = .systemBackground
        view.addSubview(backgroundView)
        backgroundView.frame = view.bounds
        view.sendSubviewToBack(backgroundView)
        addSubviews()
        setupConstraints()
        
    }
    
    private func addSubviews() {
        [titleLabel, subtitleLabel, emailTextField, passwordTextField, confrimPasswordTextField, signUpButton, createAccountButton, socialMediaView].forEach(view.addSubview)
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
        
        confrimPasswordTextField.snp.makeConstraints { make in
            make.top.equalTo(passwordTextField.snp.bottom).offset(30)
            make.horizontalEdges.height.equalTo(passwordTextField)
        }

        
        signUpButton.snp.makeConstraints { make in
            make.top.equalTo(confrimPasswordTextField.snp.bottom).offset(30)
            make.horizontalEdges.equalTo(emailTextField)
            make.height.equalTo(60)
        }
        
        createAccountButton.snp.makeConstraints { make in
            make.top.equalTo(signUpButton.snp.bottom).offset(30)
            make.centerX.equalToSuperview()
        }

        socialMediaView.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(20)
            make.bottom.equalToSuperview().offset(-40)
        }
    }
    
    private func setupActions() {
        createAccountButton.addTarget(self, action: #selector(createAccountTapped), for: .touchUpInside)
        signUpButton.addTarget(self, action: #selector(signUpTapped), for: .touchUpInside)
    }

    @objc private func createAccountTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    @objc private func signUpTapped() {
        viewModel.register(
            email: emailTextField.text,
            password: passwordTextField.text,
            confirmPassword: confrimPasswordTextField.text
        )
    }
}
