//
//  LoginBottomSheetScreen.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import UIKit

protocol LoginBottomSheetScreenDelegate: AnyObject {
    func tappedLoginButton(user: String, password: String)
    func tappedRegisterButton()
}

class LoginBottomSheetScreen: UIView {
    private weak var delegate: LoginBottomSheetScreenDelegate?
    
    func delegate(delegate: LoginBottomSheetScreenDelegate) {
        self.delegate = delegate
    }
    
    private lazy var handleAreaView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = Color.gray600
        view.layer.cornerRadius = Spacing.tiny
        return view
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = Localizable.LoginBottomSheet.title
        label.textColor = Color.gray100
        label.textAlignment = .left
        label.numberOfLines = 0
        label.font = Typography.subHeading
        return label
    }()
    
    private lazy var emailLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = Localizable.LoginBottomSheet.emailTitle
        label.textColor = Color.gray100
        label.textAlignment = .left
        label.numberOfLines = 1
        label.font = Typography.label
        return label
    }()
    
    private lazy var emailTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = Localizable.LoginBottomSheet.emailPlaceholder
        textField.textColor = Color.gray200
        textField.font = Typography.input
        textField.textAlignment = .left
        textField.borderStyle = .roundedRect
        textField.keyboardType = .emailAddress
        textField.returnKeyType = .next
        textField.autocapitalizationType = .none
        textField.autocorrectionType = .no
        textField.spellCheckingType = .no
        textField.isSecureTextEntry = false
        return textField
    }()
    
    private lazy var passwordLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = Localizable.LoginBottomSheet.passwordTitle
        label.textColor = Color.gray100
        label.textAlignment = .left
        label.numberOfLines = 1
        label.font = Typography.label
        return label
    }()
    
    private lazy var passwordTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = Localizable.LoginBottomSheet.passwordPlaceholder
        textField.textColor = Color.gray200
        textField.font = Typography.input
        textField.textAlignment = .left
        textField.borderStyle = .roundedRect
        textField.keyboardType = .default
        textField.returnKeyType = .done
        textField.autocapitalizationType = .none
        textField.autocorrectionType = .no
        textField.spellCheckingType = .no
        textField.isSecureTextEntry = true
        return textField
    }()
    
    private lazy var loginButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle(Localizable.LoginBottomSheet.loginButtonTitle, for: .normal)
        button.setTitleColor(Color.gray800, for: .normal)
        button.titleLabel?.font = Typography.subHeading
        button.titleLabel?.textAlignment = .center
        button.titleLabel?.numberOfLines = 1
        button.backgroundColor = Color.primaryRedBase
        button.layer.cornerRadius = Spacing.medium
        button.addTarget(self, action: #selector(tappedLoginButton), for: .touchUpInside)
        return button
    }()
    
    private lazy var registerStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [registerLabel, registerButton])
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .horizontal
        stack.alignment = .center
        stack.distribution = .fill
        stack.spacing = Spacing.little
        return stack
    }()
    
    private lazy var registerLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = Localizable.LoginBottomSheet.registerLabel
        label.numberOfLines = 1
        label.textAlignment = .left
        label.textColor = Color.gray100
        label.font = Typography.body
        return label
    }()
    
    private lazy var registerButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle(Localizable.LoginBottomSheet.registerButtonTitle, for: .normal)
        button.setTitleColor(Color.primaryRedBase, for: .normal)
        button.titleLabel?.font = Typography.label
        button.addTarget(self, action: #selector(tappedRegisterButton), for: .touchUpInside)
        return button
    }()
    
    @objc
    private func tappedLoginButton(_ sender: UIButton) {
        guard let user = emailTextField.text,
              let password = passwordTextField.text else { return }
        delegate?.tappedLoginButton(user: user, password: password)
    }
    
    @objc
    private func tappedRegisterButton(_ sender: UIButton) {
        delegate?.tappedRegisterButton()
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        configScreen()
        addVisualElements()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configScreen() {
        backgroundColor = Color.gray800
        layer.cornerRadius = Spacing.medium
        layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        layer.masksToBounds = true
    }
    
    private func addVisualElements() {
        addSubview(handleAreaView)
        addSubview(titleLabel)
        addSubview(emailLabel)
        addSubview(emailTextField)
        addSubview(passwordLabel)
        addSubview(passwordTextField)
        addSubview(loginButton)
        addSubview(registerStackView)
        
        configConstraints()
    }
    
    private func configConstraints() {
        NSLayoutConstraint.activate([
            handleAreaView.topAnchor.constraint(equalTo: topAnchor, constant: Spacing.small),
            handleAreaView.centerXAnchor.constraint(equalTo: centerXAnchor),
            handleAreaView.widthAnchor.constraint(equalToConstant: Spacing.huge),
            handleAreaView.heightAnchor.constraint(equalToConstant: Spacing.tiny),
            
            titleLabel.topAnchor.constraint(equalTo: handleAreaView.bottomAnchor, constant: Spacing.medium),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Spacing.medium),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Spacing.medium),
            
            emailLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: Spacing.medium),
            emailLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            emailLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            
            emailTextField.topAnchor.constraint(equalTo: emailLabel.bottomAnchor, constant: Spacing.small),
            emailTextField.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            emailTextField.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            emailTextField.heightAnchor.constraint(equalToConstant: Spacing.huge),
            
            passwordLabel.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: Spacing.medium),
            passwordLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            passwordLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            
            passwordTextField.topAnchor.constraint(equalTo: passwordLabel.bottomAnchor, constant: Spacing.small),
            passwordTextField.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            passwordTextField.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            passwordTextField.heightAnchor.constraint(equalTo: emailTextField.heightAnchor),
            
            loginButton.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: Spacing.large),
            loginButton.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            loginButton.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            loginButton.heightAnchor.constraint(equalTo: emailTextField.heightAnchor),
            
            registerStackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            registerStackView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor),
            
            registerButton.heightAnchor.constraint(equalToConstant: Spacing.regular)
        ])
    }
    
    func configTextFieldsDelegate(delegate: UITextFieldDelegate) {
        emailTextField.delegate = delegate
        passwordTextField.delegate = delegate
    }
}
