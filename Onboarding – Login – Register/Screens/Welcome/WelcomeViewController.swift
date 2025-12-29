//
//  WelcomeViewController.swift
//  Onboarding – Login – Register
//
//  Created by Əzi Cəbrayılov on 17.12.25.
//

import UIKit
import SnapKit

class WelcomeViewController: UIViewController {
    
    private let mainStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 10
        stackView.alignment = .fill
        return stackView
    }()
    
    private let imageContainerView = UIView()
    
    private let welcomeImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = .welcome
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let textContainerView: UIView = {
        let view = UIView()
        return view
    }()
    
    private let textStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 12
        stackView.alignment = .center
        return stackView
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Discover Your Dream Job here"
        label.font = .systemFont(ofSize: 30, weight: .bold)
        label.textColor = .appBlue
        label.textAlignment = .center
        label.numberOfLines = 2
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Explore all the existing job roles based on your interest and study major"
        label.font = .systemFont(ofSize: 16, weight: .regular)
        label.textColor = .label
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private let actionContainerView: UIView = {
        let view = UIView()
        return view
    }()

    private let actionStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 16
        stack.alignment = .center
        stack.distribution = .fillEqually
        return stack
    }()
    
    private let loginButton = PrimaryButton(title: "Login")

    private let registerButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Register", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .medium)
        button.backgroundColor = .clear
        button.layer.cornerRadius = 10
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        UserDefaults.standard.set(true, forKey: "isOnboarded")
        setupUI()
        setupActions()
    }
    private let backgroundView = AuthBackgroundView()

    private func setupUI() {
        view.backgroundColor = .systemBackground
        view.addSubview(backgroundView)
        backgroundView.frame = view.bounds
        view.sendSubviewToBack(backgroundView)
        addSubviews()
        setupConstraint()
    }
    
    private func addSubviews() {
        imageContainerView.addSubview(welcomeImageView)
        
        [titleLabel, subtitleLabel].forEach(textStackView.addArrangedSubview)
        textContainerView.addSubview(textStackView)
        
        [loginButton, registerButton].forEach(actionStackView.addArrangedSubview)
        actionContainerView.addSubview(actionStackView)
        
        [imageContainerView, textContainerView]
            .forEach(mainStackView.addArrangedSubview)

        view.addSubview(mainStackView)
        view.addSubview(actionContainerView)

    }
    
    private func setupConstraint() {
        
        mainStackView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(20)
            make.horizontalEdges.equalToSuperview().inset(20)
        }
        
        imageContainerView.snp.makeConstraints { make in
            make.height.equalTo(400)
            //make.height.equalTo(view.bounds.height * 0.35)
        }

        welcomeImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()

        }

        textContainerView.snp.makeConstraints { make in
            make.leading.trailing.equalToSuperview().inset(10)
        }

        textStackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        actionContainerView.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(30)
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).offset(-30)
            make.height.equalTo(60)
        }
        
        actionStackView.snp.makeConstraints { make in
//            make.leading.equalToSuperview()
//            make.centerY.equalToSuperview()
            make.edges.equalToSuperview()
        }

        loginButton.snp.makeConstraints { make in
            make.width.equalTo(160)
            make.height.equalTo(50)
        }
        
        registerButton.snp.makeConstraints { make in
            make.width.equalTo(160)
            make.height.equalTo(50)
        }
    }
    private func setupActions() {
        loginButton.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)
        registerButton.addTarget(self, action: #selector(registerTapped), for: .touchUpInside)
    }

    @objc private func loginTapped() {
        let loginVC = LoginBuilder().build()
        navigationController?.pushViewController(loginVC, animated: true)
    }
    
    @objc private func registerTapped() {
        let registerVC = RegisterBuilder().build()
        navigationController?.pushViewController(registerVC, animated: true)
    }
}

