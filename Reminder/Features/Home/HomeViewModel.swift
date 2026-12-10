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
    
    func updateUserProfileImage(image: Data?) {
        guard let image else { return }
        UserDefaultsManager.saveProfileImage(image: image)
    }
    
    func loadUserProfileImage() -> Data? {
        return UserDefaultsManager.loadProfileImage()
    }
    
    func updateUserName(name: String?) {
        guard let name else { return }
        UserDefaultsManager.saveUserName(name: name)
    }
    
    func loadUserName() -> String? {
        return UserDefaultsManager.loadUserName()
    }
}
