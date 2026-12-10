//
//  HomeViewController.swift
//  Reminder
//
//  Created by Juliano Sgarbossa on 07/12/26.
//

import UIKit

protocol HomeViewControllerDelegate: AnyObject {
    func backHomeToLogin(viewController: UIViewController)
    func navigateHomeToMyRecipes(viewController: UIViewController)
    func navigateHomeToNewRecipe(viewController: UIViewController)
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
        configScreen()
    }
    
    private func configProtocols() {
        screen?.delegate(delegate: self)
        screen?.configTextFieldDelegate(delegate: self)
    }
    
    private func configScreen() {
        screen?.nameTextField.text = viewModel.loadUserName() ?? ""
        if let profileImage = viewModel.loadUserProfileImage() {
            screen?.profileImageView.image = UIImage(data: profileImage)
        } else {
            screen?.profileImageView.image = UIImage(named: Image.Name.userPhotoDefault)
        }
    }
}

extension HomeViewController: HomeScreenDelegate {
    func tappedLogoutButton() {
        viewModel.logout()
        delegate?.backHomeToLogin(viewController: self)
    }
    
    func tappedUserProfileImageView() {
        selectProfileImage()
    }
    
    func tappedMyRecipes() {
        delegate?.navigateHomeToMyRecipes(viewController: self)
    }
    
    func tappedNewRecipe() {
        delegate?.navigateHomeToNewRecipe(viewController: self)
    }
    
    func tappedFeedbackButton() {
        print("Navegar para app store para fazer avaliação do app")
    }
}

extension HomeViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    private func selectProfileImage() {
        let imagePicker = UIImagePickerController()
        imagePicker.delegate = self
        imagePicker.sourceType = .photoLibrary
        imagePicker.allowsEditing = true
        present(imagePicker, animated: true)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let editedImage = info[.editedImage] as? UIImage {
            screen?.profileImageView.image = editedImage
            viewModel.updateUserProfileImage(image: editedImage.toJPEGData())
        } else if let originalImage = info[.originalImage] as? UIImage {
            screen?.profileImageView.image = originalImage
            viewModel.updateUserProfileImage(image: originalImage.toJPEGData())
        }
        dismiss(animated: true)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        dismiss(animated: true)
    }
}

extension HomeViewController: UITextFieldDelegate {
    func textFieldDidEndEditing(_ textField: UITextField) {
        viewModel.updateUserName(name: textField.text)
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
