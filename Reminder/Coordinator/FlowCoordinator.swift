//
//  FlowCoordinator.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import UIKit

final class FlowCoordinator {
    private let viewControllerFactory: ViewControllerFactoryProtocol
    
    init() {
        self.viewControllerFactory = ViewControllerFactory()
    }
    
    func start() -> UIViewController {
        return viewControllerFactory.makeSplashViewController(delegate: self)
    }
    
    private func popViewController(viewController: UIViewController) {
        viewController.navigationController?.popViewController(animated: true)
    }
}

extension FlowCoordinator: SplashViewControllerDelegate {
    func navigateToLoginBottonSheet(viewController: UIViewController, onSwipeDismiss: @escaping () -> Void) {
        let loginBottomSheetViewController = viewControllerFactory.makeLoginBottomSheetViewController(delegate: self)
        loginBottomSheetViewController.onSwipeDismiss = onSwipeDismiss
        let loginNavigationController = UINavigationController(rootViewController: loginBottomSheetViewController)
        loginNavigationController.modalPresentationStyle = .overCurrentContext
        loginNavigationController.setNavigationBarHidden(true, animated: false)
        loginNavigationController.view.backgroundColor = .clear

        viewController.present(loginNavigationController, animated: false) {
            loginBottomSheetViewController.loginBottomSheetAnimateShow()
        }
    }
}

extension FlowCoordinator: LoginBottomSheetViewControllerDelegate {
    func navigateToRegister(viewController: UIViewController) {
        let registerViewController = viewControllerFactory.makeRegisterViewController(delegate: self)
        viewController.navigationController?.pushViewController(registerViewController, animated: true)
    }
}

extension FlowCoordinator: RegisterViewControllerDelegate {
    func backRegisterToLogin(viewController: UIViewController) {
        popViewController(viewController: viewController)
    }
}
