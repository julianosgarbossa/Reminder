//
//  SplashViewModel.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import Foundation

final class SplashViewModel {
    var hasLoggedUser: Bool {
        return UserDefaultsManager.loadUser() != nil
    }
}
