//
//  LoginBottomSheetViewController.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import UIKit

protocol LoginBottomSheetViewControllerDelegate: AnyObject {
    func navigateToRegister(viewController: UIViewController)
    func navigateLoginToHome(viewController: UIViewController)
}

class LoginBottomSheetViewController: UIViewController {
    private weak var delegate: LoginBottomSheetViewControllerDelegate?
    
    func delegate(delegate: LoginBottomSheetViewControllerDelegate) {
        self.delegate = delegate
    }
    
    var onSwipeDismiss: (() -> Void)?

    private let viewModel = LoginBottomSheetViewModel()
    
    private let screen: LoginBottomSheetScreen = {
        let screen = LoginBottomSheetScreen()
        screen.translatesAutoresizingMaskIntoConstraints = false
        screen.isHidden = true
        return screen
    }()
    
    @objc
    private func hideLoginBottomSheet() {
        UIView.animate(withDuration: 0.3, delay: 0, options: .beginFromCurrentState) { [weak self] in
            guard let self else { return }
            screen.transform = CGAffineTransform(translationX: 0, y: screen.bounds.height)
            onSwipeDismiss?()
        } completion: { [weak self] _ in
            self?.navigationController?.dismiss(animated: false)
        }
    }
    
    @objc
    private func keyboardWillShow(notification: Notification) {
        guard let userInfo = notification.userInfo,
              let keyboardFrame = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        
        let keyboardHeight = keyboardFrame.height
        
        UIView.animate(withDuration: 0.3) { [weak self] in
            self?.view.frame.origin.y = -keyboardHeight / 1.7
        }
    }
    
    @objc
    private func keyboardWillHide(notification: Notification) {
        UIView.animate(withDuration: 0.3) { [weak self] in
            self?.view.frame.origin.y = 0
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configProtocols()
        addVisualElements()
        swipeGesture()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    private func configProtocols() {
        screen.delegate(delegate: self)
        screen.configTextFieldsDelegate(delegate: self)
        viewModel.delegate(delegate: self)
    }
    
    private func addVisualElements() {
        view.backgroundColor = .clear
        
        view.addSubview(screen)
        
        configConstraints()
    }
    
    private func configConstraints() {
        NSLayoutConstraint.activate([
            screen.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            screen.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            screen.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            screen.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.5)
        ])
    }
    
    private func swipeGesture() {
        let swipeDown = UISwipeGestureRecognizer(target: self, action: #selector(hideLoginBottomSheet))
        swipeDown.direction = .down
        screen.addGestureRecognizer(swipeDown)
    }
    
    func loginBottomSheetAnimateShow() {
        view.layoutIfNeeded()
        screen.transform = CGAffineTransform(translationX: 0, y: screen.bounds.height)
        screen.isHidden = false
        UIView.animate(withDuration: 0.3) { [weak self] in
            self?.screen.transform = .identity
        }
    }
    
    private func presentLoginErrorAlert(message: String) {
        let alertController = UIAlertController(title: Localizable.LoginBottomSheetAlertError.title,
                                                message: message,
                                                preferredStyle: .alert)
        
        let retryAction = UIAlertAction(title: Localizable.LoginBottomSheetAlertError.actionRetry, style: .cancel)
        
        alertController.addAction(retryAction)
        present(alertController, animated: true)
    }
    
    private func presentSaveLoginAlert(email: String) {
        let alertController = UIAlertController(title: Localizable.LoginBottomSheetAlertSuccess.title,
                                                message: Localizable.LoginBottomSheetAlertSuccess.message,
                                                preferredStyle: .alert)
        
        let saveAction = UIAlertAction(title: Localizable.LoginBottomSheetAlertSuccess.actionYes,
                                       style: .default) { [weak self] _ in
            self?.viewModel.askEnableFaceId(email: email)
        }
        
        let cancelAction = UIAlertAction(title: Localizable.LoginBottomSheetAlertSuccess.actionNo,
                                         style: .cancel) { [weak self] _ in
            guard let self else { return }
            self.delegate?.navigateLoginToHome(viewController: self)
        }
        
        alertController.addAction(saveAction)
        alertController.addAction(cancelAction)
        present(alertController, animated: true)
    }
    
    private func presentFaceIdAlert(email: String) {
        let alert = UIAlertController(title: Localizable.LoginBottomSheetFaceIdAlert.title,
                                      message: Localizable.LoginBottomSheetFaceIdAlert.message,
                                      preferredStyle: .alert)
        
        let yesAction = UIAlertAction(title: Localizable.LoginBottomSheetFaceIdAlert.yesAction, style: .default) { [weak self] _ in
            guard let self else { return }
            let user = User(email: email, isUserSaved: true, hasFaceIdEnabled: true)
            self.viewModel.saveLogin(user: user)
            self.delegate?.navigateLoginToHome(viewController: self)
        }
        
        let noAction = UIAlertAction(title: Localizable.LoginBottomSheetFaceIdAlert.noAction, style: .cancel) { [weak self] _ in
            guard let self else { return }
            let user = User(email: email, isUserSaved: true, hasFaceIdEnabled: false)
            self.viewModel.saveLogin(user: user)
            self.delegate?.navigateLoginToHome(viewController: self)
        }
        alert.addAction(yesAction)
        alert.addAction(noAction)
        present(alert, animated: true)
    }
}

extension LoginBottomSheetViewController: LoginBottomSheetScreenDelegate {
    func tappedLoginButton(user: String, password: String) {
        viewModel.login(user: user, password: password)
    }
    
    func tappedRegisterButton() {
        delegate?.navigateToRegister(viewController: self)
    }
}

extension LoginBottomSheetViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}

extension LoginBottomSheetViewController: LoginBottomSheetViewModelDelegate {
    func loginSuccess(email: String) {
        presentSaveLoginAlert(email: email)
    }
    
    func loginFailure(error: String) {
        presentLoginErrorAlert(message: error)
    }
    
    func successSupportBiometry(email: String) {
        presentFaceIdAlert(email: email)
    }
    
    func failureSupportBiometry(email: String) {
        let user = User(email: email, isUserSaved: true, hasFaceIdEnabled: false)
        viewModel.saveLogin(user: user)
        delegate?.navigateLoginToHome(viewController: self)
    }
}
