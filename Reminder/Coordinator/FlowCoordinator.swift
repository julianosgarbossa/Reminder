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
    
    private func showHome(viewController: UIViewController) {
        let homeViewController = viewControllerFactory.makeHomeViewController(delegate: self)
        let homeNavigationController = UINavigationController(rootViewController: homeViewController)
        homeNavigationController.modalPresentationStyle = .fullScreen
        homeNavigationController.setNavigationBarHidden(true, animated: false)
        viewController.present(homeNavigationController, animated: true)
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
    
    func navigateSplashToHome(viewController: UIViewController) {
        showHome(viewController: viewController)
    }
}

extension FlowCoordinator: LoginBottomSheetViewControllerDelegate {
    func navigateToRegister(viewController: UIViewController) {
        let registerViewController = viewControllerFactory.makeRegisterViewController(delegate: self)
        viewController.navigationController?.pushViewController(registerViewController, animated: true)
    }
    
    func navigateLoginToHome(viewController: UIViewController) {
        showHome(viewController: viewController)
    }
}

extension FlowCoordinator: RegisterViewControllerDelegate {
    func backRegisterToLogin(viewController: UIViewController) {
        popViewController(viewController: viewController)
    }
}

extension FlowCoordinator: HomeViewControllerDelegate {
    func backHomeToLogin(viewController: UIViewController) {
        guard let homeNavigationController = viewController.navigationController,
              let presentingViewController = homeNavigationController.presentingViewController else { return }

        homeNavigationController.dismiss(animated: true) {
            if let splashViewController = presentingViewController as? SplashViewController {
                splashViewController.showLoginBottomSheet()
            }
        }
    }
    
    func navigateHomeToMyRecipes(viewController: UIViewController) {
        let myRecipesViewController = viewControllerFactory.makeMyRecipesViewController(delegate: self)
        viewController.navigationController?.pushViewController(myRecipesViewController, animated: true)
    }
    
    func navigateHomeToNewRecipe(viewController: UIViewController) {
        let newRecipeViewController = viewControllerFactory.makeNewRecipeViewController(delegate: self)
        viewController.navigationController?.pushViewController(newRecipeViewController, animated: true)
    }
}

extension FlowCoordinator: MyRecipesViewControllerDelegate {
    func backMyRecipesToHome(viewController: UIViewController) {
        popViewController(viewController: viewController)
    }
    
    func navigateMyRecipesToNewRecipe(viewController: UIViewController) {
        let newRecipeViewController = viewControllerFactory.makeNewRecipeViewController(delegate: self)
        viewController.navigationController?.pushViewController(newRecipeViewController, animated: true)
    }
}

extension FlowCoordinator: NewRecipeViewControllerDelegate {
    func backNewRecipeToHome(viewController: UIViewController) {
        popViewController(viewController: viewController)
    }
}
