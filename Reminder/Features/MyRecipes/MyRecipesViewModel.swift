//
//  MyRecipesViewModel.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import Foundation
import UserNotifications

protocol MyRecipesViewModelDelegate: AnyObject {
    func reloadData()
}

final class MyRecipesViewModel {
    private weak var delegate: MyRecipesViewModelDelegate?

    func delegate(delegate: MyRecipesViewModelDelegate) {
        self.delegate = delegate
    }

    private var recipes: [Recipe] = []

    func fetchRecipes() {
        recipes = DBHelper.shared.fetchRecipes()
        delegate?.reloadData()
    }

    func deleteRecipe(id: Int, remedy: String) {
        DBHelper.shared.deleteRecipe(id: id)
        removeNotifications(remedy: remedy)
        fetchRecipes()
    }

    var numberOfRowsInSection: Int {
        return recipes.count
    }

    func loadCurrentRecipe(index: Int) -> Recipe {
        return recipes[index]
    }

    func removeNotifications(remedy: String) {
        let center = UNUserNotificationCenter.current()
        let identifiers = (0..<24).map { number in
            return "\(remedy)-\(number)"
        }
        center.removePendingNotificationRequests(withIdentifiers: identifiers)
        print("Remoção solicitada para as notificações de \(remedy): \(identifiers)")
    }
    
    func removeAllNotifications() {
        let center = UNUserNotificationCenter.current()
        center.removeAllPendingNotificationRequests()
        center.removeAllDeliveredNotifications()
        print("Todas as notificações do app foram removidas")
    }
}
