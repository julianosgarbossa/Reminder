//
//  UserDefaultsManager.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import Foundation

final class UserDefaultsManager {
    private static let userKey = "userKey"
    private static let userProfileImageKey = "userProfileImageKey"
    private static let userNameKey = "userNameKey"
    private static let onboardingSeenKey = "onboardingSeenKey"
    
    static func saveUser(user: User) {
        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(user) {
            UserDefaults.standard.set(encoded, forKey: userKey)
        }
    }
    
    static func loadUser() -> User? {
        if let userData = UserDefaults.standard.data(forKey: userKey) {
            let decoder = JSONDecoder()
            if let user = try? decoder.decode(User.self, from: userData) {
                return user
            }
        }
        return nil
    }
    
    static func removeUser() {
        UserDefaults.standard.removeObject(forKey: userKey)
    }
    
    static func saveProfileImage(image: Data?) {
        UserDefaults.standard.set(image, forKey: userProfileImageKey)
    }
    
    static func loadProfileImage() -> Data? {
        return UserDefaults.standard.data(forKey: userProfileImageKey)
    }
    
    static func removeProfileImage() {
        UserDefaults.standard.removeObject(forKey: userProfileImageKey)
    }
    
    static func saveUserName(name: String) {
        UserDefaults.standard.set(name, forKey: userNameKey)
    }
    
    static func loadUserName() -> String? {
        return UserDefaults.standard.string(forKey: userNameKey)
    }
    
    static func removeUserName() {
        UserDefaults.standard.removeObject(forKey: userNameKey)
    }
    
    static func markOnboardingSeen() {
        UserDefaults.standard.set(true, forKey: onboardingSeenKey)
    }
    
    static func hasSeenOnboarding() -> Bool {
        return UserDefaults.standard.bool(forKey: onboardingSeenKey)
    }
}
