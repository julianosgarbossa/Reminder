//
//  User.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import Foundation

struct User: Codable {
    let email: String
    let isUserSaved: Bool
    let hasFaceIdEnabled: Bool
}
