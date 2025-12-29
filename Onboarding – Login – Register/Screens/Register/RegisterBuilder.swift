//
//  RegisterBuilder.swift
//  Onboarding – Login – Register
//
//  Created by Əzi Cəbrayılov on 29.12.25.
//


class RegisterBuilder {
    func build() -> RegisterViewController {
        let viewModel = RegisterViewModel()
        return RegisterViewController(viewModel: viewModel)
    }
}