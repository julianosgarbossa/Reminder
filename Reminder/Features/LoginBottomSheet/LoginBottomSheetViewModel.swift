//
//  LoginBottomSheetViewModel.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import Foundation
import FirebaseAuth
import LocalAuthentication

protocol LoginBottomSheetViewModelDelegate: AnyObject {
    func loginSuccess(email: String)
    func loginFailure(error: String)
    func successSupportBiometry(email: String)
    func failureSupportBiometry(email: String)
}

final class LoginBottomSheetViewModel {
    private weak var delegate: LoginBottomSheetViewModelDelegate?
    
    func delegate(delegate: LoginBottomSheetViewModelDelegate) {
        self.delegate = delegate
    }
    
    private let auth = Auth.auth()
    
    func login(user: String, password: String) {
        auth.signIn(withEmail: user, password: password) { [weak self] _, error in
            if let error {
                self?.delegate?.loginFailure(error: error.localizedDescription)
            } else {
                self?.delegate?.loginSuccess(email: user)
            }
        }
    }
    
    func saveLogin(user: User) {
        UserDefaultsManager.saveUser(user: user)
    }
    
    func askEnableFaceId(email: String) {
        let context = LAContext()
        var error: NSError?
        let supportBiometry = context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error)
       
        if supportBiometry {
            delegate?.successSupportBiometry(email: email)
        } else {
            delegate?.failureSupportBiometry(email: email)
        }
    }
}
