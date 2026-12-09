//
//  HomeViewController.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import UIKit

protocol HomeViewControllerDelegate: AnyObject {
    func backHomeToLogin(viewController: UIViewController)
}

class HomeViewController: UIViewController {
    private weak var delegate: HomeViewControllerDelegate?
    
    func delegate(delegate: HomeViewControllerDelegate) {
        self.delegate = delegate
    }

    private var screen: HomeScreen?
    private let viewModel = HomeViewModel()
    
    override func loadView() {
        screen = HomeScreen()
        view = screen
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configProtocols()
    }
    
    private func configProtocols() {
        screen?.delegate(delegate: self)
    }
}

extension HomeViewController: HomeScreenDelegate {
    func tappedLogoutButton() {
        viewModel.logout()
        delegate?.backHomeToLogin(viewController: self)
    }
    
    func tappedUserProfileImageView() {
        print("Alterar imagem do usuário")
    }
    
    func tappedMyRecipes() {
        print("Navegar para tela de minhas receitas")
    }
    
    func tappedNewRecipe() {
        print("Navegar para tela de nova receita")
    }
    
    func tappedFeedbackButton() {
        print("Navegar para app store para fazer avaliação do app")
    }
}
