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
}

extension FlowCoordinator: SplashViewControllerDelegate {
    func navigateToLoginBottonSheet(viewController: UIViewController, onSwipeDismiss: @escaping () -> Void) {
        let loginBottomSheetViewController = viewControllerFactory.makeLoginBottomSheetViewController()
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
