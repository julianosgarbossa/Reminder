//
//  RegisterViewModel.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import Foundation
import FirebaseAuth

protocol RegisterViewModelDelegate: AnyObject {
    func registerSuccess()
    func registerFailure(error: String)
}

final class RegisterViewModel {
    private weak var delegate: RegisterViewModelDelegate?
    
    func delegate(delegate: RegisterViewModelDelegate) {
        self.delegate = delegate
    }
    
    private let auth = Auth.auth()
    
    func register(user: String, password: String) {
        auth.createUser(withEmail: user, password: password) { [weak self] _, error in
            if let error {
                self?.delegate?.registerFailure(error: error.localizedDescription)
            } else {
                self?.delegate?.registerSuccess()
            }
        }
    }
}
