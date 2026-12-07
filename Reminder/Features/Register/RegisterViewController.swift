//
//  RegisterViewController.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import UIKit

protocol RegisterViewControllerDelegate: AnyObject {
    func backRegisterToLogin(viewController: UIViewController)
}

class RegisterViewController: UIViewController {
    private weak var delegate: RegisterViewControllerDelegate?
    
    func delegate(delegate: RegisterViewControllerDelegate) {
        self.delegate = delegate
    }

    private var screen: RegisterScreen?
    private let viewModel = RegisterViewModel()
    
    override func loadView() {
        screen = RegisterScreen()
        view = screen
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configProtocols()
    }
    
    private func configProtocols() {
        screen?.delegate(delegate: self)
        screen?.configTextFieldsDelegate(delegate: self)
        viewModel.delegate(delegate: self)
    }
    
    private func presentRegisterErrorAlert(message: String) {
        let alertController = UIAlertController(title: Localizable.RegisterAlertError.title,
                                                message: message,
                                                preferredStyle: .alert)
        
        let retryAction = UIAlertAction(title: Localizable.RegisterAlertError.actionRetry, style: .cancel)
        
        alertController.addAction(retryAction)
        present(alertController, animated: true)
    }
    
    private func presentRegisterSuccessAlert() {
        let alertController = UIAlertController(title: Localizable.RegisterAlertSuccess.title,
                                                message: Localizable.RegisterAlertSuccess.message,
                                                preferredStyle: .alert)
        
        let okAction = UIAlertAction(title: Localizable.RegisterAlertSuccess.ok, style: .cancel) { [weak self] _ in
            guard let self else { return }
            self.delegate?.backRegisterToLogin(viewController: self)
        }
        
        alertController.addAction(okAction)
        present(alertController, animated: true)
    }
}

extension RegisterViewController: RegisterScreenDelegate {
    func tappedBackButton() {
        delegate?.backRegisterToLogin(viewController: self)
    }
    
    func tappedRegisterButton(user: String, password: String) {
        viewModel.register(user: user, password: password)
    }
}

extension RegisterViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}

extension RegisterViewController: RegisterViewModelDelegate {
    func registerSuccess() {
        presentRegisterSuccessAlert()
    }
    
    func registerFailure(error: String) {
        presentRegisterErrorAlert(message: error)
    }
}
