//
//  HomeScreen.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import UIKit

protocol HomeScreenDelegate: AnyObject {
    func tappedLogoutButton()
    func tappedUserProfileImageView()
    func tappedMyRecipes()
    func tappedNewRecipe()
    func tappedFeedbackButton()
}

class HomeScreen: UIView {
    private weak var delegate: HomeScreenDelegate?
    
    func delegate(delegate: HomeScreenDelegate) {
        self.delegate = delegate
    }
    
    private lazy var profileBackgroundView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = Color.gray600
        return view
    }()
    
    private lazy var logoutButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setImage(UIImage(named: Icon.Name.logOut), for: .normal)
        button.addTarget(self, action: #selector(tappedLogoutButton), for: .touchUpInside)
        return button
    }()
    
    lazy var profileImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = Spacing.large
        imageView.image = UIImage(named: Image.Name.userPhotoDefault)
        imageView.isUserInteractionEnabled = true
        return imageView
    }()
    
    private lazy var welcomeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = Localizable.Home.welcome
        label.textColor = Color.gray200
        label.font = Typography.input
        label.textAlignment = .left
        label.numberOfLines = 1
        return label
    }()
    
    lazy var nameTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = Localizable.Home.namePlaceholder
        textField.textColor = Color.gray100
        textField.font = Typography.heading
        textField.returnKeyType = .done
        textField.textAlignment = .left
        return textField
    }()
    
    private lazy var contentBackgroundView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = Color.gray800
        view.layer.cornerRadius = Spacing.medium
        view.layer.masksToBounds = true
        return view
    }()
    
    private lazy var myRecipesButton: ButtonView = {
        let buttonView = ButtonView(icon: UIImage(named: Image.Name.paper),
                                    title: Localizable.Home.buttonRecipeTitle,
                                    description: Localizable.Home.buttonRecipeDescription)
        buttonView.translatesAutoresizingMaskIntoConstraints = false
        let tap = UITapGestureRecognizer(target: self, action: #selector(tappedMyRecipes))
        buttonView.addGestureRecognizer(tap)
        return buttonView
    }()
    
    private lazy var newRecipeButton: ButtonView = {
        let buttonView = ButtonView(icon: UIImage(named: Image.Name.pills),
                                    title: Localizable.Home.buttonNewRecipeTitle,
                                    description: Localizable.Home.buttonNewRecipeDescription)
        buttonView.translatesAutoresizingMaskIntoConstraints = false
        buttonView.isUserInteractionEnabled = true
        let tap = UITapGestureRecognizer(target: self, action: #selector(tappedNewRecipe))
        buttonView.addGestureRecognizer(tap)
        return buttonView
    }()
    
    private lazy var feedbackButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        var title = AttributedString(Localizable.Home.feedbackButtonTitle)
        title.font = Typography.subHeading
        title.foregroundColor = Color.gray800
        var config = UIButton.Configuration.filled()
        config.attributedTitle = title
        config.image = Icon.image(named: Icon.Name.star, size: CGSize(width: 25, height: 25))
        config.imagePlacement = .leading
        config.imagePadding = Spacing.tiny
        config.baseForegroundColor = Color.gray800
        config.baseBackgroundColor = Color.gray100
        config.cornerStyle = .capsule
        button.configuration = config
        button.tintColor = Color.gray800
        button.semanticContentAttribute = .forceLeftToRight
        button.addTarget(self, action: #selector(tappedFeedbackButton), for: .touchUpInside)
        return button
    }()
    
    @objc
    private func tappedLogoutButton(_ sender: UIButton) {
        delegate?.tappedLogoutButton()
    }
    
    @objc
    private func tappedMyRecipes(_ sender: UITapGestureRecognizer) {
        delegate?.tappedMyRecipes()
    }
    
    @objc
    private func tappedNewRecipe(_ sender: UITapGestureRecognizer) {
        delegate?.tappedNewRecipe()
    }
    
    @objc
    private func tappedFeedbackButton(_ sender: UIButton) {
        delegate?.tappedFeedbackButton()
    }
    
    @objc
    private func tappadUserProfileImageView(_ sender: UITapGestureRecognizer) {
        delegate?.tappedUserProfileImageView()
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        addVisualElements()
        setupProfileImageTapGesture()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addVisualElements() {
        addSubview(profileBackgroundView)
        profileBackgroundView.addSubview(logoutButton)
        profileBackgroundView.addSubview(profileImageView)
        profileBackgroundView.addSubview(welcomeLabel)
        profileBackgroundView.addSubview(nameTextField)
        
        addSubview(contentBackgroundView)
        contentBackgroundView.addSubview(myRecipesButton)
        contentBackgroundView.addSubview(newRecipeButton)
        contentBackgroundView.addSubview(feedbackButton)
        
        configConstraints()
    }
    
    private func configConstraints() {
        NSLayoutConstraint.activate([
            profileBackgroundView.topAnchor.constraint(equalTo: topAnchor),
            profileBackgroundView.leadingAnchor.constraint(equalTo: leadingAnchor),
            profileBackgroundView.trailingAnchor.constraint(equalTo: trailingAnchor),
            profileBackgroundView.heightAnchor.constraint(equalToConstant: Spacing.homeProfileHeader),
            
            logoutButton.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: Spacing.medium),
            logoutButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Spacing.medium),
            logoutButton.heightAnchor.constraint(equalToConstant: Spacing.medium),
            
            profileImageView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: Spacing.huge),
            profileImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Spacing.medium),
            profileImageView.widthAnchor.constraint(equalToConstant: Spacing.giant),
            profileImageView.heightAnchor.constraint(equalToConstant: Spacing.giant),
            
            welcomeLabel.topAnchor.constraint(equalTo: profileImageView.bottomAnchor, constant: Spacing.small),
            welcomeLabel.leadingAnchor.constraint(equalTo: profileImageView.leadingAnchor),
            welcomeLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Spacing.medium),
            
            nameTextField.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: Spacing.little),
            nameTextField.leadingAnchor.constraint(equalTo: welcomeLabel.leadingAnchor),
            nameTextField.trailingAnchor.constraint(equalTo: welcomeLabel.trailingAnchor),
            
            contentBackgroundView.topAnchor.constraint(equalTo: profileBackgroundView.bottomAnchor, constant: -Spacing.large),
            contentBackgroundView.leadingAnchor.constraint(equalTo: profileBackgroundView.leadingAnchor),
            contentBackgroundView.trailingAnchor.constraint(equalTo: profileBackgroundView.trailingAnchor),
            contentBackgroundView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            myRecipesButton.topAnchor.constraint(equalTo: contentBackgroundView.topAnchor, constant: Spacing.large),
            myRecipesButton.leadingAnchor.constraint(equalTo: welcomeLabel.leadingAnchor),
            myRecipesButton.trailingAnchor.constraint(equalTo: welcomeLabel.trailingAnchor),
            myRecipesButton.heightAnchor.constraint(equalToConstant: Spacing.homeButtonbackground),
            
            newRecipeButton.topAnchor.constraint(equalTo: myRecipesButton.bottomAnchor, constant: Spacing.regular),
            newRecipeButton.leadingAnchor.constraint(equalTo: welcomeLabel.leadingAnchor),
            newRecipeButton.trailingAnchor.constraint(equalTo: welcomeLabel.trailingAnchor),
            newRecipeButton.heightAnchor.constraint(equalToConstant: Spacing.homeButtonbackground),
            
            feedbackButton.leadingAnchor.constraint(equalTo: welcomeLabel.leadingAnchor),
            feedbackButton.trailingAnchor.constraint(equalTo: welcomeLabel.trailingAnchor),
            feedbackButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -Spacing.medium),
            feedbackButton.heightAnchor.constraint(equalToConstant: Spacing.huge),
        ])
    }
    
    private func setupProfileImageTapGesture() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(tappadUserProfileImageView))
        profileImageView.addGestureRecognizer(tap)
    }
    
    func configTextFieldDelegate(delegate: UITextFieldDelegate) {
        nameTextField.delegate = delegate
    }
}
