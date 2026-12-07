//
//  SplashViewController.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import UIKit

protocol SplashViewControllerDelegate: AnyObject {
    func navigateToLoginBottonSheet(viewController: UIViewController, onSwipeDismiss: @escaping () -> Void)
    func navigateSplashToHome(viewController: UIViewController)
}

class SplashViewController: UIViewController {
    
    private weak var delegate: SplashViewControllerDelegate?
    
    func delegate(delegate: SplashViewControllerDelegate) {
        self.delegate = delegate
    }
    
    private var screen: SplashScreen?
    private let viewModel = SplashViewModel()
    private var hasStartedFlow = false
    
    @objc
    func showLoginBottomSheet() {
        guard presentedViewController == nil else { return }
        animateLogoUp()
        delegate?.navigateToLoginBottonSheet(viewController: self) { [weak self] in
            self?.screen?.logoImageView.transform = .identity
        }
    }
    
    override func loadView() {
        screen = SplashScreen()
        view = screen
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        tapGesture()
        configProtocols()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard !hasStartedFlow else { return }
        hasStartedFlow = true
        startBreathingAnimation()
    }
    
    private func configProtocols() {
        viewModel.delegate(delegate: self)
    }
    
    private func tapGesture() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(showLoginBottomSheet))
        view.addGestureRecognizer(tap)
    }
    
    private func decideNavigationFlow() {
        if viewModel.hasLoggedUser {
            if let user = viewModel.loadUserSaved, user.hasFaceIdEnabled {
                viewModel.authenticateWithFaceId()
            } else {
                delegate?.navigateSplashToHome(viewController: self)
            }
        } else {
            showLoginBottomSheet()
        }
    }
}

// MARK: - Animations
extension SplashViewController {
    private func startBreathingAnimation() {
        UIView.animate(withDuration: 1.5, delay: 0.0) { [weak self] in
            self?.screen?.logoImageView.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
        } completion: { [weak self] _ in
            self?.decideNavigationFlow()
        }
    }
    
    private func animateLogoUp() {
        self.screen?.logoImageView.transform = .identity
        UIView.animate(withDuration: 0.5, delay: 0.0, options: [.curveEaseOut]) { [weak self] in
            guard let self else { return }
            self.screen?.logoImageView.transform = CGAffineTransform(translationX: 0, y: -100)
        }
    }
}

extension SplashViewController: SplashViewModelDelegate {
    func successAuthenticateWithFaceId() {
        delegate?.navigateSplashToHome(viewController: self)
    }
    
    func failureAuthenticateWithFaceId() {
        showLoginBottomSheet()
    }
}
