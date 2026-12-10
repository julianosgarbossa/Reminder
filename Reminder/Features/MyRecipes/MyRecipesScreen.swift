//
//  MyRecipesScreen.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 10/12/26.
//

import UIKit

protocol MyRecipesScreenDelegate: AnyObject {
    func tappedBackButton()
    func tappedNewRecipeButton()
}

class MyRecipesScreen: UIView {
    private weak var delegate: MyRecipesScreenDelegate?
    
    func delegate(delegate: MyRecipesScreenDelegate) {
        self.delegate = delegate
    }
    
    private lazy var headerBackground: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = Color.gray600
        return view
    }()
    
    public lazy var backButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setImage(UIImage(named: Icon.Name.arrowLeft), for: .normal)
        button.tintColor = Color.gray100
        button.addTarget(self, action: #selector(tappedBackButton), for: .touchUpInside)
        return button
    }()
    
    private lazy var newRecipeButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setImage(UIImage(named: Icon.Name.add), for: .normal)
        button.addTarget(self, action: #selector(tappedAddNewRecipeButton), for: .touchUpInside)
        return button
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = Typography.heading
        label.textColor = Color.primaryBlueBase
        label.text = Localizable.MyRecipes.title
        return label
    }()
    
    private lazy var descriptionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = Typography.body
        label.textColor = Color.gray200
        label.text = Localizable.MyRecipes.description
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var viewBackground: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.layer.cornerRadius = Spacing.medium
        view.layer.masksToBounds = true
        view.backgroundColor = Color.gray800
        return view
    }()
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.register(RemedyTableViewCell.self, forCellReuseIdentifier: RemedyTableViewCell.identifier)
        return tableView
    }()
    
    @objc
    private func tappedBackButton(_ sender: UIButton) {
        delegate?.tappedBackButton()
    }
    
    @objc
    private func tappedAddNewRecipeButton(_ sender: UIButton) {
        delegate?.tappedNewRecipeButton()
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        addVisualElements()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addVisualElements() {
        addSubview(headerBackground)
        headerBackground.addSubview(backButton)
        headerBackground.addSubview(newRecipeButton)
        headerBackground.addSubview(titleLabel)
        headerBackground.addSubview(descriptionLabel)
        addSubview(viewBackground)
        viewBackground.addSubview(tableView)
        
        configConstraints()
    }
    
    private func configConstraints() {
        NSLayoutConstraint.activate([
            headerBackground.topAnchor.constraint(equalTo: topAnchor),
            headerBackground.leadingAnchor.constraint(equalTo: leadingAnchor),
            headerBackground.trailingAnchor.constraint(equalTo: trailingAnchor),
            headerBackground.heightAnchor.constraint(equalToConstant: Spacing.myRecipesHeader),
            
            backButton.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: Spacing.medium),
            backButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Spacing.medium),
            backButton.heightAnchor.constraint(equalToConstant: Spacing.medium),
            backButton.widthAnchor.constraint(equalToConstant: Spacing.medium),
            
            newRecipeButton.centerYAnchor.constraint(equalTo: backButton.centerYAnchor),
            newRecipeButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Spacing.medium),
            newRecipeButton.heightAnchor.constraint(equalToConstant: Spacing.huge),
            newRecipeButton.widthAnchor.constraint(equalToConstant: Spacing.huge),
            
            titleLabel.topAnchor.constraint(equalTo: backButton.bottomAnchor, constant: Spacing.large),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Spacing.medium),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Spacing.medium),
            
            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: Spacing.tiny),
            descriptionLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            
            viewBackground.topAnchor.constraint(equalTo: headerBackground.bottomAnchor, constant: -Spacing.medium),
            viewBackground.leadingAnchor.constraint(equalTo: leadingAnchor),
            viewBackground.trailingAnchor.constraint(equalTo: trailingAnchor),
            viewBackground.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            tableView.topAnchor.constraint(equalTo: viewBackground.topAnchor, constant: Spacing.medium),
            tableView.leadingAnchor.constraint(equalTo: viewBackground.leadingAnchor, constant: Spacing.medium),
            tableView.trailingAnchor.constraint(equalTo: viewBackground.trailingAnchor, constant: -Spacing.medium),
            tableView.bottomAnchor.constraint(equalTo: viewBackground.safeAreaLayoutGuide.bottomAnchor),
        ])
    }
    
    func configTableViewProtocols(delegate: UITableViewDelegate, dataSource: UITableViewDataSource) {
        tableView.delegate = delegate
        tableView.dataSource = dataSource
    }
    
    func tableViewReloadData() {
        tableView.reloadData()
    }
}
