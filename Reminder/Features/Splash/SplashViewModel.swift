//
//  SplashViewModel.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import Foundation
import LocalAuthentication

protocol SplashViewModelDelegate: AnyObject {
    func successAuthenticateWithFaceId()
    func failureAuthenticateWithFaceId()
}

final class SplashViewModel {
    private weak var delegate: SplashViewModelDelegate?
    
    func delegate(delegate: SplashViewModelDelegate) {
        self.delegate = delegate
    }
    
    var hasLoggedUser: Bool {
        return UserDefaultsManager.loadUser() != nil
    }
    
    var loadUserSaved: User? {
        guard let user = UserDefaultsManager.loadUser() else { return nil }
        return user
    }
    
    func authenticateWithFaceId() {
        let context = LAContext()
        var authError: NSError?
        
        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &authError) {
            let reason = "Autentique-se para acessar o app"
            context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { [weak self] success, evaluatError in
                DispatchQueue.main.async {
                    if success {
                        self?.delegate?.successAuthenticateWithFaceId()
                    } else {
                        self?.delegate?.failureAuthenticateWithFaceId()
                    }
                }
            }
        } else {
            delegate?.failureAuthenticateWithFaceId()
        }
    }
}
