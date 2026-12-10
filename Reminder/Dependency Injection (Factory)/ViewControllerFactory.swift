//
//  ViewControllerFactory.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import UIKit

protocol ViewControllerFactoryProtocol: AnyObject {
    func makeSplashViewController(delegate: SplashViewControllerDelegate) -> SplashViewController
    func makeLoginBottomSheetViewController(delegate: LoginBottomSheetViewControllerDelegate) -> LoginBottomSheetViewController
    func makeRegisterViewController(delegate: RegisterViewControllerDelegate) -> RegisterViewController
    func makeHomeViewController(delegate: HomeViewControllerDelegate) -> HomeViewController
    func makeMyRecipesViewController(delegate: MyRecipesViewControllerDelegate) -> MyRecipesViewController
    func makeNewRecipeViewController(delegate: NewRecipeViewControllerDelegate) -> NewRecipeViewController
}

final class ViewControllerFactory: ViewControllerFactoryProtocol {
    func makeSplashViewController(delegate: SplashViewControllerDelegate) -> SplashViewController {
        let splashController = SplashViewController()
        splashController.delegate(delegate: delegate)
        return splashController
    }
    
    func makeLoginBottomSheetViewController(delegate: LoginBottomSheetViewControllerDelegate) -> LoginBottomSheetViewController {
        let loginBottomSheetViewController = LoginBottomSheetViewController()
        loginBottomSheetViewController.delegate(delegate: delegate)
        return loginBottomSheetViewController
    }
    
    func makeRegisterViewController(delegate: RegisterViewControllerDelegate) -> RegisterViewController {
        let registerViewController = RegisterViewController()
        registerViewController.delegate(delegate: delegate)
        return registerViewController
    }
    
    func makeHomeViewController(delegate: HomeViewControllerDelegate) -> HomeViewController {
        let homeViewController = HomeViewController()
        homeViewController.delegate(delegate: delegate)
        return homeViewController
    }
    
    func makeMyRecipesViewController(delegate: MyRecipesViewControllerDelegate) -> MyRecipesViewController {
        let myRecipesViewContoller = MyRecipesViewController()
        myRecipesViewContoller.delegate(delegate: delegate)
        return myRecipesViewContoller
    }
    
    func makeNewRecipeViewController(delegate: NewRecipeViewControllerDelegate) -> NewRecipeViewController {
        let newRecipeViewController = NewRecipeViewController()
        newRecipeViewController.delegate(delegate: delegate)
        return newRecipeViewController
    }
}
