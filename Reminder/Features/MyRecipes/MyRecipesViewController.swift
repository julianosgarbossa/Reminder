//
//  MyRecipesViewController.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import UIKit

protocol MyRecipesViewControllerDelegate: AnyObject {
    func backMyRecipesToHome(viewController: UIViewController)
    func navigateMyRecipesToNewRecipe(viewController: UIViewController)
}

class MyRecipesViewController: UIViewController {
    private weak var delegate: MyRecipesViewControllerDelegate?
    
    func delegate(delegate: MyRecipesViewControllerDelegate) {
        self.delegate = delegate
    }
    
    private var screen: MyRecipesScreen?
    private let viewModel = MyRecipesViewModel()
    
    override func loadView() {
        screen = MyRecipesScreen()
        view = screen
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        configProtocols()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        viewModel.fetchRecipes()
    }
    
    private func configProtocols() {
        screen?.delegate(delegate: self)
        screen?.configTableViewProtocols(delegate: self, dataSource: self)
        viewModel.delegate(delegate: self)
    }
}

extension MyRecipesViewController: MyRecipesScreenDelegate {
    func tappedBackButton() {
        delegate?.backMyRecipesToHome(viewController: self)
    }
    
    func tappedNewRecipeButton() {
        delegate?.navigateMyRecipesToNewRecipe(viewController: self)
    }
}

extension MyRecipesViewController: UITableViewDelegate {
    
}

extension MyRecipesViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfRowsInSection
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: RemedyTableViewCell.identifier, for: indexPath) as? RemedyTableViewCell else { return UITableViewCell() }
        cell.delegate(delegate: self)
        let recipe = viewModel.loadCurrentRecipe(index: indexPath.row)
        cell.setupCell(recipe: recipe)
        return cell
    }
}

extension MyRecipesViewController: RemedyTableViewCellDelegate {
    func tappedTrashButton(id: Int, remedy: String) {
        viewModel.deleteRecipe(id: id, remedy: remedy)
    }
}

extension MyRecipesViewController: MyRecipesViewModelDelegate {
    func reloadData() {
        screen?.tableViewReloadData()
    }
}
