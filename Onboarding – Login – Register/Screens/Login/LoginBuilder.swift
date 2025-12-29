//
//  LoginBuilder.swift
//  Onboarding – Login – Register
//
//  Created by Əzi Cəbrayılov on 29.12.25.
//


class LoginBuilder {
    func build() -> LoginViewController {
        let viewModel = LoginViewModel()
        return LoginViewController(viewModel: viewModel)
    }
}