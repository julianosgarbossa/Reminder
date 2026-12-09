//
//  HomeViewModel.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import Foundation

final class HomeViewModel {
    func logout() {
        UserDefaultsManager.removeUser()
    }
}
