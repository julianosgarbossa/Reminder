//
//  ViewControllerFactory.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import UIKit

protocol ViewControllerFactoryProtocol: AnyObject {
    func makeSplashViewController(delegate: SplashViewControllerDelegate) -> SplashViewController
    func makeLoginBottomSheetViewController() -> LoginBottomSheetViewController
}

final class ViewControllerFactory: ViewControllerFactoryProtocol {
    func makeSplashViewController(delegate: SplashViewControllerDelegate) -> SplashViewController {
        let splashController = SplashViewController()
        splashController.delegate(delegate: delegate)
        return splashController
    }
    
    func makeLoginBottomSheetViewController() -> LoginBottomSheetViewController {
        let loginBottomSheetViewController = LoginBottomSheetViewController()
        return loginBottomSheetViewController
    }
}
